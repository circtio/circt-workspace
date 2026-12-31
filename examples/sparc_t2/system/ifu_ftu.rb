# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_ftu.v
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

# design/sys/iop/spc/ifu/rtl/ifu_ftu.v:43 (fixed configuration)
class IfuFtu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_ftu"
  end

  input :tcu_scan_en
  input :l2clk
  input :scan_in
  input :spc_aclk_wmr
  input :wmr_scan_in
  output :wmr_scan_out
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_muxtest
  input :tcu_dectest
  input :tcu_array_wr_inhibit
  input :tcu_se_scancollar_in
  input :tcu_se_scancollar_out
  input :lbist_run
  input :mbi_run
  input :mbi_ict_write_en
  input :mbi_ict_read_en
  input :mbi_icd_write_en
  input :mbi_icd_read_en
  input :mbi_itb_write_en
  input :mbi_itb_read_en
  input :mbi_icv_write_en
  input :mbi_icv_read_en
  input :mbi_cambist_run
  input :mbi_cambist_shift
  input :mbi_dis_clr_ubit
  input :mbi_init_to_zero
  input :mbi_itb_cam_en_pre
  input :mbi_repl_write
  input :mbi_itb_demap_en
  input :mbi_demap_type, width: 2
  output :ftu_mbi_tlb_data_cmp
  output :ftu_mbi_tlb_cam_hit
  output :ftu_mbi_tlb_cam_mhit
  output :ftu_mbi_tlb_ctxt0_hit
  output :ftu_mbi_tlb_valid
  output :ftu_mbi_tlb_used
  input :lsu_asi_error_inject, width: 4
  input :lsu_ifu_direct_map
  input :mbi_addr, width: 9
  input :mbi_wdata, width: 8
  input :mbi_cmpsel, width: 3
  output :ftu_mbi_ict_fail
  output :ftu_mbi_icd_fail
  output :ftu_mbi_itb_fail
  output :ftu_mbi_icv_fail
  input :spc_core_running_status, width: 8
  input :in_rngl_cdbus, width: 65
  input :exu_address0_e, width: 48
  input :exu_address1_e, width: 48
  input :tlu_retry, width: 2
  input :tlu_ceter_pscce, width: 8
  input :tlu_trap_pc_0, width: 48
  input :tlu_trap_pc_1, width: 48
  input :tlu_npc_w, width: 46
  input :tlu_ifu_hpstate_hpriv, width: 8
  input :tlu_ifu_pstate_priv, width: 8
  input :tlu_pstate_am, width: 8
  input :tlu_ifu_invalidate, width: 2
  input :cmu_fill_paddr, width: 35
  input :cmu_inval_ack, width: 8
  input :cmu_l2_err, width: 2
  input :cmu_l2miss
  input :tlu_cerer_ittp
  input :tlu_cerer_itdp
  input :tlu_cerer_ittm
  input :tlu_cerer_icl2c
  input :tlu_cerer_icl2u
  input :tlu_cerer_icl2nd
  input :tlu_cerer_icvp
  input :tlu_cerer_ictp
  input :tlu_cerer_ictm
  input :cmu_icache_invalidate
  input :cmu_evic_invalidate
  input :cmu_icache_invalidate_way, width: 3
  input :cmu_icache_inv_way1, width: 3
  input :cmu_icache_invalidate_index, width: 6
  input :dec_load_flush_w, width: 2
  input :dec_tid0_d, width: 2
  input :dec_tid1_d, width: 2
  input :dec_br_taken_e, width: 2
  input :dec_valid_e, width: 2
  input :tlu_trap_pc_0_valid
  input :tlu_trap_pc_1_valid
  input :tlu_trap_0_tid, width: 2
  input :tlu_trap_1_tid, width: 2
  input :tlu_flush_ifu, width: 8
  input :tlu_itlb_reload, width: 2
  input :tlu_itlb_bypass, width: 8
  input :tlu_tl_gt_0, width: 8
  input :ibu_empty, width: 8
  input :ibu_room_4ormore, width: 8
  input :cmu_null_st, width: 8
  input :cmu_dupmiss_st, width: 8
  input :cmu_rst_dupmiss, width: 8
  input :cmu_any_un_cacheable
  input :cmu_any_data_ready
  input :cmu_thr0_data_ready
  input :cmu_thr1_data_ready
  input :cmu_thr2_data_ready
  input :cmu_thr3_data_ready
  input :cmu_thr4_data_ready
  input :cmu_thr5_data_ready
  input :cmu_thr6_data_ready
  input :cmu_thr7_data_ready
  input :cmu_fill_inst0, width: 33
  input :cmu_fill_inst1, width: 33
  input :cmu_fill_inst2, width: 33
  input :cmu_fill_inst3, width: 33
  input :lsu_ic_enable, width: 8
  input :lsu_ifu_no_miss, width: 8
  input :lsu_ifu_ctxt_data, width: 13
  input :lsu_ifu_tid_w, width: 3
  input :lsu_ifu_wr_p0ctxt
  input :lsu_ifu_wr_p1ctxt
  input :lsu_ifu_wr_pid
  input :lsu_immu_enable, width: 8
  input :lsu_ifu_ftu_pmen
  input :lsu_ic_pmen
  input :cmu_fill_wrway, width: 3
  input :cmu_instr_v, width: 4
  input :cmu_ic_data, width: 264
  input :mmu_index, width: 7
  output :ftu_buffer_wr_en_f, width: 8
  output :ifu_rngl_cdbus, width: 65
  output :ftu_rep_way, width: 3
  output :ftu_paddr, width: 40
  output :ftu_instr_0_c, width: 33
  output :ftu_instr_1_c, width: 33
  output :ftu_instr_2_c, width: 33
  output :ftu_instr_3_c, width: 33
  output :ftu_exception_valid_c
  output :ftu_instr_exceptions_c, width: 5
  output :ftu_instr_valid_c, width: 4
  output :ftu_fetch_thr_c, width: 8
  output :ftu_curr_fetch_thr_f, width: 8
  output :ftu_ifu_quiesce, width: 8
  output :ifu_ibuffer_write_c, width: 8
  output :ftu_ic_no_err_c
  output :ftu_bus_0_is_first
  output :ftu_bus_1_is_first
  output :ftu_bus_2_is_first
  output :ftu_bus_3_is_first
  output :ftu_instr_sf_valid_c
  output :ftu_excp_way_d, width: 3
  output :ftu_excp_tid_d, width: 3
  output :ftu_excp_way_valid_d
  output :ftu_thrx_un_cacheable
  output :ftu_agc_thr0_cmiss_c
  output :ftu_agc_thr1_cmiss_c
  output :ftu_agc_thr2_cmiss_c
  output :ftu_agc_thr3_cmiss_c
  output :ftu_agc_thr4_cmiss_c
  output :ftu_agc_thr5_cmiss_c
  output :ftu_agc_thr6_cmiss_c
  output :ftu_agc_thr7_cmiss_c
  output :ftu_thr0_inv_req_c
  output :ftu_thr1_inv_req_c
  output :ftu_thr2_inv_req_c
  output :ftu_thr3_inv_req_c
  output :ftu_thr4_inv_req_c
  output :ftu_thr5_inv_req_c
  output :ftu_thr6_inv_req_c
  output :ftu_thr7_inv_req_c
  output :ftu_ibu_redirect_bf, width: 8
  output :ftu_thr0_redirect_bf
  output :ftu_thr1_redirect_bf
  output :ftu_thr2_redirect_bf
  output :ftu_thr3_redirect_bf
  output :ftu_thr4_redirect_bf
  output :ftu_thr5_redirect_bf
  output :ftu_thr6_redirect_bf
  output :ftu_thr7_redirect_bf
  output :ic_dmo_rd_data, width: 33
  output :scan_out
  input :efu_spc_fuse_data
  input :efu_spc_fuse_ixfer_en
  input :slow_cmp_sync_en
  input :cmp_slow_sync_en
  input :efu_spc_fuse_iclr
  output :spc_efu_fuse_idata
  output :spc_efu_fuse_ixfer_en
  input :vnw_ary

  wire :pce
  wire :io_cmp_sync_en
  wire :cmp_io_sync_en
  wire :ifu_ftu_agd_pc_bf_unused, width: 11
  wire :ifu_agd_pc_bf, width: 48
  wire :ftu_agd_dp_scanin
  wire :ftu_agd_dp_scanout
  wire :itd_tag, width: 69
  wire :ftu_ctx_dp_wmr_scanin
  wire :ftu_ctx_dp_wmr_scanout
  wire :ftu_ctx_dp_scanin
  wire :ftu_ctx_dp_scanout
  wire :ftu_agc_ctl_scanin
  wire :ftu_agc_ctl_scanout
  wire :itb_tte_data, width: 38
  wire :ftu_paddr_unq, width: 3
  wire :asi_wr_data, width: 33
  wire :ftu_cms_ctl_scanin
  wire :ftu_cms_ctl_scanout
  wire :word2_reordered, width: 33
  wire :cms_ic_modified_parity, width: 8
  wire :word3_reordered, width: 33
  wire :word6_reordered, width: 33
  wire :word7_reordered, width: 33
  wire :hdr_sram_rvalue, width: 6
  wire :hdr_sram_rid, width: 4
  wire :hdr_sram_wr_en
  wire :hdr_sram_red_clr
  wire :sram_hdr_read_data, width: 6
  wire :red_en_unused
  wire :icd_bus_2_instr_c, width: 33
  wire :icd_bus_3_instr_c, width: 33
  wire :ftu_icd_cust_scanin
  wire :ftu_icd_cust_scanout
  wire :hdr_scanin
  wire :hdr_scanout
  wire :agd_ict_index_bf, width: 6
  wire :ftu_ict_cust_scanin
  wire :ftu_ict_cust_scanout
  wire :ftu_icv_cust_scanin
  wire :ftu_icv_cust_scanout
  wire :agc_icv_wren_bf, width: 32
  wire :agc_icv_wr_req_bf
  wire :ftp_iv_rd_req_bf
  wire :agd_ic_index_bf, width: 9
  wire :agd_icv_windex_bf, width: 5
  wire :agc_icv_wrdata_bf, width: 32
  wire :icv_valid_f, width: 32
  wire :tte_ubit
  wire :itc_tte_ubit
  wire :ftu_itb_cust_scanin
  wire :ftu_itb_cust_scanout
  wire :itc_dis_clr_ubit
  wire :itc_bypass_bf
  wire :itc_wr_u_en
  wire :itc_itlb_rd_vld_bf
  wire :ftp_itlb_cam_vld_bf
  wire :itd_rw_index, width: 6
  wire :itc_rw_index_vld
  wire :itc_demap
  wire :itc_demap_context
  wire :itc_demap_all
  wire :itc_demap_real
  wire :itd_data, width: 38
  wire :ict_itlb_way_0_tag_f_rep0, width: 29
  wire :ict_itlb_way_1_tag_f_rep0, width: 29
  wire :ict_itlb_way_2_tag_f_rep0, width: 29
  wire :ict_itlb_way_3_tag_f_rep0, width: 29
  wire :ict_itlb_way_4_tag_f_rep0, width: 29
  wire :ict_itlb_way_5_tag_f_rep0, width: 29
  wire :ict_itlb_way_6_tag_f_rep0, width: 29
  wire :ict_itlb_way_7_tag_f_rep0, width: 29
  wire :agd_itlb_valid_fast_f, width: 8
  wire :itb_icd_waysel_c, width: 8
  wire :itb_chit_c
  wire :itb_cam_hit_c
  wire :itb_itb_mhit_c
  wire :pa_unflopped_unused, width: 27
  wire :itb_tte_tag, width: 66
  wire :itb_tte_u_bit
  wire :itb_tte_data_parity
  wire :itb_tte_p_c
  wire :asi_addr_bf, width: 37
  wire :ftu_itc_ctl_scanin
  wire :ftu_itc_ctl_scanout
  wire :ftu_itd_dp_scanin
  wire :ftu_itd_dp_scanout
  wire :ftp_curr_pid_bf, width: 3
  wire :itc_ra_to_pa_bf
  wire :ctx_cntx_0_to_write_bf, width: 14
  wire :ctx_cntx_1_to_write_bf, width: 14
  wire :ctx_curr_cntx_0_bf, width: 13
  wire :ctx_curr_cntx_1_bf, width: 13
  wire :ftu_ftp_ctl_scanin
  wire :ftu_ftp_ctl_scanout
  wire :ftu_tfc_ctl_scanin
  wire :ftu_tfc_ctl_scanout
  wire :ftu_byp_dp_scanin
  wire :ftu_byp_dp_scanout
  wire :ftu_asi_ctl_scanin
  wire :ftu_asi_ctl_scanout
  wire :ftp_thr0_trprdpc_sel_bf, width: 3
  wire :ftp_thr1_trprdpc_sel_bf, width: 3
  wire :ftp_thr2_trprdpc_sel_bf, width: 3
  wire :ftp_thr3_trprdpc_sel_bf, width: 3
  wire :ftp_thr4_trprdpc_sel_bf, width: 3
  wire :ftp_thr5_trprdpc_sel_bf, width: 3
  wire :ftp_thr6_trprdpc_sel_bf, width: 3
  wire :ftp_thr7_trprdpc_sel_bf, width: 3
  wire :agc_thr0_pcf_sel_bf, width: 4
  wire :agc_thr1_pcf_sel_bf, width: 4
  wire :agc_thr2_pcf_sel_bf, width: 4
  wire :agc_thr3_pcf_sel_bf, width: 4
  wire :agc_thr4_pcf_sel_bf, width: 4
  wire :agc_thr5_pcf_sel_bf, width: 4
  wire :agc_thr6_pcf_sel_bf, width: 4
  wire :agc_thr7_pcf_sel_bf, width: 4
  wire :agc_thr0_pcf_sel_last_bf, width: 2
  wire :agc_thr1_pcf_sel_last_bf, width: 2
  wire :agc_thr2_pcf_sel_last_bf, width: 2
  wire :agc_thr3_pcf_sel_last_bf, width: 2
  wire :agc_thr4_pcf_sel_last_bf, width: 2
  wire :agc_thr5_pcf_sel_last_bf, width: 2
  wire :agc_thr6_pcf_sel_last_bf, width: 2
  wire :agc_thr7_pcf_sel_last_bf, width: 2
  wire :ftp_thr0_sel_br_bf
  wire :ftp_thr1_sel_br_bf
  wire :ftp_thr2_sel_br_bf
  wire :ftp_thr3_sel_br_bf
  wire :ftp_thr4_sel_br_bf
  wire :ftp_thr5_sel_br_bf
  wire :ftp_thr6_sel_br_bf
  wire :ftp_thr7_sel_br_bf
  wire :agc_sel_inv_index, width: 4
  wire :agc_pc_sel_for_c, width: 4
  wire :agc_thr0_byp_incr_bit5
  wire :agc_thr1_byp_incr_bit5
  wire :agc_thr2_byp_incr_bit5
  wire :agc_thr3_byp_incr_bit5
  wire :agc_thr4_byp_incr_bit5
  wire :agc_thr5_byp_incr_bit5
  wire :agc_thr6_byp_incr_bit5
  wire :agc_thr7_byp_incr_bit5
  wire :agc_thr0_byp_pc_update_bf, width: 3
  wire :agc_thr1_byp_pc_update_bf, width: 3
  wire :agc_thr2_byp_pc_update_bf, width: 3
  wire :agc_thr3_byp_pc_update_bf, width: 3
  wire :agc_thr4_byp_pc_update_bf, width: 3
  wire :agc_thr5_byp_pc_update_bf, width: 3
  wire :agc_thr6_byp_pc_update_bf, width: 3
  wire :agc_thr7_byp_pc_update_bf, width: 3
  wire :ftp_new_thr_sel_bf, width: 8
  wire :ftp_ict_data_sel_bf, width: 3
  wire :ftp_pc_sel_am, width: 6
  wire :ftp_pc_sel_tag_part1, width: 3
  wire :ftp_pc_sel_tag_part2, width: 4
  wire :ftp_pc_sel_tag_pc_bot, width: 2
  wire :ftp_pc_sel_tag_pc_top, width: 2
  wire :ftp_any_thr_clken
  wire :ftp_sel_icv_mbist_addr
  wire :ftp_icaddr_sel_first_mux, width: 5
  wire :agd_direct_map_rep_way, width: 3
  wire :agd_itlb_valid_f, width: 8
  wire :agd_itlb_valid_dupl_f, width: 8
  wire :ifu_agd_pc_f, width: 46
  wire :agd_thr0_pc_4_2_f, width: 3
  wire :agd_thr1_pc_4_2_f, width: 3
  wire :agd_thr2_pc_4_2_f, width: 3
  wire :agd_thr3_pc_4_2_f, width: 3
  wire :agd_thr4_pc_4_2_f, width: 3
  wire :agd_thr5_pc_4_2_f, width: 3
  wire :agd_thr6_pc_4_2_f, width: 3
  wire :agd_thr7_pc_4_2_f, width: 3
  wire :agd_ict_wrtag_bf, width: 30
  wire :agd_asi_bist_wrdata, width: 33
  wire :agd_mbist_wdata_bf, width: 8
  wire :agd_va_hole_excp_f
  wire :agd_address0_m, width: 3
  wire :agd_address1_m, width: 3
  wire :agc_thr0_cntx_0_sel_ff
  wire :agc_thr0_cntx_1_sel_ff
  wire :agc_thr1_cntx_0_sel_ff
  wire :agc_thr1_cntx_1_sel_ff
  wire :agc_thr2_cntx_0_sel_ff
  wire :agc_thr2_cntx_1_sel_ff
  wire :agc_thr3_cntx_0_sel_ff
  wire :agc_thr3_cntx_1_sel_ff
  wire :agc_thr4_cntx_0_sel_ff
  wire :agc_thr4_cntx_1_sel_ff
  wire :agc_thr5_cntx_0_sel_ff
  wire :agc_thr5_cntx_1_sel_ff
  wire :agc_thr6_cntx_0_sel_ff
  wire :agc_thr6_cntx_1_sel_ff
  wire :agc_thr7_cntx_0_sel_ff
  wire :agc_thr7_cntx_1_sel_ff
  wire :agc_thr0_cntx_0_sel, width: 2
  wire :agc_thr0_cntx_1_sel, width: 2
  wire :agc_thr1_cntx_0_sel, width: 2
  wire :agc_thr1_cntx_1_sel, width: 2
  wire :agc_thr2_cntx_0_sel, width: 2
  wire :agc_thr2_cntx_1_sel, width: 2
  wire :agc_thr3_cntx_0_sel, width: 2
  wire :agc_thr3_cntx_1_sel, width: 2
  wire :agc_thr4_cntx_0_sel, width: 2
  wire :agc_thr4_cntx_1_sel, width: 2
  wire :agc_thr5_cntx_0_sel, width: 2
  wire :agc_thr5_cntx_1_sel, width: 2
  wire :agc_thr6_cntx_0_sel, width: 2
  wire :agc_thr6_cntx_1_sel, width: 2
  wire :agc_thr7_cntx_0_sel, width: 2
  wire :agc_thr7_cntx_1_sel, width: 2
  wire :ftp_itb_fetch_thr_bf, width: 8
  wire :itc_thr_to_write, width: 8
  wire :ftp_itlb_probe_req_l
  wire :asi_ith_det_req
  wire :ftp_asi_tg_wr_req_hold
  wire :ftp_itlb_cam_vld_f
  wire :asi_way_bf, width: 3
  wire :itc_demap_next
  wire :ftp_curr_fetch_thr_f, width: 8
  wire :ftp_fetch_thr_q_f, width: 8
  wire :ftp_fill_req_q_bf
  wire :err_w0_8b_parity_f, width: 4
  wire :err_w1_8b_parity_f, width: 4
  wire :err_w2_8b_parity_f, width: 4
  wire :err_w3_8b_parity_f, width: 4
  wire :err_w4_8b_parity_f, width: 4
  wire :err_w5_8b_parity_f, width: 4
  wire :err_w6_8b_parity_f, width: 4
  wire :err_w7_8b_parity_f, width: 4
  wire :tsm_thr0_ignore_by_pass
  wire :tsm_thr1_ignore_by_pass
  wire :tsm_thr2_ignore_by_pass
  wire :tsm_thr3_ignore_by_pass
  wire :tsm_thr4_ignore_by_pass
  wire :tsm_thr5_ignore_by_pass
  wire :tsm_thr6_ignore_by_pass
  wire :tsm_thr7_ignore_by_pass
  wire :tsm_thr0_no_new_miss
  wire :tsm_thr1_no_new_miss
  wire :tsm_thr2_no_new_miss
  wire :tsm_thr3_no_new_miss
  wire :tsm_thr4_no_new_miss
  wire :tsm_thr5_no_new_miss
  wire :tsm_thr6_no_new_miss
  wire :tsm_thr7_no_new_miss
  wire :ftp_tid0_e, width: 2
  wire :ftp_tid1_e, width: 2
  wire :ftp_fetch_v_f
  wire :ftp_asi_mbist_access_bf
  wire :itd_prty_256m
  wire :itd_prty_4m
  wire :itd_prty_64k
  wire :itd_prty_8k
  wire :itd_prty_ctxt0
  wire :itd_prty_ctxt1
  wire :tlb_context0_hit
  wire :agc_itb_tag_perr_c
  wire :agc_vl_data_c, width: 2
  wire :agc_asi_sel_word_c, width: 4
  wire :agc_sel_tg_data_f, width: 8
  wire :agc_word_en_bf, width: 8
  wire :agc_by_pass_update_lru_bf, width: 8
  wire :agc_invalidation_req_ff, width: 8
  wire :agc_any_invalidation_req_f
  wire :agc_thr0_sf_valid_f
  wire :agc_thr1_sf_valid_f
  wire :agc_thr2_sf_valid_f
  wire :agc_thr3_sf_valid_f
  wire :agc_thr4_sf_valid_f
  wire :agc_thr5_sf_valid_f
  wire :agc_thr6_sf_valid_f
  wire :agc_thr7_sf_valid_f
  wire :agc_thr0_micro_flush_unq_c
  wire :agc_thr1_micro_flush_unq_c
  wire :agc_thr2_micro_flush_unq_c
  wire :agc_thr3_micro_flush_unq_c
  wire :agc_thr4_micro_flush_unq_c
  wire :agc_thr5_micro_flush_unq_c
  wire :agc_thr6_micro_flush_unq_c
  wire :agc_thr7_micro_flush_unq_c
  wire :agc_thr0_err_detect_c
  wire :agc_thr1_err_detect_c
  wire :agc_thr2_err_detect_c
  wire :agc_thr3_err_detect_c
  wire :agc_thr4_err_detect_c
  wire :agc_thr5_err_detect_c
  wire :agc_thr6_err_detect_c
  wire :agc_thr7_err_detect_c
  wire :agc_thr0_cmiss_stm_c
  wire :agc_thr1_cmiss_stm_c
  wire :agc_thr2_cmiss_stm_c
  wire :agc_thr3_cmiss_stm_c
  wire :agc_thr4_cmiss_stm_c
  wire :agc_thr5_cmiss_stm_c
  wire :agc_thr6_cmiss_stm_c
  wire :agc_thr7_cmiss_stm_c
  wire :agc_fill_wrway_bf, width: 3
  wire :agc_thr0_lsu_no_ic_miss
  wire :agc_thr1_lsu_no_ic_miss
  wire :agc_thr2_lsu_no_ic_miss
  wire :agc_thr3_lsu_no_ic_miss
  wire :agc_thr4_lsu_no_ic_miss
  wire :agc_thr5_lsu_no_ic_miss
  wire :agc_thr6_lsu_no_ic_miss
  wire :agc_thr7_lsu_no_ic_miss
  wire :agc_thr0_itb_miss_c
  wire :agc_thr1_itb_miss_c
  wire :agc_thr2_itb_miss_c
  wire :agc_thr3_itb_miss_c
  wire :agc_thr4_itb_miss_c
  wire :agc_thr5_itb_miss_c
  wire :agc_thr6_itb_miss_c
  wire :agc_thr7_itb_miss_c
  wire :agc_thr0_tlu_redirect_bf
  wire :agc_thr1_tlu_redirect_bf
  wire :agc_thr2_tlu_redirect_bf
  wire :agc_thr3_tlu_redirect_bf
  wire :agc_thr4_tlu_redirect_bf
  wire :agc_thr5_tlu_redirect_bf
  wire :agc_thr6_tlu_redirect_bf
  wire :agc_thr7_tlu_redirect_bf
  wire :agc_kill_fetch_cv_c
  wire :agc_instr_bp_sel_c, width: 3
  wire :ftp_icd_quad_0_en_bf
  wire :ftp_icd_quad_1_en_bf
  wire :ftp_icd_quad_2_en_bf
  wire :ftp_icd_quad_3_en_bf
  wire :ftp_ic_rd_req_bf
  wire :ftp_ic_wr_req_bf
  wire :ftp_ic_wr_ps_en_bf
  wire :icd_bus_0_instr_c, width: 33
  wire :icd_bus_1_instr_c, width: 33
  wire :ftp_tg_rd_req_bf
  wire :ftp_tg_wr_req_bf
  wire :ftp_tg_clk_en
  wire :ict_itlb_way_0_tag_f, width: 30
  wire :ict_itlb_way_1_tag_f, width: 30
  wire :ict_itlb_way_2_tag_f, width: 30
  wire :ict_itlb_way_3_tag_f, width: 30
  wire :ict_itlb_way_4_tag_f, width: 30
  wire :ict_itlb_way_5_tag_f, width: 30
  wire :ict_itlb_way_6_tag_f, width: 30
  wire :ict_itlb_way_7_tag_f, width: 30
  wire :itd_index_valid_in
  wire :ftp_itt_rd_req_bf
  wire :ftp_itd_rd_req_bf
  wire :ftp_ith_det_req_bf
  wire :itc_sel_trap_pc_0
  wire :itc_sel_trap_pc_1
  wire :itc_sel_demap_tag_d
  wire :itc_sel_demap_tag_c0
  wire :itc_sel_demap_tag_c1
  wire :itc_sel_write_tag
  wire :itc_sel_write_tag_indexed
  wire :itc_sel_default
  wire :itc_tag_error_inj
  wire :itc_data_error_inj
  wire :itc_write_next
  wire :itc_sel_mbist
  wire :itc_mbi_itb_read_en
  wire :itc_itb_data_sz_1
  wire :ftp_thr0_pid_data, width: 3
  wire :ftp_thr1_pid_data, width: 3
  wire :ftp_thr2_pid_data, width: 3
  wire :ftp_thr3_pid_data, width: 3
  wire :ftp_thr4_pid_data, width: 3
  wire :ftp_thr5_pid_data, width: 3
  wire :ftp_thr6_pid_data, width: 3
  wire :ftp_thr7_pid_data, width: 3
  wire :tsm_thr0_ready_hp_bf_in
  wire :tsm_thr1_ready_hp_bf_in
  wire :tsm_thr2_ready_hp_bf_in
  wire :tsm_thr3_ready_hp_bf_in
  wire :tsm_thr4_ready_hp_bf_in
  wire :tsm_thr5_ready_hp_bf_in
  wire :tsm_thr6_ready_hp_bf_in
  wire :tsm_thr7_ready_hp_bf_in
  wire :tsm_thr0_fill_rdy0
  wire :tsm_thr1_fill_rdy0
  wire :tsm_thr2_fill_rdy0
  wire :tsm_thr3_fill_rdy0
  wire :tsm_thr4_fill_rdy0
  wire :tsm_thr5_fill_rdy0
  wire :tsm_thr6_fill_rdy0
  wire :tsm_thr7_fill_rdy0
  wire :asi_ic_wr_req
  wire :asi_ic_rd_req
  wire :asi_tg_wr_req
  wire :asi_tg_rd_req
  wire :asi_itd_rd_req
  wire :asi_itt_rd_req
  wire :asi_tid, width: 3
  wire :ftp_asi_rd_done
  wire :ftp_asi_wr_done
  wire :ftp_reset_fill_wait
  wire :ftp_sel_mbist_itb_cycle0
  wire :ftp_sel_mbist_itb_cycle1
  wire :ftp_sel_mbist_itb_cycle2
  wire :ftp_sel_mbist_itb_cycle3
  wire :ftp_sel_itlb_tag_cntx0_c
  wire :ftp_sel_itlb_tag_cntx1_c
  wire :ftp_sel_itlb_data_c
  wire :ftp_sel_itlb_pa_c
  wire :ftp_asi_it_rd_done
  wire :ftp_asi_ic_rd_done
  wire :ftp_asi_ic_wr_done
  wire :ftp_asi_tg_rd_done
  wire :ftp_asi_tg_wr_done
  wire :ftp_thr0_room_is_less_t_3
  wire :ftp_thr1_room_is_less_t_3
  wire :ftp_thr2_room_is_less_t_3
  wire :ftp_thr3_room_is_less_t_3
  wire :ftp_thr4_room_is_less_t_3
  wire :ftp_thr5_room_is_less_t_3
  wire :ftp_thr6_room_is_less_t_3
  wire :ftp_thr7_room_is_less_t_3
  wire :ftp_thr0_go_to_sf_wait
  wire :ftp_thr1_go_to_sf_wait
  wire :ftp_thr2_go_to_sf_wait
  wire :ftp_thr3_go_to_sf_wait
  wire :ftp_thr4_go_to_sf_wait
  wire :ftp_thr5_go_to_sf_wait
  wire :ftp_thr6_go_to_sf_wait
  wire :ftp_thr7_go_to_sf_wait
  wire :ftp_mbi_icd_read_en_bf
  wire :ftp_mbi_ict_read_en_bf
  wire :asi_wr_request
  wire :asi_rd_request
  wire :ic_rd_data, width: 33
  wire :tg_rd_data, width: 30
  wire :it_rd_data, width: 64
  wire :ftu_agd_dp_mbi_addr, width: 6
  wire :ftu_agd_dp_tlu_trap_pc_0, width: 46
  wire :ftu_agd_dp_tlu_trap_pc_1, width: 46
  wire :ftu_agd_dp_itc_va, width: 35
  wire :ftu_agd_dp_cmu_icache_invalidate_index, width: 5
  wire :ftu_agd_dp_agd_direct_map_rep_way, width: 3
  wire :ftu_agd_dp_agd_itlb_valid_f, width: 8
  wire :ftu_agd_dp_agd_itlb_valid_fast_f, width: 8
  wire :ftu_agd_dp_agd_itlb_valid_dupl_f, width: 8
  wire :ftu_agd_dp_ifu_agd_pc_bf, width: 48
  wire :ftu_agd_dp_agd_ict_index_bf, width: 6
  wire :ftu_agd_dp_agd_ic_index_bf, width: 9
  wire :ftu_agd_dp_agd_icv_windex_bf, width: 5
  wire :ftu_agd_dp_ifu_agd_pc_f, width: 46
  wire :ftu_agd_dp_agd_thr0_pc_4_2_f, width: 3
  wire :ftu_agd_dp_agd_thr1_pc_4_2_f, width: 3
  wire :ftu_agd_dp_agd_thr2_pc_4_2_f, width: 3
  wire :ftu_agd_dp_agd_thr3_pc_4_2_f, width: 3
  wire :ftu_agd_dp_agd_thr4_pc_4_2_f, width: 3
  wire :ftu_agd_dp_agd_thr5_pc_4_2_f, width: 3
  wire :ftu_agd_dp_agd_thr6_pc_4_2_f, width: 3
  wire :ftu_agd_dp_agd_thr7_pc_4_2_f, width: 3
  wire :ftu_agd_dp_agd_ict_wrtag_bf, width: 30
  wire :ftu_agd_dp_agd_asi_bist_wrdata, width: 33
  wire :ftu_agd_dp_agd_mbist_wdata_bf, width: 8
  wire :ftu_agd_dp_ftu_paddr, width: 13
  wire :ftu_agd_dp_agd_address0_m, width: 3
  wire :ftu_agd_dp_agd_address1_m, width: 3
  wire :ftu_ctx_dp_ctx_curr_cntx_0_bf, width: 13
  wire :ftu_ctx_dp_ctx_curr_cntx_1_bf, width: 13
  wire :ftu_ctx_dp_ctx_cntx_0_to_write_bf, width: 14
  wire :ftu_ctx_dp_ctx_cntx_1_to_write_bf, width: 14
  wire :ftu_agc_ctl_mbi_addr, width: 3
  wire :ftu_agc_ctl_tlb_nfo
  wire :ftu_agc_ctl_asi_vl_arr_data, width: 2
  wire :ftu_agc_ctl_asi_addr_bf, width: 4
  wire :ftu_agc_ctl_itc_real_bf
  wire :ftu_agc_ctl_fill_paddr_bit_5
  wire :ftu_agc_ctl_inv_paddr_bit_5
  wire :ftu_agc_ctl_ftu_paddr_unq_39
  wire :ftu_agc_ctl_itb_tte_tag_parity
  wire :ftu_agc_ctl_tlb_pgsize, width: 3
  wire :ftu_agc_ctl_ftu_buffer_wr_en_f, width: 8
  wire :ftu_agc_ctl_agc_vl_data_c, width: 2
  wire :ftu_agc_ctl_agc_asi_sel_word_c, width: 4
  wire :ftu_agc_ctl_agc_sel_tg_data_f, width: 8
  wire :ftu_agc_ctl_agc_word_en_bf, width: 8
  wire :ftu_agc_ctl_agc_by_pass_update_lru_bf, width: 8
  wire :ftu_agc_ctl_agc_invalidation_req_ff, width: 8
  wire :ftu_agc_ctl_ifu_ibuffer_write_c, width: 8
  wire :ftu_agc_ctl_ftu_fetch_thr_c, width: 8
  wire :ftu_agc_ctl_ftu_excp_way_d, width: 3
  wire :ftu_agc_ctl_ftu_excp_tid_d, width: 3
  wire :ftu_agc_ctl_agc_fill_wrway_bf, width: 3
  wire :ftu_agc_ctl_agc_sel_inv_index, width: 4
  wire :ftu_agc_ctl_ftu_instr_valid_c, width: 4
  wire :ftu_agc_ctl_ftu_instr_exceptions_c, width: 5
  wire :ftu_agc_ctl_agc_thr0_pcf_sel_bf, width: 4
  wire :ftu_agc_ctl_agc_thr1_pcf_sel_bf, width: 4
  wire :ftu_agc_ctl_agc_thr2_pcf_sel_bf, width: 4
  wire :ftu_agc_ctl_agc_thr3_pcf_sel_bf, width: 4
  wire :ftu_agc_ctl_agc_thr4_pcf_sel_bf, width: 4
  wire :ftu_agc_ctl_agc_thr5_pcf_sel_bf, width: 4
  wire :ftu_agc_ctl_agc_thr6_pcf_sel_bf, width: 4
  wire :ftu_agc_ctl_agc_thr7_pcf_sel_bf, width: 4
  wire :ftu_agc_ctl_agc_thr0_pcf_sel_last_bf, width: 2
  wire :ftu_agc_ctl_agc_thr1_pcf_sel_last_bf, width: 2
  wire :ftu_agc_ctl_agc_thr2_pcf_sel_last_bf, width: 2
  wire :ftu_agc_ctl_agc_thr3_pcf_sel_last_bf, width: 2
  wire :ftu_agc_ctl_agc_thr4_pcf_sel_last_bf, width: 2
  wire :ftu_agc_ctl_agc_thr5_pcf_sel_last_bf, width: 2
  wire :ftu_agc_ctl_agc_thr6_pcf_sel_last_bf, width: 2
  wire :ftu_agc_ctl_agc_thr7_pcf_sel_last_bf, width: 2
  wire :ftu_agc_ctl_agc_icv_wrdata_bf, width: 32
  wire :ftu_agc_ctl_agc_icv_wren_bf, width: 32
  wire :ftu_agc_ctl_ftu_ibu_redirect_bf, width: 8
  wire :ftu_agc_ctl_agc_pc_sel_for_c, width: 4
  wire :ftu_agc_ctl_agc_instr_bp_sel_c, width: 3
  wire :ftu_agc_ctl_agc_thr0_byp_pc_update_bf, width: 3
  wire :ftu_agc_ctl_agc_thr1_byp_pc_update_bf, width: 3
  wire :ftu_agc_ctl_agc_thr2_byp_pc_update_bf, width: 3
  wire :ftu_agc_ctl_agc_thr3_byp_pc_update_bf, width: 3
  wire :ftu_agc_ctl_agc_thr4_byp_pc_update_bf, width: 3
  wire :ftu_agc_ctl_agc_thr5_byp_pc_update_bf, width: 3
  wire :ftu_agc_ctl_agc_thr6_byp_pc_update_bf, width: 3
  wire :ftu_agc_ctl_agc_thr7_byp_pc_update_bf, width: 3
  wire :ftu_agc_ctl_agc_thr0_cntx_0_sel, width: 2
  wire :ftu_agc_ctl_agc_thr0_cntx_1_sel, width: 2
  wire :ftu_agc_ctl_agc_thr1_cntx_0_sel, width: 2
  wire :ftu_agc_ctl_agc_thr1_cntx_1_sel, width: 2
  wire :ftu_agc_ctl_agc_thr2_cntx_0_sel, width: 2
  wire :ftu_agc_ctl_agc_thr2_cntx_1_sel, width: 2
  wire :ftu_agc_ctl_agc_thr3_cntx_0_sel, width: 2
  wire :ftu_agc_ctl_agc_thr3_cntx_1_sel, width: 2
  wire :ftu_agc_ctl_agc_thr4_cntx_0_sel, width: 2
  wire :ftu_agc_ctl_agc_thr4_cntx_1_sel, width: 2
  wire :ftu_agc_ctl_agc_thr5_cntx_0_sel, width: 2
  wire :ftu_agc_ctl_agc_thr5_cntx_1_sel, width: 2
  wire :ftu_agc_ctl_agc_thr6_cntx_0_sel, width: 2
  wire :ftu_agc_ctl_agc_thr6_cntx_1_sel, width: 2
  wire :ftu_agc_ctl_agc_thr7_cntx_0_sel, width: 2
  wire :ftu_agc_ctl_agc_thr7_cntx_1_sel, width: 2
  wire :ftu_cms_ctl_cmu_ic_data_parity, width: 8
  wire :ftu_cms_ctl_itb_tte_cp_c
  wire :ftu_cms_ctl_ftu_rep_way, width: 3
  wire :ftu_cms_ctl_cms_ic_modified_parity, width: 8
  wire :ftu_cms_ctl_ftu_paddr, width: 3
  wire :ftu_icd_cust_red_en_in, width: 2
  wire :ftu_icd_cust_red_d_in, width: 5
  wire :ftu_icd_cust_cmu_ic_data, width: 264
  wire :ftu_icd_cust_icd_bus_0_instr_c, width: 33
  wire :ftu_icd_cust_icd_bus_1_instr_c, width: 33
  wire :ftu_icd_cust_icd_bus_2_instr_c, width: 33
  wire :ftu_icd_cust_icd_bus_3_instr_c, width: 33
  wire :ftu_icd_cust_red_d_out, width: 5
  wire :ftu_icd_cust_red_en_out, width: 2
  wire :hdr_hdr_sram_rvalue, width: 6
  wire :hdr_hdr_sram_rid, width: 4
  wire :ftu_ict_cust_ict_itlb_way_0_tag_f, width: 30
  wire :ftu_ict_cust_ict_itlb_way_1_tag_f, width: 30
  wire :ftu_ict_cust_ict_itlb_way_2_tag_f, width: 30
  wire :ftu_ict_cust_ict_itlb_way_3_tag_f, width: 30
  wire :ftu_ict_cust_ict_itlb_way_4_tag_f, width: 30
  wire :ftu_ict_cust_ict_itlb_way_5_tag_f, width: 30
  wire :ftu_ict_cust_ict_itlb_way_6_tag_f, width: 30
  wire :ftu_ict_cust_ict_itlb_way_7_tag_f, width: 30
  wire :ftu_icv_cust_rd_addr, width: 5
  wire :ftu_icv_cust_dout, width: 32
  wire :ftu_itb_cust_tte_tag, width: 66
  wire :ftu_itb_cust_tte_page_size_mask, width: 3
  wire :ftu_itb_cust_tlb_va, width: 2
  wire :ftu_itb_cust_cache_way_hit, width: 8
  wire :ftu_itb_cust_tlb_pgnum_crit, width: 27
  wire :ftu_itb_cust_tlb_pgnum, width: 27
  wire :ftu_itb_cust_tlb_tte_data, width: 38
  wire :ftu_itb_cust_tlb_tte_tag, width: 66
  wire :ftu_itc_ctl_tlu_trap_pc_0, width: 3
  wire :ftu_itc_ctl_tlu_trap_pc_1, width: 3
  wire :ftu_itc_ctl_mbi_wdata_6
  wire :ftu_itc_ctl_mbi_wdata_0
  wire :ftu_itc_ctl_tlu_trap_pc_0_45_43, width: 3
  wire :ftu_itc_ctl_tlu_trap_pc_1_45_43, width: 3
  wire :ftu_itc_ctl_lsu_asi_error_inject_b31
  wire :ftu_itc_ctl_lsu_asi_error_inject_b29
  wire :ftu_itc_ctl_lsu_asi_error_inject_b28
  wire :ftu_itc_ctl_asi_real_bf
  wire :ftu_itc_ctl_itb_tte_data_v_27_22
  wire :ftu_itc_ctl_itb_tte_data_v_21_16
  wire :ftu_itc_ctl_itc_thr_to_write, width: 8
  wire :ftu_itd_dp_ifu_agd_pc_bf, width: 35
  wire :ftu_itd_dp_asi_addr_bf, width: 6
  wire :ftu_itd_dp_mbi_addr, width: 6
  wire :ftu_itd_dp_itd_tag, width: 69
  wire :ftu_itd_dp_itd_data, width: 38
  wire :ftu_itd_dp_itd_rw_index, width: 6
  wire :ftu_ftp_ctl_mbi_cmpsel, width: 2
  wire :ftu_ftp_ctl_asi_sel_cntx_0
  wire :ftu_ftp_ctl_ifu_agd_pc_f, width: 3
  wire :ftu_ftp_ctl_asi_addr_bf, width: 3
  wire :ftu_ftp_ctl_lsu_ifu_pid_data, width: 3
  wire :ftu_ftp_ctl_ftp_thr0_trprdpc_sel_bf, width: 3
  wire :ftu_ftp_ctl_ftp_thr1_trprdpc_sel_bf, width: 3
  wire :ftu_ftp_ctl_ftp_thr2_trprdpc_sel_bf, width: 3
  wire :ftu_ftp_ctl_ftp_thr3_trprdpc_sel_bf, width: 3
  wire :ftu_ftp_ctl_ftp_thr4_trprdpc_sel_bf, width: 3
  wire :ftu_ftp_ctl_ftp_thr5_trprdpc_sel_bf, width: 3
  wire :ftu_ftp_ctl_ftp_thr6_trprdpc_sel_bf, width: 3
  wire :ftu_ftp_ctl_ftp_thr7_trprdpc_sel_bf, width: 3
  wire :ftu_ftp_ctl_ftp_pc_sel_am, width: 6
  wire :ftu_ftp_ctl_ftp_pc_sel_tag_part1, width: 3
  wire :ftu_ftp_ctl_ftp_pc_sel_tag_part2, width: 4
  wire :ftu_ftp_ctl_ftp_pc_sel_tag_pc_bot, width: 2
  wire :ftu_ftp_ctl_ftp_pc_sel_tag_pc_top, width: 2
  wire :ftu_ftp_ctl_ftp_icaddr_sel_first_mux, width: 5
  wire :ftu_ftp_ctl_ftp_itb_fetch_thr_bf, width: 8
  wire :ftu_ftp_ctl_ftp_new_thr_sel_bf, width: 8
  wire :ftu_ftp_ctl_ftu_curr_fetch_thr_f, width: 8
  wire :ftu_ftp_ctl_ftp_curr_fetch_thr_f, width: 8
  wire :ftu_ftp_ctl_ftp_fetch_thr_q_f, width: 8
  wire :ftu_ftp_ctl_ftp_tid0_e, width: 2
  wire :ftu_ftp_ctl_ftp_tid1_e, width: 2
  wire :ftu_ftp_ctl_ftp_ict_data_sel_bf, width: 3
  wire :ftu_ftp_ctl_ftp_curr_pid_bf, width: 3
  wire :ftu_ftp_ctl_ftp_thr7_pid_data, width: 3
  wire :ftu_ftp_ctl_ftp_thr6_pid_data, width: 3
  wire :ftu_ftp_ctl_ftp_thr5_pid_data, width: 3
  wire :ftu_ftp_ctl_ftp_thr4_pid_data, width: 3
  wire :ftu_ftp_ctl_ftp_thr3_pid_data, width: 3
  wire :ftu_ftp_ctl_ftp_thr2_pid_data, width: 3
  wire :ftu_ftp_ctl_ftp_thr1_pid_data, width: 3
  wire :ftu_ftp_ctl_ftp_thr0_pid_data, width: 3
  wire :ftu_tfc_ctl_ftu_ifu_quiesce, width: 8
  wire :ftu_byp_dp_mbi_addr, width: 6
  wire :ftu_byp_dp_ftu_paddr, width: 27
  wire :ftu_byp_dp_ftu_instr_0_c, width: 33
  wire :ftu_byp_dp_ftu_instr_1_c, width: 33
  wire :ftu_byp_dp_ftu_instr_2_c, width: 33
  wire :ftu_byp_dp_ftu_instr_3_c, width: 33
  wire :ftu_byp_dp_ic_rd_data, width: 33
  wire :ftu_byp_dp_ic_dmo_rd_data, width: 33
  wire :ftu_byp_dp_tg_rd_data, width: 30
  wire :ftu_byp_dp_it_rd_data, width: 64
  wire :ftu_byp_dp_ict_itlb_way_0_tag_f_rep0, width: 29
  wire :ftu_byp_dp_ict_itlb_way_1_tag_f_rep0, width: 29
  wire :ftu_byp_dp_ict_itlb_way_2_tag_f_rep0, width: 29
  wire :ftu_byp_dp_ict_itlb_way_3_tag_f_rep0, width: 29
  wire :ftu_byp_dp_ict_itlb_way_4_tag_f_rep0, width: 29
  wire :ftu_byp_dp_ict_itlb_way_5_tag_f_rep0, width: 29
  wire :ftu_byp_dp_ict_itlb_way_6_tag_f_rep0, width: 29
  wire :ftu_byp_dp_ict_itlb_way_7_tag_f_rep0, width: 29
  wire :ftu_err_dp_err_w0_8b_parity_f, width: 4
  wire :ftu_err_dp_err_w1_8b_parity_f, width: 4
  wire :ftu_err_dp_err_w2_8b_parity_f, width: 4
  wire :ftu_err_dp_err_w3_8b_parity_f, width: 4
  wire :ftu_err_dp_err_w4_8b_parity_f, width: 4
  wire :ftu_err_dp_err_w5_8b_parity_f, width: 4
  wire :ftu_err_dp_err_w6_8b_parity_f, width: 4
  wire :ftu_err_dp_err_w7_8b_parity_f, width: 4
  wire :ftu_asi_ctl_asi_wr_data, width: 33
  wire :ftu_asi_ctl_asi_addr_bf, width: 37
  wire :ftu_asi_ctl_asi_way_bf, width: 3
  wire :ftu_asi_ctl_asi_tid, width: 3
  wire :ftu_asi_ctl_ifu_rngl_cdbus, width: 65
  wire :ftu_paddr_36_13, width: 24
  wire :icd_bus_2_instr_c_0_0
  wire :icd_bus_2_instr_c_1_1
  wire :icd_bus_2_instr_c_2_2
  wire :icd_bus_2_instr_c_3_3
  wire :icd_bus_2_instr_c_4_4
  wire :icd_bus_2_instr_c_5_5
  wire :icd_bus_2_instr_c_6_6
  wire :icd_bus_2_instr_c_7_7
  wire :icd_bus_2_instr_c_8_8
  wire :icd_bus_2_instr_c_9_9
  wire :icd_bus_2_instr_c_10_10
  wire :icd_bus_2_instr_c_11_11
  wire :icd_bus_2_instr_c_12_12
  wire :icd_bus_2_instr_c_13_13
  wire :icd_bus_2_instr_c_14_14
  wire :icd_bus_2_instr_c_15_15
  wire :icd_bus_2_instr_c_16_16
  wire :icd_bus_2_instr_c_17_17
  wire :icd_bus_2_instr_c_18_18
  wire :icd_bus_2_instr_c_19_19
  wire :icd_bus_2_instr_c_20_20
  wire :icd_bus_2_instr_c_21_21
  wire :icd_bus_2_instr_c_22_22
  wire :icd_bus_2_instr_c_23_23
  wire :icd_bus_2_instr_c_24_24
  wire :icd_bus_2_instr_c_25_25
  wire :icd_bus_2_instr_c_26_26
  wire :icd_bus_2_instr_c_27_27
  wire :icd_bus_2_instr_c_28_28
  wire :icd_bus_2_instr_c_29_29
  wire :icd_bus_2_instr_c_30_30
  wire :icd_bus_2_instr_c_31_31
  wire :icd_bus_2_instr_c_32_32
  wire :icd_bus_3_instr_c_0_0
  wire :icd_bus_3_instr_c_1_1
  wire :icd_bus_3_instr_c_2_2
  wire :icd_bus_3_instr_c_3_3
  wire :icd_bus_3_instr_c_4_4
  wire :icd_bus_3_instr_c_5_5
  wire :icd_bus_3_instr_c_6_6
  wire :icd_bus_3_instr_c_7_7
  wire :icd_bus_3_instr_c_8_8
  wire :icd_bus_3_instr_c_9_9
  wire :icd_bus_3_instr_c_10_10
  wire :icd_bus_3_instr_c_11_11
  wire :icd_bus_3_instr_c_12_12
  wire :icd_bus_3_instr_c_13_13
  wire :icd_bus_3_instr_c_14_14
  wire :icd_bus_3_instr_c_15_15
  wire :icd_bus_3_instr_c_16_16
  wire :icd_bus_3_instr_c_17_17
  wire :icd_bus_3_instr_c_18_18
  wire :icd_bus_3_instr_c_19_19
  wire :icd_bus_3_instr_c_20_20
  wire :icd_bus_3_instr_c_21_21
  wire :icd_bus_3_instr_c_22_22
  wire :icd_bus_3_instr_c_23_23
  wire :icd_bus_3_instr_c_24_24
  wire :icd_bus_3_instr_c_25_25
  wire :icd_bus_3_instr_c_26_26
  wire :icd_bus_3_instr_c_27_27
  wire :icd_bus_3_instr_c_28_28
  wire :icd_bus_3_instr_c_29_29
  wire :icd_bus_3_instr_c_30_30
  wire :icd_bus_3_instr_c_31_31
  wire :icd_bus_3_instr_c_32_32
  wire :sram_hdr_read_data_0_0

  instance :ftu_agd_dp, IfuFtuAgdDp
  port :tcu_scan_en => [:ftu_agd_dp, :tcu_scan_en]
  port :l2clk => [:ftu_agd_dp, :l2clk]
  port :ftu_agd_dp_scanin => [:ftu_agd_dp, :scan_in]
  port :tcu_pce_ov => [:ftu_agd_dp, :tcu_pce_ov]
  port :spc_aclk => [:ftu_agd_dp, :spc_aclk]
  port :spc_bclk => [:ftu_agd_dp, :spc_bclk]
  port :tcu_muxtest => [:ftu_agd_dp, :tcu_muxtest]
  port :ftu_agd_dp_mbi_addr => [:ftu_agd_dp, :mbi_addr]
  port :mbi_cmpsel => [:ftu_agd_dp, :mbi_cmpsel]
  port :mbi_wdata => [:ftu_agd_dp, :mbi_wdata]
  port :mbi_icv_read_en => [:ftu_agd_dp, :mbi_icv_read_en]
  port :ftp_thr0_trprdpc_sel_bf => [:ftu_agd_dp, :ftp_thr0_trprdpc_sel_bf]
  port :ftp_thr1_trprdpc_sel_bf => [:ftu_agd_dp, :ftp_thr1_trprdpc_sel_bf]
  port :ftp_thr2_trprdpc_sel_bf => [:ftu_agd_dp, :ftp_thr2_trprdpc_sel_bf]
  port :ftp_thr3_trprdpc_sel_bf => [:ftu_agd_dp, :ftp_thr3_trprdpc_sel_bf]
  port :ftp_thr4_trprdpc_sel_bf => [:ftu_agd_dp, :ftp_thr4_trprdpc_sel_bf]
  port :ftp_thr5_trprdpc_sel_bf => [:ftu_agd_dp, :ftp_thr5_trprdpc_sel_bf]
  port :ftp_thr6_trprdpc_sel_bf => [:ftu_agd_dp, :ftp_thr6_trprdpc_sel_bf]
  port :ftp_thr7_trprdpc_sel_bf => [:ftu_agd_dp, :ftp_thr7_trprdpc_sel_bf]
  port :agc_thr0_pcf_sel_bf => [:ftu_agd_dp, :agc_thr0_pcf_sel_bf]
  port :agc_thr1_pcf_sel_bf => [:ftu_agd_dp, :agc_thr1_pcf_sel_bf]
  port :agc_thr2_pcf_sel_bf => [:ftu_agd_dp, :agc_thr2_pcf_sel_bf]
  port :agc_thr3_pcf_sel_bf => [:ftu_agd_dp, :agc_thr3_pcf_sel_bf]
  port :agc_thr4_pcf_sel_bf => [:ftu_agd_dp, :agc_thr4_pcf_sel_bf]
  port :agc_thr5_pcf_sel_bf => [:ftu_agd_dp, :agc_thr5_pcf_sel_bf]
  port :agc_thr6_pcf_sel_bf => [:ftu_agd_dp, :agc_thr6_pcf_sel_bf]
  port :agc_thr7_pcf_sel_bf => [:ftu_agd_dp, :agc_thr7_pcf_sel_bf]
  port :agc_thr0_pcf_sel_last_bf => [:ftu_agd_dp, :agc_thr0_pcf_sel_last_bf]
  port :agc_thr1_pcf_sel_last_bf => [:ftu_agd_dp, :agc_thr1_pcf_sel_last_bf]
  port :agc_thr2_pcf_sel_last_bf => [:ftu_agd_dp, :agc_thr2_pcf_sel_last_bf]
  port :agc_thr3_pcf_sel_last_bf => [:ftu_agd_dp, :agc_thr3_pcf_sel_last_bf]
  port :agc_thr4_pcf_sel_last_bf => [:ftu_agd_dp, :agc_thr4_pcf_sel_last_bf]
  port :agc_thr5_pcf_sel_last_bf => [:ftu_agd_dp, :agc_thr5_pcf_sel_last_bf]
  port :agc_thr6_pcf_sel_last_bf => [:ftu_agd_dp, :agc_thr6_pcf_sel_last_bf]
  port :agc_thr7_pcf_sel_last_bf => [:ftu_agd_dp, :agc_thr7_pcf_sel_last_bf]
  port :ftp_thr0_sel_br_bf => [:ftu_agd_dp, :ftp_thr0_sel_br_bf]
  port :ftp_thr1_sel_br_bf => [:ftu_agd_dp, :ftp_thr1_sel_br_bf]
  port :ftp_thr2_sel_br_bf => [:ftu_agd_dp, :ftp_thr2_sel_br_bf]
  port :ftp_thr3_sel_br_bf => [:ftu_agd_dp, :ftp_thr3_sel_br_bf]
  port :ftp_thr4_sel_br_bf => [:ftu_agd_dp, :ftp_thr4_sel_br_bf]
  port :ftp_thr5_sel_br_bf => [:ftu_agd_dp, :ftp_thr5_sel_br_bf]
  port :ftp_thr6_sel_br_bf => [:ftu_agd_dp, :ftp_thr6_sel_br_bf]
  port :ftp_thr7_sel_br_bf => [:ftu_agd_dp, :ftp_thr7_sel_br_bf]
  port :agc_sel_inv_index => [:ftu_agd_dp, :agc_sel_inv_index]
  port :agc_pc_sel_for_c => [:ftu_agd_dp, :agc_pc_sel_for_c]
  port :icv_valid_f => [:ftu_agd_dp, :icv_valid_f]
  port :asi_addr_bf => [:ftu_agd_dp, :asi_addr_bf]
  port :agc_thr0_byp_incr_bit5 => [:ftu_agd_dp, :agc_thr0_byp_incr_bit5]
  port :agc_thr1_byp_incr_bit5 => [:ftu_agd_dp, :agc_thr1_byp_incr_bit5]
  port :agc_thr2_byp_incr_bit5 => [:ftu_agd_dp, :agc_thr2_byp_incr_bit5]
  port :agc_thr3_byp_incr_bit5 => [:ftu_agd_dp, :agc_thr3_byp_incr_bit5]
  port :agc_thr4_byp_incr_bit5 => [:ftu_agd_dp, :agc_thr4_byp_incr_bit5]
  port :agc_thr5_byp_incr_bit5 => [:ftu_agd_dp, :agc_thr5_byp_incr_bit5]
  port :agc_thr6_byp_incr_bit5 => [:ftu_agd_dp, :agc_thr6_byp_incr_bit5]
  port :agc_thr7_byp_incr_bit5 => [:ftu_agd_dp, :agc_thr7_byp_incr_bit5]
  port :agc_thr0_byp_pc_update_bf => [:ftu_agd_dp, :agc_thr0_byp_pc_update_bf]
  port :agc_thr1_byp_pc_update_bf => [:ftu_agd_dp, :agc_thr1_byp_pc_update_bf]
  port :agc_thr2_byp_pc_update_bf => [:ftu_agd_dp, :agc_thr2_byp_pc_update_bf]
  port :agc_thr3_byp_pc_update_bf => [:ftu_agd_dp, :agc_thr3_byp_pc_update_bf]
  port :agc_thr4_byp_pc_update_bf => [:ftu_agd_dp, :agc_thr4_byp_pc_update_bf]
  port :agc_thr5_byp_pc_update_bf => [:ftu_agd_dp, :agc_thr5_byp_pc_update_bf]
  port :agc_thr6_byp_pc_update_bf => [:ftu_agd_dp, :agc_thr6_byp_pc_update_bf]
  port :agc_thr7_byp_pc_update_bf => [:ftu_agd_dp, :agc_thr7_byp_pc_update_bf]
  port :ftp_new_thr_sel_bf => [:ftu_agd_dp, :ftp_new_thr_sel_bf]
  port :ftp_ict_data_sel_bf => [:ftu_agd_dp, :ftp_ict_data_sel_bf]
  port :ftp_pc_sel_am => [:ftu_agd_dp, :ftp_pc_sel_am]
  port :ftp_pc_sel_tag_part1 => [:ftu_agd_dp, :ftp_pc_sel_tag_part1]
  port :ftp_pc_sel_tag_part2 => [:ftu_agd_dp, :ftp_pc_sel_tag_part2]
  port :ftp_pc_sel_tag_pc_bot => [:ftu_agd_dp, :ftp_pc_sel_tag_pc_bot]
  port :ftp_pc_sel_tag_pc_top => [:ftu_agd_dp, :ftp_pc_sel_tag_pc_top]
  port :ftp_any_thr_clken => [:ftu_agd_dp, :ftp_any_thr_clken]
  port :ftp_sel_icv_mbist_addr => [:ftu_agd_dp, :ftp_sel_icv_mbist_addr]
  port :ftp_icaddr_sel_first_mux => [:ftu_agd_dp, :ftp_icaddr_sel_first_mux]
  port :ftu_agd_dp_tlu_trap_pc_0 => [:ftu_agd_dp, :tlu_trap_pc_0]
  port :ftu_agd_dp_tlu_trap_pc_1 => [:ftu_agd_dp, :tlu_trap_pc_1]
  port :ftu_agd_dp_itc_va => [:ftu_agd_dp, :itc_va]
  port :exu_address0_e => [:ftu_agd_dp, :exu_address0_e]
  port :exu_address1_e => [:ftu_agd_dp, :exu_address1_e]
  port :tlu_npc_w => [:ftu_agd_dp, :tlu_npc_w]
  port :cmu_fill_paddr => [:ftu_agd_dp, :cmu_fill_paddr]
  port :asi_wr_data => [:ftu_agd_dp, :asi_wr_data]
  port :ftu_agd_dp_cmu_icache_invalidate_index => [:ftu_agd_dp, :cmu_icache_invalidate_index]
  port :cmu_thr0_data_ready => [:ftu_agd_dp, :cmu_thr0_data_ready]
  port :cmu_thr1_data_ready => [:ftu_agd_dp, :cmu_thr1_data_ready]
  port :cmu_thr2_data_ready => [:ftu_agd_dp, :cmu_thr2_data_ready]
  port :cmu_thr3_data_ready => [:ftu_agd_dp, :cmu_thr3_data_ready]
  port :cmu_thr4_data_ready => [:ftu_agd_dp, :cmu_thr4_data_ready]
  port :cmu_thr5_data_ready => [:ftu_agd_dp, :cmu_thr5_data_ready]
  port :cmu_thr6_data_ready => [:ftu_agd_dp, :cmu_thr6_data_ready]
  port :cmu_thr7_data_ready => [:ftu_agd_dp, :cmu_thr7_data_ready]
  port [:ftu_agd_dp, :agd_direct_map_rep_way] => :ftu_agd_dp_agd_direct_map_rep_way
  port [:ftu_agd_dp, :agd_itlb_valid_f] => :ftu_agd_dp_agd_itlb_valid_f
  port [:ftu_agd_dp, :agd_itlb_valid_fast_f] => :ftu_agd_dp_agd_itlb_valid_fast_f
  port [:ftu_agd_dp, :agd_itlb_valid_dupl_f] => :ftu_agd_dp_agd_itlb_valid_dupl_f
  port [:ftu_agd_dp, :ifu_agd_pc_bf] => :ftu_agd_dp_ifu_agd_pc_bf
  port [:ftu_agd_dp, :agd_ict_index_bf] => :ftu_agd_dp_agd_ict_index_bf
  port [:ftu_agd_dp, :agd_ic_index_bf] => :ftu_agd_dp_agd_ic_index_bf
  port [:ftu_agd_dp, :agd_icv_windex_bf] => :ftu_agd_dp_agd_icv_windex_bf
  port [:ftu_agd_dp, :ifu_agd_pc_f] => :ftu_agd_dp_ifu_agd_pc_f
  port [:ftu_agd_dp, :agd_thr0_pc_4_2_f] => :ftu_agd_dp_agd_thr0_pc_4_2_f
  port [:ftu_agd_dp, :agd_thr1_pc_4_2_f] => :ftu_agd_dp_agd_thr1_pc_4_2_f
  port [:ftu_agd_dp, :agd_thr2_pc_4_2_f] => :ftu_agd_dp_agd_thr2_pc_4_2_f
  port [:ftu_agd_dp, :agd_thr3_pc_4_2_f] => :ftu_agd_dp_agd_thr3_pc_4_2_f
  port [:ftu_agd_dp, :agd_thr4_pc_4_2_f] => :ftu_agd_dp_agd_thr4_pc_4_2_f
  port [:ftu_agd_dp, :agd_thr5_pc_4_2_f] => :ftu_agd_dp_agd_thr5_pc_4_2_f
  port [:ftu_agd_dp, :agd_thr6_pc_4_2_f] => :ftu_agd_dp_agd_thr6_pc_4_2_f
  port [:ftu_agd_dp, :agd_thr7_pc_4_2_f] => :ftu_agd_dp_agd_thr7_pc_4_2_f
  port [:ftu_agd_dp, :agd_ict_wrtag_bf] => :ftu_agd_dp_agd_ict_wrtag_bf
  port [:ftu_agd_dp, :agd_asi_bist_wrdata] => :ftu_agd_dp_agd_asi_bist_wrdata
  port [:ftu_agd_dp, :agd_mbist_wdata_bf] => :ftu_agd_dp_agd_mbist_wdata_bf
  port [:ftu_agd_dp, :ftu_paddr] => :ftu_agd_dp_ftu_paddr
  port [:ftu_agd_dp, :ftu_mbi_icv_fail] => :ftu_mbi_icv_fail
  port [:ftu_agd_dp, :agd_va_hole_excp_f] => :agd_va_hole_excp_f
  port [:ftu_agd_dp, :agd_address0_m] => :ftu_agd_dp_agd_address0_m
  port [:ftu_agd_dp, :agd_address1_m] => :ftu_agd_dp_agd_address1_m
  port [:ftu_agd_dp, :scan_out] => :ftu_agd_dp_scanout

  instance :ftu_ctx_dp, IfuFtuCtxDp
  port :tcu_scan_en => [:ftu_ctx_dp, :tcu_scan_en]
  port :l2clk => [:ftu_ctx_dp, :l2clk]
  port :ftu_ctx_dp_scanin => [:ftu_ctx_dp, :scan_in]
  port :tcu_pce_ov => [:ftu_ctx_dp, :tcu_pce_ov]
  port :spc_aclk => [:ftu_ctx_dp, :spc_aclk]
  port :spc_bclk => [:ftu_ctx_dp, :spc_bclk]
  port :spc_aclk_wmr => [:ftu_ctx_dp, :spc_aclk_wmr]
  port :ftu_ctx_dp_wmr_scanin => [:ftu_ctx_dp, :wmr_scan_in]
  port [:ftu_ctx_dp, :wmr_scan_out] => :ftu_ctx_dp_wmr_scanout
  port :lsu_ifu_ctxt_data => [:ftu_ctx_dp, :lsu_ifu_ctxt_data]
  port :agc_thr0_cntx_0_sel_ff => [:ftu_ctx_dp, :agc_thr0_cntx_0_sel_ff]
  port :agc_thr0_cntx_1_sel_ff => [:ftu_ctx_dp, :agc_thr0_cntx_1_sel_ff]
  port :agc_thr1_cntx_0_sel_ff => [:ftu_ctx_dp, :agc_thr1_cntx_0_sel_ff]
  port :agc_thr1_cntx_1_sel_ff => [:ftu_ctx_dp, :agc_thr1_cntx_1_sel_ff]
  port :agc_thr2_cntx_0_sel_ff => [:ftu_ctx_dp, :agc_thr2_cntx_0_sel_ff]
  port :agc_thr2_cntx_1_sel_ff => [:ftu_ctx_dp, :agc_thr2_cntx_1_sel_ff]
  port :agc_thr3_cntx_0_sel_ff => [:ftu_ctx_dp, :agc_thr3_cntx_0_sel_ff]
  port :agc_thr3_cntx_1_sel_ff => [:ftu_ctx_dp, :agc_thr3_cntx_1_sel_ff]
  port :agc_thr4_cntx_0_sel_ff => [:ftu_ctx_dp, :agc_thr4_cntx_0_sel_ff]
  port :agc_thr4_cntx_1_sel_ff => [:ftu_ctx_dp, :agc_thr4_cntx_1_sel_ff]
  port :agc_thr5_cntx_0_sel_ff => [:ftu_ctx_dp, :agc_thr5_cntx_0_sel_ff]
  port :agc_thr5_cntx_1_sel_ff => [:ftu_ctx_dp, :agc_thr5_cntx_1_sel_ff]
  port :agc_thr6_cntx_0_sel_ff => [:ftu_ctx_dp, :agc_thr6_cntx_0_sel_ff]
  port :agc_thr6_cntx_1_sel_ff => [:ftu_ctx_dp, :agc_thr6_cntx_1_sel_ff]
  port :agc_thr7_cntx_0_sel_ff => [:ftu_ctx_dp, :agc_thr7_cntx_0_sel_ff]
  port :agc_thr7_cntx_1_sel_ff => [:ftu_ctx_dp, :agc_thr7_cntx_1_sel_ff]
  port :agc_thr0_cntx_0_sel => [:ftu_ctx_dp, :agc_thr0_cntx_0_sel]
  port :agc_thr0_cntx_1_sel => [:ftu_ctx_dp, :agc_thr0_cntx_1_sel]
  port :agc_thr1_cntx_0_sel => [:ftu_ctx_dp, :agc_thr1_cntx_0_sel]
  port :agc_thr1_cntx_1_sel => [:ftu_ctx_dp, :agc_thr1_cntx_1_sel]
  port :agc_thr2_cntx_0_sel => [:ftu_ctx_dp, :agc_thr2_cntx_0_sel]
  port :agc_thr2_cntx_1_sel => [:ftu_ctx_dp, :agc_thr2_cntx_1_sel]
  port :agc_thr3_cntx_0_sel => [:ftu_ctx_dp, :agc_thr3_cntx_0_sel]
  port :agc_thr3_cntx_1_sel => [:ftu_ctx_dp, :agc_thr3_cntx_1_sel]
  port :agc_thr4_cntx_0_sel => [:ftu_ctx_dp, :agc_thr4_cntx_0_sel]
  port :agc_thr4_cntx_1_sel => [:ftu_ctx_dp, :agc_thr4_cntx_1_sel]
  port :agc_thr5_cntx_0_sel => [:ftu_ctx_dp, :agc_thr5_cntx_0_sel]
  port :agc_thr5_cntx_1_sel => [:ftu_ctx_dp, :agc_thr5_cntx_1_sel]
  port :agc_thr6_cntx_0_sel => [:ftu_ctx_dp, :agc_thr6_cntx_0_sel]
  port :agc_thr6_cntx_1_sel => [:ftu_ctx_dp, :agc_thr6_cntx_1_sel]
  port :agc_thr7_cntx_0_sel => [:ftu_ctx_dp, :agc_thr7_cntx_0_sel]
  port :agc_thr7_cntx_1_sel => [:ftu_ctx_dp, :agc_thr7_cntx_1_sel]
  port :ftp_itb_fetch_thr_bf => [:ftu_ctx_dp, :ftp_itb_fetch_thr_bf]
  port :itc_thr_to_write => [:ftu_ctx_dp, :itc_thr_to_write]
  port :tlu_tl_gt_0 => [:ftu_ctx_dp, :tlu_tl_gt_0]
  port :ftp_itlb_probe_req_l => [:ftu_ctx_dp, :ftp_itlb_probe_req_l]
  port [:ftu_ctx_dp, :ctx_curr_cntx_0_bf] => :ftu_ctx_dp_ctx_curr_cntx_0_bf
  port [:ftu_ctx_dp, :ctx_curr_cntx_1_bf] => :ftu_ctx_dp_ctx_curr_cntx_1_bf
  port [:ftu_ctx_dp, :ctx_cntx_0_to_write_bf] => :ftu_ctx_dp_ctx_cntx_0_to_write_bf
  port [:ftu_ctx_dp, :ctx_cntx_1_to_write_bf] => :ftu_ctx_dp_ctx_cntx_1_to_write_bf
  port [:ftu_ctx_dp, :scan_out] => :ftu_ctx_dp_scanout

  instance :ftu_agc_ctl, IfuFtuAgcCtl
  port :tcu_se_scancollar_out => [:ftu_agc_ctl, :tcu_se_scancollar_out]
  port :tcu_scan_en => [:ftu_agc_ctl, :tcu_scan_en]
  port :l2clk => [:ftu_agc_ctl, :l2clk]
  port :ftu_agc_ctl_scanin => [:ftu_agc_ctl, :scan_in]
  port :tcu_pce_ov => [:ftu_agc_ctl, :tcu_pce_ov]
  port :spc_aclk => [:ftu_agc_ctl, :spc_aclk]
  port :spc_bclk => [:ftu_agc_ctl, :spc_bclk]
  port :tlu_trap_pc_0_valid => [:ftu_agc_ctl, :tlu_trap_pc_0_valid]
  port :tlu_retry => [:ftu_agc_ctl, :tlu_retry]
  port :tlu_ceter_pscce => [:ftu_agc_ctl, :tlu_ceter_pscce]
  port :tlu_trap_pc_1_valid => [:ftu_agc_ctl, :tlu_trap_pc_1_valid]
  port :tlu_ifu_invalidate => [:ftu_agc_ctl, :tlu_ifu_invalidate]
  port :tlu_trap_0_tid => [:ftu_agc_ctl, :tlu_trap_0_tid]
  port :tlu_trap_1_tid => [:ftu_agc_ctl, :tlu_trap_1_tid]
  port :spc_core_running_status => [:ftu_agc_ctl, :spc_core_running_status]
  port :mbi_wdata => [:ftu_agc_ctl, :mbi_wdata]
  port :ftu_agc_ctl_mbi_addr => [:ftu_agc_ctl, :mbi_addr]
  port :mbi_cmpsel => [:ftu_agc_ctl, :mbi_cmpsel]
  port :mbi_run => [:ftu_agc_ctl, :mbi_run]
  port :mbi_icv_write_en => [:ftu_agc_ctl, :mbi_icv_write_en]
  port :tlu_flush_ifu => [:ftu_agc_ctl, :tlu_flush_ifu]
  port :tlu_ifu_hpstate_hpriv => [:ftu_agc_ctl, :tlu_ifu_hpstate_hpriv]
  port :tlu_ifu_pstate_priv => [:ftu_agc_ctl, :tlu_ifu_pstate_priv]
  port :tlu_cerer_ittp => [:ftu_agc_ctl, :tlu_cerer_ittp]
  port :tlu_cerer_itdp => [:ftu_agc_ctl, :tlu_cerer_itdp]
  port :tlu_cerer_ittm => [:ftu_agc_ctl, :tlu_cerer_ittm]
  port :tlu_cerer_icl2c => [:ftu_agc_ctl, :tlu_cerer_icl2c]
  port :tlu_cerer_icl2u => [:ftu_agc_ctl, :tlu_cerer_icl2u]
  port :tlu_cerer_icl2nd => [:ftu_agc_ctl, :tlu_cerer_icl2nd]
  port :tlu_cerer_icvp => [:ftu_agc_ctl, :tlu_cerer_icvp]
  port :tlu_cerer_ictp => [:ftu_agc_ctl, :tlu_cerer_ictp]
  port :tlu_cerer_ictm => [:ftu_agc_ctl, :tlu_cerer_ictm]
  port :ftu_agc_ctl_tlb_nfo => [:ftu_agc_ctl, :tlb_nfo]
  port :agd_va_hole_excp_f => [:ftu_agc_ctl, :agd_va_hole_excp_f]
  port :agd_itlb_valid_f => [:ftu_agc_ctl, :agd_itlb_valid_f]
  port :agd_itlb_valid_dupl_f => [:ftu_agc_ctl, :agd_itlb_valid_dupl_f]
  port :asi_ith_det_req => [:ftu_agc_ctl, :asi_ith_det_req]
  port :ftu_agc_ctl_asi_vl_arr_data => [:ftu_agc_ctl, :asi_vl_arr_data]
  port :ftp_asi_tg_wr_req_hold => [:ftu_agc_ctl, :ftp_asi_tg_wr_req_hold]
  port :ftp_itlb_cam_vld_f => [:ftu_agc_ctl, :ftp_itlb_cam_vld_f]
  port :ftu_agc_ctl_asi_addr_bf => [:ftu_agc_ctl, :asi_addr_bf]
  port :asi_way_bf => [:ftu_agc_ctl, :asi_way_bf]
  port :ifu_agd_pc_f => [:ftu_agc_ctl, :ifu_agd_pc_f]
  port :agd_thr0_pc_4_2_f => [:ftu_agc_ctl, :agd_thr0_pc_4_2_f]
  port :agd_thr1_pc_4_2_f => [:ftu_agc_ctl, :agd_thr1_pc_4_2_f]
  port :agd_thr2_pc_4_2_f => [:ftu_agc_ctl, :agd_thr2_pc_4_2_f]
  port :agd_thr3_pc_4_2_f => [:ftu_agc_ctl, :agd_thr3_pc_4_2_f]
  port :agd_thr4_pc_4_2_f => [:ftu_agc_ctl, :agd_thr4_pc_4_2_f]
  port :agd_thr5_pc_4_2_f => [:ftu_agc_ctl, :agd_thr5_pc_4_2_f]
  port :agd_thr6_pc_4_2_f => [:ftu_agc_ctl, :agd_thr6_pc_4_2_f]
  port :agd_thr7_pc_4_2_f => [:ftu_agc_ctl, :agd_thr7_pc_4_2_f]
  port :dec_load_flush_w => [:ftu_agc_ctl, :dec_load_flush_w]
  port :itc_bypass_bf => [:ftu_agc_ctl, :itc_bypass_bf]
  port :ftu_agc_ctl_itc_real_bf => [:ftu_agc_ctl, :itc_real_bf]
  port :itc_demap_next => [:ftu_agc_ctl, :itc_demap_next]
  port :ftp_curr_fetch_thr_f => [:ftu_agc_ctl, :ftp_curr_fetch_thr_f]
  port :ftp_fetch_thr_q_f => [:ftu_agc_ctl, :ftp_fetch_thr_q_f]
  port :ftp_fill_req_q_bf => [:ftu_agc_ctl, :ftp_fill_req_q_bf]
  port :ftp_any_thr_clken => [:ftu_agc_ctl, :ftp_any_thr_clken]
  port :err_w0_8b_parity_f => [:ftu_agc_ctl, :err_w0_8b_parity_f]
  port :err_w1_8b_parity_f => [:ftu_agc_ctl, :err_w1_8b_parity_f]
  port :err_w2_8b_parity_f => [:ftu_agc_ctl, :err_w2_8b_parity_f]
  port :err_w3_8b_parity_f => [:ftu_agc_ctl, :err_w3_8b_parity_f]
  port :err_w4_8b_parity_f => [:ftu_agc_ctl, :err_w4_8b_parity_f]
  port :err_w5_8b_parity_f => [:ftu_agc_ctl, :err_w5_8b_parity_f]
  port :err_w6_8b_parity_f => [:ftu_agc_ctl, :err_w6_8b_parity_f]
  port :err_w7_8b_parity_f => [:ftu_agc_ctl, :err_w7_8b_parity_f]
  port :tsm_thr0_ignore_by_pass => [:ftu_agc_ctl, :tsm_thr0_ignore_by_pass]
  port :tsm_thr1_ignore_by_pass => [:ftu_agc_ctl, :tsm_thr1_ignore_by_pass]
  port :tsm_thr2_ignore_by_pass => [:ftu_agc_ctl, :tsm_thr2_ignore_by_pass]
  port :tsm_thr3_ignore_by_pass => [:ftu_agc_ctl, :tsm_thr3_ignore_by_pass]
  port :tsm_thr4_ignore_by_pass => [:ftu_agc_ctl, :tsm_thr4_ignore_by_pass]
  port :tsm_thr5_ignore_by_pass => [:ftu_agc_ctl, :tsm_thr5_ignore_by_pass]
  port :tsm_thr6_ignore_by_pass => [:ftu_agc_ctl, :tsm_thr6_ignore_by_pass]
  port :tsm_thr7_ignore_by_pass => [:ftu_agc_ctl, :tsm_thr7_ignore_by_pass]
  port :tsm_thr0_no_new_miss => [:ftu_agc_ctl, :tsm_thr0_no_new_miss]
  port :tsm_thr1_no_new_miss => [:ftu_agc_ctl, :tsm_thr1_no_new_miss]
  port :tsm_thr2_no_new_miss => [:ftu_agc_ctl, :tsm_thr2_no_new_miss]
  port :tsm_thr3_no_new_miss => [:ftu_agc_ctl, :tsm_thr3_no_new_miss]
  port :tsm_thr4_no_new_miss => [:ftu_agc_ctl, :tsm_thr4_no_new_miss]
  port :tsm_thr5_no_new_miss => [:ftu_agc_ctl, :tsm_thr5_no_new_miss]
  port :tsm_thr6_no_new_miss => [:ftu_agc_ctl, :tsm_thr6_no_new_miss]
  port :tsm_thr7_no_new_miss => [:ftu_agc_ctl, :tsm_thr7_no_new_miss]
  port :cmu_any_data_ready => [:ftu_agc_ctl, :cmu_any_data_ready]
  port :cmu_any_un_cacheable => [:ftu_agc_ctl, :cmu_any_un_cacheable]
  port :cmu_l2_err => [:ftu_agc_ctl, :cmu_l2_err]
  port :cmu_l2miss => [:ftu_agc_ctl, :cmu_l2miss]
  port :cmu_thr0_data_ready => [:ftu_agc_ctl, :cmu_thr0_data_ready]
  port :cmu_thr1_data_ready => [:ftu_agc_ctl, :cmu_thr1_data_ready]
  port :cmu_thr2_data_ready => [:ftu_agc_ctl, :cmu_thr2_data_ready]
  port :cmu_thr3_data_ready => [:ftu_agc_ctl, :cmu_thr3_data_ready]
  port :cmu_thr4_data_ready => [:ftu_agc_ctl, :cmu_thr4_data_ready]
  port :cmu_thr5_data_ready => [:ftu_agc_ctl, :cmu_thr5_data_ready]
  port :cmu_thr6_data_ready => [:ftu_agc_ctl, :cmu_thr6_data_ready]
  port :cmu_thr7_data_ready => [:ftu_agc_ctl, :cmu_thr7_data_ready]
  port :cmu_fill_wrway => [:ftu_agc_ctl, :cmu_fill_wrway]
  port :cmu_icache_invalidate => [:ftu_agc_ctl, :cmu_icache_invalidate]
  port :cmu_evic_invalidate => [:ftu_agc_ctl, :cmu_evic_invalidate]
  port :cmu_icache_invalidate_way => [:ftu_agc_ctl, :cmu_icache_invalidate_way]
  port :cmu_icache_inv_way1 => [:ftu_agc_ctl, :cmu_icache_inv_way1]
  port :ftu_agc_ctl_fill_paddr_bit_5 => [:ftu_agc_ctl, :fill_paddr_bit_5]
  port :ftu_agc_ctl_inv_paddr_bit_5 => [:ftu_agc_ctl, :inv_paddr_bit_5]
  port :ftu_agc_ctl_ftu_paddr_unq_39 => [:ftu_agc_ctl, :ftu_paddr_unq_39]
  port :cmu_instr_v => [:ftu_agc_ctl, :cmu_instr_v]
  port :dec_br_taken_e => [:ftu_agc_ctl, :dec_br_taken_e]
  port :dec_valid_e => [:ftu_agc_ctl, :dec_valid_e]
  port :ftp_tid0_e => [:ftu_agc_ctl, :ftp_tid0_e]
  port :ftp_tid1_e => [:ftu_agc_ctl, :ftp_tid1_e]
  port :ftp_fetch_v_f => [:ftu_agc_ctl, :ftp_fetch_v_f]
  port :itb_chit_c => [:ftu_agc_ctl, :itb_chit_c]
  port :itb_cam_hit_c => [:ftu_agc_ctl, :itb_cam_hit_c]
  port :itb_tte_p_c => [:ftu_agc_ctl, :itb_tte_p_c]
  port :itb_itb_mhit_c => [:ftu_agc_ctl, :itb_itb_mhit_c]
  port :ftu_agc_ctl_itb_tte_tag_parity => [:ftu_agc_ctl, :itb_tte_tag_parity]
  port :itb_tte_data_parity => [:ftu_agc_ctl, :itb_tte_data_parity]
  port :itb_icd_waysel_c => [:ftu_agc_ctl, :itb_icd_waysel_c]
  port :lsu_ifu_tid_w => [:ftu_agc_ctl, :lsu_ifu_tid_w]
  port :lsu_ifu_wr_p0ctxt => [:ftu_agc_ctl, :lsu_ifu_wr_p0ctxt]
  port :lsu_ifu_wr_p1ctxt => [:ftu_agc_ctl, :lsu_ifu_wr_p1ctxt]
  port :lsu_ifu_no_miss => [:ftu_agc_ctl, :lsu_ifu_no_miss]
  port :lsu_ic_enable => [:ftu_agc_ctl, :lsu_ic_enable]
  port :cmu_inval_ack => [:ftu_agc_ctl, :cmu_inval_ack]
  port :ftp_asi_mbist_access_bf => [:ftu_agc_ctl, :ftp_asi_mbist_access_bf]
  port :itd_prty_256m => [:ftu_agc_ctl, :itd_prty_256m]
  port :itd_prty_4m => [:ftu_agc_ctl, :itd_prty_4m]
  port :itd_prty_64k => [:ftu_agc_ctl, :itd_prty_64k]
  port :itd_prty_8k => [:ftu_agc_ctl, :itd_prty_8k]
  port :itd_prty_ctxt0 => [:ftu_agc_ctl, :itd_prty_ctxt0]
  port :itd_prty_ctxt1 => [:ftu_agc_ctl, :itd_prty_ctxt1]
  port :ftu_agc_ctl_tlb_pgsize => [:ftu_agc_ctl, :tlb_pgsize]
  port :tlb_context0_hit => [:ftu_agc_ctl, :tlb_context0_hit]
  port [:ftu_agc_ctl, :ftu_buffer_wr_en_f] => :ftu_agc_ctl_ftu_buffer_wr_en_f
  port [:ftu_agc_ctl, :agc_itb_tag_perr_c] => :agc_itb_tag_perr_c
  port [:ftu_agc_ctl, :agc_vl_data_c] => :ftu_agc_ctl_agc_vl_data_c
  port [:ftu_agc_ctl, :agc_asi_sel_word_c] => :ftu_agc_ctl_agc_asi_sel_word_c
  port [:ftu_agc_ctl, :agc_sel_tg_data_f] => :ftu_agc_ctl_agc_sel_tg_data_f
  port [:ftu_agc_ctl, :agc_word_en_bf] => :ftu_agc_ctl_agc_word_en_bf
  port [:ftu_agc_ctl, :agc_by_pass_update_lru_bf] => :ftu_agc_ctl_agc_by_pass_update_lru_bf
  port [:ftu_agc_ctl, :agc_invalidation_req_ff] => :ftu_agc_ctl_agc_invalidation_req_ff
  port [:ftu_agc_ctl, :agc_any_invalidation_req_f] => :agc_any_invalidation_req_f
  port [:ftu_agc_ctl, :agc_thr0_sf_valid_f] => :agc_thr0_sf_valid_f
  port [:ftu_agc_ctl, :agc_thr1_sf_valid_f] => :agc_thr1_sf_valid_f
  port [:ftu_agc_ctl, :agc_thr2_sf_valid_f] => :agc_thr2_sf_valid_f
  port [:ftu_agc_ctl, :agc_thr3_sf_valid_f] => :agc_thr3_sf_valid_f
  port [:ftu_agc_ctl, :agc_thr4_sf_valid_f] => :agc_thr4_sf_valid_f
  port [:ftu_agc_ctl, :agc_thr5_sf_valid_f] => :agc_thr5_sf_valid_f
  port [:ftu_agc_ctl, :agc_thr6_sf_valid_f] => :agc_thr6_sf_valid_f
  port [:ftu_agc_ctl, :agc_thr7_sf_valid_f] => :agc_thr7_sf_valid_f
  port [:ftu_agc_ctl, :agc_thr0_micro_flush_unq_c] => :agc_thr0_micro_flush_unq_c
  port [:ftu_agc_ctl, :agc_thr1_micro_flush_unq_c] => :agc_thr1_micro_flush_unq_c
  port [:ftu_agc_ctl, :agc_thr2_micro_flush_unq_c] => :agc_thr2_micro_flush_unq_c
  port [:ftu_agc_ctl, :agc_thr3_micro_flush_unq_c] => :agc_thr3_micro_flush_unq_c
  port [:ftu_agc_ctl, :agc_thr4_micro_flush_unq_c] => :agc_thr4_micro_flush_unq_c
  port [:ftu_agc_ctl, :agc_thr5_micro_flush_unq_c] => :agc_thr5_micro_flush_unq_c
  port [:ftu_agc_ctl, :agc_thr6_micro_flush_unq_c] => :agc_thr6_micro_flush_unq_c
  port [:ftu_agc_ctl, :agc_thr7_micro_flush_unq_c] => :agc_thr7_micro_flush_unq_c
  port [:ftu_agc_ctl, :agc_thr0_err_detect_c] => :agc_thr0_err_detect_c
  port [:ftu_agc_ctl, :agc_thr1_err_detect_c] => :agc_thr1_err_detect_c
  port [:ftu_agc_ctl, :agc_thr2_err_detect_c] => :agc_thr2_err_detect_c
  port [:ftu_agc_ctl, :agc_thr3_err_detect_c] => :agc_thr3_err_detect_c
  port [:ftu_agc_ctl, :agc_thr4_err_detect_c] => :agc_thr4_err_detect_c
  port [:ftu_agc_ctl, :agc_thr5_err_detect_c] => :agc_thr5_err_detect_c
  port [:ftu_agc_ctl, :agc_thr6_err_detect_c] => :agc_thr6_err_detect_c
  port [:ftu_agc_ctl, :agc_thr7_err_detect_c] => :agc_thr7_err_detect_c
  port [:ftu_agc_ctl, :agc_thr0_cmiss_stm_c] => :agc_thr0_cmiss_stm_c
  port [:ftu_agc_ctl, :agc_thr1_cmiss_stm_c] => :agc_thr1_cmiss_stm_c
  port [:ftu_agc_ctl, :agc_thr2_cmiss_stm_c] => :agc_thr2_cmiss_stm_c
  port [:ftu_agc_ctl, :agc_thr3_cmiss_stm_c] => :agc_thr3_cmiss_stm_c
  port [:ftu_agc_ctl, :agc_thr4_cmiss_stm_c] => :agc_thr4_cmiss_stm_c
  port [:ftu_agc_ctl, :agc_thr5_cmiss_stm_c] => :agc_thr5_cmiss_stm_c
  port [:ftu_agc_ctl, :agc_thr6_cmiss_stm_c] => :agc_thr6_cmiss_stm_c
  port [:ftu_agc_ctl, :agc_thr7_cmiss_stm_c] => :agc_thr7_cmiss_stm_c
  port [:ftu_agc_ctl, :ftu_agc_thr0_cmiss_c] => :ftu_agc_thr0_cmiss_c
  port [:ftu_agc_ctl, :ftu_agc_thr1_cmiss_c] => :ftu_agc_thr1_cmiss_c
  port [:ftu_agc_ctl, :ftu_agc_thr2_cmiss_c] => :ftu_agc_thr2_cmiss_c
  port [:ftu_agc_ctl, :ftu_agc_thr3_cmiss_c] => :ftu_agc_thr3_cmiss_c
  port [:ftu_agc_ctl, :ftu_agc_thr4_cmiss_c] => :ftu_agc_thr4_cmiss_c
  port [:ftu_agc_ctl, :ftu_agc_thr5_cmiss_c] => :ftu_agc_thr5_cmiss_c
  port [:ftu_agc_ctl, :ftu_agc_thr6_cmiss_c] => :ftu_agc_thr6_cmiss_c
  port [:ftu_agc_ctl, :ftu_agc_thr7_cmiss_c] => :ftu_agc_thr7_cmiss_c
  port [:ftu_agc_ctl, :ftu_thr0_inv_req_c] => :ftu_thr0_inv_req_c
  port [:ftu_agc_ctl, :ftu_thr1_inv_req_c] => :ftu_thr1_inv_req_c
  port [:ftu_agc_ctl, :ftu_thr2_inv_req_c] => :ftu_thr2_inv_req_c
  port [:ftu_agc_ctl, :ftu_thr3_inv_req_c] => :ftu_thr3_inv_req_c
  port [:ftu_agc_ctl, :ftu_thr4_inv_req_c] => :ftu_thr4_inv_req_c
  port [:ftu_agc_ctl, :ftu_thr5_inv_req_c] => :ftu_thr5_inv_req_c
  port [:ftu_agc_ctl, :ftu_thr6_inv_req_c] => :ftu_thr6_inv_req_c
  port [:ftu_agc_ctl, :ftu_thr7_inv_req_c] => :ftu_thr7_inv_req_c
  port [:ftu_agc_ctl, :ifu_ibuffer_write_c] => :ftu_agc_ctl_ifu_ibuffer_write_c
  port [:ftu_agc_ctl, :ftu_fetch_thr_c] => :ftu_agc_ctl_ftu_fetch_thr_c
  port [:ftu_agc_ctl, :ftu_instr_sf_valid_c] => :ftu_instr_sf_valid_c
  port [:ftu_agc_ctl, :ftu_excp_way_d] => :ftu_agc_ctl_ftu_excp_way_d
  port [:ftu_agc_ctl, :ftu_excp_tid_d] => :ftu_agc_ctl_ftu_excp_tid_d
  port [:ftu_agc_ctl, :ftu_excp_way_valid_d] => :ftu_excp_way_valid_d
  port [:ftu_agc_ctl, :agc_fill_wrway_bf] => :ftu_agc_ctl_agc_fill_wrway_bf
  port [:ftu_agc_ctl, :agc_sel_inv_index] => :ftu_agc_ctl_agc_sel_inv_index
  port [:ftu_agc_ctl, :agc_thr0_lsu_no_ic_miss] => :agc_thr0_lsu_no_ic_miss
  port [:ftu_agc_ctl, :agc_thr1_lsu_no_ic_miss] => :agc_thr1_lsu_no_ic_miss
  port [:ftu_agc_ctl, :agc_thr2_lsu_no_ic_miss] => :agc_thr2_lsu_no_ic_miss
  port [:ftu_agc_ctl, :agc_thr3_lsu_no_ic_miss] => :agc_thr3_lsu_no_ic_miss
  port [:ftu_agc_ctl, :agc_thr4_lsu_no_ic_miss] => :agc_thr4_lsu_no_ic_miss
  port [:ftu_agc_ctl, :agc_thr5_lsu_no_ic_miss] => :agc_thr5_lsu_no_ic_miss
  port [:ftu_agc_ctl, :agc_thr6_lsu_no_ic_miss] => :agc_thr6_lsu_no_ic_miss
  port [:ftu_agc_ctl, :agc_thr7_lsu_no_ic_miss] => :agc_thr7_lsu_no_ic_miss
  port [:ftu_agc_ctl, :agc_thr0_itb_miss_c] => :agc_thr0_itb_miss_c
  port [:ftu_agc_ctl, :agc_thr1_itb_miss_c] => :agc_thr1_itb_miss_c
  port [:ftu_agc_ctl, :agc_thr2_itb_miss_c] => :agc_thr2_itb_miss_c
  port [:ftu_agc_ctl, :agc_thr3_itb_miss_c] => :agc_thr3_itb_miss_c
  port [:ftu_agc_ctl, :agc_thr4_itb_miss_c] => :agc_thr4_itb_miss_c
  port [:ftu_agc_ctl, :agc_thr5_itb_miss_c] => :agc_thr5_itb_miss_c
  port [:ftu_agc_ctl, :agc_thr6_itb_miss_c] => :agc_thr6_itb_miss_c
  port [:ftu_agc_ctl, :agc_thr7_itb_miss_c] => :agc_thr7_itb_miss_c
  port [:ftu_agc_ctl, :ftu_ic_no_err_c] => :ftu_ic_no_err_c
  port [:ftu_agc_ctl, :ftu_bus_0_is_first] => :ftu_bus_0_is_first
  port [:ftu_agc_ctl, :ftu_bus_1_is_first] => :ftu_bus_1_is_first
  port [:ftu_agc_ctl, :ftu_bus_2_is_first] => :ftu_bus_2_is_first
  port [:ftu_agc_ctl, :ftu_bus_3_is_first] => :ftu_bus_3_is_first
  port [:ftu_agc_ctl, :ftu_instr_valid_c] => :ftu_agc_ctl_ftu_instr_valid_c
  port [:ftu_agc_ctl, :ftu_exception_valid_c] => :ftu_exception_valid_c
  port [:ftu_agc_ctl, :ftu_instr_exceptions_c] => :ftu_agc_ctl_ftu_instr_exceptions_c
  port [:ftu_agc_ctl, :agc_thr0_pcf_sel_bf] => :ftu_agc_ctl_agc_thr0_pcf_sel_bf
  port [:ftu_agc_ctl, :agc_thr1_pcf_sel_bf] => :ftu_agc_ctl_agc_thr1_pcf_sel_bf
  port [:ftu_agc_ctl, :agc_thr2_pcf_sel_bf] => :ftu_agc_ctl_agc_thr2_pcf_sel_bf
  port [:ftu_agc_ctl, :agc_thr3_pcf_sel_bf] => :ftu_agc_ctl_agc_thr3_pcf_sel_bf
  port [:ftu_agc_ctl, :agc_thr4_pcf_sel_bf] => :ftu_agc_ctl_agc_thr4_pcf_sel_bf
  port [:ftu_agc_ctl, :agc_thr5_pcf_sel_bf] => :ftu_agc_ctl_agc_thr5_pcf_sel_bf
  port [:ftu_agc_ctl, :agc_thr6_pcf_sel_bf] => :ftu_agc_ctl_agc_thr6_pcf_sel_bf
  port [:ftu_agc_ctl, :agc_thr7_pcf_sel_bf] => :ftu_agc_ctl_agc_thr7_pcf_sel_bf
  port [:ftu_agc_ctl, :agc_thr0_pcf_sel_last_bf] => :ftu_agc_ctl_agc_thr0_pcf_sel_last_bf
  port [:ftu_agc_ctl, :agc_thr1_pcf_sel_last_bf] => :ftu_agc_ctl_agc_thr1_pcf_sel_last_bf
  port [:ftu_agc_ctl, :agc_thr2_pcf_sel_last_bf] => :ftu_agc_ctl_agc_thr2_pcf_sel_last_bf
  port [:ftu_agc_ctl, :agc_thr3_pcf_sel_last_bf] => :ftu_agc_ctl_agc_thr3_pcf_sel_last_bf
  port [:ftu_agc_ctl, :agc_thr4_pcf_sel_last_bf] => :ftu_agc_ctl_agc_thr4_pcf_sel_last_bf
  port [:ftu_agc_ctl, :agc_thr5_pcf_sel_last_bf] => :ftu_agc_ctl_agc_thr5_pcf_sel_last_bf
  port [:ftu_agc_ctl, :agc_thr6_pcf_sel_last_bf] => :ftu_agc_ctl_agc_thr6_pcf_sel_last_bf
  port [:ftu_agc_ctl, :agc_thr7_pcf_sel_last_bf] => :ftu_agc_ctl_agc_thr7_pcf_sel_last_bf
  port [:ftu_agc_ctl, :agc_icv_wr_req_bf] => :agc_icv_wr_req_bf
  port [:ftu_agc_ctl, :agc_icv_wrdata_bf] => :ftu_agc_ctl_agc_icv_wrdata_bf
  port [:ftu_agc_ctl, :agc_icv_wren_bf] => :ftu_agc_ctl_agc_icv_wren_bf
  port [:ftu_agc_ctl, :ftu_thr0_redirect_bf] => :ftu_thr0_redirect_bf
  port [:ftu_agc_ctl, :ftu_thr1_redirect_bf] => :ftu_thr1_redirect_bf
  port [:ftu_agc_ctl, :ftu_thr2_redirect_bf] => :ftu_thr2_redirect_bf
  port [:ftu_agc_ctl, :ftu_thr3_redirect_bf] => :ftu_thr3_redirect_bf
  port [:ftu_agc_ctl, :ftu_thr4_redirect_bf] => :ftu_thr4_redirect_bf
  port [:ftu_agc_ctl, :ftu_thr5_redirect_bf] => :ftu_thr5_redirect_bf
  port [:ftu_agc_ctl, :ftu_thr6_redirect_bf] => :ftu_thr6_redirect_bf
  port [:ftu_agc_ctl, :ftu_thr7_redirect_bf] => :ftu_thr7_redirect_bf
  port [:ftu_agc_ctl, :ftu_ibu_redirect_bf] => :ftu_agc_ctl_ftu_ibu_redirect_bf
  port [:ftu_agc_ctl, :agc_thr0_tlu_redirect_bf] => :agc_thr0_tlu_redirect_bf
  port [:ftu_agc_ctl, :agc_thr1_tlu_redirect_bf] => :agc_thr1_tlu_redirect_bf
  port [:ftu_agc_ctl, :agc_thr2_tlu_redirect_bf] => :agc_thr2_tlu_redirect_bf
  port [:ftu_agc_ctl, :agc_thr3_tlu_redirect_bf] => :agc_thr3_tlu_redirect_bf
  port [:ftu_agc_ctl, :agc_thr4_tlu_redirect_bf] => :agc_thr4_tlu_redirect_bf
  port [:ftu_agc_ctl, :agc_thr5_tlu_redirect_bf] => :agc_thr5_tlu_redirect_bf
  port [:ftu_agc_ctl, :agc_thr6_tlu_redirect_bf] => :agc_thr6_tlu_redirect_bf
  port [:ftu_agc_ctl, :agc_thr7_tlu_redirect_bf] => :agc_thr7_tlu_redirect_bf
  port [:ftu_agc_ctl, :agc_kill_fetch_cv_c] => :agc_kill_fetch_cv_c
  port [:ftu_agc_ctl, :agc_pc_sel_for_c] => :ftu_agc_ctl_agc_pc_sel_for_c
  port [:ftu_agc_ctl, :agc_instr_bp_sel_c] => :ftu_agc_ctl_agc_instr_bp_sel_c
  port [:ftu_agc_ctl, :agc_thr0_byp_incr_bit5] => :agc_thr0_byp_incr_bit5
  port [:ftu_agc_ctl, :agc_thr1_byp_incr_bit5] => :agc_thr1_byp_incr_bit5
  port [:ftu_agc_ctl, :agc_thr2_byp_incr_bit5] => :agc_thr2_byp_incr_bit5
  port [:ftu_agc_ctl, :agc_thr3_byp_incr_bit5] => :agc_thr3_byp_incr_bit5
  port [:ftu_agc_ctl, :agc_thr4_byp_incr_bit5] => :agc_thr4_byp_incr_bit5
  port [:ftu_agc_ctl, :agc_thr5_byp_incr_bit5] => :agc_thr5_byp_incr_bit5
  port [:ftu_agc_ctl, :agc_thr6_byp_incr_bit5] => :agc_thr6_byp_incr_bit5
  port [:ftu_agc_ctl, :agc_thr7_byp_incr_bit5] => :agc_thr7_byp_incr_bit5
  port [:ftu_agc_ctl, :agc_thr0_byp_pc_update_bf] => :ftu_agc_ctl_agc_thr0_byp_pc_update_bf
  port [:ftu_agc_ctl, :agc_thr1_byp_pc_update_bf] => :ftu_agc_ctl_agc_thr1_byp_pc_update_bf
  port [:ftu_agc_ctl, :agc_thr2_byp_pc_update_bf] => :ftu_agc_ctl_agc_thr2_byp_pc_update_bf
  port [:ftu_agc_ctl, :agc_thr3_byp_pc_update_bf] => :ftu_agc_ctl_agc_thr3_byp_pc_update_bf
  port [:ftu_agc_ctl, :agc_thr4_byp_pc_update_bf] => :ftu_agc_ctl_agc_thr4_byp_pc_update_bf
  port [:ftu_agc_ctl, :agc_thr5_byp_pc_update_bf] => :ftu_agc_ctl_agc_thr5_byp_pc_update_bf
  port [:ftu_agc_ctl, :agc_thr6_byp_pc_update_bf] => :ftu_agc_ctl_agc_thr6_byp_pc_update_bf
  port [:ftu_agc_ctl, :agc_thr7_byp_pc_update_bf] => :ftu_agc_ctl_agc_thr7_byp_pc_update_bf
  port [:ftu_agc_ctl, :agc_thr0_cntx_0_sel] => :ftu_agc_ctl_agc_thr0_cntx_0_sel
  port [:ftu_agc_ctl, :agc_thr0_cntx_1_sel] => :ftu_agc_ctl_agc_thr0_cntx_1_sel
  port [:ftu_agc_ctl, :agc_thr1_cntx_0_sel] => :ftu_agc_ctl_agc_thr1_cntx_0_sel
  port [:ftu_agc_ctl, :agc_thr1_cntx_1_sel] => :ftu_agc_ctl_agc_thr1_cntx_1_sel
  port [:ftu_agc_ctl, :agc_thr2_cntx_0_sel] => :ftu_agc_ctl_agc_thr2_cntx_0_sel
  port [:ftu_agc_ctl, :agc_thr2_cntx_1_sel] => :ftu_agc_ctl_agc_thr2_cntx_1_sel
  port [:ftu_agc_ctl, :agc_thr3_cntx_0_sel] => :ftu_agc_ctl_agc_thr3_cntx_0_sel
  port [:ftu_agc_ctl, :agc_thr3_cntx_1_sel] => :ftu_agc_ctl_agc_thr3_cntx_1_sel
  port [:ftu_agc_ctl, :agc_thr4_cntx_0_sel] => :ftu_agc_ctl_agc_thr4_cntx_0_sel
  port [:ftu_agc_ctl, :agc_thr4_cntx_1_sel] => :ftu_agc_ctl_agc_thr4_cntx_1_sel
  port [:ftu_agc_ctl, :agc_thr5_cntx_0_sel] => :ftu_agc_ctl_agc_thr5_cntx_0_sel
  port [:ftu_agc_ctl, :agc_thr5_cntx_1_sel] => :ftu_agc_ctl_agc_thr5_cntx_1_sel
  port [:ftu_agc_ctl, :agc_thr6_cntx_0_sel] => :ftu_agc_ctl_agc_thr6_cntx_0_sel
  port [:ftu_agc_ctl, :agc_thr6_cntx_1_sel] => :ftu_agc_ctl_agc_thr6_cntx_1_sel
  port [:ftu_agc_ctl, :agc_thr7_cntx_0_sel] => :ftu_agc_ctl_agc_thr7_cntx_0_sel
  port [:ftu_agc_ctl, :agc_thr7_cntx_1_sel] => :ftu_agc_ctl_agc_thr7_cntx_1_sel
  port [:ftu_agc_ctl, :agc_thr0_cntx_0_sel_ff] => :agc_thr0_cntx_0_sel_ff
  port [:ftu_agc_ctl, :agc_thr0_cntx_1_sel_ff] => :agc_thr0_cntx_1_sel_ff
  port [:ftu_agc_ctl, :agc_thr1_cntx_0_sel_ff] => :agc_thr1_cntx_0_sel_ff
  port [:ftu_agc_ctl, :agc_thr1_cntx_1_sel_ff] => :agc_thr1_cntx_1_sel_ff
  port [:ftu_agc_ctl, :agc_thr2_cntx_0_sel_ff] => :agc_thr2_cntx_0_sel_ff
  port [:ftu_agc_ctl, :agc_thr2_cntx_1_sel_ff] => :agc_thr2_cntx_1_sel_ff
  port [:ftu_agc_ctl, :agc_thr3_cntx_0_sel_ff] => :agc_thr3_cntx_0_sel_ff
  port [:ftu_agc_ctl, :agc_thr3_cntx_1_sel_ff] => :agc_thr3_cntx_1_sel_ff
  port [:ftu_agc_ctl, :agc_thr4_cntx_0_sel_ff] => :agc_thr4_cntx_0_sel_ff
  port [:ftu_agc_ctl, :agc_thr4_cntx_1_sel_ff] => :agc_thr4_cntx_1_sel_ff
  port [:ftu_agc_ctl, :agc_thr5_cntx_0_sel_ff] => :agc_thr5_cntx_0_sel_ff
  port [:ftu_agc_ctl, :agc_thr5_cntx_1_sel_ff] => :agc_thr5_cntx_1_sel_ff
  port [:ftu_agc_ctl, :agc_thr6_cntx_0_sel_ff] => :agc_thr6_cntx_0_sel_ff
  port [:ftu_agc_ctl, :agc_thr6_cntx_1_sel_ff] => :agc_thr6_cntx_1_sel_ff
  port [:ftu_agc_ctl, :agc_thr7_cntx_0_sel_ff] => :agc_thr7_cntx_0_sel_ff
  port [:ftu_agc_ctl, :agc_thr7_cntx_1_sel_ff] => :agc_thr7_cntx_1_sel_ff
  port [:ftu_agc_ctl, :ftu_mbi_tlb_cam_hit] => :ftu_mbi_tlb_cam_hit
  port [:ftu_agc_ctl, :ftu_mbi_tlb_ctxt0_hit] => :ftu_mbi_tlb_ctxt0_hit
  port [:ftu_agc_ctl, :ftu_mbi_tlb_cam_mhit] => :ftu_mbi_tlb_cam_mhit
  port [:ftu_agc_ctl, :scan_out] => :ftu_agc_ctl_scanout

  instance :ftu_cms_ctl, IfuFtuCmsCtl
  port :tcu_scan_en => [:ftu_cms_ctl, :tcu_scan_en]
  port :l2clk => [:ftu_cms_ctl, :l2clk]
  port :ftu_cms_ctl_scanin => [:ftu_cms_ctl, :scan_in]
  port :tcu_pce_ov => [:ftu_cms_ctl, :tcu_pce_ov]
  port :spc_aclk => [:ftu_cms_ctl, :spc_aclk]
  port :spc_bclk => [:ftu_cms_ctl, :spc_bclk]
  port :lsu_ic_enable => [:ftu_cms_ctl, :lsu_ic_enable]
  port :lsu_ifu_direct_map => [:ftu_cms_ctl, :lsu_ifu_direct_map]
  port :agd_direct_map_rep_way => [:ftu_cms_ctl, :agd_direct_map_rep_way]
  port :ftp_curr_fetch_thr_f => [:ftu_cms_ctl, :ftp_curr_fetch_thr_f]
  port :ftu_agc_thr0_cmiss_c => [:ftu_cms_ctl, :ftu_agc_thr0_cmiss_c]
  port :ftu_agc_thr1_cmiss_c => [:ftu_cms_ctl, :ftu_agc_thr1_cmiss_c]
  port :ftu_agc_thr2_cmiss_c => [:ftu_cms_ctl, :ftu_agc_thr2_cmiss_c]
  port :ftu_agc_thr3_cmiss_c => [:ftu_cms_ctl, :ftu_agc_thr3_cmiss_c]
  port :ftu_agc_thr4_cmiss_c => [:ftu_cms_ctl, :ftu_agc_thr4_cmiss_c]
  port :ftu_agc_thr5_cmiss_c => [:ftu_cms_ctl, :ftu_agc_thr5_cmiss_c]
  port :ftu_agc_thr6_cmiss_c => [:ftu_cms_ctl, :ftu_agc_thr6_cmiss_c]
  port :ftu_agc_thr7_cmiss_c => [:ftu_cms_ctl, :ftu_agc_thr7_cmiss_c]
  port :ftu_cms_ctl_cmu_ic_data_parity => [:ftu_cms_ctl, :cmu_ic_data_parity]
  port :ftu_paddr_unq => [:ftu_cms_ctl, :ftu_paddr_unq]
  port :agc_any_invalidation_req_f => [:ftu_cms_ctl, :agc_any_invalidation_req_f]
  port :ftu_cms_ctl_itb_tte_cp_c => [:ftu_cms_ctl, :itb_tte_cp_c]
  port :itc_bypass_bf => [:ftu_cms_ctl, :itc_bypass_bf]
  port :cmu_l2_err => [:ftu_cms_ctl, :cmu_l2_err]
  port :tlu_cerer_icl2u => [:ftu_cms_ctl, :tlu_cerer_icl2u]
  port :tlu_cerer_icl2nd => [:ftu_cms_ctl, :tlu_cerer_icl2nd]
  port [:ftu_cms_ctl, :ftu_thrx_un_cacheable] => :ftu_thrx_un_cacheable
  port [:ftu_cms_ctl, :ftu_rep_way] => :ftu_cms_ctl_ftu_rep_way
  port [:ftu_cms_ctl, :cms_ic_modified_parity] => :ftu_cms_ctl_cms_ic_modified_parity
  port [:ftu_cms_ctl, :ftu_paddr] => :ftu_cms_ctl_ftu_paddr
  port [:ftu_cms_ctl, :scan_out] => :ftu_cms_ctl_scanout

  instance :ftu_icd_cust, N2IcdSp16p5kbCust
  port :l2clk => [:ftu_icd_cust, :l2clk]
  port :ftu_icd_cust_scanin => [:ftu_icd_cust, :scan_in]
  port :tcu_pce_ov => [:ftu_icd_cust, :tcu_pce_ov]
  port :spc_aclk => [:ftu_icd_cust, :tcu_aclk]
  port :spc_bclk => [:ftu_icd_cust, :tcu_bclk]
  port :tcu_array_wr_inhibit => [:ftu_icd_cust, :tcu_array_wr_inhibit]
  port :tcu_se_scancollar_in => [:ftu_icd_cust, :tcu_se_scancollar_in]
  port :tcu_se_scancollar_out => [:ftu_icd_cust, :tcu_se_scancollar_out]
  port :tcu_scan_en => [:ftu_icd_cust, :tcu_scan_en]
  port :ftu_icd_cust_red_en_in => [:ftu_icd_cust, :red_en_in]
  port :ftu_icd_cust_red_d_in => [:ftu_icd_cust, :red_d_in]
  port :hdr_sram_rid => [:ftu_icd_cust, :rid_in]
  port :hdr_sram_wr_en => [:ftu_icd_cust, :red_wen]
  port :hdr_sram_red_clr => [:ftu_icd_cust, :red_arst]
  port :ftp_icd_quad_0_en_bf => [:ftu_icd_cust, :ftp_icd_quad_0_en_bf]
  port :ftp_icd_quad_1_en_bf => [:ftu_icd_cust, :ftp_icd_quad_1_en_bf]
  port :ftp_icd_quad_2_en_bf => [:ftu_icd_cust, :ftp_icd_quad_2_en_bf]
  port :ftp_icd_quad_3_en_bf => [:ftu_icd_cust, :ftp_icd_quad_3_en_bf]
  port :agd_ic_index_bf => [:ftu_icd_cust, :agd_ic_index_bf]
  port :agc_fill_wrway_bf => [:ftu_icd_cust, :agc_fill_wrway_bf]
  port :ftu_icd_cust_cmu_ic_data => [:ftu_icd_cust, :cmu_ic_data]
  port :agd_asi_bist_wrdata => [:ftu_icd_cust, :agd_asi_bist_wrdata]
  port :itb_icd_waysel_c => [:ftu_icd_cust, :itb_icd_waysel_c]
  port :agc_word_en_bf => [:ftu_icd_cust, :agc_word_en_bf]
  port :ftp_ic_rd_req_bf => [:ftu_icd_cust, :ftp_ic_rd_req_bf]
  port :ftp_ic_wr_req_bf => [:ftu_icd_cust, :ftp_ic_wr_req_bf]
  port :ftp_ic_wr_ps_en_bf => [:ftu_icd_cust, :ftp_ic_wr_ps_en_bf]
  port :ftp_asi_mbist_access_bf => [:ftu_icd_cust, :ftp_asi_mbist_access_bf]
  port :vnw_ary => [:ftu_icd_cust, :vnw_ary]
  port [:ftu_icd_cust, :icd_bus_0_instr_c] => :ftu_icd_cust_icd_bus_0_instr_c
  port [:ftu_icd_cust, :icd_bus_1_instr_c] => :ftu_icd_cust_icd_bus_1_instr_c
  port [:ftu_icd_cust, :icd_bus_2_instr_c] => :ftu_icd_cust_icd_bus_2_instr_c
  port [:ftu_icd_cust, :icd_bus_3_instr_c] => :ftu_icd_cust_icd_bus_3_instr_c
  port [:ftu_icd_cust, :scan_out] => :ftu_icd_cust_scanout
  port [:ftu_icd_cust, :red_d_out] => :ftu_icd_cust_red_d_out
  port [:ftu_icd_cust, :red_en_out] => :ftu_icd_cust_red_en_out

  instance :hdr, IfuFtuRedCtl
  port :efu_spc_fuse_data => [:hdr, :efu_spc_fuse_data]
  port :efu_spc_fuse_ixfer_en => [:hdr, :efu_spc_fuse_ixfer_en]
  port :efu_spc_fuse_iclr => [:hdr, :efu_spc_fuse_iclr]
  port :io_cmp_sync_en => [:hdr, :io_cmp_sync_en]
  port :cmp_io_sync_en => [:hdr, :cmp_io_sync_en]
  port [:hdr, :spc_efu_fuse_idata] => :spc_efu_fuse_idata
  port [:hdr, :spc_efu_fuse_ixfer_en] => :spc_efu_fuse_ixfer_en
  port [:hdr, :hdr_sram_rvalue] => :hdr_hdr_sram_rvalue
  port [:hdr, :hdr_sram_rid] => :hdr_hdr_sram_rid
  port [:hdr, :hdr_sram_wr_en] => :hdr_sram_wr_en
  port [:hdr, :hdr_sram_red_clr] => :hdr_sram_red_clr
  port :sram_hdr_read_data => [:hdr, :sram_hdr_read_data]
  port :l2clk => [:hdr, :l2clk]
  port :tcu_pce_ov => [:hdr, :tcu_pce_ov]
  port :spc_aclk => [:hdr, :spc_aclk]
  port :spc_bclk => [:hdr, :spc_bclk]
  port :tcu_scan_en => [:hdr, :tcu_scan_en]
  port :hdr_scanin => [:hdr, :scan_in]
  port [:hdr, :scan_out] => :hdr_scanout

  instance :ftu_ict_cust, N2IctSp1920bCust
  port :l2clk => [:ftu_ict_cust, :l2clk]
  port :ftu_ict_cust_scanin => [:ftu_ict_cust, :scan_in]
  port :tcu_pce_ov => [:ftu_ict_cust, :tcu_pce_ov]
  port :tcu_scan_en => [:ftu_ict_cust, :tcu_scan_en]
  port :spc_aclk => [:ftu_ict_cust, :tcu_aclk]
  port :spc_bclk => [:ftu_ict_cust, :tcu_bclk]
  port :tcu_se_scancollar_in => [:ftu_ict_cust, :tcu_se_scancollar_in]
  port :tcu_array_wr_inhibit => [:ftu_ict_cust, :tcu_array_wr_inhibit]
  port :agd_ict_index_bf => [:ftu_ict_cust, :agd_ic_index_bf]
  port :agc_fill_wrway_bf => [:ftu_ict_cust, :agc_fill_wrway_bf]
  port :ftp_tg_rd_req_bf => [:ftu_ict_cust, :ftp_tg_rd_req_bf]
  port :ftp_tg_wr_req_bf => [:ftu_ict_cust, :ftp_tg_wr_req_bf]
  port :ftp_tg_clk_en => [:ftu_ict_cust, :ftp_tg_clk_en]
  port :agd_ict_wrtag_bf => [:ftu_ict_cust, :agd_ict_wrtag_bf]
  port [:ftu_ict_cust, :ict_itlb_way_0_tag_f] => :ftu_ict_cust_ict_itlb_way_0_tag_f
  port [:ftu_ict_cust, :ict_itlb_way_1_tag_f] => :ftu_ict_cust_ict_itlb_way_1_tag_f
  port [:ftu_ict_cust, :ict_itlb_way_2_tag_f] => :ftu_ict_cust_ict_itlb_way_2_tag_f
  port [:ftu_ict_cust, :ict_itlb_way_3_tag_f] => :ftu_ict_cust_ict_itlb_way_3_tag_f
  port [:ftu_ict_cust, :ict_itlb_way_4_tag_f] => :ftu_ict_cust_ict_itlb_way_4_tag_f
  port [:ftu_ict_cust, :ict_itlb_way_5_tag_f] => :ftu_ict_cust_ict_itlb_way_5_tag_f
  port [:ftu_ict_cust, :ict_itlb_way_6_tag_f] => :ftu_ict_cust_ict_itlb_way_6_tag_f
  port [:ftu_ict_cust, :ict_itlb_way_7_tag_f] => :ftu_ict_cust_ict_itlb_way_7_tag_f
  port [:ftu_ict_cust, :scan_out] => :ftu_ict_cust_scanout

  instance :ftu_icv_cust, N2DvaDp32x32Cust
  port :l2clk => [:ftu_icv_cust, :l2clk]
  port :tcu_pce_ov => [:ftu_icv_cust, :tcu_pce_ov]
  port :tcu_se_scancollar_in => [:ftu_icv_cust, :tcu_se_scancollar_in]
  port :tcu_scan_en => [:ftu_icv_cust, :tcu_scan_en]
  port :tcu_array_wr_inhibit => [:ftu_icv_cust, :tcu_array_wr_inhibit]
  port :spc_aclk => [:ftu_icv_cust, :tcu_aclk]
  port :spc_bclk => [:ftu_icv_cust, :tcu_bclk]
  port :pce => [:ftu_icv_cust, :pce]
  port :ftu_icv_cust_scanin => [:ftu_icv_cust, :scan_in]
  port :ftu_icv_cust_rd_addr => [:ftu_icv_cust, :rd_addr]
  port :agd_icv_windex_bf => [:ftu_icv_cust, :wr_addr]
  port :agc_icv_wrdata_bf => [:ftu_icv_cust, :din]
  port :agc_icv_wren_bf => [:ftu_icv_cust, :bit_wen]
  port :ftp_iv_rd_req_bf => [:ftu_icv_cust, :rd_en]
  port :agc_icv_wr_req_bf => [:ftu_icv_cust, :wr_en]
  port [:ftu_icv_cust, :dout] => :ftu_icv_cust_dout
  port [:ftu_icv_cust, :scan_out] => :ftu_icv_cust_scanout

  instance :ftu_itb_cust, N2TlbTl64x59Cust
  port :l2clk => [:ftu_itb_cust, :l2clk]
  port :ftu_itb_cust_scanin => [:ftu_itb_cust, :scan_in]
  port :tcu_pce_ov => [:ftu_itb_cust, :tcu_pce_ov]
  port :pce => [:ftu_itb_cust, :pce]
  port :spc_aclk => [:ftu_itb_cust, :tcu_aclk]
  port :spc_bclk => [:ftu_itb_cust, :tcu_bclk]
  port :tcu_se_scancollar_in => [:ftu_itb_cust, :tcu_se_scancollar_in]
  port :tcu_se_scancollar_out => [:ftu_itb_cust, :tcu_se_scancollar_out]
  port :tcu_array_wr_inhibit => [:ftu_itb_cust, :tcu_array_wr_inhibit]
  port :tcu_scan_en => [:ftu_itb_cust, :tcu_scan_en]
  port :itc_dis_clr_ubit => [:ftu_itb_cust, :disable_clear_ubit]
  port [:ftu_itb_cust, :scan_out] => :ftu_itb_cust_scanout
  port :itc_bypass_bf => [:ftu_itb_cust, :tlb_bypass]
  port :itc_wr_u_en => [:ftu_itb_cust, :tlb_wr_vld]
  port :itc_itlb_rd_vld_bf => [:ftu_itb_cust, :tlb_rd_vld]
  port :ftp_itlb_cam_vld_bf => [:ftu_itb_cust, :tlb_cam_vld]
  port :itd_rw_index => [:ftu_itb_cust, :tlb_rw_index]
  port :itc_rw_index_vld => [:ftu_itb_cust, :tlb_rw_index_vld]
  port :itc_demap => [:ftu_itb_cust, :tlb_demap]
  port :itc_demap_context => [:ftu_itb_cust, :tlb_demap_context]
  port :itc_demap_all => [:ftu_itb_cust, :tlb_demap_all]
  port :itc_demap_real => [:ftu_itb_cust, :tlb_demap_real]
  port :ftu_itb_cust_tte_tag => [:ftu_itb_cust, :tte_tag]
  port :tte_ubit => [:ftu_itb_cust, :tte_ubit]
  port :ftu_itb_cust_tte_page_size_mask => [:ftu_itb_cust, :tte_page_size_mask]
  port :itd_data => [:ftu_itb_cust, :tte_data]
  port :ftu_itb_cust_tlb_va => [:ftu_itb_cust, :tlb_va]
  port :ict_itlb_way_0_tag_f_rep0 => [:ftu_itb_cust, :cache_ptag_w0]
  port :ict_itlb_way_1_tag_f_rep0 => [:ftu_itb_cust, :cache_ptag_w1]
  port :ict_itlb_way_2_tag_f_rep0 => [:ftu_itb_cust, :cache_ptag_w2]
  port :ict_itlb_way_3_tag_f_rep0 => [:ftu_itb_cust, :cache_ptag_w3]
  port :ict_itlb_way_4_tag_f_rep0 => [:ftu_itb_cust, :cache_ptag_w4]
  port :ict_itlb_way_5_tag_f_rep0 => [:ftu_itb_cust, :cache_ptag_w5]
  port :ict_itlb_way_6_tag_f_rep0 => [:ftu_itb_cust, :cache_ptag_w6]
  port :ict_itlb_way_7_tag_f_rep0 => [:ftu_itb_cust, :cache_ptag_w7]
  port :agd_itlb_valid_fast_f => [:ftu_itb_cust, :cache_set_vld]
  port [:ftu_itb_cust, :cache_way_hit] => :ftu_itb_cust_cache_way_hit
  port [:ftu_itb_cust, :cache_hit] => :itb_chit_c
  port [:ftu_itb_cust, :tlb_cam_hit] => :itb_cam_hit_c
  port [:ftu_itb_cust, :tlb_cam_mhit] => :itb_itb_mhit_c
  port [:ftu_itb_cust, :tlb_context0_hit] => :tlb_context0_hit
  port [:ftu_itb_cust, :tlb_pgnum_crit] => :ftu_itb_cust_tlb_pgnum_crit
  port [:ftu_itb_cust, :tlb_pgnum] => :ftu_itb_cust_tlb_pgnum
  port [:ftu_itb_cust, :tlb_tte_data] => :ftu_itb_cust_tlb_tte_data
  port [:ftu_itb_cust, :tlb_tte_tag] => :ftu_itb_cust_tlb_tte_tag
  port [:ftu_itb_cust, :tlb_tte_u_bit] => :itb_tte_u_bit
  port [:ftu_itb_cust, :tlb_tte_data_parity] => :itb_tte_data_parity

  instance :ftu_itc_ctl, IfuFtuItcCtl
  port :tcu_scan_en => [:ftu_itc_ctl, :tcu_scan_en]
  port :l2clk => [:ftu_itc_ctl, :l2clk]
  port :ftu_itc_ctl_scanin => [:ftu_itc_ctl, :scan_in]
  port :tcu_pce_ov => [:ftu_itc_ctl, :tcu_pce_ov]
  port :spc_aclk => [:ftu_itc_ctl, :spc_aclk]
  port :spc_bclk => [:ftu_itc_ctl, :spc_bclk]
  port :tlu_itlb_reload => [:ftu_itc_ctl, :tlu_itlb_reload]
  port :ftu_itc_ctl_tlu_trap_pc_0 => [:ftu_itc_ctl, :tlu_trap_pc_0]
  port :ftu_itc_ctl_tlu_trap_pc_1 => [:ftu_itc_ctl, :tlu_trap_pc_1]
  port :itd_index_valid_in => [:ftu_itc_ctl, :itd_index_valid_in]
  port :ftp_itt_rd_req_bf => [:ftu_itc_ctl, :ftp_itt_rd_req_bf]
  port :ftp_itd_rd_req_bf => [:ftu_itc_ctl, :ftp_itd_rd_req_bf]
  port :ftu_itc_ctl_mbi_wdata_6 => [:ftu_itc_ctl, :mbi_wdata_6]
  port :ftu_itc_ctl_mbi_wdata_0 => [:ftu_itc_ctl, :mbi_wdata_0]
  port :ftu_itc_ctl_tlu_trap_pc_0_45_43 => [:ftu_itc_ctl, :tlu_trap_pc_0_45_43]
  port :ftu_itc_ctl_tlu_trap_pc_1_45_43 => [:ftu_itc_ctl, :tlu_trap_pc_1_45_43]
  port :ftu_itc_ctl_lsu_asi_error_inject_b31 => [:ftu_itc_ctl, :lsu_asi_error_inject_b31]
  port :ftu_itc_ctl_lsu_asi_error_inject_b29 => [:ftu_itc_ctl, :lsu_asi_error_inject_b29]
  port :ftu_itc_ctl_lsu_asi_error_inject_b28 => [:ftu_itc_ctl, :lsu_asi_error_inject_b28]
  port :tlu_itlb_bypass => [:ftu_itc_ctl, :tlu_itlb_bypass]
  port :lsu_immu_enable => [:ftu_itc_ctl, :lsu_immu_enable]
  port :ftp_itb_fetch_thr_bf => [:ftu_itc_ctl, :ftp_itb_fetch_thr_bf]
  port :ftu_itc_ctl_asi_real_bf => [:ftu_itc_ctl, :asi_real_bf]
  port :ftp_ith_det_req_bf => [:ftu_itc_ctl, :ftp_ith_det_req_bf]
  port :mbi_run => [:ftu_itc_ctl, :mbi_run]
  port :lbist_run => [:ftu_itc_ctl, :lbist_run]
  port :mbi_cambist_run => [:ftu_itc_ctl, :mbi_cambist_run]
  port :mbi_itb_demap_en => [:ftu_itc_ctl, :mbi_itb_demap_en]
  port :mbi_demap_type => [:ftu_itc_ctl, :mbi_demap_type]
  port :mbi_dis_clr_ubit => [:ftu_itc_ctl, :mbi_dis_clr_ubit]
  port :mbi_repl_write => [:ftu_itc_ctl, :mbi_repl_write]
  port :mbi_itb_cam_en_pre => [:ftu_itc_ctl, :mbi_itb_cam_en_pre]
  port :mbi_itb_write_en => [:ftu_itc_ctl, :mbi_itb_write_en]
  port :mbi_itb_read_en => [:ftu_itc_ctl, :mbi_itb_read_en]
  port :ftu_itc_ctl_itb_tte_data_v_27_22 => [:ftu_itc_ctl, :itb_tte_data_v_27_22]
  port :ftu_itc_ctl_itb_tte_data_v_21_16 => [:ftu_itc_ctl, :itb_tte_data_v_21_16]
  port [:ftu_itc_ctl, :scan_out] => :ftu_itc_ctl_scanout
  port [:ftu_itc_ctl, :itc_wr_u_en] => :itc_wr_u_en
  port [:ftu_itc_ctl, :itc_rw_index_vld] => :itc_rw_index_vld
  port [:ftu_itc_ctl, :itc_demap] => :itc_demap
  port [:ftu_itc_ctl, :itc_demap_context] => :itc_demap_context
  port [:ftu_itc_ctl, :itc_demap_all] => :itc_demap_all
  port [:ftu_itc_ctl, :itc_demap_real] => :itc_demap_real
  port [:ftu_itc_ctl, :itc_tte_ubit] => :itc_tte_ubit
  port [:ftu_itc_ctl, :itc_sel_trap_pc_0] => :itc_sel_trap_pc_0
  port [:ftu_itc_ctl, :itc_sel_trap_pc_1] => :itc_sel_trap_pc_1
  port [:ftu_itc_ctl, :itc_sel_demap_tag_d] => :itc_sel_demap_tag_d
  port [:ftu_itc_ctl, :itc_sel_demap_tag_c0] => :itc_sel_demap_tag_c0
  port [:ftu_itc_ctl, :itc_sel_demap_tag_c1] => :itc_sel_demap_tag_c1
  port [:ftu_itc_ctl, :itc_sel_write_tag] => :itc_sel_write_tag
  port [:ftu_itc_ctl, :itc_sel_write_tag_indexed] => :itc_sel_write_tag_indexed
  port [:ftu_itc_ctl, :itc_sel_default] => :itc_sel_default
  port [:ftu_itc_ctl, :itc_itlb_rd_vld_bf] => :itc_itlb_rd_vld_bf
  port [:ftu_itc_ctl, :itc_bypass_bf] => :itc_bypass_bf
  port [:ftu_itc_ctl, :itc_ra_to_pa_bf] => :itc_ra_to_pa_bf
  port [:ftu_itc_ctl, :itc_tag_error_inj] => :itc_tag_error_inj
  port [:ftu_itc_ctl, :itc_data_error_inj] => :itc_data_error_inj
  port [:ftu_itc_ctl, :itc_dis_clr_ubit] => :itc_dis_clr_ubit
  port [:ftu_itc_ctl, :itc_write_next] => :itc_write_next
  port [:ftu_itc_ctl, :itc_demap_next] => :itc_demap_next
  port [:ftu_itc_ctl, :itc_sel_mbist] => :itc_sel_mbist
  port [:ftu_itc_ctl, :itc_mbi_itb_read_en] => :itc_mbi_itb_read_en
  port [:ftu_itc_ctl, :itc_thr_to_write] => :ftu_itc_ctl_itc_thr_to_write
  port [:ftu_itc_ctl, :itc_itb_data_sz_1] => :itc_itb_data_sz_1

  instance :ftu_itd_dp, IfuFtuItdDp
  port :tcu_scan_en => [:ftu_itd_dp, :tcu_scan_en]
  port :tcu_muxtest => [:ftu_itd_dp, :tcu_muxtest]
  port :tcu_dectest => [:ftu_itd_dp, :tcu_dectest]
  port :l2clk => [:ftu_itd_dp, :l2clk]
  port :ftu_itd_dp_scanin => [:ftu_itd_dp, :scan_in]
  port :tcu_pce_ov => [:ftu_itd_dp, :tcu_pce_ov]
  port :spc_aclk => [:ftu_itd_dp, :spc_aclk]
  port :spc_bclk => [:ftu_itd_dp, :spc_bclk]
  port :ftp_curr_pid_bf => [:ftu_itd_dp, :default_pid]
  port :itc_ra_to_pa_bf => [:ftu_itd_dp, :default_r]
  port :ctx_curr_cntx_0_bf => [:ftu_itd_dp, :default_context_0]
  port :ctx_curr_cntx_1_bf => [:ftu_itd_dp, :default_context_1]
  port :ctx_cntx_0_to_write_bf => [:ftu_itd_dp, :write_context_0]
  port :ctx_cntx_1_to_write_bf => [:ftu_itd_dp, :write_context_1]
  port :itc_sel_trap_pc_0 => [:ftu_itd_dp, :itc_sel_trap_pc_0]
  port :itc_sel_trap_pc_1 => [:ftu_itd_dp, :itc_sel_trap_pc_1]
  port :itc_sel_demap_tag_d => [:ftu_itd_dp, :itc_sel_demap_tag_d]
  port :itc_sel_demap_tag_c0 => [:ftu_itd_dp, :itc_sel_demap_tag_c0]
  port :itc_sel_demap_tag_c1 => [:ftu_itd_dp, :itc_sel_demap_tag_c1]
  port :itc_sel_write_tag => [:ftu_itd_dp, :itc_sel_write_tag]
  port :itc_sel_default => [:ftu_itd_dp, :itc_sel_default]
  port :itc_sel_write_tag_indexed => [:ftu_itd_dp, :itc_sel_write_tag_indexed]
  port :itc_tag_error_inj => [:ftu_itd_dp, :itc_tag_error_inj]
  port :itc_data_error_inj => [:ftu_itd_dp, :itc_data_error_inj]
  port :ftu_itd_dp_ifu_agd_pc_bf => [:ftu_itd_dp, :ifu_agd_pc_bf]
  port :tlu_trap_pc_0 => [:ftu_itd_dp, :tlu_trap_pc_0]
  port :tlu_trap_pc_1 => [:ftu_itd_dp, :tlu_trap_pc_1]
  port :mmu_index => [:ftu_itd_dp, :mmu_index]
  port :ftp_thr0_pid_data => [:ftu_itd_dp, :ftp_thr0_pid_data]
  port :ftp_thr1_pid_data => [:ftu_itd_dp, :ftp_thr1_pid_data]
  port :ftp_thr2_pid_data => [:ftu_itd_dp, :ftp_thr2_pid_data]
  port :ftp_thr3_pid_data => [:ftu_itd_dp, :ftp_thr3_pid_data]
  port :ftp_thr4_pid_data => [:ftu_itd_dp, :ftp_thr4_pid_data]
  port :ftp_thr5_pid_data => [:ftu_itd_dp, :ftp_thr5_pid_data]
  port :ftp_thr6_pid_data => [:ftu_itd_dp, :ftp_thr6_pid_data]
  port :ftp_thr7_pid_data => [:ftu_itd_dp, :ftp_thr7_pid_data]
  port :ftu_itd_dp_asi_addr_bf => [:ftu_itd_dp, :asi_addr_bf]
  port :ftu_itd_dp_mbi_addr => [:ftu_itd_dp, :mbi_addr]
  port :mbi_wdata => [:ftu_itd_dp, :mbi_wdata]
  port :mbi_run => [:ftu_itd_dp, :mbi_run]
  port :mbi_cambist_run => [:ftu_itd_dp, :mbi_cambist_run]
  port :mbi_cambist_shift => [:ftu_itd_dp, :mbi_cambist_shift]
  port :mbi_init_to_zero => [:ftu_itd_dp, :mbi_init_to_zero]
  port :itc_sel_mbist => [:ftu_itd_dp, :itc_sel_mbist]
  port :itc_write_next => [:ftu_itd_dp, :itc_write_next]
  port [:ftu_itd_dp, :scan_out] => :ftu_itd_dp_scanout
  port [:ftu_itd_dp, :itd_tag] => :ftu_itd_dp_itd_tag
  port [:ftu_itd_dp, :itd_data] => :ftu_itd_dp_itd_data
  port [:ftu_itd_dp, :itd_index_valid_in] => :itd_index_valid_in
  port [:ftu_itd_dp, :itd_rw_index] => :ftu_itd_dp_itd_rw_index
  port [:ftu_itd_dp, :itd_prty_256m] => :itd_prty_256m
  port [:ftu_itd_dp, :itd_prty_4m] => :itd_prty_4m
  port [:ftu_itd_dp, :itd_prty_64k] => :itd_prty_64k
  port [:ftu_itd_dp, :itd_prty_8k] => :itd_prty_8k
  port [:ftu_itd_dp, :itd_prty_ctxt0] => :itd_prty_ctxt0
  port [:ftu_itd_dp, :itd_prty_ctxt1] => :itd_prty_ctxt1

  instance :ftu_ftp_ctl, IfuFtuFtpCtl
  port :tcu_scan_en => [:ftu_ftp_ctl, :tcu_scan_en]
  port :l2clk => [:ftu_ftp_ctl, :l2clk]
  port :ftu_ftp_ctl_scanin => [:ftu_ftp_ctl, :scan_in]
  port :tcu_pce_ov => [:ftu_ftp_ctl, :tcu_pce_ov]
  port :spc_aclk => [:ftu_ftp_ctl, :spc_aclk]
  port :spc_bclk => [:ftu_ftp_ctl, :spc_bclk]
  port :spc_core_running_status => [:ftu_ftp_ctl, :spc_core_running_status]
  port :tlu_pstate_am => [:ftu_ftp_ctl, :tlu_pstate_am]
  port :tlu_flush_ifu => [:ftu_ftp_ctl, :tlu_flush_ifu]
  port :tlu_itlb_bypass => [:ftu_ftp_ctl, :tlu_itlb_bypass]
  port :tlu_trap_0_tid => [:ftu_ftp_ctl, :tlu_trap_0_tid]
  port :tlu_trap_1_tid => [:ftu_ftp_ctl, :tlu_trap_1_tid]
  port :tlu_trap_pc_0_valid => [:ftu_ftp_ctl, :tlu_trap_pc_0_valid]
  port :tlu_trap_pc_1_valid => [:ftu_ftp_ctl, :tlu_trap_pc_1_valid]
  port :dec_br_taken_e => [:ftu_ftp_ctl, :dec_br_taken_e]
  port :dec_valid_e => [:ftu_ftp_ctl, :dec_valid_e]
  port :dec_tid0_d => [:ftu_ftp_ctl, :dec_tid0_d]
  port :dec_tid1_d => [:ftu_ftp_ctl, :dec_tid1_d]
  port :itc_demap_next => [:ftu_ftp_ctl, :itc_demap_next]
  port :mbi_run => [:ftu_ftp_ctl, :mbi_run]
  port :mbi_itb_cam_en_pre => [:ftu_ftp_ctl, :mbi_itb_cam_en_pre]
  port :ftu_ftp_ctl_mbi_cmpsel => [:ftu_ftp_ctl, :mbi_cmpsel]
  port :mbi_ict_read_en => [:ftu_ftp_ctl, :mbi_ict_read_en]
  port :mbi_ict_write_en => [:ftu_ftp_ctl, :mbi_ict_write_en]
  port :mbi_icd_read_en => [:ftu_ftp_ctl, :mbi_icd_read_en]
  port :mbi_icd_write_en => [:ftu_ftp_ctl, :mbi_icd_write_en]
  port :mbi_icv_read_en => [:ftu_ftp_ctl, :mbi_icv_read_en]
  port :mbi_icv_write_en => [:ftu_ftp_ctl, :mbi_icv_write_en]
  port :cmu_thr0_data_ready => [:ftu_ftp_ctl, :cmu_thr0_data_ready]
  port :cmu_thr1_data_ready => [:ftu_ftp_ctl, :cmu_thr1_data_ready]
  port :cmu_thr2_data_ready => [:ftu_ftp_ctl, :cmu_thr2_data_ready]
  port :cmu_thr3_data_ready => [:ftu_ftp_ctl, :cmu_thr3_data_ready]
  port :cmu_thr4_data_ready => [:ftu_ftp_ctl, :cmu_thr4_data_ready]
  port :cmu_thr5_data_ready => [:ftu_ftp_ctl, :cmu_thr5_data_ready]
  port :cmu_thr6_data_ready => [:ftu_ftp_ctl, :cmu_thr6_data_ready]
  port :cmu_thr7_data_ready => [:ftu_ftp_ctl, :cmu_thr7_data_ready]
  port :tsm_thr0_ignore_by_pass => [:ftu_ftp_ctl, :tsm_thr0_ignore_by_pass]
  port :tsm_thr1_ignore_by_pass => [:ftu_ftp_ctl, :tsm_thr1_ignore_by_pass]
  port :tsm_thr2_ignore_by_pass => [:ftu_ftp_ctl, :tsm_thr2_ignore_by_pass]
  port :tsm_thr3_ignore_by_pass => [:ftu_ftp_ctl, :tsm_thr3_ignore_by_pass]
  port :tsm_thr4_ignore_by_pass => [:ftu_ftp_ctl, :tsm_thr4_ignore_by_pass]
  port :tsm_thr5_ignore_by_pass => [:ftu_ftp_ctl, :tsm_thr5_ignore_by_pass]
  port :tsm_thr6_ignore_by_pass => [:ftu_ftp_ctl, :tsm_thr6_ignore_by_pass]
  port :tsm_thr7_ignore_by_pass => [:ftu_ftp_ctl, :tsm_thr7_ignore_by_pass]
  port :dec_load_flush_w => [:ftu_ftp_ctl, :dec_load_flush_w]
  port :tsm_thr0_ready_hp_bf_in => [:ftu_ftp_ctl, :tsm_thr0_ready_hp_bf_in]
  port :tsm_thr1_ready_hp_bf_in => [:ftu_ftp_ctl, :tsm_thr1_ready_hp_bf_in]
  port :tsm_thr2_ready_hp_bf_in => [:ftu_ftp_ctl, :tsm_thr2_ready_hp_bf_in]
  port :tsm_thr3_ready_hp_bf_in => [:ftu_ftp_ctl, :tsm_thr3_ready_hp_bf_in]
  port :tsm_thr4_ready_hp_bf_in => [:ftu_ftp_ctl, :tsm_thr4_ready_hp_bf_in]
  port :tsm_thr5_ready_hp_bf_in => [:ftu_ftp_ctl, :tsm_thr5_ready_hp_bf_in]
  port :tsm_thr6_ready_hp_bf_in => [:ftu_ftp_ctl, :tsm_thr6_ready_hp_bf_in]
  port :tsm_thr7_ready_hp_bf_in => [:ftu_ftp_ctl, :tsm_thr7_ready_hp_bf_in]
  port :tsm_thr0_fill_rdy0 => [:ftu_ftp_ctl, :tsm_thr0_fill_rdy0]
  port :tsm_thr1_fill_rdy0 => [:ftu_ftp_ctl, :tsm_thr1_fill_rdy0]
  port :tsm_thr2_fill_rdy0 => [:ftu_ftp_ctl, :tsm_thr2_fill_rdy0]
  port :tsm_thr3_fill_rdy0 => [:ftu_ftp_ctl, :tsm_thr3_fill_rdy0]
  port :tsm_thr4_fill_rdy0 => [:ftu_ftp_ctl, :tsm_thr4_fill_rdy0]
  port :tsm_thr5_fill_rdy0 => [:ftu_ftp_ctl, :tsm_thr5_fill_rdy0]
  port :tsm_thr6_fill_rdy0 => [:ftu_ftp_ctl, :tsm_thr6_fill_rdy0]
  port :tsm_thr7_fill_rdy0 => [:ftu_ftp_ctl, :tsm_thr7_fill_rdy0]
  port :cmu_icache_invalidate => [:ftu_ftp_ctl, :cmu_icache_invalidate]
  port :cmu_any_un_cacheable => [:ftu_ftp_ctl, :cmu_any_un_cacheable]
  port :cmu_any_data_ready => [:ftu_ftp_ctl, :cmu_any_data_ready]
  port :ibu_empty => [:ftu_ftp_ctl, :ibu_empty]
  port :ibu_room_4ormore => [:ftu_ftp_ctl, :ibu_room_4ormore]
  port :agc_by_pass_update_lru_bf => [:ftu_ftp_ctl, :agc_by_pass_update_lru_bf]
  port :agc_invalidation_req_ff => [:ftu_ftp_ctl, :agc_invalidation_req_ff]
  port :agc_kill_fetch_cv_c => [:ftu_ftp_ctl, :agc_kill_fetch_cv_c]
  port :agc_thr0_micro_flush_unq_c => [:ftu_ftp_ctl, :agc_thr0_micro_flush_unq_c]
  port :agc_thr1_micro_flush_unq_c => [:ftu_ftp_ctl, :agc_thr1_micro_flush_unq_c]
  port :agc_thr2_micro_flush_unq_c => [:ftu_ftp_ctl, :agc_thr2_micro_flush_unq_c]
  port :agc_thr3_micro_flush_unq_c => [:ftu_ftp_ctl, :agc_thr3_micro_flush_unq_c]
  port :agc_thr4_micro_flush_unq_c => [:ftu_ftp_ctl, :agc_thr4_micro_flush_unq_c]
  port :agc_thr5_micro_flush_unq_c => [:ftu_ftp_ctl, :agc_thr5_micro_flush_unq_c]
  port :agc_thr6_micro_flush_unq_c => [:ftu_ftp_ctl, :agc_thr6_micro_flush_unq_c]
  port :agc_thr7_micro_flush_unq_c => [:ftu_ftp_ctl, :agc_thr7_micro_flush_unq_c]
  port :agc_thr0_sf_valid_f => [:ftu_ftp_ctl, :agc_thr0_sf_valid_f]
  port :agc_thr1_sf_valid_f => [:ftu_ftp_ctl, :agc_thr1_sf_valid_f]
  port :agc_thr2_sf_valid_f => [:ftu_ftp_ctl, :agc_thr2_sf_valid_f]
  port :agc_thr3_sf_valid_f => [:ftu_ftp_ctl, :agc_thr3_sf_valid_f]
  port :agc_thr4_sf_valid_f => [:ftu_ftp_ctl, :agc_thr4_sf_valid_f]
  port :agc_thr5_sf_valid_f => [:ftu_ftp_ctl, :agc_thr5_sf_valid_f]
  port :agc_thr6_sf_valid_f => [:ftu_ftp_ctl, :agc_thr6_sf_valid_f]
  port :agc_thr7_sf_valid_f => [:ftu_ftp_ctl, :agc_thr7_sf_valid_f]
  port :ftu_ftp_ctl_asi_sel_cntx_0 => [:ftu_ftp_ctl, :asi_sel_cntx_0]
  port :asi_ic_wr_req => [:ftu_ftp_ctl, :asi_ic_wr_req]
  port :asi_ic_rd_req => [:ftu_ftp_ctl, :asi_ic_rd_req]
  port :asi_tg_wr_req => [:ftu_ftp_ctl, :asi_tg_wr_req]
  port :asi_tg_rd_req => [:ftu_ftp_ctl, :asi_tg_rd_req]
  port :asi_itd_rd_req => [:ftu_ftp_ctl, :asi_itd_rd_req]
  port :asi_itt_rd_req => [:ftu_ftp_ctl, :asi_itt_rd_req]
  port :asi_ith_det_req => [:ftu_ftp_ctl, :asi_ith_det_req]
  port :asi_tid => [:ftu_ftp_ctl, :asi_tid]
  port :agd_address0_m => [:ftu_ftp_ctl, :agd_address0_m]
  port :agd_address1_m => [:ftu_ftp_ctl, :agd_address1_m]
  port :agd_thr0_pc_4_2_f => [:ftu_ftp_ctl, :agd_thr0_pc_4_2_f]
  port :agd_thr1_pc_4_2_f => [:ftu_ftp_ctl, :agd_thr1_pc_4_2_f]
  port :agd_thr2_pc_4_2_f => [:ftu_ftp_ctl, :agd_thr2_pc_4_2_f]
  port :agd_thr3_pc_4_2_f => [:ftu_ftp_ctl, :agd_thr3_pc_4_2_f]
  port :agd_thr4_pc_4_2_f => [:ftu_ftp_ctl, :agd_thr4_pc_4_2_f]
  port :agd_thr5_pc_4_2_f => [:ftu_ftp_ctl, :agd_thr5_pc_4_2_f]
  port :agd_thr6_pc_4_2_f => [:ftu_ftp_ctl, :agd_thr6_pc_4_2_f]
  port :agd_thr7_pc_4_2_f => [:ftu_ftp_ctl, :agd_thr7_pc_4_2_f]
  port :ftu_ftp_ctl_ifu_agd_pc_f => [:ftu_ftp_ctl, :ifu_agd_pc_f]
  port :ftu_ftp_ctl_asi_addr_bf => [:ftu_ftp_ctl, :asi_addr_bf]
  port :lsu_ifu_ftu_pmen => [:ftu_ftp_ctl, :lsu_ifu_ftu_pmen]
  port :lsu_ic_pmen => [:ftu_ftp_ctl, :lsu_ic_pmen]
  port :lsu_ifu_wr_pid => [:ftu_ftp_ctl, :lsu_ifu_wr_pid]
  port :lsu_ifu_tid_w => [:ftu_ftp_ctl, :lsu_ifu_tid_w]
  port :ftu_ftp_ctl_lsu_ifu_pid_data => [:ftu_ftp_ctl, :lsu_ifu_pid_data]
  port [:ftu_ftp_ctl, :ftp_asi_rd_done] => :ftp_asi_rd_done
  port [:ftu_ftp_ctl, :ftp_asi_wr_done] => :ftp_asi_wr_done
  port [:ftu_ftp_ctl, :ftp_reset_fill_wait] => :ftp_reset_fill_wait
  port [:ftu_ftp_ctl, :ftp_ic_rd_req_bf] => :ftp_ic_rd_req_bf
  port [:ftu_ftp_ctl, :ftp_ic_wr_ps_en_bf] => :ftp_ic_wr_ps_en_bf
  port [:ftu_ftp_ctl, :ftp_ic_wr_req_bf] => :ftp_ic_wr_req_bf
  port [:ftu_ftp_ctl, :ftp_tg_rd_req_bf] => :ftp_tg_rd_req_bf
  port [:ftu_ftp_ctl, :ftp_tg_wr_req_bf] => :ftp_tg_wr_req_bf
  port [:ftu_ftp_ctl, :ftp_iv_rd_req_bf] => :ftp_iv_rd_req_bf
  port [:ftu_ftp_ctl, :ftp_itt_rd_req_bf] => :ftp_itt_rd_req_bf
  port [:ftu_ftp_ctl, :ftp_itd_rd_req_bf] => :ftp_itd_rd_req_bf
  port [:ftu_ftp_ctl, :ftp_itlb_cam_vld_bf] => :ftp_itlb_cam_vld_bf
  port [:ftu_ftp_ctl, :ftp_itlb_cam_vld_f] => :ftp_itlb_cam_vld_f
  port [:ftu_ftp_ctl, :ftp_ith_det_req_bf] => :ftp_ith_det_req_bf
  port [:ftu_ftp_ctl, :ftp_itlb_probe_req_l] => :ftp_itlb_probe_req_l
  port [:ftu_ftp_ctl, :ftp_sel_icv_mbist_addr] => :ftp_sel_icv_mbist_addr
  port [:ftu_ftp_ctl, :ftp_sel_mbist_itb_cycle0] => :ftp_sel_mbist_itb_cycle0
  port [:ftu_ftp_ctl, :ftp_sel_mbist_itb_cycle1] => :ftp_sel_mbist_itb_cycle1
  port [:ftu_ftp_ctl, :ftp_sel_mbist_itb_cycle2] => :ftp_sel_mbist_itb_cycle2
  port [:ftu_ftp_ctl, :ftp_sel_mbist_itb_cycle3] => :ftp_sel_mbist_itb_cycle3
  port [:ftu_ftp_ctl, :ftp_sel_itlb_tag_cntx0_c] => :ftp_sel_itlb_tag_cntx0_c
  port [:ftu_ftp_ctl, :ftp_sel_itlb_tag_cntx1_c] => :ftp_sel_itlb_tag_cntx1_c
  port [:ftu_ftp_ctl, :ftp_sel_itlb_data_c] => :ftp_sel_itlb_data_c
  port [:ftu_ftp_ctl, :ftp_sel_itlb_pa_c] => :ftp_sel_itlb_pa_c
  port [:ftu_ftp_ctl, :ftp_asi_mbist_access_bf] => :ftp_asi_mbist_access_bf
  port [:ftu_ftp_ctl, :ftp_asi_it_rd_done] => :ftp_asi_it_rd_done
  port [:ftu_ftp_ctl, :ftp_asi_ic_rd_done] => :ftp_asi_ic_rd_done
  port [:ftu_ftp_ctl, :ftp_asi_ic_wr_done] => :ftp_asi_ic_wr_done
  port [:ftu_ftp_ctl, :ftp_asi_tg_rd_done] => :ftp_asi_tg_rd_done
  port [:ftu_ftp_ctl, :ftp_asi_tg_wr_done] => :ftp_asi_tg_wr_done
  port [:ftu_ftp_ctl, :ftp_asi_tg_wr_req_hold] => :ftp_asi_tg_wr_req_hold
  port [:ftu_ftp_ctl, :ftp_thr0_room_is_less_t_3] => :ftp_thr0_room_is_less_t_3
  port [:ftu_ftp_ctl, :ftp_thr1_room_is_less_t_3] => :ftp_thr1_room_is_less_t_3
  port [:ftu_ftp_ctl, :ftp_thr2_room_is_less_t_3] => :ftp_thr2_room_is_less_t_3
  port [:ftu_ftp_ctl, :ftp_thr3_room_is_less_t_3] => :ftp_thr3_room_is_less_t_3
  port [:ftu_ftp_ctl, :ftp_thr4_room_is_less_t_3] => :ftp_thr4_room_is_less_t_3
  port [:ftu_ftp_ctl, :ftp_thr5_room_is_less_t_3] => :ftp_thr5_room_is_less_t_3
  port [:ftu_ftp_ctl, :ftp_thr6_room_is_less_t_3] => :ftp_thr6_room_is_less_t_3
  port [:ftu_ftp_ctl, :ftp_thr7_room_is_less_t_3] => :ftp_thr7_room_is_less_t_3
  port [:ftu_ftp_ctl, :ftp_thr0_go_to_sf_wait] => :ftp_thr0_go_to_sf_wait
  port [:ftu_ftp_ctl, :ftp_thr1_go_to_sf_wait] => :ftp_thr1_go_to_sf_wait
  port [:ftu_ftp_ctl, :ftp_thr2_go_to_sf_wait] => :ftp_thr2_go_to_sf_wait
  port [:ftu_ftp_ctl, :ftp_thr3_go_to_sf_wait] => :ftp_thr3_go_to_sf_wait
  port [:ftu_ftp_ctl, :ftp_thr4_go_to_sf_wait] => :ftp_thr4_go_to_sf_wait
  port [:ftu_ftp_ctl, :ftp_thr5_go_to_sf_wait] => :ftp_thr5_go_to_sf_wait
  port [:ftu_ftp_ctl, :ftp_thr6_go_to_sf_wait] => :ftp_thr6_go_to_sf_wait
  port [:ftu_ftp_ctl, :ftp_thr7_go_to_sf_wait] => :ftp_thr7_go_to_sf_wait
  port [:ftu_ftp_ctl, :ftp_thr0_trprdpc_sel_bf] => :ftu_ftp_ctl_ftp_thr0_trprdpc_sel_bf
  port [:ftu_ftp_ctl, :ftp_thr1_trprdpc_sel_bf] => :ftu_ftp_ctl_ftp_thr1_trprdpc_sel_bf
  port [:ftu_ftp_ctl, :ftp_thr2_trprdpc_sel_bf] => :ftu_ftp_ctl_ftp_thr2_trprdpc_sel_bf
  port [:ftu_ftp_ctl, :ftp_thr3_trprdpc_sel_bf] => :ftu_ftp_ctl_ftp_thr3_trprdpc_sel_bf
  port [:ftu_ftp_ctl, :ftp_thr4_trprdpc_sel_bf] => :ftu_ftp_ctl_ftp_thr4_trprdpc_sel_bf
  port [:ftu_ftp_ctl, :ftp_thr5_trprdpc_sel_bf] => :ftu_ftp_ctl_ftp_thr5_trprdpc_sel_bf
  port [:ftu_ftp_ctl, :ftp_thr6_trprdpc_sel_bf] => :ftu_ftp_ctl_ftp_thr6_trprdpc_sel_bf
  port [:ftu_ftp_ctl, :ftp_thr7_trprdpc_sel_bf] => :ftu_ftp_ctl_ftp_thr7_trprdpc_sel_bf
  port [:ftu_ftp_ctl, :ftp_thr0_sel_br_bf] => :ftp_thr0_sel_br_bf
  port [:ftu_ftp_ctl, :ftp_thr1_sel_br_bf] => :ftp_thr1_sel_br_bf
  port [:ftu_ftp_ctl, :ftp_thr2_sel_br_bf] => :ftp_thr2_sel_br_bf
  port [:ftu_ftp_ctl, :ftp_thr3_sel_br_bf] => :ftp_thr3_sel_br_bf
  port [:ftu_ftp_ctl, :ftp_thr4_sel_br_bf] => :ftp_thr4_sel_br_bf
  port [:ftu_ftp_ctl, :ftp_thr5_sel_br_bf] => :ftp_thr5_sel_br_bf
  port [:ftu_ftp_ctl, :ftp_thr6_sel_br_bf] => :ftp_thr6_sel_br_bf
  port [:ftu_ftp_ctl, :ftp_thr7_sel_br_bf] => :ftp_thr7_sel_br_bf
  port [:ftu_ftp_ctl, :ftp_icd_quad_0_en_bf] => :ftp_icd_quad_0_en_bf
  port [:ftu_ftp_ctl, :ftp_icd_quad_1_en_bf] => :ftp_icd_quad_1_en_bf
  port [:ftu_ftp_ctl, :ftp_icd_quad_2_en_bf] => :ftp_icd_quad_2_en_bf
  port [:ftu_ftp_ctl, :ftp_icd_quad_3_en_bf] => :ftp_icd_quad_3_en_bf
  port [:ftu_ftp_ctl, :ftp_tg_clk_en] => :ftp_tg_clk_en
  port [:ftu_ftp_ctl, :ftp_pc_sel_am] => :ftu_ftp_ctl_ftp_pc_sel_am
  port [:ftu_ftp_ctl, :ftp_pc_sel_tag_part1] => :ftu_ftp_ctl_ftp_pc_sel_tag_part1
  port [:ftu_ftp_ctl, :ftp_pc_sel_tag_part2] => :ftu_ftp_ctl_ftp_pc_sel_tag_part2
  port [:ftu_ftp_ctl, :ftp_pc_sel_tag_pc_bot] => :ftu_ftp_ctl_ftp_pc_sel_tag_pc_bot
  port [:ftu_ftp_ctl, :ftp_pc_sel_tag_pc_top] => :ftu_ftp_ctl_ftp_pc_sel_tag_pc_top
  port [:ftu_ftp_ctl, :ftp_icaddr_sel_first_mux] => :ftu_ftp_ctl_ftp_icaddr_sel_first_mux
  port [:ftu_ftp_ctl, :ftp_itb_fetch_thr_bf] => :ftu_ftp_ctl_ftp_itb_fetch_thr_bf
  port [:ftu_ftp_ctl, :ftp_new_thr_sel_bf] => :ftu_ftp_ctl_ftp_new_thr_sel_bf
  port [:ftu_ftp_ctl, :ftu_curr_fetch_thr_f] => :ftu_ftp_ctl_ftu_curr_fetch_thr_f
  port [:ftu_ftp_ctl, :ftp_curr_fetch_thr_f] => :ftu_ftp_ctl_ftp_curr_fetch_thr_f
  port [:ftu_ftp_ctl, :ftp_fetch_thr_q_f] => :ftu_ftp_ctl_ftp_fetch_thr_q_f
  port [:ftu_ftp_ctl, :ftp_tid0_e] => :ftu_ftp_ctl_ftp_tid0_e
  port [:ftu_ftp_ctl, :ftp_tid1_e] => :ftu_ftp_ctl_ftp_tid1_e
  port [:ftu_ftp_ctl, :ftp_fetch_v_f] => :ftp_fetch_v_f
  port [:ftu_ftp_ctl, :ftp_fill_req_q_bf] => :ftp_fill_req_q_bf
  port [:ftu_ftp_ctl, :ftp_mbi_icd_read_en_bf] => :ftp_mbi_icd_read_en_bf
  port [:ftu_ftp_ctl, :ftp_mbi_ict_read_en_bf] => :ftp_mbi_ict_read_en_bf
  port [:ftu_ftp_ctl, :ftp_ict_data_sel_bf] => :ftu_ftp_ctl_ftp_ict_data_sel_bf
  port [:ftu_ftp_ctl, :ftp_any_thr_clken] => :ftp_any_thr_clken
  port [:ftu_ftp_ctl, :scan_out] => :ftu_ftp_ctl_scanout
  port [:ftu_ftp_ctl, :ftp_curr_pid_bf] => :ftu_ftp_ctl_ftp_curr_pid_bf
  port [:ftu_ftp_ctl, :ftp_thr7_pid_data] => :ftu_ftp_ctl_ftp_thr7_pid_data
  port [:ftu_ftp_ctl, :ftp_thr6_pid_data] => :ftu_ftp_ctl_ftp_thr6_pid_data
  port [:ftu_ftp_ctl, :ftp_thr5_pid_data] => :ftu_ftp_ctl_ftp_thr5_pid_data
  port [:ftu_ftp_ctl, :ftp_thr4_pid_data] => :ftu_ftp_ctl_ftp_thr4_pid_data
  port [:ftu_ftp_ctl, :ftp_thr3_pid_data] => :ftu_ftp_ctl_ftp_thr3_pid_data
  port [:ftu_ftp_ctl, :ftp_thr2_pid_data] => :ftu_ftp_ctl_ftp_thr2_pid_data
  port [:ftu_ftp_ctl, :ftp_thr1_pid_data] => :ftu_ftp_ctl_ftp_thr1_pid_data
  port [:ftu_ftp_ctl, :ftp_thr0_pid_data] => :ftu_ftp_ctl_ftp_thr0_pid_data

  instance :ftu_tfc_ctl, IfuFtuTfcCtl
  port :tcu_scan_en => [:ftu_tfc_ctl, :tcu_scan_en]
  port :l2clk => [:ftu_tfc_ctl, :l2clk]
  port :ftu_tfc_ctl_scanin => [:ftu_tfc_ctl, :scan_in]
  port :spc_aclk => [:ftu_tfc_ctl, :spc_aclk]
  port :spc_bclk => [:ftu_tfc_ctl, :spc_bclk]
  port :tcu_pce_ov => [:ftu_tfc_ctl, :tcu_pce_ov]
  port :ftu_thr0_redirect_bf => [:ftu_tfc_ctl, :ftu_thr0_redirect_bf]
  port :ftu_thr1_redirect_bf => [:ftu_tfc_ctl, :ftu_thr1_redirect_bf]
  port :ftu_thr2_redirect_bf => [:ftu_tfc_ctl, :ftu_thr2_redirect_bf]
  port :ftu_thr3_redirect_bf => [:ftu_tfc_ctl, :ftu_thr3_redirect_bf]
  port :ftu_thr4_redirect_bf => [:ftu_tfc_ctl, :ftu_thr4_redirect_bf]
  port :ftu_thr5_redirect_bf => [:ftu_tfc_ctl, :ftu_thr5_redirect_bf]
  port :ftu_thr6_redirect_bf => [:ftu_tfc_ctl, :ftu_thr6_redirect_bf]
  port :ftu_thr7_redirect_bf => [:ftu_tfc_ctl, :ftu_thr7_redirect_bf]
  port :agc_thr0_err_detect_c => [:ftu_tfc_ctl, :agc_thr0_err_detect_c]
  port :agc_thr1_err_detect_c => [:ftu_tfc_ctl, :agc_thr1_err_detect_c]
  port :agc_thr2_err_detect_c => [:ftu_tfc_ctl, :agc_thr2_err_detect_c]
  port :agc_thr3_err_detect_c => [:ftu_tfc_ctl, :agc_thr3_err_detect_c]
  port :agc_thr4_err_detect_c => [:ftu_tfc_ctl, :agc_thr4_err_detect_c]
  port :agc_thr5_err_detect_c => [:ftu_tfc_ctl, :agc_thr5_err_detect_c]
  port :agc_thr6_err_detect_c => [:ftu_tfc_ctl, :agc_thr6_err_detect_c]
  port :agc_thr7_err_detect_c => [:ftu_tfc_ctl, :agc_thr7_err_detect_c]
  port :ftu_thr0_inv_req_c => [:ftu_tfc_ctl, :ftu_thr0_inv_req_c]
  port :ftu_thr1_inv_req_c => [:ftu_tfc_ctl, :ftu_thr1_inv_req_c]
  port :ftu_thr2_inv_req_c => [:ftu_tfc_ctl, :ftu_thr2_inv_req_c]
  port :ftu_thr3_inv_req_c => [:ftu_tfc_ctl, :ftu_thr3_inv_req_c]
  port :ftu_thr4_inv_req_c => [:ftu_tfc_ctl, :ftu_thr4_inv_req_c]
  port :ftu_thr5_inv_req_c => [:ftu_tfc_ctl, :ftu_thr5_inv_req_c]
  port :ftu_thr6_inv_req_c => [:ftu_tfc_ctl, :ftu_thr6_inv_req_c]
  port :ftu_thr7_inv_req_c => [:ftu_tfc_ctl, :ftu_thr7_inv_req_c]
  port :agc_thr0_lsu_no_ic_miss => [:ftu_tfc_ctl, :agc_thr0_lsu_no_ic_miss]
  port :agc_thr1_lsu_no_ic_miss => [:ftu_tfc_ctl, :agc_thr1_lsu_no_ic_miss]
  port :agc_thr2_lsu_no_ic_miss => [:ftu_tfc_ctl, :agc_thr2_lsu_no_ic_miss]
  port :agc_thr3_lsu_no_ic_miss => [:ftu_tfc_ctl, :agc_thr3_lsu_no_ic_miss]
  port :agc_thr4_lsu_no_ic_miss => [:ftu_tfc_ctl, :agc_thr4_lsu_no_ic_miss]
  port :agc_thr5_lsu_no_ic_miss => [:ftu_tfc_ctl, :agc_thr5_lsu_no_ic_miss]
  port :agc_thr6_lsu_no_ic_miss => [:ftu_tfc_ctl, :agc_thr6_lsu_no_ic_miss]
  port :agc_thr7_lsu_no_ic_miss => [:ftu_tfc_ctl, :agc_thr7_lsu_no_ic_miss]
  port :agc_thr0_tlu_redirect_bf => [:ftu_tfc_ctl, :agc_thr0_tlu_redirect_bf]
  port :agc_thr1_tlu_redirect_bf => [:ftu_tfc_ctl, :agc_thr1_tlu_redirect_bf]
  port :agc_thr2_tlu_redirect_bf => [:ftu_tfc_ctl, :agc_thr2_tlu_redirect_bf]
  port :agc_thr3_tlu_redirect_bf => [:ftu_tfc_ctl, :agc_thr3_tlu_redirect_bf]
  port :agc_thr4_tlu_redirect_bf => [:ftu_tfc_ctl, :agc_thr4_tlu_redirect_bf]
  port :agc_thr5_tlu_redirect_bf => [:ftu_tfc_ctl, :agc_thr5_tlu_redirect_bf]
  port :agc_thr6_tlu_redirect_bf => [:ftu_tfc_ctl, :agc_thr6_tlu_redirect_bf]
  port :agc_thr7_tlu_redirect_bf => [:ftu_tfc_ctl, :agc_thr7_tlu_redirect_bf]
  port :ftp_thr0_go_to_sf_wait => [:ftu_tfc_ctl, :ftp_thr0_go_to_sf_wait]
  port :ftp_thr1_go_to_sf_wait => [:ftu_tfc_ctl, :ftp_thr1_go_to_sf_wait]
  port :ftp_thr2_go_to_sf_wait => [:ftu_tfc_ctl, :ftp_thr2_go_to_sf_wait]
  port :ftp_thr3_go_to_sf_wait => [:ftu_tfc_ctl, :ftp_thr3_go_to_sf_wait]
  port :ftp_thr4_go_to_sf_wait => [:ftu_tfc_ctl, :ftp_thr4_go_to_sf_wait]
  port :ftp_thr5_go_to_sf_wait => [:ftu_tfc_ctl, :ftp_thr5_go_to_sf_wait]
  port :ftp_thr6_go_to_sf_wait => [:ftu_tfc_ctl, :ftp_thr6_go_to_sf_wait]
  port :ftp_thr7_go_to_sf_wait => [:ftu_tfc_ctl, :ftp_thr7_go_to_sf_wait]
  port :cmu_inval_ack => [:ftu_tfc_ctl, :cmu_inval_ack]
  port :cmu_rst_dupmiss => [:ftu_tfc_ctl, :cmu_rst_dupmiss]
  port :cmu_null_st => [:ftu_tfc_ctl, :cmu_null_st]
  port :cmu_dupmiss_st => [:ftu_tfc_ctl, :cmu_dupmiss_st]
  port :cmu_thr0_data_ready => [:ftu_tfc_ctl, :cmu_thr0_data_ready]
  port :cmu_thr1_data_ready => [:ftu_tfc_ctl, :cmu_thr1_data_ready]
  port :cmu_thr2_data_ready => [:ftu_tfc_ctl, :cmu_thr2_data_ready]
  port :cmu_thr3_data_ready => [:ftu_tfc_ctl, :cmu_thr3_data_ready]
  port :cmu_thr4_data_ready => [:ftu_tfc_ctl, :cmu_thr4_data_ready]
  port :cmu_thr5_data_ready => [:ftu_tfc_ctl, :cmu_thr5_data_ready]
  port :cmu_thr6_data_ready => [:ftu_tfc_ctl, :cmu_thr6_data_ready]
  port :cmu_thr7_data_ready => [:ftu_tfc_ctl, :cmu_thr7_data_ready]
  port :agc_thr0_cmiss_stm_c => [:ftu_tfc_ctl, :agc_thr0_cmiss_stm_c]
  port :agc_thr1_cmiss_stm_c => [:ftu_tfc_ctl, :agc_thr1_cmiss_stm_c]
  port :agc_thr2_cmiss_stm_c => [:ftu_tfc_ctl, :agc_thr2_cmiss_stm_c]
  port :agc_thr3_cmiss_stm_c => [:ftu_tfc_ctl, :agc_thr3_cmiss_stm_c]
  port :agc_thr4_cmiss_stm_c => [:ftu_tfc_ctl, :agc_thr4_cmiss_stm_c]
  port :agc_thr5_cmiss_stm_c => [:ftu_tfc_ctl, :agc_thr5_cmiss_stm_c]
  port :agc_thr6_cmiss_stm_c => [:ftu_tfc_ctl, :agc_thr6_cmiss_stm_c]
  port :agc_thr7_cmiss_stm_c => [:ftu_tfc_ctl, :agc_thr7_cmiss_stm_c]
  port :agc_thr0_itb_miss_c => [:ftu_tfc_ctl, :agc_thr0_itb_miss_c]
  port :agc_thr1_itb_miss_c => [:ftu_tfc_ctl, :agc_thr1_itb_miss_c]
  port :agc_thr2_itb_miss_c => [:ftu_tfc_ctl, :agc_thr2_itb_miss_c]
  port :agc_thr3_itb_miss_c => [:ftu_tfc_ctl, :agc_thr3_itb_miss_c]
  port :agc_thr4_itb_miss_c => [:ftu_tfc_ctl, :agc_thr4_itb_miss_c]
  port :agc_thr5_itb_miss_c => [:ftu_tfc_ctl, :agc_thr5_itb_miss_c]
  port :agc_thr6_itb_miss_c => [:ftu_tfc_ctl, :agc_thr6_itb_miss_c]
  port :agc_thr7_itb_miss_c => [:ftu_tfc_ctl, :agc_thr7_itb_miss_c]
  port :cmu_any_data_ready => [:ftu_tfc_ctl, :cmu_any_data_ready]
  port :ftp_reset_fill_wait => [:ftu_tfc_ctl, :ftp_reset_fill_wait]
  port :ftp_thr0_room_is_less_t_3 => [:ftu_tfc_ctl, :ftp_thr0_room_is_less_t_3]
  port :ftp_thr1_room_is_less_t_3 => [:ftu_tfc_ctl, :ftp_thr1_room_is_less_t_3]
  port :ftp_thr2_room_is_less_t_3 => [:ftu_tfc_ctl, :ftp_thr2_room_is_less_t_3]
  port :ftp_thr3_room_is_less_t_3 => [:ftu_tfc_ctl, :ftp_thr3_room_is_less_t_3]
  port :ftp_thr4_room_is_less_t_3 => [:ftu_tfc_ctl, :ftp_thr4_room_is_less_t_3]
  port :ftp_thr5_room_is_less_t_3 => [:ftu_tfc_ctl, :ftp_thr5_room_is_less_t_3]
  port :ftp_thr6_room_is_less_t_3 => [:ftu_tfc_ctl, :ftp_thr6_room_is_less_t_3]
  port :ftp_thr7_room_is_less_t_3 => [:ftu_tfc_ctl, :ftp_thr7_room_is_less_t_3]
  port :itc_demap_next => [:ftu_tfc_ctl, :itc_demap_next]
  port :tlu_flush_ifu => [:ftu_tfc_ctl, :tlu_flush_ifu]
  port :asi_wr_request => [:ftu_tfc_ctl, :asi_wr_request]
  port :asi_rd_request => [:ftu_tfc_ctl, :asi_rd_request]
  port :ftp_asi_rd_done => [:ftu_tfc_ctl, :ftp_asi_rd_done]
  port :ftp_asi_wr_done => [:ftu_tfc_ctl, :ftp_asi_wr_done]
  port [:ftu_tfc_ctl, :tsm_thr0_fill_rdy0] => :tsm_thr0_fill_rdy0
  port [:ftu_tfc_ctl, :tsm_thr1_fill_rdy0] => :tsm_thr1_fill_rdy0
  port [:ftu_tfc_ctl, :tsm_thr2_fill_rdy0] => :tsm_thr2_fill_rdy0
  port [:ftu_tfc_ctl, :tsm_thr3_fill_rdy0] => :tsm_thr3_fill_rdy0
  port [:ftu_tfc_ctl, :tsm_thr4_fill_rdy0] => :tsm_thr4_fill_rdy0
  port [:ftu_tfc_ctl, :tsm_thr5_fill_rdy0] => :tsm_thr5_fill_rdy0
  port [:ftu_tfc_ctl, :tsm_thr6_fill_rdy0] => :tsm_thr6_fill_rdy0
  port [:ftu_tfc_ctl, :tsm_thr7_fill_rdy0] => :tsm_thr7_fill_rdy0
  port [:ftu_tfc_ctl, :tsm_thr0_no_new_miss] => :tsm_thr0_no_new_miss
  port [:ftu_tfc_ctl, :tsm_thr1_no_new_miss] => :tsm_thr1_no_new_miss
  port [:ftu_tfc_ctl, :tsm_thr2_no_new_miss] => :tsm_thr2_no_new_miss
  port [:ftu_tfc_ctl, :tsm_thr3_no_new_miss] => :tsm_thr3_no_new_miss
  port [:ftu_tfc_ctl, :tsm_thr4_no_new_miss] => :tsm_thr4_no_new_miss
  port [:ftu_tfc_ctl, :tsm_thr5_no_new_miss] => :tsm_thr5_no_new_miss
  port [:ftu_tfc_ctl, :tsm_thr6_no_new_miss] => :tsm_thr6_no_new_miss
  port [:ftu_tfc_ctl, :tsm_thr7_no_new_miss] => :tsm_thr7_no_new_miss
  port [:ftu_tfc_ctl, :tsm_thr0_ignore_by_pass] => :tsm_thr0_ignore_by_pass
  port [:ftu_tfc_ctl, :tsm_thr1_ignore_by_pass] => :tsm_thr1_ignore_by_pass
  port [:ftu_tfc_ctl, :tsm_thr2_ignore_by_pass] => :tsm_thr2_ignore_by_pass
  port [:ftu_tfc_ctl, :tsm_thr3_ignore_by_pass] => :tsm_thr3_ignore_by_pass
  port [:ftu_tfc_ctl, :tsm_thr4_ignore_by_pass] => :tsm_thr4_ignore_by_pass
  port [:ftu_tfc_ctl, :tsm_thr5_ignore_by_pass] => :tsm_thr5_ignore_by_pass
  port [:ftu_tfc_ctl, :tsm_thr6_ignore_by_pass] => :tsm_thr6_ignore_by_pass
  port [:ftu_tfc_ctl, :tsm_thr7_ignore_by_pass] => :tsm_thr7_ignore_by_pass
  port [:ftu_tfc_ctl, :tsm_thr0_ready_hp_bf_in] => :tsm_thr0_ready_hp_bf_in
  port [:ftu_tfc_ctl, :tsm_thr1_ready_hp_bf_in] => :tsm_thr1_ready_hp_bf_in
  port [:ftu_tfc_ctl, :tsm_thr2_ready_hp_bf_in] => :tsm_thr2_ready_hp_bf_in
  port [:ftu_tfc_ctl, :tsm_thr3_ready_hp_bf_in] => :tsm_thr3_ready_hp_bf_in
  port [:ftu_tfc_ctl, :tsm_thr4_ready_hp_bf_in] => :tsm_thr4_ready_hp_bf_in
  port [:ftu_tfc_ctl, :tsm_thr5_ready_hp_bf_in] => :tsm_thr5_ready_hp_bf_in
  port [:ftu_tfc_ctl, :tsm_thr6_ready_hp_bf_in] => :tsm_thr6_ready_hp_bf_in
  port [:ftu_tfc_ctl, :tsm_thr7_ready_hp_bf_in] => :tsm_thr7_ready_hp_bf_in
  port [:ftu_tfc_ctl, :ftu_ifu_quiesce] => :ftu_tfc_ctl_ftu_ifu_quiesce
  port [:ftu_tfc_ctl, :scan_out] => :ftu_tfc_ctl_scanout

  instance :ftu_byp_dp, IfuFtuBypDp
  port :tcu_scan_en => [:ftu_byp_dp, :tcu_scan_en]
  port :tcu_se_scancollar_out => [:ftu_byp_dp, :tcu_se_scancollar_out]
  port :l2clk => [:ftu_byp_dp, :l2clk]
  port :ftu_byp_dp_scanin => [:ftu_byp_dp, :scan_in]
  port :tcu_pce_ov => [:ftu_byp_dp, :tcu_pce_ov]
  port :spc_aclk => [:ftu_byp_dp, :spc_aclk]
  port :spc_bclk => [:ftu_byp_dp, :spc_bclk]
  port :tcu_muxtest => [:ftu_byp_dp, :tcu_muxtest]
  port :tcu_dectest => [:ftu_byp_dp, :tcu_dectest]
  port :mbi_cambist_run => [:ftu_byp_dp, :mbi_cambist_run]
  port :ftu_byp_dp_mbi_addr => [:ftu_byp_dp, :mbi_addr]
  port :agd_mbist_wdata_bf => [:ftu_byp_dp, :agd_mbist_wdata_bf]
  port :ftp_mbi_icd_read_en_bf => [:ftu_byp_dp, :ftp_mbi_icd_read_en_bf]
  port :ftp_mbi_ict_read_en_bf => [:ftu_byp_dp, :ftp_mbi_ict_read_en_bf]
  port :itc_mbi_itb_read_en => [:ftu_byp_dp, :itc_mbi_itb_read_en]
  port :cmu_fill_inst0 => [:ftu_byp_dp, :cmu_fill_inst0]
  port :cmu_fill_inst1 => [:ftu_byp_dp, :cmu_fill_inst1]
  port :cmu_fill_inst2 => [:ftu_byp_dp, :cmu_fill_inst2]
  port :cmu_fill_inst3 => [:ftu_byp_dp, :cmu_fill_inst3]
  port :icd_bus_0_instr_c => [:ftu_byp_dp, :icd_bus_0_instr_c]
  port :icd_bus_1_instr_c => [:ftu_byp_dp, :icd_bus_1_instr_c]
  port :icd_bus_2_instr_c => [:ftu_byp_dp, :icd_bus_2_instr_c]
  port :icd_bus_3_instr_c => [:ftu_byp_dp, :icd_bus_3_instr_c]
  port :agc_instr_bp_sel_c => [:ftu_byp_dp, :agc_instr_bp_sel_c]
  port :agc_asi_sel_word_c => [:ftu_byp_dp, :agc_asi_sel_word_c]
  port :agc_sel_tg_data_f => [:ftu_byp_dp, :agc_sel_tg_data_f]
  port :ict_itlb_way_0_tag_f => [:ftu_byp_dp, :ict_itlb_way_0_tag_f]
  port :ict_itlb_way_1_tag_f => [:ftu_byp_dp, :ict_itlb_way_1_tag_f]
  port :ict_itlb_way_2_tag_f => [:ftu_byp_dp, :ict_itlb_way_2_tag_f]
  port :ict_itlb_way_3_tag_f => [:ftu_byp_dp, :ict_itlb_way_3_tag_f]
  port :ict_itlb_way_4_tag_f => [:ftu_byp_dp, :ict_itlb_way_4_tag_f]
  port :ict_itlb_way_5_tag_f => [:ftu_byp_dp, :ict_itlb_way_5_tag_f]
  port :ict_itlb_way_6_tag_f => [:ftu_byp_dp, :ict_itlb_way_6_tag_f]
  port :ict_itlb_way_7_tag_f => [:ftu_byp_dp, :ict_itlb_way_7_tag_f]
  port :itb_tte_data => [:ftu_byp_dp, :itb_tte_data]
  port :itb_tte_tag => [:ftu_byp_dp, :itb_tte_tag]
  port :itb_tte_u_bit => [:ftu_byp_dp, :itb_tte_u_bit]
  port :ftu_byp_dp_ftu_paddr => [:ftu_byp_dp, :ftu_paddr]
  port :itb_cam_hit_c => [:ftu_byp_dp, :itb_cam_hit_c]
  port :itb_itb_mhit_c => [:ftu_byp_dp, :itb_itb_mhit_c]
  port :itb_tte_data_parity => [:ftu_byp_dp, :itb_tte_data_parity]
  port :agc_itb_tag_perr_c => [:ftu_byp_dp, :agc_itb_tag_perr_c]
  port :itc_itb_data_sz_1 => [:ftu_byp_dp, :itc_itb_data_sz_1]
  port :ftp_sel_mbist_itb_cycle0 => [:ftu_byp_dp, :ftp_sel_mbist_itb_cycle0]
  port :ftp_sel_mbist_itb_cycle1 => [:ftu_byp_dp, :ftp_sel_mbist_itb_cycle1]
  port :ftp_sel_mbist_itb_cycle2 => [:ftu_byp_dp, :ftp_sel_mbist_itb_cycle2]
  port :ftp_sel_mbist_itb_cycle3 => [:ftu_byp_dp, :ftp_sel_mbist_itb_cycle3]
  port :ftp_sel_itlb_tag_cntx0_c => [:ftu_byp_dp, :ftp_sel_itlb_tag_cntx0_c]
  port :ftp_sel_itlb_tag_cntx1_c => [:ftu_byp_dp, :ftp_sel_itlb_tag_cntx1_c]
  port :ftp_sel_itlb_data_c => [:ftu_byp_dp, :ftp_sel_itlb_data_c]
  port :ftp_sel_itlb_pa_c => [:ftu_byp_dp, :ftp_sel_itlb_pa_c]
  port [:ftu_byp_dp, :ftu_instr_0_c] => :ftu_byp_dp_ftu_instr_0_c
  port [:ftu_byp_dp, :ftu_instr_1_c] => :ftu_byp_dp_ftu_instr_1_c
  port [:ftu_byp_dp, :ftu_instr_2_c] => :ftu_byp_dp_ftu_instr_2_c
  port [:ftu_byp_dp, :ftu_instr_3_c] => :ftu_byp_dp_ftu_instr_3_c
  port [:ftu_byp_dp, :ic_rd_data] => :ftu_byp_dp_ic_rd_data
  port [:ftu_byp_dp, :ic_dmo_rd_data] => :ftu_byp_dp_ic_dmo_rd_data
  port [:ftu_byp_dp, :tg_rd_data] => :ftu_byp_dp_tg_rd_data
  port [:ftu_byp_dp, :it_rd_data] => :ftu_byp_dp_it_rd_data
  port [:ftu_byp_dp, :ftu_mbi_ict_fail] => :ftu_mbi_ict_fail
  port [:ftu_byp_dp, :ftu_mbi_icd_fail] => :ftu_mbi_icd_fail
  port [:ftu_byp_dp, :ftu_mbi_itb_fail] => :ftu_mbi_itb_fail
  port [:ftu_byp_dp, :ftu_mbi_tlb_data_cmp] => :ftu_mbi_tlb_data_cmp
  port [:ftu_byp_dp, :ftu_mbi_tlb_used] => :ftu_mbi_tlb_used
  port [:ftu_byp_dp, :ftu_mbi_tlb_valid] => :ftu_mbi_tlb_valid
  port [:ftu_byp_dp, :ict_itlb_way_0_tag_f_rep0] => :ftu_byp_dp_ict_itlb_way_0_tag_f_rep0
  port [:ftu_byp_dp, :ict_itlb_way_1_tag_f_rep0] => :ftu_byp_dp_ict_itlb_way_1_tag_f_rep0
  port [:ftu_byp_dp, :ict_itlb_way_2_tag_f_rep0] => :ftu_byp_dp_ict_itlb_way_2_tag_f_rep0
  port [:ftu_byp_dp, :ict_itlb_way_3_tag_f_rep0] => :ftu_byp_dp_ict_itlb_way_3_tag_f_rep0
  port [:ftu_byp_dp, :ict_itlb_way_4_tag_f_rep0] => :ftu_byp_dp_ict_itlb_way_4_tag_f_rep0
  port [:ftu_byp_dp, :ict_itlb_way_5_tag_f_rep0] => :ftu_byp_dp_ict_itlb_way_5_tag_f_rep0
  port [:ftu_byp_dp, :ict_itlb_way_6_tag_f_rep0] => :ftu_byp_dp_ict_itlb_way_6_tag_f_rep0
  port [:ftu_byp_dp, :ict_itlb_way_7_tag_f_rep0] => :ftu_byp_dp_ict_itlb_way_7_tag_f_rep0
  port [:ftu_byp_dp, :scan_out] => :ftu_byp_dp_scanout

  instance :ftu_err_dp, IfuFtuErrDp
  port :ict_itlb_way_0_tag_f => [:ftu_err_dp, :ict_itlb_way_0_tag_f]
  port :ict_itlb_way_1_tag_f => [:ftu_err_dp, :ict_itlb_way_1_tag_f]
  port :ict_itlb_way_2_tag_f => [:ftu_err_dp, :ict_itlb_way_2_tag_f]
  port :ict_itlb_way_3_tag_f => [:ftu_err_dp, :ict_itlb_way_3_tag_f]
  port :ict_itlb_way_4_tag_f => [:ftu_err_dp, :ict_itlb_way_4_tag_f]
  port :ict_itlb_way_5_tag_f => [:ftu_err_dp, :ict_itlb_way_5_tag_f]
  port :ict_itlb_way_6_tag_f => [:ftu_err_dp, :ict_itlb_way_6_tag_f]
  port :ict_itlb_way_7_tag_f => [:ftu_err_dp, :ict_itlb_way_7_tag_f]
  port [:ftu_err_dp, :err_w0_8b_parity_f] => :ftu_err_dp_err_w0_8b_parity_f
  port [:ftu_err_dp, :err_w1_8b_parity_f] => :ftu_err_dp_err_w1_8b_parity_f
  port [:ftu_err_dp, :err_w2_8b_parity_f] => :ftu_err_dp_err_w2_8b_parity_f
  port [:ftu_err_dp, :err_w3_8b_parity_f] => :ftu_err_dp_err_w3_8b_parity_f
  port [:ftu_err_dp, :err_w4_8b_parity_f] => :ftu_err_dp_err_w4_8b_parity_f
  port [:ftu_err_dp, :err_w5_8b_parity_f] => :ftu_err_dp_err_w5_8b_parity_f
  port [:ftu_err_dp, :err_w6_8b_parity_f] => :ftu_err_dp_err_w6_8b_parity_f
  port [:ftu_err_dp, :err_w7_8b_parity_f] => :ftu_err_dp_err_w7_8b_parity_f

  instance :ftu_asi_ctl, IfuFtuAsiCtl
  port :tcu_scan_en => [:ftu_asi_ctl, :tcu_scan_en]
  port :l2clk => [:ftu_asi_ctl, :l2clk]
  port :tcu_pce_ov => [:ftu_asi_ctl, :tcu_pce_ov]
  port :spc_aclk => [:ftu_asi_ctl, :spc_aclk]
  port :spc_bclk => [:ftu_asi_ctl, :spc_bclk]
  port :ftu_asi_ctl_scanin => [:ftu_asi_ctl, :scan_in]
  port :in_rngl_cdbus => [:ftu_asi_ctl, :rng_in_cdbus]
  port :ic_rd_data => [:ftu_asi_ctl, :ic_rd_data]
  port :tg_rd_data => [:ftu_asi_ctl, :tg_rd_data]
  port :it_rd_data => [:ftu_asi_ctl, :it_rd_data]
  port :agc_vl_data_c => [:ftu_asi_ctl, :agc_vl_data_c]
  port :ftp_asi_ic_rd_done => [:ftu_asi_ctl, :ftp_asi_ic_rd_done]
  port :ftp_asi_ic_wr_done => [:ftu_asi_ctl, :ftp_asi_ic_wr_done]
  port :ftp_asi_tg_rd_done => [:ftu_asi_ctl, :ftp_asi_tg_rd_done]
  port :ftp_asi_tg_wr_done => [:ftu_asi_ctl, :ftp_asi_tg_wr_done]
  port :ftp_asi_it_rd_done => [:ftu_asi_ctl, :ftp_asi_it_rd_done]
  port [:ftu_asi_ctl, :asi_wr_data] => :ftu_asi_ctl_asi_wr_data
  port [:ftu_asi_ctl, :asi_ic_rd_req] => :asi_ic_rd_req
  port [:ftu_asi_ctl, :asi_ic_wr_req] => :asi_ic_wr_req
  port [:ftu_asi_ctl, :asi_tg_rd_req] => :asi_tg_rd_req
  port [:ftu_asi_ctl, :asi_tg_wr_req] => :asi_tg_wr_req
  port [:ftu_asi_ctl, :asi_itd_rd_req] => :asi_itd_rd_req
  port [:ftu_asi_ctl, :asi_itt_rd_req] => :asi_itt_rd_req
  port [:ftu_asi_ctl, :asi_ith_det_req] => :asi_ith_det_req
  port [:ftu_asi_ctl, :asi_wr_request] => :asi_wr_request
  port [:ftu_asi_ctl, :asi_rd_request] => :asi_rd_request
  port [:ftu_asi_ctl, :scan_out] => :ftu_asi_ctl_scanout
  port [:ftu_asi_ctl, :asi_addr_bf] => :ftu_asi_ctl_asi_addr_bf
  port [:ftu_asi_ctl, :asi_way_bf] => :ftu_asi_ctl_asi_way_bf
  port [:ftu_asi_ctl, :asi_tid] => :ftu_asi_ctl_asi_tid
  port [:ftu_asi_ctl, :ifu_rngl_cdbus] => :ftu_asi_ctl_ifu_rngl_cdbus

  behavior do
    pce <= lit(1, width: 1)
    io_cmp_sync_en <= slow_cmp_sync_en
    cmp_io_sync_en <= cmp_slow_sync_en
    ifu_ftu_agd_pc_bf_unused <= ifu_agd_pc_bf[10..0]
    word2_reordered <= cat(
      cmu_ic_data[66], cmu_ic_data[67], cmu_ic_data[68], cmu_ic_data[69], cmu_ic_data[70],
      cmu_ic_data[71], cmu_ic_data[72], cmu_ic_data[73], cmu_ic_data[74], cmu_ic_data[75],
      cmu_ic_data[76], cmu_ic_data[77], cmu_ic_data[78], cmu_ic_data[79], cmu_ic_data[80],
      cmu_ic_data[81], cmu_ic_data[82], cmu_ic_data[83], cmu_ic_data[84], cmu_ic_data[85],
      cmu_ic_data[86], cmu_ic_data[87], cmu_ic_data[88], cmu_ic_data[89], cmu_ic_data[90],
      cmu_ic_data[91], cmu_ic_data[92], cmu_ic_data[93], cmu_ic_data[94], cmu_ic_data[95],
      cmu_ic_data[96], cmu_ic_data[97], cms_ic_modified_parity[2]
    )
    word3_reordered <= cat(
      cmu_ic_data[99], cmu_ic_data[100], cmu_ic_data[101], cmu_ic_data[102], cmu_ic_data[103],
      cmu_ic_data[104], cmu_ic_data[105], cmu_ic_data[106], cmu_ic_data[107], cmu_ic_data[108],
      cmu_ic_data[109], cmu_ic_data[110], cmu_ic_data[111], cmu_ic_data[112], cmu_ic_data[113],
      cmu_ic_data[114], cmu_ic_data[115], cmu_ic_data[116], cmu_ic_data[117], cmu_ic_data[118],
      cmu_ic_data[119], cmu_ic_data[120], cmu_ic_data[121], cmu_ic_data[122], cmu_ic_data[123],
      cmu_ic_data[124], cmu_ic_data[125], cmu_ic_data[126], cmu_ic_data[127], cmu_ic_data[128],
      cmu_ic_data[129], cmu_ic_data[130], cms_ic_modified_parity[3]
    )
    word6_reordered <= cat(
      cmu_ic_data[198], cmu_ic_data[199], cmu_ic_data[200], cmu_ic_data[201], cmu_ic_data[202],
      cmu_ic_data[203], cmu_ic_data[204], cmu_ic_data[205], cmu_ic_data[206], cmu_ic_data[207],
      cmu_ic_data[208], cmu_ic_data[209], cmu_ic_data[210], cmu_ic_data[211], cmu_ic_data[212],
      cmu_ic_data[213], cmu_ic_data[214], cmu_ic_data[215], cmu_ic_data[216], cmu_ic_data[217],
      cmu_ic_data[218], cmu_ic_data[219], cmu_ic_data[220], cmu_ic_data[221], cmu_ic_data[222],
      cmu_ic_data[223], cmu_ic_data[224], cmu_ic_data[225], cmu_ic_data[226], cmu_ic_data[227],
      cmu_ic_data[228], cmu_ic_data[229], cms_ic_modified_parity[6]
    )
    word7_reordered <= cat(
      cmu_ic_data[231], cmu_ic_data[232], cmu_ic_data[233], cmu_ic_data[234], cmu_ic_data[235],
      cmu_ic_data[236], cmu_ic_data[237], cmu_ic_data[238], cmu_ic_data[239], cmu_ic_data[240],
      cmu_ic_data[241], cmu_ic_data[242], cmu_ic_data[243], cmu_ic_data[244], cmu_ic_data[245],
      cmu_ic_data[246], cmu_ic_data[247], cmu_ic_data[248], cmu_ic_data[249], cmu_ic_data[250],
      cmu_ic_data[251], cmu_ic_data[252], cmu_ic_data[253], cmu_ic_data[254], cmu_ic_data[255],
      cmu_ic_data[256], cmu_ic_data[257], cmu_ic_data[258], cmu_ic_data[259], cmu_ic_data[260],
      cmu_ic_data[261], cmu_ic_data[262], cms_ic_modified_parity[7]
    )
    tte_ubit <= itc_tte_ubit
    itb_tte_p_c <= itb_tte_data[1]
    ftu_agd_dp_scanin <= scan_in
    ftu_ctx_dp_scanin <= ftu_agd_dp_scanout
    ftu_agc_ctl_scanin <= ftu_ctx_dp_scanout
    ftu_cms_ctl_scanin <= ftu_agc_ctl_scanout
    ftu_icd_cust_scanin <= ftu_cms_ctl_scanout
    hdr_scanin <= ftu_icd_cust_scanout
    ftu_ict_cust_scanin <= hdr_scanout
    ftu_icv_cust_scanin <= ftu_ict_cust_scanout
    ftu_itb_cust_scanin <= ftu_icv_cust_scanout
    ftu_itc_ctl_scanin <= ftu_itb_cust_scanout
    ftu_itd_dp_scanin <= ftu_itc_ctl_scanout
    ftu_ftp_ctl_scanin <= ftu_itd_dp_scanout
    ftu_tfc_ctl_scanin <= ftu_ftp_ctl_scanout
    ftu_byp_dp_scanin <= ftu_tfc_ctl_scanout
    ftu_asi_ctl_scanin <= ftu_byp_dp_scanout
    scan_out <= ftu_asi_ctl_scanout
    ftu_ctx_dp_wmr_scanin <= wmr_scan_in
    wmr_scan_out <= ftu_ctx_dp_wmr_scanout
    ftu_agd_dp_mbi_addr <= mbi_addr[5..0]
    ftu_agd_dp_tlu_trap_pc_0 <= tlu_trap_pc_0[47..2]
    ftu_agd_dp_tlu_trap_pc_1 <= tlu_trap_pc_1[47..2]
    ftu_agd_dp_itc_va <= cat(itd_tag[51..32], itd_tag[31..26], itd_tag[23..18], itd_tag[16..14])
    ftu_agd_dp_cmu_icache_invalidate_index <= cmu_icache_invalidate_index[5..1]
    agd_direct_map_rep_way <= ftu_agd_dp_agd_direct_map_rep_way
    agd_itlb_valid_f <= ftu_agd_dp_agd_itlb_valid_f
    agd_itlb_valid_fast_f <= ftu_agd_dp_agd_itlb_valid_fast_f
    agd_itlb_valid_dupl_f <= ftu_agd_dp_agd_itlb_valid_dupl_f
    ifu_agd_pc_bf <= ftu_agd_dp_ifu_agd_pc_bf
    agd_ict_index_bf <= ftu_agd_dp_agd_ict_index_bf
    agd_ic_index_bf <= ftu_agd_dp_agd_ic_index_bf
    agd_icv_windex_bf <= ftu_agd_dp_agd_icv_windex_bf
    ifu_agd_pc_f <= ftu_agd_dp_ifu_agd_pc_f
    agd_thr0_pc_4_2_f <= ftu_agd_dp_agd_thr0_pc_4_2_f
    agd_thr1_pc_4_2_f <= ftu_agd_dp_agd_thr1_pc_4_2_f
    agd_thr2_pc_4_2_f <= ftu_agd_dp_agd_thr2_pc_4_2_f
    agd_thr3_pc_4_2_f <= ftu_agd_dp_agd_thr3_pc_4_2_f
    agd_thr4_pc_4_2_f <= ftu_agd_dp_agd_thr4_pc_4_2_f
    agd_thr5_pc_4_2_f <= ftu_agd_dp_agd_thr5_pc_4_2_f
    agd_thr6_pc_4_2_f <= ftu_agd_dp_agd_thr6_pc_4_2_f
    agd_thr7_pc_4_2_f <= ftu_agd_dp_agd_thr7_pc_4_2_f
    agd_ict_wrtag_bf <= ftu_agd_dp_agd_ict_wrtag_bf
    agd_asi_bist_wrdata <= ftu_agd_dp_agd_asi_bist_wrdata
    agd_mbist_wdata_bf <= ftu_agd_dp_agd_mbist_wdata_bf
    agd_address0_m <= ftu_agd_dp_agd_address0_m
    agd_address1_m <= ftu_agd_dp_agd_address1_m
    ctx_curr_cntx_0_bf <= ftu_ctx_dp_ctx_curr_cntx_0_bf
    ctx_curr_cntx_1_bf <= ftu_ctx_dp_ctx_curr_cntx_1_bf
    ctx_cntx_0_to_write_bf <= ftu_ctx_dp_ctx_cntx_0_to_write_bf
    ctx_cntx_1_to_write_bf <= ftu_ctx_dp_ctx_cntx_1_to_write_bf
    ftu_agc_ctl_mbi_addr <= mbi_addr[8..6]
    ftu_agc_ctl_tlb_nfo <= itb_tte_data[5]
    ftu_agc_ctl_asi_vl_arr_data <= asi_wr_data[31..30]
    ftu_agc_ctl_asi_addr_bf <= asi_addr_bf[3..0]
    ftu_agc_ctl_itc_real_bf <= itd_tag[52]
    ftu_agc_ctl_fill_paddr_bit_5 <= cmu_fill_paddr[0]
    ftu_agc_ctl_inv_paddr_bit_5 <= cmu_icache_invalidate_index[0]
    ftu_agc_ctl_ftu_paddr_unq_39 <= ftu_paddr_unq[2]
    ftu_agc_ctl_itb_tte_tag_parity <= itb_tte_data[37]
    ftu_agc_ctl_tlb_pgsize <= cat(itb_tte_data[17], itb_tte_data[10], itb_tte_data[6])
    ftu_buffer_wr_en_f <= ftu_agc_ctl_ftu_buffer_wr_en_f
    agc_vl_data_c <= ftu_agc_ctl_agc_vl_data_c
    agc_asi_sel_word_c <= ftu_agc_ctl_agc_asi_sel_word_c
    agc_sel_tg_data_f <= ftu_agc_ctl_agc_sel_tg_data_f
    agc_word_en_bf <= ftu_agc_ctl_agc_word_en_bf
    agc_by_pass_update_lru_bf <= ftu_agc_ctl_agc_by_pass_update_lru_bf
    agc_invalidation_req_ff <= ftu_agc_ctl_agc_invalidation_req_ff
    ifu_ibuffer_write_c <= ftu_agc_ctl_ifu_ibuffer_write_c
    ftu_fetch_thr_c <= ftu_agc_ctl_ftu_fetch_thr_c
    ftu_excp_way_d <= ftu_agc_ctl_ftu_excp_way_d
    ftu_excp_tid_d <= ftu_agc_ctl_ftu_excp_tid_d
    agc_fill_wrway_bf <= ftu_agc_ctl_agc_fill_wrway_bf
    agc_sel_inv_index <= ftu_agc_ctl_agc_sel_inv_index
    ftu_instr_valid_c <= ftu_agc_ctl_ftu_instr_valid_c
    ftu_instr_exceptions_c <= ftu_agc_ctl_ftu_instr_exceptions_c
    agc_thr0_pcf_sel_bf <= ftu_agc_ctl_agc_thr0_pcf_sel_bf
    agc_thr1_pcf_sel_bf <= ftu_agc_ctl_agc_thr1_pcf_sel_bf
    agc_thr2_pcf_sel_bf <= ftu_agc_ctl_agc_thr2_pcf_sel_bf
    agc_thr3_pcf_sel_bf <= ftu_agc_ctl_agc_thr3_pcf_sel_bf
    agc_thr4_pcf_sel_bf <= ftu_agc_ctl_agc_thr4_pcf_sel_bf
    agc_thr5_pcf_sel_bf <= ftu_agc_ctl_agc_thr5_pcf_sel_bf
    agc_thr6_pcf_sel_bf <= ftu_agc_ctl_agc_thr6_pcf_sel_bf
    agc_thr7_pcf_sel_bf <= ftu_agc_ctl_agc_thr7_pcf_sel_bf
    agc_thr0_pcf_sel_last_bf <= ftu_agc_ctl_agc_thr0_pcf_sel_last_bf
    agc_thr1_pcf_sel_last_bf <= ftu_agc_ctl_agc_thr1_pcf_sel_last_bf
    agc_thr2_pcf_sel_last_bf <= ftu_agc_ctl_agc_thr2_pcf_sel_last_bf
    agc_thr3_pcf_sel_last_bf <= ftu_agc_ctl_agc_thr3_pcf_sel_last_bf
    agc_thr4_pcf_sel_last_bf <= ftu_agc_ctl_agc_thr4_pcf_sel_last_bf
    agc_thr5_pcf_sel_last_bf <= ftu_agc_ctl_agc_thr5_pcf_sel_last_bf
    agc_thr6_pcf_sel_last_bf <= ftu_agc_ctl_agc_thr6_pcf_sel_last_bf
    agc_thr7_pcf_sel_last_bf <= ftu_agc_ctl_agc_thr7_pcf_sel_last_bf
    agc_icv_wrdata_bf <= ftu_agc_ctl_agc_icv_wrdata_bf
    agc_icv_wren_bf <= ftu_agc_ctl_agc_icv_wren_bf
    ftu_ibu_redirect_bf <= ftu_agc_ctl_ftu_ibu_redirect_bf
    agc_pc_sel_for_c <= ftu_agc_ctl_agc_pc_sel_for_c
    agc_instr_bp_sel_c <= ftu_agc_ctl_agc_instr_bp_sel_c
    agc_thr0_byp_pc_update_bf <= ftu_agc_ctl_agc_thr0_byp_pc_update_bf
    agc_thr1_byp_pc_update_bf <= ftu_agc_ctl_agc_thr1_byp_pc_update_bf
    agc_thr2_byp_pc_update_bf <= ftu_agc_ctl_agc_thr2_byp_pc_update_bf
    agc_thr3_byp_pc_update_bf <= ftu_agc_ctl_agc_thr3_byp_pc_update_bf
    agc_thr4_byp_pc_update_bf <= ftu_agc_ctl_agc_thr4_byp_pc_update_bf
    agc_thr5_byp_pc_update_bf <= ftu_agc_ctl_agc_thr5_byp_pc_update_bf
    agc_thr6_byp_pc_update_bf <= ftu_agc_ctl_agc_thr6_byp_pc_update_bf
    agc_thr7_byp_pc_update_bf <= ftu_agc_ctl_agc_thr7_byp_pc_update_bf
    agc_thr0_cntx_0_sel <= ftu_agc_ctl_agc_thr0_cntx_0_sel
    agc_thr0_cntx_1_sel <= ftu_agc_ctl_agc_thr0_cntx_1_sel
    agc_thr1_cntx_0_sel <= ftu_agc_ctl_agc_thr1_cntx_0_sel
    agc_thr1_cntx_1_sel <= ftu_agc_ctl_agc_thr1_cntx_1_sel
    agc_thr2_cntx_0_sel <= ftu_agc_ctl_agc_thr2_cntx_0_sel
    agc_thr2_cntx_1_sel <= ftu_agc_ctl_agc_thr2_cntx_1_sel
    agc_thr3_cntx_0_sel <= ftu_agc_ctl_agc_thr3_cntx_0_sel
    agc_thr3_cntx_1_sel <= ftu_agc_ctl_agc_thr3_cntx_1_sel
    agc_thr4_cntx_0_sel <= ftu_agc_ctl_agc_thr4_cntx_0_sel
    agc_thr4_cntx_1_sel <= ftu_agc_ctl_agc_thr4_cntx_1_sel
    agc_thr5_cntx_0_sel <= ftu_agc_ctl_agc_thr5_cntx_0_sel
    agc_thr5_cntx_1_sel <= ftu_agc_ctl_agc_thr5_cntx_1_sel
    agc_thr6_cntx_0_sel <= ftu_agc_ctl_agc_thr6_cntx_0_sel
    agc_thr6_cntx_1_sel <= ftu_agc_ctl_agc_thr6_cntx_1_sel
    agc_thr7_cntx_0_sel <= ftu_agc_ctl_agc_thr7_cntx_0_sel
    agc_thr7_cntx_1_sel <= ftu_agc_ctl_agc_thr7_cntx_1_sel
    ftu_cms_ctl_cmu_ic_data_parity <= cat(
      cmu_ic_data[263], cmu_ic_data[230], cmu_ic_data[197], cmu_ic_data[164], cmu_ic_data[131],
      cmu_ic_data[98], cmu_ic_data[65], cmu_ic_data[32]
    )
    ftu_cms_ctl_itb_tte_cp_c <= itb_tte_data[3]
    ftu_rep_way <= ftu_cms_ctl_ftu_rep_way
    cms_ic_modified_parity <= ftu_cms_ctl_cms_ic_modified_parity
    ftu_icd_cust_red_en_in <= hdr_sram_rvalue[0].replicate(2)
    ftu_icd_cust_red_d_in <= hdr_sram_rvalue[5..1]
    ftu_icd_cust_cmu_ic_data <= cat(
      word7_reordered, word6_reordered, cms_ic_modified_parity[5], cmu_ic_data[196..165],
      cms_ic_modified_parity[4], cmu_ic_data[163..132], word3_reordered, word2_reordered,
      cms_ic_modified_parity[1], cmu_ic_data[64..33], cms_ic_modified_parity[0], cmu_ic_data[31..0]
    )
    icd_bus_0_instr_c <= ftu_icd_cust_icd_bus_0_instr_c
    icd_bus_1_instr_c <= ftu_icd_cust_icd_bus_1_instr_c
    red_en_unused <= ftu_icd_cust_red_en_out[1]
    hdr_sram_rvalue <= hdr_hdr_sram_rvalue
    hdr_sram_rid <= hdr_hdr_sram_rid
    ict_itlb_way_0_tag_f <= ftu_ict_cust_ict_itlb_way_0_tag_f
    ict_itlb_way_1_tag_f <= ftu_ict_cust_ict_itlb_way_1_tag_f
    ict_itlb_way_2_tag_f <= ftu_ict_cust_ict_itlb_way_2_tag_f
    ict_itlb_way_3_tag_f <= ftu_ict_cust_ict_itlb_way_3_tag_f
    ict_itlb_way_4_tag_f <= ftu_ict_cust_ict_itlb_way_4_tag_f
    ict_itlb_way_5_tag_f <= ftu_ict_cust_ict_itlb_way_5_tag_f
    ict_itlb_way_6_tag_f <= ftu_ict_cust_ict_itlb_way_6_tag_f
    ict_itlb_way_7_tag_f <= ftu_ict_cust_ict_itlb_way_7_tag_f
    ftu_icv_cust_rd_addr <= agd_ic_index_bf[8..4]
    icv_valid_f <= ftu_icv_cust_dout
    ftu_itb_cust_tte_tag <= cat(
      itd_tag[68..52], ifu_agd_pc_bf[47..22], itd_tag[24], ifu_agd_pc_bf[21..16],
      ifu_agd_pc_bf[15..13], itd_tag[12..0]
    )
    ftu_itb_cust_tte_page_size_mask <= cat(itd_tag[25], itd_tag[17], itd_tag[13])
    ftu_itb_cust_tlb_va <= ifu_agd_pc_bf[12..11]
    itb_icd_waysel_c <= ftu_itb_cust_cache_way_hit
    pa_unflopped_unused <= ftu_itb_cust_tlb_pgnum_crit
    ftu_paddr_unq <= ftu_itb_cust_tlb_pgnum[26..24]
    itb_tte_data <= ftu_itb_cust_tlb_tte_data
    itb_tte_tag <= ftu_itb_cust_tlb_tte_tag
    ftu_itc_ctl_tlu_trap_pc_0 <= tlu_trap_pc_0[37..35]
    ftu_itc_ctl_tlu_trap_pc_1 <= tlu_trap_pc_1[37..35]
    ftu_itc_ctl_mbi_wdata_6 <= mbi_wdata[6]
    ftu_itc_ctl_mbi_wdata_0 <= mbi_wdata[0]
    ftu_itc_ctl_tlu_trap_pc_0_45_43 <= tlu_trap_pc_0[45..43]
    ftu_itc_ctl_tlu_trap_pc_1_45_43 <= tlu_trap_pc_1[45..43]
    ftu_itc_ctl_lsu_asi_error_inject_b31 <= lsu_asi_error_inject[3]
    ftu_itc_ctl_lsu_asi_error_inject_b29 <= lsu_asi_error_inject[1]
    ftu_itc_ctl_lsu_asi_error_inject_b28 <= lsu_asi_error_inject[0]
    ftu_itc_ctl_asi_real_bf <= asi_addr_bf[1]
    ftu_itc_ctl_itb_tte_data_v_27_22 <= itb_tte_data[17]
    ftu_itc_ctl_itb_tte_data_v_21_16 <= itb_tte_data[10]
    itc_thr_to_write <= ftu_itc_ctl_itc_thr_to_write
    ftu_itd_dp_ifu_agd_pc_bf <= ifu_agd_pc_bf[47..13]
    ftu_itd_dp_asi_addr_bf <= asi_addr_bf[5..0]
    ftu_itd_dp_mbi_addr <= mbi_addr[5..0]
    itd_tag <= ftu_itd_dp_itd_tag
    itd_data <= ftu_itd_dp_itd_data
    itd_rw_index <= ftu_itd_dp_itd_rw_index
    ftu_ftp_ctl_mbi_cmpsel <= mbi_cmpsel[1..0]
    ftu_ftp_ctl_asi_sel_cntx_0 <= asi_addr_bf[7]
    ftu_ftp_ctl_ifu_agd_pc_f <= ifu_agd_pc_f[2..0]
    ftu_ftp_ctl_asi_addr_bf <= asi_addr_bf[2..0]
    ftu_ftp_ctl_lsu_ifu_pid_data <= lsu_ifu_ctxt_data[2..0]
    ftp_thr0_trprdpc_sel_bf <= ftu_ftp_ctl_ftp_thr0_trprdpc_sel_bf
    ftp_thr1_trprdpc_sel_bf <= ftu_ftp_ctl_ftp_thr1_trprdpc_sel_bf
    ftp_thr2_trprdpc_sel_bf <= ftu_ftp_ctl_ftp_thr2_trprdpc_sel_bf
    ftp_thr3_trprdpc_sel_bf <= ftu_ftp_ctl_ftp_thr3_trprdpc_sel_bf
    ftp_thr4_trprdpc_sel_bf <= ftu_ftp_ctl_ftp_thr4_trprdpc_sel_bf
    ftp_thr5_trprdpc_sel_bf <= ftu_ftp_ctl_ftp_thr5_trprdpc_sel_bf
    ftp_thr6_trprdpc_sel_bf <= ftu_ftp_ctl_ftp_thr6_trprdpc_sel_bf
    ftp_thr7_trprdpc_sel_bf <= ftu_ftp_ctl_ftp_thr7_trprdpc_sel_bf
    ftp_pc_sel_am <= ftu_ftp_ctl_ftp_pc_sel_am
    ftp_pc_sel_tag_part1 <= ftu_ftp_ctl_ftp_pc_sel_tag_part1
    ftp_pc_sel_tag_part2 <= ftu_ftp_ctl_ftp_pc_sel_tag_part2
    ftp_pc_sel_tag_pc_bot <= ftu_ftp_ctl_ftp_pc_sel_tag_pc_bot
    ftp_pc_sel_tag_pc_top <= ftu_ftp_ctl_ftp_pc_sel_tag_pc_top
    ftp_icaddr_sel_first_mux <= ftu_ftp_ctl_ftp_icaddr_sel_first_mux
    ftp_itb_fetch_thr_bf <= ftu_ftp_ctl_ftp_itb_fetch_thr_bf
    ftp_new_thr_sel_bf <= ftu_ftp_ctl_ftp_new_thr_sel_bf
    ftu_curr_fetch_thr_f <= ftu_ftp_ctl_ftu_curr_fetch_thr_f
    ftp_curr_fetch_thr_f <= ftu_ftp_ctl_ftp_curr_fetch_thr_f
    ftp_fetch_thr_q_f <= ftu_ftp_ctl_ftp_fetch_thr_q_f
    ftp_tid0_e <= ftu_ftp_ctl_ftp_tid0_e
    ftp_tid1_e <= ftu_ftp_ctl_ftp_tid1_e
    ftp_ict_data_sel_bf <= ftu_ftp_ctl_ftp_ict_data_sel_bf
    ftp_curr_pid_bf <= ftu_ftp_ctl_ftp_curr_pid_bf
    ftp_thr7_pid_data <= ftu_ftp_ctl_ftp_thr7_pid_data
    ftp_thr6_pid_data <= ftu_ftp_ctl_ftp_thr6_pid_data
    ftp_thr5_pid_data <= ftu_ftp_ctl_ftp_thr5_pid_data
    ftp_thr4_pid_data <= ftu_ftp_ctl_ftp_thr4_pid_data
    ftp_thr3_pid_data <= ftu_ftp_ctl_ftp_thr3_pid_data
    ftp_thr2_pid_data <= ftu_ftp_ctl_ftp_thr2_pid_data
    ftp_thr1_pid_data <= ftu_ftp_ctl_ftp_thr1_pid_data
    ftp_thr0_pid_data <= ftu_ftp_ctl_ftp_thr0_pid_data
    ftu_ifu_quiesce <= ftu_tfc_ctl_ftu_ifu_quiesce
    ftu_byp_dp_mbi_addr <= mbi_addr[5..0]
    ftu_byp_dp_ftu_paddr <= cat(ftu_cms_ctl_ftu_paddr, ftu_paddr_36_13)
    ftu_instr_0_c <= ftu_byp_dp_ftu_instr_0_c
    ftu_instr_1_c <= ftu_byp_dp_ftu_instr_1_c
    ftu_instr_2_c <= ftu_byp_dp_ftu_instr_2_c
    ftu_instr_3_c <= ftu_byp_dp_ftu_instr_3_c
    ic_rd_data <= ftu_byp_dp_ic_rd_data
    ic_dmo_rd_data <= ftu_byp_dp_ic_dmo_rd_data
    tg_rd_data <= ftu_byp_dp_tg_rd_data
    it_rd_data <= ftu_byp_dp_it_rd_data
    ict_itlb_way_0_tag_f_rep0 <= ftu_byp_dp_ict_itlb_way_0_tag_f_rep0
    ict_itlb_way_1_tag_f_rep0 <= ftu_byp_dp_ict_itlb_way_1_tag_f_rep0
    ict_itlb_way_2_tag_f_rep0 <= ftu_byp_dp_ict_itlb_way_2_tag_f_rep0
    ict_itlb_way_3_tag_f_rep0 <= ftu_byp_dp_ict_itlb_way_3_tag_f_rep0
    ict_itlb_way_4_tag_f_rep0 <= ftu_byp_dp_ict_itlb_way_4_tag_f_rep0
    ict_itlb_way_5_tag_f_rep0 <= ftu_byp_dp_ict_itlb_way_5_tag_f_rep0
    ict_itlb_way_6_tag_f_rep0 <= ftu_byp_dp_ict_itlb_way_6_tag_f_rep0
    ict_itlb_way_7_tag_f_rep0 <= ftu_byp_dp_ict_itlb_way_7_tag_f_rep0
    err_w0_8b_parity_f <= ftu_err_dp_err_w0_8b_parity_f
    err_w1_8b_parity_f <= ftu_err_dp_err_w1_8b_parity_f
    err_w2_8b_parity_f <= ftu_err_dp_err_w2_8b_parity_f
    err_w3_8b_parity_f <= ftu_err_dp_err_w3_8b_parity_f
    err_w4_8b_parity_f <= ftu_err_dp_err_w4_8b_parity_f
    err_w5_8b_parity_f <= ftu_err_dp_err_w5_8b_parity_f
    err_w6_8b_parity_f <= ftu_err_dp_err_w6_8b_parity_f
    err_w7_8b_parity_f <= ftu_err_dp_err_w7_8b_parity_f
    asi_wr_data <= ftu_asi_ctl_asi_wr_data
    asi_addr_bf <= ftu_asi_ctl_asi_addr_bf
    asi_way_bf <= ftu_asi_ctl_asi_way_bf
    asi_tid <= ftu_asi_ctl_asi_tid
    ifu_rngl_cdbus <= ftu_asi_ctl_ifu_rngl_cdbus
    ftu_paddr_36_13 <= ftu_itb_cust_tlb_pgnum[23..0]
    ftu_paddr <= cat(ftu_cms_ctl_ftu_paddr, ftu_paddr_36_13, ftu_agd_dp_ftu_paddr)
    icd_bus_2_instr_c_0_0 <= ftu_icd_cust_icd_bus_2_instr_c[32]
    icd_bus_2_instr_c_1_1 <= ftu_icd_cust_icd_bus_2_instr_c[31]
    icd_bus_2_instr_c_2_2 <= ftu_icd_cust_icd_bus_2_instr_c[30]
    icd_bus_2_instr_c_3_3 <= ftu_icd_cust_icd_bus_2_instr_c[29]
    icd_bus_2_instr_c_4_4 <= ftu_icd_cust_icd_bus_2_instr_c[28]
    icd_bus_2_instr_c_5_5 <= ftu_icd_cust_icd_bus_2_instr_c[27]
    icd_bus_2_instr_c_6_6 <= ftu_icd_cust_icd_bus_2_instr_c[26]
    icd_bus_2_instr_c_7_7 <= ftu_icd_cust_icd_bus_2_instr_c[25]
    icd_bus_2_instr_c_8_8 <= ftu_icd_cust_icd_bus_2_instr_c[24]
    icd_bus_2_instr_c_9_9 <= ftu_icd_cust_icd_bus_2_instr_c[23]
    icd_bus_2_instr_c_10_10 <= ftu_icd_cust_icd_bus_2_instr_c[22]
    icd_bus_2_instr_c_11_11 <= ftu_icd_cust_icd_bus_2_instr_c[21]
    icd_bus_2_instr_c_12_12 <= ftu_icd_cust_icd_bus_2_instr_c[20]
    icd_bus_2_instr_c_13_13 <= ftu_icd_cust_icd_bus_2_instr_c[19]
    icd_bus_2_instr_c_14_14 <= ftu_icd_cust_icd_bus_2_instr_c[18]
    icd_bus_2_instr_c_15_15 <= ftu_icd_cust_icd_bus_2_instr_c[17]
    icd_bus_2_instr_c_16_16 <= ftu_icd_cust_icd_bus_2_instr_c[16]
    icd_bus_2_instr_c_17_17 <= ftu_icd_cust_icd_bus_2_instr_c[15]
    icd_bus_2_instr_c_18_18 <= ftu_icd_cust_icd_bus_2_instr_c[14]
    icd_bus_2_instr_c_19_19 <= ftu_icd_cust_icd_bus_2_instr_c[13]
    icd_bus_2_instr_c_20_20 <= ftu_icd_cust_icd_bus_2_instr_c[12]
    icd_bus_2_instr_c_21_21 <= ftu_icd_cust_icd_bus_2_instr_c[11]
    icd_bus_2_instr_c_22_22 <= ftu_icd_cust_icd_bus_2_instr_c[10]
    icd_bus_2_instr_c_23_23 <= ftu_icd_cust_icd_bus_2_instr_c[9]
    icd_bus_2_instr_c_24_24 <= ftu_icd_cust_icd_bus_2_instr_c[8]
    icd_bus_2_instr_c_25_25 <= ftu_icd_cust_icd_bus_2_instr_c[7]
    icd_bus_2_instr_c_26_26 <= ftu_icd_cust_icd_bus_2_instr_c[6]
    icd_bus_2_instr_c_27_27 <= ftu_icd_cust_icd_bus_2_instr_c[5]
    icd_bus_2_instr_c_28_28 <= ftu_icd_cust_icd_bus_2_instr_c[4]
    icd_bus_2_instr_c_29_29 <= ftu_icd_cust_icd_bus_2_instr_c[3]
    icd_bus_2_instr_c_30_30 <= ftu_icd_cust_icd_bus_2_instr_c[2]
    icd_bus_2_instr_c_31_31 <= ftu_icd_cust_icd_bus_2_instr_c[1]
    icd_bus_2_instr_c_32_32 <= ftu_icd_cust_icd_bus_2_instr_c[0]
    icd_bus_2_instr_c <= cat(
      icd_bus_2_instr_c_32_32, icd_bus_2_instr_c_31_31, icd_bus_2_instr_c_30_30,
      icd_bus_2_instr_c_29_29, icd_bus_2_instr_c_28_28, icd_bus_2_instr_c_27_27,
      icd_bus_2_instr_c_26_26, icd_bus_2_instr_c_25_25, icd_bus_2_instr_c_24_24,
      icd_bus_2_instr_c_23_23, icd_bus_2_instr_c_22_22, icd_bus_2_instr_c_21_21,
      icd_bus_2_instr_c_20_20, icd_bus_2_instr_c_19_19, icd_bus_2_instr_c_18_18,
      icd_bus_2_instr_c_17_17, icd_bus_2_instr_c_16_16, icd_bus_2_instr_c_15_15,
      icd_bus_2_instr_c_14_14, icd_bus_2_instr_c_13_13, icd_bus_2_instr_c_12_12,
      icd_bus_2_instr_c_11_11, icd_bus_2_instr_c_10_10, icd_bus_2_instr_c_9_9, icd_bus_2_instr_c_8_8,
      icd_bus_2_instr_c_7_7, icd_bus_2_instr_c_6_6, icd_bus_2_instr_c_5_5, icd_bus_2_instr_c_4_4,
      icd_bus_2_instr_c_3_3, icd_bus_2_instr_c_2_2, icd_bus_2_instr_c_1_1, icd_bus_2_instr_c_0_0
    )
    icd_bus_3_instr_c_0_0 <= ftu_icd_cust_icd_bus_3_instr_c[32]
    icd_bus_3_instr_c_1_1 <= ftu_icd_cust_icd_bus_3_instr_c[31]
    icd_bus_3_instr_c_2_2 <= ftu_icd_cust_icd_bus_3_instr_c[30]
    icd_bus_3_instr_c_3_3 <= ftu_icd_cust_icd_bus_3_instr_c[29]
    icd_bus_3_instr_c_4_4 <= ftu_icd_cust_icd_bus_3_instr_c[28]
    icd_bus_3_instr_c_5_5 <= ftu_icd_cust_icd_bus_3_instr_c[27]
    icd_bus_3_instr_c_6_6 <= ftu_icd_cust_icd_bus_3_instr_c[26]
    icd_bus_3_instr_c_7_7 <= ftu_icd_cust_icd_bus_3_instr_c[25]
    icd_bus_3_instr_c_8_8 <= ftu_icd_cust_icd_bus_3_instr_c[24]
    icd_bus_3_instr_c_9_9 <= ftu_icd_cust_icd_bus_3_instr_c[23]
    icd_bus_3_instr_c_10_10 <= ftu_icd_cust_icd_bus_3_instr_c[22]
    icd_bus_3_instr_c_11_11 <= ftu_icd_cust_icd_bus_3_instr_c[21]
    icd_bus_3_instr_c_12_12 <= ftu_icd_cust_icd_bus_3_instr_c[20]
    icd_bus_3_instr_c_13_13 <= ftu_icd_cust_icd_bus_3_instr_c[19]
    icd_bus_3_instr_c_14_14 <= ftu_icd_cust_icd_bus_3_instr_c[18]
    icd_bus_3_instr_c_15_15 <= ftu_icd_cust_icd_bus_3_instr_c[17]
    icd_bus_3_instr_c_16_16 <= ftu_icd_cust_icd_bus_3_instr_c[16]
    icd_bus_3_instr_c_17_17 <= ftu_icd_cust_icd_bus_3_instr_c[15]
    icd_bus_3_instr_c_18_18 <= ftu_icd_cust_icd_bus_3_instr_c[14]
    icd_bus_3_instr_c_19_19 <= ftu_icd_cust_icd_bus_3_instr_c[13]
    icd_bus_3_instr_c_20_20 <= ftu_icd_cust_icd_bus_3_instr_c[12]
    icd_bus_3_instr_c_21_21 <= ftu_icd_cust_icd_bus_3_instr_c[11]
    icd_bus_3_instr_c_22_22 <= ftu_icd_cust_icd_bus_3_instr_c[10]
    icd_bus_3_instr_c_23_23 <= ftu_icd_cust_icd_bus_3_instr_c[9]
    icd_bus_3_instr_c_24_24 <= ftu_icd_cust_icd_bus_3_instr_c[8]
    icd_bus_3_instr_c_25_25 <= ftu_icd_cust_icd_bus_3_instr_c[7]
    icd_bus_3_instr_c_26_26 <= ftu_icd_cust_icd_bus_3_instr_c[6]
    icd_bus_3_instr_c_27_27 <= ftu_icd_cust_icd_bus_3_instr_c[5]
    icd_bus_3_instr_c_28_28 <= ftu_icd_cust_icd_bus_3_instr_c[4]
    icd_bus_3_instr_c_29_29 <= ftu_icd_cust_icd_bus_3_instr_c[3]
    icd_bus_3_instr_c_30_30 <= ftu_icd_cust_icd_bus_3_instr_c[2]
    icd_bus_3_instr_c_31_31 <= ftu_icd_cust_icd_bus_3_instr_c[1]
    icd_bus_3_instr_c_32_32 <= ftu_icd_cust_icd_bus_3_instr_c[0]
    icd_bus_3_instr_c <= cat(
      icd_bus_3_instr_c_32_32, icd_bus_3_instr_c_31_31, icd_bus_3_instr_c_30_30,
      icd_bus_3_instr_c_29_29, icd_bus_3_instr_c_28_28, icd_bus_3_instr_c_27_27,
      icd_bus_3_instr_c_26_26, icd_bus_3_instr_c_25_25, icd_bus_3_instr_c_24_24,
      icd_bus_3_instr_c_23_23, icd_bus_3_instr_c_22_22, icd_bus_3_instr_c_21_21,
      icd_bus_3_instr_c_20_20, icd_bus_3_instr_c_19_19, icd_bus_3_instr_c_18_18,
      icd_bus_3_instr_c_17_17, icd_bus_3_instr_c_16_16, icd_bus_3_instr_c_15_15,
      icd_bus_3_instr_c_14_14, icd_bus_3_instr_c_13_13, icd_bus_3_instr_c_12_12,
      icd_bus_3_instr_c_11_11, icd_bus_3_instr_c_10_10, icd_bus_3_instr_c_9_9, icd_bus_3_instr_c_8_8,
      icd_bus_3_instr_c_7_7, icd_bus_3_instr_c_6_6, icd_bus_3_instr_c_5_5, icd_bus_3_instr_c_4_4,
      icd_bus_3_instr_c_3_3, icd_bus_3_instr_c_2_2, icd_bus_3_instr_c_1_1, icd_bus_3_instr_c_0_0
    )
    sram_hdr_read_data_0_0 <= ftu_icd_cust_red_en_out[0]
    sram_hdr_read_data <= cat(ftu_icd_cust_red_d_out, sram_hdr_read_data_0_0)
  end
end
