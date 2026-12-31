# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_ftu_ftp_ctl.v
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

# design/sys/iop/spc/ifu/rtl/ifu_ftu_ftp_ctl.v:35 (fixed configuration)
class IfuFtuFtpCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_ftu_ftp_ctl"
  end

  input :tcu_scan_en
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :spc_core_running_status, width: 8
  input :tlu_pstate_am, width: 8
  input :tlu_flush_ifu, width: 8
  input :tlu_itlb_bypass, width: 8
  input :tlu_trap_0_tid, width: 2
  input :tlu_trap_1_tid, width: 2
  input :tlu_trap_pc_0_valid
  input :tlu_trap_pc_1_valid
  input :dec_br_taken_e, width: 2
  input :dec_valid_e, width: 2
  input :dec_tid0_d, width: 2
  input :dec_tid1_d, width: 2
  input :itc_demap_next
  input :mbi_run
  input :mbi_itb_cam_en_pre
  input :mbi_cmpsel, width: 2
  input :mbi_ict_read_en
  input :mbi_ict_write_en
  input :mbi_icd_read_en
  input :mbi_icd_write_en
  input :mbi_icv_read_en
  input :mbi_icv_write_en
  input :cmu_thr0_data_ready
  input :cmu_thr1_data_ready
  input :cmu_thr2_data_ready
  input :cmu_thr3_data_ready
  input :cmu_thr4_data_ready
  input :cmu_thr5_data_ready
  input :cmu_thr6_data_ready
  input :cmu_thr7_data_ready
  input :tsm_thr0_ignore_by_pass
  input :tsm_thr1_ignore_by_pass
  input :tsm_thr2_ignore_by_pass
  input :tsm_thr3_ignore_by_pass
  input :tsm_thr4_ignore_by_pass
  input :tsm_thr5_ignore_by_pass
  input :tsm_thr6_ignore_by_pass
  input :tsm_thr7_ignore_by_pass
  input :dec_load_flush_w, width: 2
  input :tsm_thr0_ready_hp_bf_in
  input :tsm_thr1_ready_hp_bf_in
  input :tsm_thr2_ready_hp_bf_in
  input :tsm_thr3_ready_hp_bf_in
  input :tsm_thr4_ready_hp_bf_in
  input :tsm_thr5_ready_hp_bf_in
  input :tsm_thr6_ready_hp_bf_in
  input :tsm_thr7_ready_hp_bf_in
  input :tsm_thr0_fill_rdy0
  input :tsm_thr1_fill_rdy0
  input :tsm_thr2_fill_rdy0
  input :tsm_thr3_fill_rdy0
  input :tsm_thr4_fill_rdy0
  input :tsm_thr5_fill_rdy0
  input :tsm_thr6_fill_rdy0
  input :tsm_thr7_fill_rdy0
  input :cmu_icache_invalidate
  input :cmu_any_un_cacheable
  input :cmu_any_data_ready
  input :ibu_empty, width: 8
  input :ibu_room_4ormore, width: 8
  input :agc_by_pass_update_lru_bf, width: 8
  input :agc_invalidation_req_ff, width: 8
  input :agc_kill_fetch_cv_c
  input :agc_thr0_micro_flush_unq_c
  input :agc_thr1_micro_flush_unq_c
  input :agc_thr2_micro_flush_unq_c
  input :agc_thr3_micro_flush_unq_c
  input :agc_thr4_micro_flush_unq_c
  input :agc_thr5_micro_flush_unq_c
  input :agc_thr6_micro_flush_unq_c
  input :agc_thr7_micro_flush_unq_c
  input :agc_thr0_sf_valid_f
  input :agc_thr1_sf_valid_f
  input :agc_thr2_sf_valid_f
  input :agc_thr3_sf_valid_f
  input :agc_thr4_sf_valid_f
  input :agc_thr5_sf_valid_f
  input :agc_thr6_sf_valid_f
  input :agc_thr7_sf_valid_f
  input :asi_sel_cntx_0
  input :asi_ic_wr_req
  input :asi_ic_rd_req
  input :asi_tg_wr_req
  input :asi_tg_rd_req
  input :asi_itd_rd_req
  input :asi_itt_rd_req
  input :asi_ith_det_req
  input :asi_tid, width: 3
  input :agd_address0_m, width: 3
  input :agd_address1_m, width: 3
  input :agd_thr0_pc_4_2_f, width: 3
  input :agd_thr1_pc_4_2_f, width: 3
  input :agd_thr2_pc_4_2_f, width: 3
  input :agd_thr3_pc_4_2_f, width: 3
  input :agd_thr4_pc_4_2_f, width: 3
  input :agd_thr5_pc_4_2_f, width: 3
  input :agd_thr6_pc_4_2_f, width: 3
  input :agd_thr7_pc_4_2_f, width: 3
  input :ifu_agd_pc_f, width: 3
  input :asi_addr_bf, width: 3
  input :lsu_ifu_ftu_pmen
  input :lsu_ic_pmen
  input :lsu_ifu_wr_pid
  input :lsu_ifu_tid_w, width: 3
  input :lsu_ifu_pid_data, width: 3
  output :ftp_asi_rd_done
  output :ftp_asi_wr_done
  output :ftp_reset_fill_wait
  output :ftp_ic_rd_req_bf
  output :ftp_ic_wr_ps_en_bf
  output :ftp_ic_wr_req_bf
  output :ftp_tg_rd_req_bf
  output :ftp_tg_wr_req_bf
  output :ftp_iv_rd_req_bf
  output :ftp_itt_rd_req_bf
  output :ftp_itd_rd_req_bf
  output :ftp_itlb_cam_vld_bf
  output :ftp_itlb_cam_vld_f
  output :ftp_ith_det_req_bf
  output :ftp_itlb_probe_req_l
  output :ftp_sel_icv_mbist_addr
  output :ftp_sel_mbist_itb_cycle0
  output :ftp_sel_mbist_itb_cycle1
  output :ftp_sel_mbist_itb_cycle2
  output :ftp_sel_mbist_itb_cycle3
  output :ftp_sel_itlb_tag_cntx0_c
  output :ftp_sel_itlb_tag_cntx1_c
  output :ftp_sel_itlb_data_c
  output :ftp_sel_itlb_pa_c
  output :ftp_asi_mbist_access_bf
  output :ftp_asi_it_rd_done
  output :ftp_asi_ic_rd_done
  output :ftp_asi_ic_wr_done
  output :ftp_asi_tg_rd_done
  output :ftp_asi_tg_wr_done
  output :ftp_asi_tg_wr_req_hold
  output :ftp_thr0_room_is_less_t_3
  output :ftp_thr1_room_is_less_t_3
  output :ftp_thr2_room_is_less_t_3
  output :ftp_thr3_room_is_less_t_3
  output :ftp_thr4_room_is_less_t_3
  output :ftp_thr5_room_is_less_t_3
  output :ftp_thr6_room_is_less_t_3
  output :ftp_thr7_room_is_less_t_3
  output :ftp_thr0_go_to_sf_wait
  output :ftp_thr1_go_to_sf_wait
  output :ftp_thr2_go_to_sf_wait
  output :ftp_thr3_go_to_sf_wait
  output :ftp_thr4_go_to_sf_wait
  output :ftp_thr5_go_to_sf_wait
  output :ftp_thr6_go_to_sf_wait
  output :ftp_thr7_go_to_sf_wait
  output :ftp_thr0_trprdpc_sel_bf, width: 3
  output :ftp_thr1_trprdpc_sel_bf, width: 3
  output :ftp_thr2_trprdpc_sel_bf, width: 3
  output :ftp_thr3_trprdpc_sel_bf, width: 3
  output :ftp_thr4_trprdpc_sel_bf, width: 3
  output :ftp_thr5_trprdpc_sel_bf, width: 3
  output :ftp_thr6_trprdpc_sel_bf, width: 3
  output :ftp_thr7_trprdpc_sel_bf, width: 3
  output :ftp_thr0_sel_br_bf
  output :ftp_thr1_sel_br_bf
  output :ftp_thr2_sel_br_bf
  output :ftp_thr3_sel_br_bf
  output :ftp_thr4_sel_br_bf
  output :ftp_thr5_sel_br_bf
  output :ftp_thr6_sel_br_bf
  output :ftp_thr7_sel_br_bf
  output :ftp_icd_quad_0_en_bf
  output :ftp_icd_quad_1_en_bf
  output :ftp_icd_quad_2_en_bf
  output :ftp_icd_quad_3_en_bf
  output :ftp_tg_clk_en
  output :ftp_pc_sel_am, width: 6
  output :ftp_pc_sel_tag_part1, width: 3
  output :ftp_pc_sel_tag_part2, width: 4
  output :ftp_pc_sel_tag_pc_bot, width: 2
  output :ftp_pc_sel_tag_pc_top, width: 2
  output :ftp_icaddr_sel_first_mux, width: 5
  output :ftp_itb_fetch_thr_bf, width: 8
  output :ftp_new_thr_sel_bf, width: 8
  output :ftu_curr_fetch_thr_f, width: 8
  output :ftp_curr_fetch_thr_f, width: 8
  output :ftp_fetch_thr_q_f, width: 8
  output :ftp_tid0_e, width: 2
  output :ftp_tid1_e, width: 2
  output :ftp_fetch_v_f
  output :ftp_fill_req_q_bf
  output :ftp_mbi_icd_read_en_bf
  output :ftp_mbi_ict_read_en_bf
  output :ftp_ict_data_sel_bf, width: 3
  output :ftp_any_thr_clken
  output :scan_out
  output :ftp_curr_pid_bf, width: 3
  output :ftp_thr7_pid_data, width: 3
  output :ftp_thr6_pid_data, width: 3
  output :ftp_thr5_pid_data, width: 3
  output :ftp_thr4_pid_data, width: 3
  output :ftp_thr3_pid_data, width: 3
  output :ftp_thr2_pid_data, width: 3
  output :ftp_thr1_pid_data, width: 3
  output :ftp_thr0_pid_data, width: 3

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :l1clk
  wire :l1clk_pm1
  wire :br_reg_scanin
  wire :br_reg_scanout
  wire :br0_matches_curr
  wire :br1_matches_curr
  wire :dec_br_taken_m, width: 2
  wire :dec_valid_m, width: 2
  wire :br0_matches_curr_f
  wire :br1_matches_curr_f
  wire :br_taken_ff, width: 2
  wire :tlu_flush_ifu_req_scanin
  wire :tlu_flush_ifu_req_scanout
  wire :ftp_tlu_flush_f, width: 8
  wire :br_tid_reg_scanin
  wire :br_tid_reg_scanout
  wire :tid1_m, width: 2
  wire :tid0_m, width: 2
  wire :tid1_b, width: 2
  wire :tid0_b, width: 2
  wire :next_tid_dec_b, width: 8
  wire :tid_dec_w_reg_scanin
  wire :tid_dec_w_reg_scanout
  wire :tid_dec_w, width: 8
  wire :ftp_any_thread_ready
  wire :ready_hp_bf, width: 8
  wire :fpick, width: 8
  wire :hp_pick, width: 8
  wire :ftp_curr_fetch_thr_bf, width: 8
  wire :next_ith_det_thr_id, width: 8
  wire :ith_det_thr_id, width: 8
  wire :it_rd_req_done_f
  wire :tid_bf_reg_scanin
  wire :tid_bf_reg_scanout
  wire :ftp_itb_fetch_thr_dup_bf, width: 8
  wire :top_hp_ready, width: 4
  wire :enabled_threads, width: 8
  wire :bot_hp_ready, width: 4
  wire :top_hp_pickready
  wire :bot_hp_pickready
  wire :hp_pickready
  wire :bot_hp_pick, width: 4
  wire :bot_lru, width: 8
  wire :top_hp_pick, width: 4
  wire :top_lru, width: 8
  wire :sel_top_hp
  wire :favor_top
  wire :top_fpick, width: 4
  wire :bot_fpick, width: 4
  wire :ntop_lru, width: 8
  wire :ntop_lru_in, width: 8
  wire :top_lruf_scanin
  wire :top_lruf_scanout
  wire :top_lru_out, width: 8
  wire :nbot_lru, width: 8
  wire :nbot_lru_in, width: 8
  wire :bot_lruf_scanin
  wire :bot_lruf_scanout
  wire :bot_lru_out, width: 8
  wire :set_favor_top
  wire :reset_favor_top
  wire :next_favor_top
  wire :favor_top_reg_scanin
  wire :favor_top_reg_scanout
  wire :next_curr_fetch_f_bf, width: 8
  wire :curr_fetch_thr_f_reg_scanin
  wire :curr_fetch_thr_f_reg_scanout
  wire :curr_fetch_thr_c_reg_scanin
  wire :curr_fetch_thr_c_reg_scanout
  wire :ftp_curr_fetch_thr_c, width: 8
  wire :ftp_fetch_v_dup_f
  wire :next_ftp_fill_req_q
  wire :inv_line_reg_scanin
  wire :inv_line_reg_scanout
  wire :inv_line_bf
  wire :next_fill_req
  wire :fill_req_bf_reg_scanin
  wire :fill_req_bf_reg_scanout
  wire :ftp_fill_req_bf
  wire :asi_rd_request
  wire :next_rd_is_first
  wire :wr_request_pending
  wire :rd_request_pending
  wire :asi_rd_is_first
  wire :rd_is_first_reg_scanin
  wire :rd_is_first_reg_scanout
  wire :asi_wr_request
  wire :next_wr_request_pending
  wire :asi_wr_done_in
  wire :next_rd_request_pending
  wire :wr_request_pending_reg_scanin
  wire :wr_request_pending_reg_scanout
  wire :asi_rd_ok
  wire :asi_wr_ok
  wire :next_ic_wr_req
  wire :ic_wr_req_ff
  wire :ic_wr_req_ff_reg_scanin
  wire :ic_wr_req_ff_reg_scanout
  wire :next_ic_rd_req
  wire :ic_rd_req_ff
  wire :ic_rd_req_ff_reg_scanin
  wire :ic_rd_req_ff_reg_scanout
  wire :next_tg_wr_req
  wire :tg_wr_req_ff
  wire :tg_wr_req_ff_reg_scanin
  wire :tg_wr_req_ff_reg_scanout
  wire :next_tg_rd_req
  wire :tg_rd_req_ff
  wire :tg_rd_req_ff_reg_scanin
  wire :tg_rd_req_ff_reg_scanout
  wire :next_itt_rd_req
  wire :itt_rd_req_ff
  wire :reload
  wire :reload_last
  wire :itt_rd_req_ff_reg_scanin
  wire :itt_rd_req_ff_reg_scanout
  wire :next_itd_rd_req
  wire :itd_rd_req_ff
  wire :itd_rd_req_ff_reg_scanin
  wire :itd_rd_req_ff_reg_scanout
  wire :next_ith_det_req
  wire :ith_det_req_ff
  wire :ith_det_req_ff_reg_scanin
  wire :ith_det_req_ff_reg_scanout
  wire :next_itlb_probe_req_l
  wire :itlb_probe_l_reg_scanin
  wire :itlb_probe_l_reg_scanout
  wire :fill_req_bf_q_reg_scanin
  wire :fill_req_bf_q_reg_scanout
  wire :mbist_in_reg_scanin
  wire :mbist_in_reg_scanout
  wire :ftp_itb_cam_en_1
  wire :mbi_run_bf
  wire :mbi_icd_write_en_bf
  wire :mbi_ict_write_en_bf
  wire :mbi_cmpsel_bf, width: 2
  wire :ftp_mbi_icv_read_en_bf
  wire :ftp_mbi_icv_write_en_bf
  wire :ftp_itb_cam_en_2
  wire :ftp_fetch_v_bf
  wire :ifu_ic_pmen
  wire :ftp_bypass_bf
  wire :itlb_cam_vld_reg_scanin
  wire :itlb_cam_vld_reg_scanout
  wire :itlb_bypass_lat_scanin
  wire :itlb_bypass_lat_scanout
  wire :itlb_bypass, width: 8
  wire :pre_bypass_bf, width: 8
  wire :ic_rd_req_done_in
  wire :ic_rd_done_f_reg_scanin
  wire :ic_rd_done_f_reg_scanout
  wire :ic_rd_req_done_f
  wire :ic_rd_done_c_reg_scanin
  wire :ic_rd_done_c_reg_scanout
  wire :ic_rd_req_done_c
  wire :ic_rd_done_p_reg_scanin
  wire :ic_rd_done_p_reg_scanout
  wire :ic_rd_req_done_p
  wire :ic_wr_req_done_in
  wire :ic_wr_done_f_reg_scanin
  wire :ic_wr_done_f_reg_scanout
  wire :ic_wr_req_done_f
  wire :tg_rd_req_done_in
  wire :tg_rd_done_f_reg_scanin
  wire :tg_rd_done_f_reg_scanout
  wire :tg_rd_req_done_f
  wire :tg_rd_done_c_reg_scanin
  wire :tg_rd_done_c_reg_scanout
  wire :tg_rd_req_done_c
  wire :tg_wr_req_done_in
  wire :tg_wr_done_f_reg_scanin
  wire :tg_wr_done_f_reg_scanout
  wire :tg_wr_req_done_f
  wire :it_rd_req_done_in
  wire :it_rd_done_f_reg_scanin
  wire :it_rd_done_f_reg_scanout
  wire :it_rd_done_c_reg_scanin
  wire :it_rd_done_c_reg_scanout
  wire :it_rd_req_done_c
  wire :asi_rd_done_in
  wire :ftp_asi_it_rd_done_p
  wire :asi_rd_done_reg_scanin
  wire :asi_rd_done_reg_scanout
  wire :asi_wr_done_reg_scanin
  wire :asi_wr_done_reg_scanout
  wire :asi_it_rd_done_reg_scanin
  wire :asi_it_rd_done_reg_scanout
  wire :next_sel_mbist_itb_cycle0
  wire :next_sel_mbist_itb_cycle1
  wire :next_sel_mbist_itb_cycle2
  wire :next_sel_mbist_itb_cycle3
  wire :next_sel_itlb_tag
  wire :itlb_sel_tag_f_reg_scanin
  wire :itlb_sel_tag_f_reg_scanout
  wire :ftp_sel_itlb_tag_f
  wire :next_sel_itlb_data
  wire :itlb_sel_data_f_reg_scanin
  wire :itlb_sel_data_f_reg_scanout
  wire :ftp_sel_itlb_data_f
  wire :next_sel_itlb_pa
  wire :itlb_sel_pa_f_reg_scanin
  wire :itlb_sel_pa_f_reg_scanout
  wire :ftp_sel_itlb_pa_f
  wire :sel_itlb_tag_cntx0_f
  wire :sel_itlb_tag_cntx1_f
  wire :itlb_sel_c_reg_scanin
  wire :itlb_sel_c_reg_scanout
  wire :trap_thread_g0, width: 4
  wire :trap_thread_g1, width: 4
  wire :thr0_trap_pcaddr_is_valid_bf
  wire :thr1_trap_pcaddr_is_valid_bf
  wire :thr2_trap_pcaddr_is_valid_bf
  wire :thr3_trap_pcaddr_is_valid_bf
  wire :thr4_trap_pcaddr_is_valid_bf
  wire :thr5_trap_pcaddr_is_valid_bf
  wire :thr6_trap_pcaddr_is_valid_bf
  wire :thr7_trap_pcaddr_is_valid_bf
  wire :load_flush_w, width: 8
  wire :thr0_red_no_br_bf
  wire :thr1_red_no_br_bf
  wire :thr2_red_no_br_bf
  wire :thr3_red_no_br_bf
  wire :thr4_red_no_br_bf
  wire :thr5_red_no_br_bf
  wire :thr6_red_no_br_bf
  wire :thr7_red_no_br_bf
  wire :thrx_redirect_reg_scanin
  wire :thrx_redirect_reg_scanout
  wire :thr7_redirect_part_bf
  wire :thr6_redirect_part_bf
  wire :thr5_redirect_part_bf
  wire :thr4_redirect_part_bf
  wire :thr3_redirect_part_bf
  wire :thr2_redirect_part_bf
  wire :thr1_redirect_part_bf
  wire :thr0_redirect_part_bf
  wire :thr0_redirect_bf
  wire :thr0_br_taken_ff
  wire :thr1_redirect_bf
  wire :thr1_br_taken_ff
  wire :thr2_redirect_bf
  wire :thr2_br_taken_ff
  wire :thr3_redirect_bf
  wire :thr3_br_taken_ff
  wire :thr4_redirect_bf
  wire :thr4_br_taken_ff
  wire :thr5_redirect_bf
  wire :thr5_br_taken_ff
  wire :thr6_redirect_bf
  wire :thr6_br_taken_ff
  wire :thr7_redirect_bf
  wire :thr7_br_taken_ff
  wire :kill_fetch_fv_bf
  wire :next_fetch_fv_unq_bf
  wire :fetch_v_f_reg_scanin
  wire :fetch_v_f_reg_scanout
  wire :ftp_fetch_v_unq_f
  wire :fetch_v_f_dup_reg_scanin
  wire :fetch_v_f_dup_reg_scanout
  wire :ftp_fetch_v_unq_dup_f
  wire :br_redirect_disqual
  wire :br_redirect_dup_disqual
  wire :next_fetch_v_c_f
  wire :fetch_v_c_reg_scanin
  wire :fetch_v_c_reg_scanout
  wire :ftp_fetch_v_c_unq
  wire :ftp_fetch_v_c
  wire :next_enabled_thread, width: 8
  wire :enabled_thr_reg_scanin
  wire :enabled_thr_reg_scanout
  wire :ifu_ftu_pmen
  wire :br_room_reset, width: 8
  wire :ftp_thr0_fetch_v_wo_br_bf
  wire :thr0_by_pass_2_cycles_at_c
  wire :ftp_thr1_fetch_v_wo_br_bf
  wire :thr1_by_pass_2_cycles_at_c
  wire :ftp_thr2_fetch_v_wo_br_bf
  wire :thr2_by_pass_2_cycles_at_c
  wire :ftp_thr3_fetch_v_wo_br_bf
  wire :thr3_by_pass_2_cycles_at_c
  wire :ftp_thr4_fetch_v_wo_br_bf
  wire :thr4_by_pass_2_cycles_at_c
  wire :ftp_thr5_fetch_v_wo_br_bf
  wire :thr5_by_pass_2_cycles_at_c
  wire :ftp_thr6_fetch_v_wo_br_bf
  wire :thr6_by_pass_2_cycles_at_c
  wire :ftp_thr7_fetch_v_wo_br_bf
  wire :thr7_by_pass_2_cycles_at_c
  wire :ftp_thr0_fetch_v_f
  wire :thr0_by_pass_next_cycle_at_c
  wire :ftp_thr1_fetch_v_f
  wire :thr1_by_pass_next_cycle_at_c
  wire :ftp_thr2_fetch_v_f
  wire :thr2_by_pass_next_cycle_at_c
  wire :ftp_thr3_fetch_v_f
  wire :thr3_by_pass_next_cycle_at_c
  wire :ftp_thr4_fetch_v_f
  wire :thr4_by_pass_next_cycle_at_c
  wire :ftp_thr5_fetch_v_f
  wire :thr5_by_pass_next_cycle_at_c
  wire :ftp_thr6_fetch_v_f
  wire :thr6_by_pass_next_cycle_at_c
  wire :ftp_thr7_fetch_v_f
  wire :thr7_by_pass_next_cycle_at_c
  wire :ftp_thr0_fetch_v_c
  wire :thr0_by_pass_is_at_c
  wire :ftp_thr1_fetch_v_c
  wire :thr1_by_pass_is_at_c
  wire :ftp_thr2_fetch_v_c
  wire :thr2_by_pass_is_at_c
  wire :ftp_thr3_fetch_v_c
  wire :thr3_by_pass_is_at_c
  wire :ftp_thr4_fetch_v_c
  wire :thr4_by_pass_is_at_c
  wire :ftp_thr5_fetch_v_c
  wire :thr5_by_pass_is_at_c
  wire :ftp_thr6_fetch_v_c
  wire :thr6_by_pass_is_at_c
  wire :ftp_thr7_fetch_v_c
  wire :thr7_by_pass_is_at_c
  wire :thr0_is_empty_c
  wire :thr1_is_empty_c
  wire :thr2_is_empty_c
  wire :thr3_is_empty_c
  wire :thr4_is_empty_c
  wire :thr5_is_empty_c
  wire :thr6_is_empty_c
  wire :thr7_is_empty_c
  wire :thr0_room_4ormore
  wire :thr1_room_4ormore
  wire :thr2_room_4ormore
  wire :thr3_room_4ormore
  wire :thr4_room_4ormore
  wire :thr5_room_4ormore
  wire :thr6_room_4ormore
  wire :thr7_room_4ormore
  wire :ready_hp_in, width: 8
  wire :tsm_thr0_ready_hp_bf
  wire :tsm_thr1_ready_hp_bf
  wire :tsm_thr2_ready_hp_bf
  wire :tsm_thr3_ready_hp_bf
  wire :tsm_thr4_ready_hp_bf
  wire :tsm_thr5_ready_hp_bf
  wire :tsm_thr6_ready_hp_bf
  wire :tsm_thr7_ready_hp_bf
  wire :ftp_unused, width: 8
  wire :ready_fp_reg_scanin
  wire :ready_fp_reg_scanout
  wire :next_by_pass_sel_bbf, width: 8
  wire :cmu_fill_byp_thread_reg_scanin
  wire :cmu_fill_byp_thread_reg_scanout
  wire :by_pass_sel_bf, width: 8
  wire :by_pass_sel_f_reg_scanin
  wire :by_pass_sel_f_reg_scanout
  wire :by_pass_sel_f, width: 8
  wire :by_pass_sel_c_reg_scanin
  wire :by_pass_sel_c_reg_scanout
  wire :by_pass_sel_c, width: 8
  wire :thr0_kill_by_pass_bbf
  wire :thr1_kill_by_pass_bbf
  wire :thr2_kill_by_pass_bbf
  wire :thr3_kill_by_pass_bbf
  wire :thr4_kill_by_pass_bbf
  wire :thr5_kill_by_pass_bbf
  wire :thr6_kill_by_pass_bbf
  wire :thr7_kill_by_pass_bbf
  wire :byp_valid_in
  wire :byp_valid_reg_scanin
  wire :byp_valid_reg_scanout
  wire :ftp_byp_valid
  wire :thrx_kill_by_pass_reg_scanin
  wire :thrx_kill_by_pass_reg_scanout
  wire :thr7_kill_by_pass_bf
  wire :thr6_kill_by_pass_bf
  wire :thr5_kill_by_pass_bf
  wire :thr4_kill_by_pass_bf
  wire :thr3_kill_by_pass_bf
  wire :thr2_kill_by_pass_bf
  wire :thr1_kill_by_pass_bf
  wire :thr0_kill_by_pass_bf
  wire :kill2_by_pass_bf
  wire :bypass_thread_killed
  wire :by_pass_valid_bf
  wire :prev_by_pass_at_cycle_1
  wire :cycle_2_by_pass_ok_f
  wire :cycle_3_by_pass_ok_c
  wire :prev_by_pass_at_cycle_2
  wire :cycle_3_by_pass_ok_f
  wire :cycle_2_by_pass_ok_bf
  wire :cycle_3_by_pass_ok_bf
  wire :cycle_2_by_pass_f_reg_scanin
  wire :cycle_2_by_pass_f_reg_scanout
  wire :cycle_3_by_pass_f_reg_scanin
  wire :cycle_3_by_pass_f_reg_scanout
  wire :cycle_3_by_pass_c_reg_scanin
  wire :cycle_3_by_pass_c_reg_scanout
  wire :by_pass_v_f_reg_scanin
  wire :by_pass_v_f_reg_scanout
  wire :by_pass_valid_unq_f
  wire :by_pass_valid_f
  wire :bypass_thread_redirected_p_f
  wire :bypass_thread_redirected_f
  wire :next_by_pass_c_valid
  wire :by_pass_v_c_reg_scanin
  wire :by_pass_v_c_reg_scanout
  wire :by_pass_valid_c
  wire :sel_by_pass_cycle_2_int_f
  wire :sel_by_pass_cycle_3_int_c
  wire :thr0_by_pass_valid_bf
  wire :thr1_by_pass_valid_bf
  wire :thr2_by_pass_valid_bf
  wire :thr3_by_pass_valid_bf
  wire :thr4_by_pass_valid_bf
  wire :thr5_by_pass_valid_bf
  wire :thr6_by_pass_valid_bf
  wire :thr7_by_pass_valid_bf
  wire :thr0_by_pass_valid_f
  wire :thr1_by_pass_valid_f
  wire :thr2_by_pass_valid_f
  wire :thr3_by_pass_valid_f
  wire :thr4_by_pass_valid_f
  wire :thr5_by_pass_valid_f
  wire :thr6_by_pass_valid_f
  wire :thr7_by_pass_valid_f
  wire :thr0_by_pass_valid_c
  wire :thr1_by_pass_valid_c
  wire :thr2_by_pass_valid_c
  wire :thr3_by_pass_valid_c
  wire :thr4_by_pass_valid_c
  wire :thr5_by_pass_valid_c
  wire :thr6_by_pass_valid_c
  wire :thr7_by_pass_valid_c
  wire :thr0_by_pass_cycle_2_bf
  wire :thr0_by_pass_cycle_3_f
  wire :thr1_by_pass_cycle_2_bf
  wire :thr1_by_pass_cycle_3_f
  wire :thr2_by_pass_cycle_2_bf
  wire :thr2_by_pass_cycle_3_f
  wire :thr3_by_pass_cycle_2_bf
  wire :thr3_by_pass_cycle_3_f
  wire :thr4_by_pass_cycle_2_bf
  wire :thr4_by_pass_cycle_3_f
  wire :thr5_by_pass_cycle_2_bf
  wire :thr5_by_pass_cycle_3_f
  wire :thr6_by_pass_cycle_2_bf
  wire :thr6_by_pass_cycle_3_f
  wire :thr7_by_pass_cycle_2_bf
  wire :thr7_by_pass_cycle_3_f
  wire :fetch_same_thr_again_bf
  wire :ftp_curr_pstate_am_bf_
  wire :select_itc_va
  wire :sel_am_5
  wire :next_pstate_am_, width: 8
  wire :pstate_am_reg_scanin
  wire :pstate_am_reg_scanout
  wire :ftp_pstate_am_bf_, width: 8
  wire :reload_in
  wire :reload_latch_scanin
  wire :reload_latch_scanout
  wire :next_ftp_ith_det_req_bf
  wire :next_select_itc_va
  wire :next_sel_am_5
  wire :pre_sel_am_reg_scanin
  wire :pre_sel_am_reg_scanout
  wire :next_thr0_pid_data, width: 3
  wire :thr0_pid_data, width: 3
  wire :next_thr1_pid_data, width: 3
  wire :thr1_pid_data, width: 3
  wire :next_thr2_pid_data, width: 3
  wire :thr2_pid_data, width: 3
  wire :next_thr3_pid_data, width: 3
  wire :thr3_pid_data, width: 3
  wire :next_thr4_pid_data, width: 3
  wire :thr4_pid_data, width: 3
  wire :next_thr5_pid_data, width: 3
  wire :thr5_pid_data, width: 3
  wire :next_thr6_pid_data, width: 3
  wire :thr6_pid_data, width: 3
  wire :next_thr7_pid_data, width: 3
  wire :thr7_pid_data, width: 3
  wire :thr0_pid_reg_scanin
  wire :thr0_pid_reg_scanout
  wire :thr1_pid_reg_scanin
  wire :thr1_pid_reg_scanout
  wire :thr2_pid_reg_scanin
  wire :thr2_pid_reg_scanout
  wire :thr3_pid_reg_scanin
  wire :thr3_pid_reg_scanout
  wire :thr4_pid_reg_scanin
  wire :thr4_pid_reg_scanout
  wire :thr5_pid_reg_scanin
  wire :thr5_pid_reg_scanout
  wire :thr6_pid_reg_scanin
  wire :thr6_pid_reg_scanout
  wire :thr7_pid_reg_scanin
  wire :thr7_pid_reg_scanout
  wire :invalidation_req_f
  wire :spares_scanin
  wire :spares_scanout
  wire :curr_thr_pc_bf, width: 3
  wire :ic_pwr_sel_index, width: 3
  wire :thr0_pc_muxed_f, width: 3
  wire :thr1_pc_muxed_f, width: 3
  wire :thr2_pc_muxed_f, width: 3
  wire :thr3_pc_muxed_f, width: 3
  wire :thr4_pc_muxed_f, width: 3
  wire :thr5_pc_muxed_f, width: 3
  wire :thr6_pc_muxed_f, width: 3
  wire :thr7_pc_muxed_f, width: 3
  wire :new_thr_pc_bf, width: 3
  wire :ic_index_bf, width: 3
  wire :se
  wire :vss
  wire :vdd
  wire :clkgen_l1en
  wire :br_reg_din, width: 6
  wire :br_reg_dout, width: 6
  wire :tlu_flush_ifu_req_dout, width: 8
  wire :br_tid_reg_din, width: 12
  wire :br_tid_reg_dout, width: 12
  wire :tid_dec_w_reg_dout, width: 8
  wire :tid_bf_reg_dout, width: 8
  wire :top_lruf_dout, width: 8
  wire :bot_lruf_dout, width: 8
  wire :curr_fetch_thr_f_reg_dout, width: 8
  wire :curr_fetch_thr_c_reg_dout, width: 8
  wire :wr_request_pending_reg_din, width: 2
  wire :wr_request_pending_reg_dout, width: 2
  wire :mbist_in_reg_din, width: 11
  wire :mbist_in_reg_dout, width: 11
  wire :itlb_bypass_lat_dout, width: 8
  wire :itlb_sel_tag_f_reg_din, width: 5
  wire :itlb_sel_tag_f_reg_dout, width: 5
  wire :itlb_sel_c_reg_din, width: 4
  wire :itlb_sel_c_reg_dout, width: 4
  wire :thrx_redirect_reg_din, width: 8
  wire :thrx_redirect_reg_dout, width: 8
  wire :enabled_thr_reg_din, width: 10
  wire :enabled_thr_reg_dout, width: 10
  wire :ready_fp_reg_dout, width: 8
  wire :cmu_fill_byp_thread_reg_dout, width: 8
  wire :by_pass_sel_f_reg_dout, width: 8
  wire :by_pass_sel_c_reg_dout, width: 8
  wire :thrx_kill_by_pass_reg_din, width: 8
  wire :thrx_kill_by_pass_reg_dout, width: 8
  wire :pstate_am_reg_dout, width: 8
  wire :reload_latch_din, width: 2
  wire :reload_latch_dout, width: 2
  wire :pre_sel_am_reg_din, width: 2
  wire :pre_sel_am_reg_dout, width: 2
  wire :thr0_pid_reg_dout, width: 3
  wire :thr1_pid_reg_dout, width: 3
  wire :thr2_pid_reg_dout, width: 3
  wire :thr3_pid_reg_dout, width: 3
  wire :thr4_pid_reg_dout, width: 3
  wire :thr5_pid_reg_dout, width: 3
  wire :thr6_pid_reg_dout, width: 3
  wire :thr7_pid_reg_dout, width: 3
  wire :br_taken_ff_0_0
  wire :br_taken_ff_1_1
  wire :next_tid_dec_b_0_0
  wire :next_tid_dec_b_1_1
  wire :next_tid_dec_b_2_2
  wire :next_tid_dec_b_3_3
  wire :next_tid_dec_b_4_4
  wire :next_tid_dec_b_5_5
  wire :next_tid_dec_b_6_6
  wire :next_tid_dec_b_7_7
  wire :ftp_new_thr_sel_bf_0_0
  wire :ftp_new_thr_sel_bf_7_1, width: 7
  wire :next_ith_det_thr_id_0_0
  wire :next_ith_det_thr_id_1_1
  wire :next_ith_det_thr_id_2_2
  wire :next_ith_det_thr_id_3_3
  wire :next_ith_det_thr_id_4_4
  wire :next_ith_det_thr_id_5_5
  wire :next_ith_det_thr_id_6_6
  wire :next_ith_det_thr_id_7_7
  wire :bot_hp_pick_0_0
  wire :bot_hp_pick_1_1
  wire :bot_hp_pick_2_2
  wire :bot_hp_pick_3_3
  wire :top_hp_pick_0_0
  wire :top_hp_pick_1_1
  wire :top_hp_pick_2_2
  wire :top_hp_pick_3_3
  wire :ntop_lru_0_0
  wire :ntop_lru_1_1
  wire :ntop_lru_2_2
  wire :ntop_lru_3_3
  wire :ntop_lru_4_4
  wire :ntop_lru_5_5
  wire :ntop_lru_6_6
  wire :ntop_lru_7_7
  wire :nbot_lru_0_0
  wire :nbot_lru_1_1
  wire :nbot_lru_2_2
  wire :nbot_lru_3_3
  wire :nbot_lru_4_4
  wire :nbot_lru_5_5
  wire :nbot_lru_6_6
  wire :nbot_lru_7_7
  wire :ftp_fetch_thr_q_f_0_0
  wire :ftp_fetch_thr_q_f_1_1
  wire :ftp_fetch_thr_q_f_2_2
  wire :ftp_fetch_thr_q_f_3_3
  wire :ftp_fetch_thr_q_f_4_4
  wire :ftp_fetch_thr_q_f_5_5
  wire :ftp_fetch_thr_q_f_6_6
  wire :ftp_fetch_thr_q_f_7_7
  wire :ftp_ict_data_sel_bf_0_0
  wire :ftp_ict_data_sel_bf_1_1
  wire :trap_thread_g0_0_0
  wire :trap_thread_g0_1_1
  wire :trap_thread_g0_2_2
  wire :trap_thread_g0_3_3
  wire :trap_thread_g1_0_0
  wire :trap_thread_g1_1_1
  wire :trap_thread_g1_2_2
  wire :trap_thread_g1_3_3
  wire :load_flush_w_0_0
  wire :load_flush_w_1_1
  wire :load_flush_w_2_2
  wire :load_flush_w_3_3
  wire :load_flush_w_4_4
  wire :load_flush_w_5_5
  wire :load_flush_w_6_6
  wire :load_flush_w_7_7
  wire :ftp_thr0_trprdpc_sel_bf_1_1
  wire :ftp_thr0_trprdpc_sel_bf_2_2
  wire :ftp_thr1_trprdpc_sel_bf_1_1
  wire :ftp_thr1_trprdpc_sel_bf_2_2
  wire :ftp_thr2_trprdpc_sel_bf_1_1
  wire :ftp_thr2_trprdpc_sel_bf_2_2
  wire :ftp_thr3_trprdpc_sel_bf_1_1
  wire :ftp_thr3_trprdpc_sel_bf_2_2
  wire :ftp_thr4_trprdpc_sel_bf_1_1
  wire :ftp_thr4_trprdpc_sel_bf_2_2
  wire :ftp_thr5_trprdpc_sel_bf_1_1
  wire :ftp_thr5_trprdpc_sel_bf_2_2
  wire :ftp_thr6_trprdpc_sel_bf_1_1
  wire :ftp_thr6_trprdpc_sel_bf_2_2
  wire :ftp_thr7_trprdpc_sel_bf_1_1
  wire :ftp_thr7_trprdpc_sel_bf_2_2
  wire :br_room_reset_0_0
  wire :br_room_reset_1_1
  wire :br_room_reset_2_2
  wire :br_room_reset_3_3
  wire :br_room_reset_4_4
  wire :br_room_reset_5_5
  wire :br_room_reset_6_6
  wire :br_room_reset_7_7
  wire :ready_hp_in_0_0
  wire :ready_hp_in_1_1
  wire :ready_hp_in_2_2
  wire :ready_hp_in_3_3
  wire :ready_hp_in_4_4
  wire :ready_hp_in_5_5
  wire :ready_hp_in_6_6
  wire :ready_hp_in_7_7
  wire :ftp_pc_sel_am_0_0
  wire :ftp_pc_sel_am_1_1
  wire :ftp_pc_sel_am_2_2
  wire :ftp_pc_sel_am_3_3
  wire :ftp_pc_sel_am_4_4
  wire :ftp_pc_sel_am_5_5
  wire :ftp_pc_sel_tag_part1_0_0
  wire :ftp_pc_sel_tag_part1_1_1
  wire :ftp_pc_sel_tag_part1_2_2
  wire :ftp_pc_sel_tag_part2_0_0
  wire :ftp_pc_sel_tag_part2_1_1
  wire :ftp_pc_sel_tag_part2_2_2
  wire :ftp_pc_sel_tag_part2_3_3
  wire :ftp_pc_sel_tag_pc_bot_0_0
  wire :ftp_pc_sel_tag_pc_bot_1_1
  wire :ftp_pc_sel_tag_pc_top_0_0
  wire :ftp_pc_sel_tag_pc_top_1_1
  wire :ftp_icaddr_sel_first_mux_0_0
  wire :ftp_icaddr_sel_first_mux_1_1
  wire :ftp_icaddr_sel_first_mux_2_2
  wire :ftp_icaddr_sel_first_mux_3_3
  wire :curr_thr_pc_bf_0_0
  wire :curr_thr_pc_bf_1_1
  wire :curr_thr_pc_bf_2_2
  wire :ic_pwr_sel_index_0_0
  wire :ic_pwr_sel_index_1_1
  wire :ic_pwr_sel_index_2_2

  instance :clkgen, IfuFtuFtpCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :clkgen_pm, IfuFtuFtpCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen_pm, :l2clk]
  port :ftp_any_thr_clken => [:clkgen_pm, :l1en]
  port :pce_ov => [:clkgen_pm, :pce_ov]
  port :stop => [:clkgen_pm, :stop]
  port :se => [:clkgen_pm, :se]
  port [:clkgen_pm, :l1clk] => :l1clk_pm1

  instance :br_reg, IfuFtuFtpCtlMsffCtlMacroWidth6
  port :br_reg_din => [:br_reg, :din]
  port :l1clk_pm1 => [:br_reg, :l1clk]
  port :br_reg_scanin => [:br_reg, :scan_in]
  port :siclk => [:br_reg, :siclk]
  port :soclk => [:br_reg, :soclk]
  port [:br_reg, :dout] => :br_reg_dout
  port [:br_reg, :scan_out] => :br_reg_scanout

  instance :tlu_flush_ifu_req, IfuFtuFtpCtlMsffCtlMacroWidth8
  port :tlu_flush_ifu => [:tlu_flush_ifu_req, :din]
  port :l1clk => [:tlu_flush_ifu_req, :l1clk]
  port :tlu_flush_ifu_req_scanin => [:tlu_flush_ifu_req, :scan_in]
  port :siclk => [:tlu_flush_ifu_req, :siclk]
  port :soclk => [:tlu_flush_ifu_req, :soclk]
  port [:tlu_flush_ifu_req, :dout] => :tlu_flush_ifu_req_dout
  port [:tlu_flush_ifu_req, :scan_out] => :tlu_flush_ifu_req_scanout

  instance :br_tid_reg, IfuFtuFtpCtlMsffCtlMacroWidth12
  port :br_tid_reg_din => [:br_tid_reg, :din]
  port :l1clk_pm1 => [:br_tid_reg, :l1clk]
  port :br_tid_reg_scanin => [:br_tid_reg, :scan_in]
  port :siclk => [:br_tid_reg, :siclk]
  port :soclk => [:br_tid_reg, :soclk]
  port [:br_tid_reg, :dout] => :br_tid_reg_dout
  port [:br_tid_reg, :scan_out] => :br_tid_reg_scanout

  instance :tid_dec_w_reg, IfuFtuFtpCtlMsffCtlMacroWidth8
  port :next_tid_dec_b => [:tid_dec_w_reg, :din]
  port :l1clk => [:tid_dec_w_reg, :l1clk]
  port :tid_dec_w_reg_scanin => [:tid_dec_w_reg, :scan_in]
  port :siclk => [:tid_dec_w_reg, :siclk]
  port :soclk => [:tid_dec_w_reg, :soclk]
  port [:tid_dec_w_reg, :dout] => :tid_dec_w_reg_dout
  port [:tid_dec_w_reg, :scan_out] => :tid_dec_w_reg_scanout

  instance :tid_bf_reg, IfuFtuFtpCtlMsffCtlMacroWidth8
  port :next_ith_det_thr_id => [:tid_bf_reg, :din]
  port :l1clk => [:tid_bf_reg, :l1clk]
  port :tid_bf_reg_scanin => [:tid_bf_reg, :scan_in]
  port :siclk => [:tid_bf_reg, :siclk]
  port :soclk => [:tid_bf_reg, :soclk]
  port [:tid_bf_reg, :dout] => :tid_bf_reg_dout
  port [:tid_bf_reg, :scan_out] => :tid_bf_reg_scanout

  instance :top_lruf, IfuFtuFtpCtlMsffCtlMacroWidth8
  port :ntop_lru_in => [:top_lruf, :din]
  port :l1clk_pm1 => [:top_lruf, :l1clk]
  port :top_lruf_scanin => [:top_lruf, :scan_in]
  port :siclk => [:top_lruf, :siclk]
  port :soclk => [:top_lruf, :soclk]
  port [:top_lruf, :dout] => :top_lruf_dout
  port [:top_lruf, :scan_out] => :top_lruf_scanout

  instance :bot_lruf, IfuFtuFtpCtlMsffCtlMacroWidth8
  port :nbot_lru_in => [:bot_lruf, :din]
  port :l1clk_pm1 => [:bot_lruf, :l1clk]
  port :bot_lruf_scanin => [:bot_lruf, :scan_in]
  port :siclk => [:bot_lruf, :siclk]
  port :soclk => [:bot_lruf, :soclk]
  port [:bot_lruf, :dout] => :bot_lruf_dout
  port [:bot_lruf, :scan_out] => :bot_lruf_scanout

  instance :favor_top_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :next_favor_top => [:favor_top_reg, :din]
  port :l1clk_pm1 => [:favor_top_reg, :l1clk]
  port :favor_top_reg_scanin => [:favor_top_reg, :scan_in]
  port :siclk => [:favor_top_reg, :siclk]
  port :soclk => [:favor_top_reg, :soclk]
  port [:favor_top_reg, :dout] => :favor_top
  port [:favor_top_reg, :scan_out] => :favor_top_reg_scanout

  instance :curr_fetch_thr_f_reg, IfuFtuFtpCtlMsffCtlMacroWidth8
  port :next_curr_fetch_f_bf => [:curr_fetch_thr_f_reg, :din]
  port :l1clk_pm1 => [:curr_fetch_thr_f_reg, :l1clk]
  port :curr_fetch_thr_f_reg_scanin => [:curr_fetch_thr_f_reg, :scan_in]
  port :siclk => [:curr_fetch_thr_f_reg, :siclk]
  port :soclk => [:curr_fetch_thr_f_reg, :soclk]
  port [:curr_fetch_thr_f_reg, :dout] => :curr_fetch_thr_f_reg_dout
  port [:curr_fetch_thr_f_reg, :scan_out] => :curr_fetch_thr_f_reg_scanout

  instance :curr_fetch_thr_c_reg, IfuFtuFtpCtlMsffCtlMacroWidth8
  port :ftp_curr_fetch_thr_f => [:curr_fetch_thr_c_reg, :din]
  port :l1clk => [:curr_fetch_thr_c_reg, :l1clk]
  port :curr_fetch_thr_c_reg_scanin => [:curr_fetch_thr_c_reg, :scan_in]
  port :siclk => [:curr_fetch_thr_c_reg, :siclk]
  port :soclk => [:curr_fetch_thr_c_reg, :soclk]
  port [:curr_fetch_thr_c_reg, :dout] => :curr_fetch_thr_c_reg_dout
  port [:curr_fetch_thr_c_reg, :scan_out] => :curr_fetch_thr_c_reg_scanout

  instance :inv_line_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :cmu_icache_invalidate => [:inv_line_reg, :din]
  port :l1clk => [:inv_line_reg, :l1clk]
  port :inv_line_reg_scanin => [:inv_line_reg, :scan_in]
  port :siclk => [:inv_line_reg, :siclk]
  port :soclk => [:inv_line_reg, :soclk]
  port [:inv_line_reg, :dout] => :inv_line_bf
  port [:inv_line_reg, :scan_out] => :inv_line_reg_scanout

  instance :fill_req_bf_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :next_fill_req => [:fill_req_bf_reg, :din]
  port :l1clk => [:fill_req_bf_reg, :l1clk]
  port :fill_req_bf_reg_scanin => [:fill_req_bf_reg, :scan_in]
  port :siclk => [:fill_req_bf_reg, :siclk]
  port :soclk => [:fill_req_bf_reg, :soclk]
  port [:fill_req_bf_reg, :dout] => :ftp_fill_req_bf
  port [:fill_req_bf_reg, :scan_out] => :fill_req_bf_reg_scanout

  instance :rd_is_first_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :next_rd_is_first => [:rd_is_first_reg, :din]
  port :l1clk => [:rd_is_first_reg, :l1clk]
  port :rd_is_first_reg_scanin => [:rd_is_first_reg, :scan_in]
  port :siclk => [:rd_is_first_reg, :siclk]
  port :soclk => [:rd_is_first_reg, :soclk]
  port [:rd_is_first_reg, :dout] => :asi_rd_is_first
  port [:rd_is_first_reg, :scan_out] => :rd_is_first_reg_scanout

  instance :wr_request_pending_reg, IfuFtuFtpCtlMsffCtlMacroWidth2
  port :wr_request_pending_reg_din => [:wr_request_pending_reg, :din]
  port :l1clk => [:wr_request_pending_reg, :l1clk]
  port :wr_request_pending_reg_scanin => [:wr_request_pending_reg, :scan_in]
  port :siclk => [:wr_request_pending_reg, :siclk]
  port :soclk => [:wr_request_pending_reg, :soclk]
  port [:wr_request_pending_reg, :dout] => :wr_request_pending_reg_dout
  port [:wr_request_pending_reg, :scan_out] => :wr_request_pending_reg_scanout

  instance :ic_wr_req_ff_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :next_ic_wr_req => [:ic_wr_req_ff_reg, :din]
  port :l1clk => [:ic_wr_req_ff_reg, :l1clk]
  port :ic_wr_req_ff_reg_scanin => [:ic_wr_req_ff_reg, :scan_in]
  port :siclk => [:ic_wr_req_ff_reg, :siclk]
  port :soclk => [:ic_wr_req_ff_reg, :soclk]
  port [:ic_wr_req_ff_reg, :dout] => :ic_wr_req_ff
  port [:ic_wr_req_ff_reg, :scan_out] => :ic_wr_req_ff_reg_scanout

  instance :ic_rd_req_ff_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :next_ic_rd_req => [:ic_rd_req_ff_reg, :din]
  port :l1clk => [:ic_rd_req_ff_reg, :l1clk]
  port :ic_rd_req_ff_reg_scanin => [:ic_rd_req_ff_reg, :scan_in]
  port :siclk => [:ic_rd_req_ff_reg, :siclk]
  port :soclk => [:ic_rd_req_ff_reg, :soclk]
  port [:ic_rd_req_ff_reg, :dout] => :ic_rd_req_ff
  port [:ic_rd_req_ff_reg, :scan_out] => :ic_rd_req_ff_reg_scanout

  instance :tg_wr_req_ff_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :next_tg_wr_req => [:tg_wr_req_ff_reg, :din]
  port :l1clk => [:tg_wr_req_ff_reg, :l1clk]
  port :tg_wr_req_ff_reg_scanin => [:tg_wr_req_ff_reg, :scan_in]
  port :siclk => [:tg_wr_req_ff_reg, :siclk]
  port :soclk => [:tg_wr_req_ff_reg, :soclk]
  port [:tg_wr_req_ff_reg, :dout] => :tg_wr_req_ff
  port [:tg_wr_req_ff_reg, :scan_out] => :tg_wr_req_ff_reg_scanout

  instance :tg_rd_req_ff_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :next_tg_rd_req => [:tg_rd_req_ff_reg, :din]
  port :l1clk_pm1 => [:tg_rd_req_ff_reg, :l1clk]
  port :tg_rd_req_ff_reg_scanin => [:tg_rd_req_ff_reg, :scan_in]
  port :siclk => [:tg_rd_req_ff_reg, :siclk]
  port :soclk => [:tg_rd_req_ff_reg, :soclk]
  port [:tg_rd_req_ff_reg, :dout] => :tg_rd_req_ff
  port [:tg_rd_req_ff_reg, :scan_out] => :tg_rd_req_ff_reg_scanout

  instance :itt_rd_req_ff_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :next_itt_rd_req => [:itt_rd_req_ff_reg, :din]
  port :l1clk_pm1 => [:itt_rd_req_ff_reg, :l1clk]
  port :itt_rd_req_ff_reg_scanin => [:itt_rd_req_ff_reg, :scan_in]
  port :siclk => [:itt_rd_req_ff_reg, :siclk]
  port :soclk => [:itt_rd_req_ff_reg, :soclk]
  port [:itt_rd_req_ff_reg, :dout] => :itt_rd_req_ff
  port [:itt_rd_req_ff_reg, :scan_out] => :itt_rd_req_ff_reg_scanout

  instance :itd_rd_req_ff_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :next_itd_rd_req => [:itd_rd_req_ff_reg, :din]
  port :l1clk_pm1 => [:itd_rd_req_ff_reg, :l1clk]
  port :itd_rd_req_ff_reg_scanin => [:itd_rd_req_ff_reg, :scan_in]
  port :siclk => [:itd_rd_req_ff_reg, :siclk]
  port :soclk => [:itd_rd_req_ff_reg, :soclk]
  port [:itd_rd_req_ff_reg, :dout] => :itd_rd_req_ff
  port [:itd_rd_req_ff_reg, :scan_out] => :itd_rd_req_ff_reg_scanout

  instance :ith_det_req_ff_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :next_ith_det_req => [:ith_det_req_ff_reg, :din]
  port :l1clk_pm1 => [:ith_det_req_ff_reg, :l1clk]
  port :ith_det_req_ff_reg_scanin => [:ith_det_req_ff_reg, :scan_in]
  port :siclk => [:ith_det_req_ff_reg, :siclk]
  port :soclk => [:ith_det_req_ff_reg, :soclk]
  port [:ith_det_req_ff_reg, :dout] => :ith_det_req_ff
  port [:ith_det_req_ff_reg, :scan_out] => :ith_det_req_ff_reg_scanout

  instance :itlb_probe_l_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :next_itlb_probe_req_l => [:itlb_probe_l_reg, :din]
  port :l1clk_pm1 => [:itlb_probe_l_reg, :l1clk]
  port :itlb_probe_l_reg_scanin => [:itlb_probe_l_reg, :scan_in]
  port :siclk => [:itlb_probe_l_reg, :siclk]
  port :soclk => [:itlb_probe_l_reg, :soclk]
  port [:itlb_probe_l_reg, :dout] => :ftp_itlb_probe_req_l
  port [:itlb_probe_l_reg, :scan_out] => :itlb_probe_l_reg_scanout

  instance :fill_req_bf_q_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :next_ftp_fill_req_q => [:fill_req_bf_q_reg, :din]
  port :l1clk_pm1 => [:fill_req_bf_q_reg, :l1clk]
  port :fill_req_bf_q_reg_scanin => [:fill_req_bf_q_reg, :scan_in]
  port :siclk => [:fill_req_bf_q_reg, :siclk]
  port :soclk => [:fill_req_bf_q_reg, :soclk]
  port [:fill_req_bf_q_reg, :dout] => :ftp_fill_req_q_bf
  port [:fill_req_bf_q_reg, :scan_out] => :fill_req_bf_q_reg_scanout

  instance :mbist_in_reg, IfuFtuFtpCtlMsffCtlMacroWidth11
  port :mbist_in_reg_din => [:mbist_in_reg, :din]
  port :l1clk => [:mbist_in_reg, :l1clk]
  port :mbist_in_reg_scanin => [:mbist_in_reg, :scan_in]
  port :siclk => [:mbist_in_reg, :siclk]
  port :soclk => [:mbist_in_reg, :soclk]
  port [:mbist_in_reg, :dout] => :mbist_in_reg_dout
  port [:mbist_in_reg, :scan_out] => :mbist_in_reg_scanout

  instance :itlb_cam_vld_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :ftp_itlb_cam_vld_bf => [:itlb_cam_vld_reg, :din]
  port :l1clk => [:itlb_cam_vld_reg, :l1clk]
  port :itlb_cam_vld_reg_scanin => [:itlb_cam_vld_reg, :scan_in]
  port :siclk => [:itlb_cam_vld_reg, :siclk]
  port :soclk => [:itlb_cam_vld_reg, :soclk]
  port [:itlb_cam_vld_reg, :dout] => :ftp_itlb_cam_vld_f
  port [:itlb_cam_vld_reg, :scan_out] => :itlb_cam_vld_reg_scanout

  instance :itlb_bypass_lat, IfuFtuFtpCtlMsffCtlMacroWidth8
  port :tlu_itlb_bypass => [:itlb_bypass_lat, :din]
  port :l1clk => [:itlb_bypass_lat, :l1clk]
  port :itlb_bypass_lat_scanin => [:itlb_bypass_lat, :scan_in]
  port :siclk => [:itlb_bypass_lat, :siclk]
  port :soclk => [:itlb_bypass_lat, :soclk]
  port [:itlb_bypass_lat, :dout] => :itlb_bypass_lat_dout
  port [:itlb_bypass_lat, :scan_out] => :itlb_bypass_lat_scanout

  instance :ic_rd_done_f_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :ic_rd_req_done_in => [:ic_rd_done_f_reg, :din]
  port :l1clk_pm1 => [:ic_rd_done_f_reg, :l1clk]
  port :ic_rd_done_f_reg_scanin => [:ic_rd_done_f_reg, :scan_in]
  port :siclk => [:ic_rd_done_f_reg, :siclk]
  port :soclk => [:ic_rd_done_f_reg, :soclk]
  port [:ic_rd_done_f_reg, :dout] => :ic_rd_req_done_f
  port [:ic_rd_done_f_reg, :scan_out] => :ic_rd_done_f_reg_scanout

  instance :ic_rd_done_c_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :ic_rd_req_done_f => [:ic_rd_done_c_reg, :din]
  port :l1clk_pm1 => [:ic_rd_done_c_reg, :l1clk]
  port :ic_rd_done_c_reg_scanin => [:ic_rd_done_c_reg, :scan_in]
  port :siclk => [:ic_rd_done_c_reg, :siclk]
  port :soclk => [:ic_rd_done_c_reg, :soclk]
  port [:ic_rd_done_c_reg, :dout] => :ic_rd_req_done_c
  port [:ic_rd_done_c_reg, :scan_out] => :ic_rd_done_c_reg_scanout

  instance :ic_rd_done_p_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :ic_rd_req_done_c => [:ic_rd_done_p_reg, :din]
  port :l1clk_pm1 => [:ic_rd_done_p_reg, :l1clk]
  port :ic_rd_done_p_reg_scanin => [:ic_rd_done_p_reg, :scan_in]
  port :siclk => [:ic_rd_done_p_reg, :siclk]
  port :soclk => [:ic_rd_done_p_reg, :soclk]
  port [:ic_rd_done_p_reg, :dout] => :ic_rd_req_done_p
  port [:ic_rd_done_p_reg, :scan_out] => :ic_rd_done_p_reg_scanout

  instance :ic_wr_done_f_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :ic_wr_req_done_in => [:ic_wr_done_f_reg, :din]
  port :l1clk_pm1 => [:ic_wr_done_f_reg, :l1clk]
  port :ic_wr_done_f_reg_scanin => [:ic_wr_done_f_reg, :scan_in]
  port :siclk => [:ic_wr_done_f_reg, :siclk]
  port :soclk => [:ic_wr_done_f_reg, :soclk]
  port [:ic_wr_done_f_reg, :dout] => :ic_wr_req_done_f
  port [:ic_wr_done_f_reg, :scan_out] => :ic_wr_done_f_reg_scanout

  instance :tg_rd_done_f_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :tg_rd_req_done_in => [:tg_rd_done_f_reg, :din]
  port :l1clk_pm1 => [:tg_rd_done_f_reg, :l1clk]
  port :tg_rd_done_f_reg_scanin => [:tg_rd_done_f_reg, :scan_in]
  port :siclk => [:tg_rd_done_f_reg, :siclk]
  port :soclk => [:tg_rd_done_f_reg, :soclk]
  port [:tg_rd_done_f_reg, :dout] => :tg_rd_req_done_f
  port [:tg_rd_done_f_reg, :scan_out] => :tg_rd_done_f_reg_scanout

  instance :tg_rd_done_c_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :tg_rd_req_done_f => [:tg_rd_done_c_reg, :din]
  port :l1clk_pm1 => [:tg_rd_done_c_reg, :l1clk]
  port :tg_rd_done_c_reg_scanin => [:tg_rd_done_c_reg, :scan_in]
  port :siclk => [:tg_rd_done_c_reg, :siclk]
  port :soclk => [:tg_rd_done_c_reg, :soclk]
  port [:tg_rd_done_c_reg, :dout] => :tg_rd_req_done_c
  port [:tg_rd_done_c_reg, :scan_out] => :tg_rd_done_c_reg_scanout

  instance :tg_wr_done_f_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :tg_wr_req_done_in => [:tg_wr_done_f_reg, :din]
  port :l1clk_pm1 => [:tg_wr_done_f_reg, :l1clk]
  port :tg_wr_done_f_reg_scanin => [:tg_wr_done_f_reg, :scan_in]
  port :siclk => [:tg_wr_done_f_reg, :siclk]
  port :soclk => [:tg_wr_done_f_reg, :soclk]
  port [:tg_wr_done_f_reg, :dout] => :tg_wr_req_done_f
  port [:tg_wr_done_f_reg, :scan_out] => :tg_wr_done_f_reg_scanout

  instance :it_rd_done_f_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :it_rd_req_done_in => [:it_rd_done_f_reg, :din]
  port :l1clk_pm1 => [:it_rd_done_f_reg, :l1clk]
  port :it_rd_done_f_reg_scanin => [:it_rd_done_f_reg, :scan_in]
  port :siclk => [:it_rd_done_f_reg, :siclk]
  port :soclk => [:it_rd_done_f_reg, :soclk]
  port [:it_rd_done_f_reg, :dout] => :it_rd_req_done_f
  port [:it_rd_done_f_reg, :scan_out] => :it_rd_done_f_reg_scanout

  instance :it_rd_done_c_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :it_rd_req_done_f => [:it_rd_done_c_reg, :din]
  port :l1clk_pm1 => [:it_rd_done_c_reg, :l1clk]
  port :it_rd_done_c_reg_scanin => [:it_rd_done_c_reg, :scan_in]
  port :siclk => [:it_rd_done_c_reg, :siclk]
  port :soclk => [:it_rd_done_c_reg, :soclk]
  port [:it_rd_done_c_reg, :dout] => :it_rd_req_done_c
  port [:it_rd_done_c_reg, :scan_out] => :it_rd_done_c_reg_scanout

  instance :asi_rd_done_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :asi_rd_done_in => [:asi_rd_done_reg, :din]
  port :l1clk => [:asi_rd_done_reg, :l1clk]
  port :asi_rd_done_reg_scanin => [:asi_rd_done_reg, :scan_in]
  port :siclk => [:asi_rd_done_reg, :siclk]
  port :soclk => [:asi_rd_done_reg, :soclk]
  port [:asi_rd_done_reg, :dout] => :ftp_asi_rd_done
  port [:asi_rd_done_reg, :scan_out] => :asi_rd_done_reg_scanout

  instance :asi_wr_done_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :asi_wr_done_in => [:asi_wr_done_reg, :din]
  port :l1clk => [:asi_wr_done_reg, :l1clk]
  port :asi_wr_done_reg_scanin => [:asi_wr_done_reg, :scan_in]
  port :siclk => [:asi_wr_done_reg, :siclk]
  port :soclk => [:asi_wr_done_reg, :soclk]
  port [:asi_wr_done_reg, :dout] => :ftp_asi_wr_done
  port [:asi_wr_done_reg, :scan_out] => :asi_wr_done_reg_scanout

  instance :asi_it_rd_done_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :ftp_asi_it_rd_done => [:asi_it_rd_done_reg, :din]
  port :l1clk => [:asi_it_rd_done_reg, :l1clk]
  port :asi_it_rd_done_reg_scanin => [:asi_it_rd_done_reg, :scan_in]
  port :siclk => [:asi_it_rd_done_reg, :siclk]
  port :soclk => [:asi_it_rd_done_reg, :soclk]
  port [:asi_it_rd_done_reg, :dout] => :ftp_asi_it_rd_done_p
  port [:asi_it_rd_done_reg, :scan_out] => :asi_it_rd_done_reg_scanout

  instance :itlb_sel_tag_f_reg, IfuFtuFtpCtlMsffCtlMacroWidth5
  port :itlb_sel_tag_f_reg_din => [:itlb_sel_tag_f_reg, :din]
  port :l1clk_pm1 => [:itlb_sel_tag_f_reg, :l1clk]
  port :itlb_sel_tag_f_reg_scanin => [:itlb_sel_tag_f_reg, :scan_in]
  port :siclk => [:itlb_sel_tag_f_reg, :siclk]
  port :soclk => [:itlb_sel_tag_f_reg, :soclk]
  port [:itlb_sel_tag_f_reg, :dout] => :itlb_sel_tag_f_reg_dout
  port [:itlb_sel_tag_f_reg, :scan_out] => :itlb_sel_tag_f_reg_scanout

  instance :itlb_sel_data_f_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :next_sel_itlb_data => [:itlb_sel_data_f_reg, :din]
  port :l1clk_pm1 => [:itlb_sel_data_f_reg, :l1clk]
  port :itlb_sel_data_f_reg_scanin => [:itlb_sel_data_f_reg, :scan_in]
  port :siclk => [:itlb_sel_data_f_reg, :siclk]
  port :soclk => [:itlb_sel_data_f_reg, :soclk]
  port [:itlb_sel_data_f_reg, :dout] => :ftp_sel_itlb_data_f
  port [:itlb_sel_data_f_reg, :scan_out] => :itlb_sel_data_f_reg_scanout

  instance :itlb_sel_pa_f_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :next_sel_itlb_pa => [:itlb_sel_pa_f_reg, :din]
  port :l1clk_pm1 => [:itlb_sel_pa_f_reg, :l1clk]
  port :itlb_sel_pa_f_reg_scanin => [:itlb_sel_pa_f_reg, :scan_in]
  port :siclk => [:itlb_sel_pa_f_reg, :siclk]
  port :soclk => [:itlb_sel_pa_f_reg, :soclk]
  port [:itlb_sel_pa_f_reg, :dout] => :ftp_sel_itlb_pa_f
  port [:itlb_sel_pa_f_reg, :scan_out] => :itlb_sel_pa_f_reg_scanout

  instance :itlb_sel_c_reg, IfuFtuFtpCtlMsffCtlMacroWidth4
  port :itlb_sel_c_reg_din => [:itlb_sel_c_reg, :din]
  port :l1clk_pm1 => [:itlb_sel_c_reg, :l1clk]
  port :itlb_sel_c_reg_scanin => [:itlb_sel_c_reg, :scan_in]
  port :siclk => [:itlb_sel_c_reg, :siclk]
  port :soclk => [:itlb_sel_c_reg, :soclk]
  port [:itlb_sel_c_reg, :dout] => :itlb_sel_c_reg_dout
  port [:itlb_sel_c_reg, :scan_out] => :itlb_sel_c_reg_scanout

  instance :thrx_redirect_reg, IfuFtuFtpCtlMsffCtlMacroWidth8
  port :thrx_redirect_reg_din => [:thrx_redirect_reg, :din]
  port :l1clk => [:thrx_redirect_reg, :l1clk]
  port :thrx_redirect_reg_scanin => [:thrx_redirect_reg, :scan_in]
  port :siclk => [:thrx_redirect_reg, :siclk]
  port :soclk => [:thrx_redirect_reg, :soclk]
  port [:thrx_redirect_reg, :dout] => :thrx_redirect_reg_dout
  port [:thrx_redirect_reg, :scan_out] => :thrx_redirect_reg_scanout

  instance :fetch_v_f_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :next_fetch_fv_unq_bf => [:fetch_v_f_reg, :din]
  port :l1clk_pm1 => [:fetch_v_f_reg, :l1clk]
  port :fetch_v_f_reg_scanin => [:fetch_v_f_reg, :scan_in]
  port :siclk => [:fetch_v_f_reg, :siclk]
  port :soclk => [:fetch_v_f_reg, :soclk]
  port [:fetch_v_f_reg, :dout] => :ftp_fetch_v_unq_f
  port [:fetch_v_f_reg, :scan_out] => :fetch_v_f_reg_scanout

  instance :fetch_v_f_dup_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :next_fetch_fv_unq_bf => [:fetch_v_f_dup_reg, :din]
  port :l1clk_pm1 => [:fetch_v_f_dup_reg, :l1clk]
  port :fetch_v_f_dup_reg_scanin => [:fetch_v_f_dup_reg, :scan_in]
  port :siclk => [:fetch_v_f_dup_reg, :siclk]
  port :soclk => [:fetch_v_f_dup_reg, :soclk]
  port [:fetch_v_f_dup_reg, :dout] => :ftp_fetch_v_unq_dup_f
  port [:fetch_v_f_dup_reg, :scan_out] => :fetch_v_f_dup_reg_scanout

  instance :fetch_v_c_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :next_fetch_v_c_f => [:fetch_v_c_reg, :din]
  port :l1clk_pm1 => [:fetch_v_c_reg, :l1clk]
  port :fetch_v_c_reg_scanin => [:fetch_v_c_reg, :scan_in]
  port :siclk => [:fetch_v_c_reg, :siclk]
  port :soclk => [:fetch_v_c_reg, :soclk]
  port [:fetch_v_c_reg, :dout] => :ftp_fetch_v_c_unq
  port [:fetch_v_c_reg, :scan_out] => :fetch_v_c_reg_scanout

  instance :enabled_thr_reg, IfuFtuFtpCtlMsffCtlMacroWidth10
  port :enabled_thr_reg_din => [:enabled_thr_reg, :din]
  port :l1clk => [:enabled_thr_reg, :l1clk]
  port :enabled_thr_reg_scanin => [:enabled_thr_reg, :scan_in]
  port :siclk => [:enabled_thr_reg, :siclk]
  port :soclk => [:enabled_thr_reg, :soclk]
  port [:enabled_thr_reg, :dout] => :enabled_thr_reg_dout
  port [:enabled_thr_reg, :scan_out] => :enabled_thr_reg_scanout

  instance :ready_fp_reg, IfuFtuFtpCtlMsffCtlMacroWidth8
  port :ready_hp_in => [:ready_fp_reg, :din]
  port :l1clk_pm1 => [:ready_fp_reg, :l1clk]
  port :ready_fp_reg_scanin => [:ready_fp_reg, :scan_in]
  port :siclk => [:ready_fp_reg, :siclk]
  port :soclk => [:ready_fp_reg, :soclk]
  port [:ready_fp_reg, :dout] => :ready_fp_reg_dout
  port [:ready_fp_reg, :scan_out] => :ready_fp_reg_scanout

  instance :cmu_fill_byp_thread_reg, IfuFtuFtpCtlMsffCtlMacroWidth8
  port :next_by_pass_sel_bbf => [:cmu_fill_byp_thread_reg, :din]
  port :l1clk_pm1 => [:cmu_fill_byp_thread_reg, :l1clk]
  port :cmu_fill_byp_thread_reg_scanin => [:cmu_fill_byp_thread_reg, :scan_in]
  port :siclk => [:cmu_fill_byp_thread_reg, :siclk]
  port :soclk => [:cmu_fill_byp_thread_reg, :soclk]
  port [:cmu_fill_byp_thread_reg, :dout] => :cmu_fill_byp_thread_reg_dout
  port [:cmu_fill_byp_thread_reg, :scan_out] => :cmu_fill_byp_thread_reg_scanout

  instance :by_pass_sel_f_reg, IfuFtuFtpCtlMsffCtlMacroWidth8
  port :by_pass_sel_bf => [:by_pass_sel_f_reg, :din]
  port :l1clk_pm1 => [:by_pass_sel_f_reg, :l1clk]
  port :by_pass_sel_f_reg_scanin => [:by_pass_sel_f_reg, :scan_in]
  port :siclk => [:by_pass_sel_f_reg, :siclk]
  port :soclk => [:by_pass_sel_f_reg, :soclk]
  port [:by_pass_sel_f_reg, :dout] => :by_pass_sel_f_reg_dout
  port [:by_pass_sel_f_reg, :scan_out] => :by_pass_sel_f_reg_scanout

  instance :by_pass_sel_c_reg, IfuFtuFtpCtlMsffCtlMacroWidth8
  port :by_pass_sel_f => [:by_pass_sel_c_reg, :din]
  port :l1clk_pm1 => [:by_pass_sel_c_reg, :l1clk]
  port :by_pass_sel_c_reg_scanin => [:by_pass_sel_c_reg, :scan_in]
  port :siclk => [:by_pass_sel_c_reg, :siclk]
  port :soclk => [:by_pass_sel_c_reg, :soclk]
  port [:by_pass_sel_c_reg, :dout] => :by_pass_sel_c_reg_dout
  port [:by_pass_sel_c_reg, :scan_out] => :by_pass_sel_c_reg_scanout

  instance :byp_valid_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :byp_valid_in => [:byp_valid_reg, :din]
  port :l1clk_pm1 => [:byp_valid_reg, :l1clk]
  port :byp_valid_reg_scanin => [:byp_valid_reg, :scan_in]
  port :siclk => [:byp_valid_reg, :siclk]
  port :soclk => [:byp_valid_reg, :soclk]
  port [:byp_valid_reg, :dout] => :ftp_byp_valid
  port [:byp_valid_reg, :scan_out] => :byp_valid_reg_scanout

  instance :thrx_kill_by_pass_reg, IfuFtuFtpCtlMsffCtlMacroWidth8
  port :thrx_kill_by_pass_reg_din => [:thrx_kill_by_pass_reg, :din]
  port :l1clk => [:thrx_kill_by_pass_reg, :l1clk]
  port :thrx_kill_by_pass_reg_scanin => [:thrx_kill_by_pass_reg, :scan_in]
  port :siclk => [:thrx_kill_by_pass_reg, :siclk]
  port :soclk => [:thrx_kill_by_pass_reg, :soclk]
  port [:thrx_kill_by_pass_reg, :dout] => :thrx_kill_by_pass_reg_dout
  port [:thrx_kill_by_pass_reg, :scan_out] => :thrx_kill_by_pass_reg_scanout

  instance :cycle_2_by_pass_f_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :cycle_2_by_pass_ok_bf => [:cycle_2_by_pass_f_reg, :din]
  port :l1clk_pm1 => [:cycle_2_by_pass_f_reg, :l1clk]
  port :cycle_2_by_pass_f_reg_scanin => [:cycle_2_by_pass_f_reg, :scan_in]
  port :siclk => [:cycle_2_by_pass_f_reg, :siclk]
  port :soclk => [:cycle_2_by_pass_f_reg, :soclk]
  port [:cycle_2_by_pass_f_reg, :dout] => :cycle_2_by_pass_ok_f
  port [:cycle_2_by_pass_f_reg, :scan_out] => :cycle_2_by_pass_f_reg_scanout

  instance :cycle_3_by_pass_f_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :cycle_3_by_pass_ok_bf => [:cycle_3_by_pass_f_reg, :din]
  port :l1clk_pm1 => [:cycle_3_by_pass_f_reg, :l1clk]
  port :cycle_3_by_pass_f_reg_scanin => [:cycle_3_by_pass_f_reg, :scan_in]
  port :siclk => [:cycle_3_by_pass_f_reg, :siclk]
  port :soclk => [:cycle_3_by_pass_f_reg, :soclk]
  port [:cycle_3_by_pass_f_reg, :dout] => :cycle_3_by_pass_ok_f
  port [:cycle_3_by_pass_f_reg, :scan_out] => :cycle_3_by_pass_f_reg_scanout

  instance :cycle_3_by_pass_c_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :cycle_3_by_pass_ok_f => [:cycle_3_by_pass_c_reg, :din]
  port :l1clk_pm1 => [:cycle_3_by_pass_c_reg, :l1clk]
  port :cycle_3_by_pass_c_reg_scanin => [:cycle_3_by_pass_c_reg, :scan_in]
  port :siclk => [:cycle_3_by_pass_c_reg, :siclk]
  port :soclk => [:cycle_3_by_pass_c_reg, :soclk]
  port [:cycle_3_by_pass_c_reg, :dout] => :cycle_3_by_pass_ok_c
  port [:cycle_3_by_pass_c_reg, :scan_out] => :cycle_3_by_pass_c_reg_scanout

  instance :by_pass_v_f_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :by_pass_valid_bf => [:by_pass_v_f_reg, :din]
  port :l1clk_pm1 => [:by_pass_v_f_reg, :l1clk]
  port :by_pass_v_f_reg_scanin => [:by_pass_v_f_reg, :scan_in]
  port :siclk => [:by_pass_v_f_reg, :siclk]
  port :soclk => [:by_pass_v_f_reg, :soclk]
  port [:by_pass_v_f_reg, :dout] => :by_pass_valid_unq_f
  port [:by_pass_v_f_reg, :scan_out] => :by_pass_v_f_reg_scanout

  instance :by_pass_v_c_reg, IfuFtuFtpCtlMsffCtlMacroWidth1
  port :next_by_pass_c_valid => [:by_pass_v_c_reg, :din]
  port :l1clk_pm1 => [:by_pass_v_c_reg, :l1clk]
  port :by_pass_v_c_reg_scanin => [:by_pass_v_c_reg, :scan_in]
  port :siclk => [:by_pass_v_c_reg, :siclk]
  port :soclk => [:by_pass_v_c_reg, :soclk]
  port [:by_pass_v_c_reg, :dout] => :by_pass_valid_c
  port [:by_pass_v_c_reg, :scan_out] => :by_pass_v_c_reg_scanout

  instance :pstate_am_reg, IfuFtuFtpCtlMsffCtlMacroWidth8
  port :next_pstate_am_ => [:pstate_am_reg, :din]
  port :l1clk_pm1 => [:pstate_am_reg, :l1clk]
  port :pstate_am_reg_scanin => [:pstate_am_reg, :scan_in]
  port :siclk => [:pstate_am_reg, :siclk]
  port :soclk => [:pstate_am_reg, :soclk]
  port [:pstate_am_reg, :dout] => :pstate_am_reg_dout
  port [:pstate_am_reg, :scan_out] => :pstate_am_reg_scanout

  instance :reload_latch, IfuFtuFtpCtlMsffCtlMacroWidth2
  port :reload_latch_din => [:reload_latch, :din]
  port :l1clk => [:reload_latch, :l1clk]
  port :reload_latch_scanin => [:reload_latch, :scan_in]
  port :siclk => [:reload_latch, :siclk]
  port :soclk => [:reload_latch, :soclk]
  port [:reload_latch, :dout] => :reload_latch_dout
  port [:reload_latch, :scan_out] => :reload_latch_scanout

  instance :pre_sel_am_reg, IfuFtuFtpCtlMsffCtlMacroWidth2
  port :pre_sel_am_reg_din => [:pre_sel_am_reg, :din]
  port :l1clk => [:pre_sel_am_reg, :l1clk]
  port :pre_sel_am_reg_scanin => [:pre_sel_am_reg, :scan_in]
  port :siclk => [:pre_sel_am_reg, :siclk]
  port :soclk => [:pre_sel_am_reg, :soclk]
  port [:pre_sel_am_reg, :dout] => :pre_sel_am_reg_dout
  port [:pre_sel_am_reg, :scan_out] => :pre_sel_am_reg_scanout

  instance :thr0_pid_reg, IfuFtuFtpCtlMsffCtlMacroWidth3
  port :next_thr0_pid_data => [:thr0_pid_reg, :din]
  port :l1clk_pm1 => [:thr0_pid_reg, :l1clk]
  port :thr0_pid_reg_scanin => [:thr0_pid_reg, :scan_in]
  port :siclk => [:thr0_pid_reg, :siclk]
  port :soclk => [:thr0_pid_reg, :soclk]
  port [:thr0_pid_reg, :dout] => :thr0_pid_reg_dout
  port [:thr0_pid_reg, :scan_out] => :thr0_pid_reg_scanout

  instance :thr1_pid_reg, IfuFtuFtpCtlMsffCtlMacroWidth3
  port :next_thr1_pid_data => [:thr1_pid_reg, :din]
  port :l1clk_pm1 => [:thr1_pid_reg, :l1clk]
  port :thr1_pid_reg_scanin => [:thr1_pid_reg, :scan_in]
  port :siclk => [:thr1_pid_reg, :siclk]
  port :soclk => [:thr1_pid_reg, :soclk]
  port [:thr1_pid_reg, :dout] => :thr1_pid_reg_dout
  port [:thr1_pid_reg, :scan_out] => :thr1_pid_reg_scanout

  instance :thr2_pid_reg, IfuFtuFtpCtlMsffCtlMacroWidth3
  port :next_thr2_pid_data => [:thr2_pid_reg, :din]
  port :l1clk_pm1 => [:thr2_pid_reg, :l1clk]
  port :thr2_pid_reg_scanin => [:thr2_pid_reg, :scan_in]
  port :siclk => [:thr2_pid_reg, :siclk]
  port :soclk => [:thr2_pid_reg, :soclk]
  port [:thr2_pid_reg, :dout] => :thr2_pid_reg_dout
  port [:thr2_pid_reg, :scan_out] => :thr2_pid_reg_scanout

  instance :thr3_pid_reg, IfuFtuFtpCtlMsffCtlMacroWidth3
  port :next_thr3_pid_data => [:thr3_pid_reg, :din]
  port :l1clk_pm1 => [:thr3_pid_reg, :l1clk]
  port :thr3_pid_reg_scanin => [:thr3_pid_reg, :scan_in]
  port :siclk => [:thr3_pid_reg, :siclk]
  port :soclk => [:thr3_pid_reg, :soclk]
  port [:thr3_pid_reg, :dout] => :thr3_pid_reg_dout
  port [:thr3_pid_reg, :scan_out] => :thr3_pid_reg_scanout

  instance :thr4_pid_reg, IfuFtuFtpCtlMsffCtlMacroWidth3
  port :next_thr4_pid_data => [:thr4_pid_reg, :din]
  port :l1clk_pm1 => [:thr4_pid_reg, :l1clk]
  port :thr4_pid_reg_scanin => [:thr4_pid_reg, :scan_in]
  port :siclk => [:thr4_pid_reg, :siclk]
  port :soclk => [:thr4_pid_reg, :soclk]
  port [:thr4_pid_reg, :dout] => :thr4_pid_reg_dout
  port [:thr4_pid_reg, :scan_out] => :thr4_pid_reg_scanout

  instance :thr5_pid_reg, IfuFtuFtpCtlMsffCtlMacroWidth3
  port :next_thr5_pid_data => [:thr5_pid_reg, :din]
  port :l1clk_pm1 => [:thr5_pid_reg, :l1clk]
  port :thr5_pid_reg_scanin => [:thr5_pid_reg, :scan_in]
  port :siclk => [:thr5_pid_reg, :siclk]
  port :soclk => [:thr5_pid_reg, :soclk]
  port [:thr5_pid_reg, :dout] => :thr5_pid_reg_dout
  port [:thr5_pid_reg, :scan_out] => :thr5_pid_reg_scanout

  instance :thr6_pid_reg, IfuFtuFtpCtlMsffCtlMacroWidth3
  port :next_thr6_pid_data => [:thr6_pid_reg, :din]
  port :l1clk_pm1 => [:thr6_pid_reg, :l1clk]
  port :thr6_pid_reg_scanin => [:thr6_pid_reg, :scan_in]
  port :siclk => [:thr6_pid_reg, :siclk]
  port :soclk => [:thr6_pid_reg, :soclk]
  port [:thr6_pid_reg, :dout] => :thr6_pid_reg_dout
  port [:thr6_pid_reg, :scan_out] => :thr6_pid_reg_scanout

  instance :thr7_pid_reg, IfuFtuFtpCtlMsffCtlMacroWidth3
  port :next_thr7_pid_data => [:thr7_pid_reg, :din]
  port :l1clk_pm1 => [:thr7_pid_reg, :l1clk]
  port :thr7_pid_reg_scanin => [:thr7_pid_reg, :scan_in]
  port :siclk => [:thr7_pid_reg, :siclk]
  port :soclk => [:thr7_pid_reg, :soclk]
  port [:thr7_pid_reg, :dout] => :thr7_pid_reg_dout
  port [:thr7_pid_reg, :scan_out] => :thr7_pid_reg_scanout

  instance :spares, IfuFtuFtpCtlSpareCtlMacroNum5
  port :l1clk => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    ftp_any_thread_ready <= reduce_or(ready_hp_bf)
    fpick <= (hp_pick | agc_by_pass_update_lru_bf)
    ftp_curr_fetch_thr_bf <= hp_pick
    ftp_itb_fetch_thr_bf <= mux(ftp_ith_det_req_bf, ith_det_thr_id, hp_pick)
    ftp_itb_fetch_thr_dup_bf <= mux(ftp_ith_det_req_bf, ith_det_thr_id, hp_pick)
    top_hp_ready <= (ready_hp_bf[7..4] & enabled_threads[7..4])
    bot_hp_ready <= (ready_hp_bf[3..0] & enabled_threads[3..0])
    top_hp_pickready <= reduce_or(top_hp_ready)
    bot_hp_pickready <= reduce_or(bot_hp_ready)
    hp_pickready <= (top_hp_pickready | bot_hp_pickready)
    _sel_top_hp_1 = ((((~favor_top) & top_hp_pickready) & (~bot_hp_pickready)) | ((favor_top & (~top_hp_pickready)) & (~bot_hp_pickready)))
    sel_top_hp <= (_sel_top_hp_1 | (favor_top & top_hp_pickready))
    hp_pick <= ((sel_top_hp.replicate(8) & cat(top_hp_pick, lit(0, width: 4))) | ((~sel_top_hp).replicate(8) & cat(lit(0, width: 4), bot_hp_pick)))
    top_fpick <= fpick[7..4]
    bot_fpick <= fpick[3..0]
    ntop_lru_in <= cat(
      ntop_lru_7_7, ntop_lru_6_6, ntop_lru_5_5, (~ntop_lru_4_4), (~ntop_lru_3_3), ntop_lru_2_2,
      (~ntop_lru_1_1), (~ntop_lru_0_0)
    )
    top_lru <= cat(
      top_lru_out[7], top_lru_out[6], top_lru_out[5], (~top_lru_out[4]), (~top_lru_out[3]),
      top_lru_out[2], (~top_lru_out[1]), (~top_lru_out[0])
    )
    nbot_lru_in <= cat(
      nbot_lru_7_7, nbot_lru_6_6, nbot_lru_5_5, (~nbot_lru_4_4), (~nbot_lru_3_3), nbot_lru_2_2,
      (~nbot_lru_1_1), (~nbot_lru_0_0)
    )
    bot_lru <= cat(
      bot_lru_out[7], bot_lru_out[6], bot_lru_out[5], (~bot_lru_out[4]), (~bot_lru_out[3]),
      bot_lru_out[2], (~bot_lru_out[1]), (~bot_lru_out[0])
    )
    set_favor_top <= (reduce_or(bot_fpick) | favor_top)
    reset_favor_top <= reduce_or(top_fpick)
    next_favor_top <= (set_favor_top & (~reset_favor_top))
    next_curr_fetch_f_bf <= hp_pick
    ftu_curr_fetch_thr_f <= ftp_curr_fetch_thr_f
    next_ftp_fill_req_q <= (cmu_any_data_ready & (~cmu_any_un_cacheable))
    next_fill_req <= cmu_any_data_ready
    asi_rd_request <= ((((asi_ic_rd_req | asi_tg_rd_req) | asi_itd_rd_req) | asi_itt_rd_req) | asi_ith_det_req)
    _next_rd_is_first_2 = ((asi_rd_request & (~wr_request_pending)) | ((rd_request_pending & (~wr_request_pending)) & (~ftp_asi_rd_done)))
    next_rd_is_first <= (_next_rd_is_first_2 | (asi_rd_is_first & (~ftp_asi_rd_done)))
    asi_wr_request <= (asi_ic_wr_req | asi_tg_wr_req)
    next_wr_request_pending <= (asi_wr_request | (wr_request_pending & (~asi_wr_done_in)))
    next_rd_request_pending <= (asi_rd_request | (rd_request_pending & (~ftp_asi_rd_done)))
    asi_rd_ok <= ((~wr_request_pending) | asi_rd_is_first)
    asi_wr_ok <= (wr_request_pending & (~asi_rd_is_first))
    next_ic_wr_req <= (asi_ic_wr_req | (ic_wr_req_ff & (ftp_fill_req_q_bf | (~asi_wr_ok))))
    next_ic_rd_req <= (asi_ic_rd_req | (ic_rd_req_ff & (ftp_fill_req_q_bf | (~asi_rd_ok))))
    next_tg_wr_req <= (asi_tg_wr_req | (tg_wr_req_ff & ((ftp_fill_req_q_bf | inv_line_bf) | (~asi_wr_ok))))
    next_tg_rd_req <= (asi_tg_rd_req | (tg_rd_req_ff & (ftp_fill_req_q_bf | (~asi_rd_ok))))
    next_itt_rd_req <= (asi_itt_rd_req | (itt_rd_req_ff & ((reload | reload_last) | (~asi_rd_ok))))
    next_itd_rd_req <= (asi_itd_rd_req | (itd_rd_req_ff & ((reload | reload_last) | (~asi_rd_ok))))
    next_ith_det_req <= (asi_ith_det_req | (ith_det_req_ff & ((reload | reload_last) | (~asi_rd_ok))))
    next_itlb_probe_req_l <= (~(asi_ith_det_req | (ith_det_req_ff & ((reload | reload_last) | (~asi_rd_ok)))))
    ftp_sel_icv_mbist_addr <= (ftp_mbi_icv_read_en_bf | ftp_mbi_icv_write_en_bf)
    ftp_ic_rd_req_bf <= mux(mbi_run_bf, ftp_mbi_icd_read_en_bf, (ftp_fetch_v_bf | ((ic_rd_req_ff & (~ftp_fill_req_q_bf)) & asi_rd_ok)))
    ftp_ic_wr_req_bf <= mux(mbi_run_bf, mbi_icd_write_en_bf, (ftp_fill_req_q_bf | (ic_wr_req_ff & asi_wr_ok)))
    ftp_ic_wr_ps_en_bf <= (((mbi_run_bf & mbi_icd_write_en_bf) | ((~mbi_run_bf) & (ftp_fill_req_q_bf | ic_wr_req_ff))) | (~ifu_ic_pmen))
    ftp_tg_rd_req_bf <= mux(mbi_run_bf, ftp_mbi_ict_read_en_bf, (ftp_fetch_v_bf | ((tg_rd_req_ff & (~ftp_fill_req_q_bf)) & asi_rd_ok)))
    ftp_tg_wr_req_bf <= mux(mbi_run_bf, mbi_ict_write_en_bf, (ftp_fill_req_q_bf | ((tg_wr_req_ff & asi_wr_ok) & (~inv_line_bf))))
    ftp_iv_rd_req_bf <= mux(mbi_run_bf, ftp_mbi_icv_read_en_bf, (ftp_fetch_v_bf | ((tg_rd_req_ff & asi_rd_ok) & (~ftp_fill_req_q_bf))))
    ftp_tg_clk_en <= (((((mbi_run_bf | tg_rd_req_ff) | tg_wr_req_ff) | ftp_fill_req_q_bf) | ftp_fetch_v_bf) | (~ifu_ic_pmen))
    ftp_itt_rd_req_bf <= ((itt_rd_req_ff & (~(reload | reload_last))) & asi_rd_ok)
    ftp_itd_rd_req_bf <= ((itd_rd_req_ff & (~(reload | reload_last))) & asi_rd_ok)
    ftp_ith_det_req_bf <= ((ith_det_req_ff & (~(reload | reload_last))) & asi_rd_ok)
    ftp_itlb_cam_vld_bf <= ((((ftp_fetch_v_bf & (~ftp_bypass_bf)) & (~mbi_run_bf)) | (ftp_ith_det_req_bf & (~mbi_run_bf))) | (ftp_itb_cam_en_2 & mbi_run_bf))
    pre_bypass_bf <= mux(ftp_ith_det_req_bf, lit(0, width: 8), itlb_bypass)
    ftp_bypass_bf <= reduce_or((ftp_itb_fetch_thr_bf & pre_bypass_bf))
    ic_rd_req_done_in <= ((ic_rd_req_ff & (~ftp_fill_req_q_bf)) & asi_rd_ok)
    ic_wr_req_done_in <= ((ic_wr_req_ff & (~ftp_fill_req_q_bf)) & asi_wr_ok)
    ftp_asi_ic_rd_done <= ic_rd_req_done_p
    ftp_asi_ic_wr_done <= ic_wr_req_done_f
    tg_rd_req_done_in <= ((tg_rd_req_ff & (~ftp_fill_req_q_bf)) & asi_rd_ok)
    tg_wr_req_done_in <= ((tg_wr_req_ff & (~(ftp_fill_req_q_bf | inv_line_bf))) & asi_wr_ok)
    ftp_asi_tg_rd_done <= tg_rd_req_done_c
    ftp_asi_tg_wr_done <= tg_wr_req_done_f
    ftp_asi_tg_wr_req_hold <= tg_wr_req_ff
    it_rd_req_done_in <= ((((itt_rd_req_ff | itd_rd_req_ff) | ith_det_req_ff) & (~(reload | reload_last))) & asi_rd_ok)
    asi_rd_done_in <= ((ftp_asi_ic_rd_done | ftp_asi_tg_rd_done) | ftp_asi_it_rd_done_p)
    asi_wr_done_in <= (ftp_asi_ic_wr_done | ftp_asi_tg_wr_done)
    next_sel_mbist_itb_cycle0 <= ((mbi_run_bf & (~mbi_cmpsel_bf[1])) & (~mbi_cmpsel_bf[0]))
    next_sel_mbist_itb_cycle1 <= ((mbi_run_bf & (~mbi_cmpsel_bf[1])) & mbi_cmpsel_bf[0])
    next_sel_mbist_itb_cycle2 <= ((mbi_run_bf & mbi_cmpsel_bf[1]) & (~mbi_cmpsel_bf[0]))
    next_sel_mbist_itb_cycle3 <= ((mbi_run_bf & mbi_cmpsel_bf[1]) & mbi_cmpsel_bf[0])
    next_sel_itlb_tag <= ((itt_rd_req_ff & (~(reload | reload_last))) & asi_rd_ok)
    next_sel_itlb_data <= ((itd_rd_req_ff & (~(reload | reload_last))) & asi_rd_ok)
    next_sel_itlb_pa <= ((ith_det_req_ff & (~(reload | reload_last))) & asi_rd_ok)
    sel_itlb_tag_cntx0_f <= (ftp_sel_itlb_tag_f & asi_sel_cntx_0)
    sel_itlb_tag_cntx1_f <= (ftp_sel_itlb_tag_f & (~asi_sel_cntx_0))
    ftp_asi_it_rd_done <= it_rd_req_done_c
    ftp_asi_mbist_access_bf <= ((ic_wr_req_done_in | ic_rd_req_done_in) | mbi_run_bf)
    thr0_trap_pcaddr_is_valid_bf <= (tlu_trap_pc_0_valid & trap_thread_g0_0_0)
    thr1_trap_pcaddr_is_valid_bf <= (tlu_trap_pc_0_valid & trap_thread_g0_1_1)
    thr2_trap_pcaddr_is_valid_bf <= (tlu_trap_pc_0_valid & trap_thread_g0_2_2)
    thr3_trap_pcaddr_is_valid_bf <= (tlu_trap_pc_0_valid & trap_thread_g0_3_3)
    thr4_trap_pcaddr_is_valid_bf <= (tlu_trap_pc_1_valid & trap_thread_g1_0_0)
    thr5_trap_pcaddr_is_valid_bf <= (tlu_trap_pc_1_valid & trap_thread_g1_1_1)
    thr6_trap_pcaddr_is_valid_bf <= (tlu_trap_pc_1_valid & trap_thread_g1_2_2)
    thr7_trap_pcaddr_is_valid_bf <= (tlu_trap_pc_1_valid & trap_thread_g1_3_3)
    thr0_red_no_br_bf <= (thr0_trap_pcaddr_is_valid_bf | load_flush_w_0_0)
    thr1_red_no_br_bf <= (thr1_trap_pcaddr_is_valid_bf | load_flush_w_1_1)
    thr2_red_no_br_bf <= (thr2_trap_pcaddr_is_valid_bf | load_flush_w_2_2)
    thr3_red_no_br_bf <= (thr3_trap_pcaddr_is_valid_bf | load_flush_w_3_3)
    thr4_red_no_br_bf <= (thr4_trap_pcaddr_is_valid_bf | load_flush_w_4_4)
    thr5_red_no_br_bf <= (thr5_trap_pcaddr_is_valid_bf | load_flush_w_5_5)
    thr6_red_no_br_bf <= (thr6_trap_pcaddr_is_valid_bf | load_flush_w_6_6)
    thr7_red_no_br_bf <= (thr7_trap_pcaddr_is_valid_bf | load_flush_w_7_7)
    thr0_redirect_bf <= ((thr0_redirect_part_bf | ftp_tlu_flush_f[0]) | thr0_br_taken_ff)
    thr1_redirect_bf <= ((thr1_redirect_part_bf | ftp_tlu_flush_f[1]) | thr1_br_taken_ff)
    thr2_redirect_bf <= ((thr2_redirect_part_bf | ftp_tlu_flush_f[2]) | thr2_br_taken_ff)
    thr3_redirect_bf <= ((thr3_redirect_part_bf | ftp_tlu_flush_f[3]) | thr3_br_taken_ff)
    thr4_redirect_bf <= ((thr4_redirect_part_bf | ftp_tlu_flush_f[4]) | thr4_br_taken_ff)
    thr5_redirect_bf <= ((thr5_redirect_part_bf | ftp_tlu_flush_f[5]) | thr5_br_taken_ff)
    thr6_redirect_bf <= ((thr6_redirect_part_bf | ftp_tlu_flush_f[6]) | thr6_br_taken_ff)
    thr7_redirect_bf <= ((thr7_redirect_part_bf | ftp_tlu_flush_f[7]) | thr7_br_taken_ff)
    _kill_fetch_fv_bf_3 = (((thr0_red_no_br_bf | agc_thr0_micro_flush_unq_c) & ftp_curr_fetch_thr_bf[0]) | ((thr1_red_no_br_bf | agc_thr1_micro_flush_unq_c) & ftp_curr_fetch_thr_bf[1]))
    _kill_fetch_fv_bf_4 = (_kill_fetch_fv_bf_3 | ((thr2_red_no_br_bf | agc_thr2_micro_flush_unq_c) & ftp_curr_fetch_thr_bf[2]))
    _kill_fetch_fv_bf_5 = (_kill_fetch_fv_bf_4 | ((thr3_red_no_br_bf | agc_thr3_micro_flush_unq_c) & ftp_curr_fetch_thr_bf[3]))
    _kill_fetch_fv_bf_6 = (_kill_fetch_fv_bf_5 | ((thr4_red_no_br_bf | agc_thr4_micro_flush_unq_c) & ftp_curr_fetch_thr_bf[4]))
    _kill_fetch_fv_bf_7 = (_kill_fetch_fv_bf_6 | ((thr5_red_no_br_bf | agc_thr5_micro_flush_unq_c) & ftp_curr_fetch_thr_bf[5]))
    _kill_fetch_fv_bf_8 = (_kill_fetch_fv_bf_7 | ((thr6_red_no_br_bf | agc_thr6_micro_flush_unq_c) & ftp_curr_fetch_thr_bf[6]))
    kill_fetch_fv_bf <= (_kill_fetch_fv_bf_8 | ((thr7_red_no_br_bf | agc_thr7_micro_flush_unq_c) & ftp_curr_fetch_thr_bf[7]))
    ftp_fetch_v_bf <= hp_pickready
    next_fetch_fv_unq_bf <= (hp_pickready & (~kill_fetch_fv_bf))
    br_redirect_disqual <= ((br_taken_ff_0_0 & br0_matches_curr_f) | (br_taken_ff_1_1 & br1_matches_curr_f))
    br_redirect_dup_disqual <= ((br_taken_ff_0_0 & br0_matches_curr_f) | (br_taken_ff_1_1 & br1_matches_curr_f))
    ftp_fetch_v_dup_f <= (ftp_fetch_v_unq_dup_f & (~br_redirect_dup_disqual))
    ftp_fetch_v_f <= (ftp_fetch_v_unq_f & (~br_redirect_disqual))
    next_fetch_v_c_f <= ftp_fetch_v_dup_f
    ftp_fetch_v_c <= (ftp_fetch_v_c_unq & (~agc_kill_fetch_cv_c))
    next_enabled_thread <= spc_core_running_status
    ftp_any_thr_clken <= ((reduce_or(enabled_threads) | (~ifu_ftu_pmen)) | mbi_run_bf)
    thr0_br_taken_ff <= ((br_taken_ff_0_0 & (~tid0_m[1])) & (~tid0_m[0]))
    thr1_br_taken_ff <= ((br_taken_ff_0_0 & (~tid0_m[1])) & tid0_m[0])
    thr2_br_taken_ff <= ((br_taken_ff_0_0 & tid0_m[1]) & (~tid0_m[0]))
    thr3_br_taken_ff <= ((br_taken_ff_0_0 & tid0_m[1]) & tid0_m[0])
    thr4_br_taken_ff <= ((br_taken_ff_1_1 & (~tid1_m[1])) & (~tid1_m[0]))
    thr5_br_taken_ff <= ((br_taken_ff_1_1 & (~tid1_m[1])) & tid1_m[0])
    thr6_br_taken_ff <= ((br_taken_ff_1_1 & tid1_m[1]) & (~tid1_m[0]))
    thr7_br_taken_ff <= ((br_taken_ff_1_1 & tid1_m[1]) & tid1_m[0])
    ftp_thr0_sel_br_bf <= ((br_taken_ff_0_0 & (~tid0_m[1])) & (~tid0_m[0]))
    ftp_thr1_sel_br_bf <= ((br_taken_ff_0_0 & (~tid0_m[1])) & tid0_m[0])
    ftp_thr2_sel_br_bf <= ((br_taken_ff_0_0 & tid0_m[1]) & (~tid0_m[0]))
    ftp_thr3_sel_br_bf <= ((br_taken_ff_0_0 & tid0_m[1]) & tid0_m[0])
    ftp_thr4_sel_br_bf <= ((br_taken_ff_1_1 & (~tid1_m[1])) & (~tid1_m[0]))
    ftp_thr5_sel_br_bf <= ((br_taken_ff_1_1 & (~tid1_m[1])) & tid1_m[0])
    ftp_thr6_sel_br_bf <= ((br_taken_ff_1_1 & tid1_m[1]) & (~tid1_m[0]))
    ftp_thr7_sel_br_bf <= ((br_taken_ff_1_1 & tid1_m[1]) & tid1_m[0])
    ftp_thr0_fetch_v_wo_br_bf <= (ftp_curr_fetch_thr_bf[0] | thr0_by_pass_2_cycles_at_c)
    ftp_thr1_fetch_v_wo_br_bf <= (ftp_curr_fetch_thr_bf[1] | thr1_by_pass_2_cycles_at_c)
    ftp_thr2_fetch_v_wo_br_bf <= (ftp_curr_fetch_thr_bf[2] | thr2_by_pass_2_cycles_at_c)
    ftp_thr3_fetch_v_wo_br_bf <= (ftp_curr_fetch_thr_bf[3] | thr3_by_pass_2_cycles_at_c)
    ftp_thr4_fetch_v_wo_br_bf <= (ftp_curr_fetch_thr_bf[4] | thr4_by_pass_2_cycles_at_c)
    ftp_thr5_fetch_v_wo_br_bf <= (ftp_curr_fetch_thr_bf[5] | thr5_by_pass_2_cycles_at_c)
    ftp_thr6_fetch_v_wo_br_bf <= (ftp_curr_fetch_thr_bf[6] | thr6_by_pass_2_cycles_at_c)
    ftp_thr7_fetch_v_wo_br_bf <= (ftp_curr_fetch_thr_bf[7] | thr7_by_pass_2_cycles_at_c)
    ftp_thr0_fetch_v_f <= ((ftp_curr_fetch_thr_f[0] & ftp_fetch_v_dup_f) | thr0_by_pass_next_cycle_at_c)
    ftp_thr1_fetch_v_f <= ((ftp_curr_fetch_thr_f[1] & ftp_fetch_v_dup_f) | thr1_by_pass_next_cycle_at_c)
    ftp_thr2_fetch_v_f <= ((ftp_curr_fetch_thr_f[2] & ftp_fetch_v_dup_f) | thr2_by_pass_next_cycle_at_c)
    ftp_thr3_fetch_v_f <= ((ftp_curr_fetch_thr_f[3] & ftp_fetch_v_dup_f) | thr3_by_pass_next_cycle_at_c)
    ftp_thr4_fetch_v_f <= ((ftp_curr_fetch_thr_f[4] & ftp_fetch_v_dup_f) | thr4_by_pass_next_cycle_at_c)
    ftp_thr5_fetch_v_f <= ((ftp_curr_fetch_thr_f[5] & ftp_fetch_v_dup_f) | thr5_by_pass_next_cycle_at_c)
    ftp_thr6_fetch_v_f <= ((ftp_curr_fetch_thr_f[6] & ftp_fetch_v_dup_f) | thr6_by_pass_next_cycle_at_c)
    ftp_thr7_fetch_v_f <= ((ftp_curr_fetch_thr_f[7] & ftp_fetch_v_dup_f) | thr7_by_pass_next_cycle_at_c)
    ftp_thr0_fetch_v_c <= (((ftp_curr_fetch_thr_c[0] & ftp_fetch_v_c) & (~ftp_tlu_flush_f[0])) | thr0_by_pass_is_at_c)
    ftp_thr1_fetch_v_c <= (((ftp_curr_fetch_thr_c[1] & ftp_fetch_v_c) & (~ftp_tlu_flush_f[1])) | thr1_by_pass_is_at_c)
    ftp_thr2_fetch_v_c <= (((ftp_curr_fetch_thr_c[2] & ftp_fetch_v_c) & (~ftp_tlu_flush_f[2])) | thr2_by_pass_is_at_c)
    ftp_thr3_fetch_v_c <= (((ftp_curr_fetch_thr_c[3] & ftp_fetch_v_c) & (~ftp_tlu_flush_f[3])) | thr3_by_pass_is_at_c)
    ftp_thr4_fetch_v_c <= (((ftp_curr_fetch_thr_c[4] & ftp_fetch_v_c) & (~ftp_tlu_flush_f[4])) | thr4_by_pass_is_at_c)
    ftp_thr5_fetch_v_c <= (((ftp_curr_fetch_thr_c[5] & ftp_fetch_v_c) & (~ftp_tlu_flush_f[5])) | thr5_by_pass_is_at_c)
    ftp_thr6_fetch_v_c <= (((ftp_curr_fetch_thr_c[6] & ftp_fetch_v_c) & (~ftp_tlu_flush_f[6])) | thr6_by_pass_is_at_c)
    ftp_thr7_fetch_v_c <= (((ftp_curr_fetch_thr_c[7] & ftp_fetch_v_c) & (~ftp_tlu_flush_f[7])) | thr7_by_pass_is_at_c)
    thr0_is_empty_c <= ibu_empty[0]
    thr1_is_empty_c <= ibu_empty[1]
    thr2_is_empty_c <= ibu_empty[2]
    thr3_is_empty_c <= ibu_empty[3]
    thr4_is_empty_c <= ibu_empty[4]
    thr5_is_empty_c <= ibu_empty[5]
    thr6_is_empty_c <= ibu_empty[6]
    thr7_is_empty_c <= ibu_empty[7]
    thr0_room_4ormore <= ibu_room_4ormore[0]
    thr1_room_4ormore <= ibu_room_4ormore[1]
    thr2_room_4ormore <= ibu_room_4ormore[2]
    thr3_room_4ormore <= ibu_room_4ormore[3]
    thr4_room_4ormore <= ibu_room_4ormore[4]
    thr5_room_4ormore <= ibu_room_4ormore[5]
    thr6_room_4ormore <= ibu_room_4ormore[6]
    thr7_room_4ormore <= ibu_room_4ormore[7]
    _ftp_thr0_room_is_less_t_3_9 = (((~thr0_is_empty_c) & (~thr0_room_4ormore)) | ((ftp_thr0_fetch_v_wo_br_bf & ftp_thr0_fetch_v_f) & ftp_thr0_fetch_v_c))
    _ftp_thr0_room_is_less_t_3_10 = (_ftp_thr0_room_is_less_t_3_9 | ((ftp_thr0_fetch_v_wo_br_bf & ftp_thr0_fetch_v_f) & thr0_is_empty_c))
    _ftp_thr0_room_is_less_t_3_11 = (_ftp_thr0_room_is_less_t_3_10 | ((ftp_thr0_fetch_v_wo_br_bf & ftp_thr0_fetch_v_c) & thr0_is_empty_c))
    _ftp_thr0_room_is_less_t_3_12 = ((_ftp_thr0_room_is_less_t_3_11 | ((ftp_thr0_fetch_v_f & ftp_thr0_fetch_v_c) & thr0_is_empty_c)) | (((~thr0_is_empty_c) & thr0_room_4ormore) & ftp_thr0_fetch_v_wo_br_bf))
    _ftp_thr0_room_is_less_t_3_13 = (_ftp_thr0_room_is_less_t_3_12 | (((~thr0_is_empty_c) & thr0_room_4ormore) & ftp_thr0_fetch_v_f))
    _ftp_thr0_room_is_less_t_3_14 = (_ftp_thr0_room_is_less_t_3_13 | (((~thr0_is_empty_c) & thr0_room_4ormore) & ftp_thr0_fetch_v_c))
    ftp_thr0_room_is_less_t_3 <= ((_ftp_thr0_room_is_less_t_3_14 & (~load_flush_w_0_0)) & (~br_room_reset_0_0))
    _ftp_thr1_room_is_less_t_3_15 = (((~thr1_is_empty_c) & (~thr1_room_4ormore)) | ((ftp_thr1_fetch_v_wo_br_bf & ftp_thr1_fetch_v_f) & ftp_thr1_fetch_v_c))
    _ftp_thr1_room_is_less_t_3_16 = (_ftp_thr1_room_is_less_t_3_15 | ((ftp_thr1_fetch_v_wo_br_bf & ftp_thr1_fetch_v_f) & thr1_is_empty_c))
    _ftp_thr1_room_is_less_t_3_17 = (_ftp_thr1_room_is_less_t_3_16 | ((ftp_thr1_fetch_v_wo_br_bf & ftp_thr1_fetch_v_c) & thr1_is_empty_c))
    _ftp_thr1_room_is_less_t_3_18 = ((_ftp_thr1_room_is_less_t_3_17 | ((ftp_thr1_fetch_v_f & ftp_thr1_fetch_v_c) & thr1_is_empty_c)) | (((~thr1_is_empty_c) & thr1_room_4ormore) & ftp_thr1_fetch_v_wo_br_bf))
    _ftp_thr1_room_is_less_t_3_19 = (_ftp_thr1_room_is_less_t_3_18 | (((~thr1_is_empty_c) & thr1_room_4ormore) & ftp_thr1_fetch_v_f))
    _ftp_thr1_room_is_less_t_3_20 = (_ftp_thr1_room_is_less_t_3_19 | (((~thr1_is_empty_c) & thr1_room_4ormore) & ftp_thr1_fetch_v_c))
    ftp_thr1_room_is_less_t_3 <= ((_ftp_thr1_room_is_less_t_3_20 & (~load_flush_w_1_1)) & (~br_room_reset_1_1))
    _ftp_thr2_room_is_less_t_3_21 = (((~thr2_is_empty_c) & (~thr2_room_4ormore)) | ((ftp_thr2_fetch_v_wo_br_bf & ftp_thr2_fetch_v_f) & ftp_thr2_fetch_v_c))
    _ftp_thr2_room_is_less_t_3_22 = (_ftp_thr2_room_is_less_t_3_21 | ((ftp_thr2_fetch_v_wo_br_bf & ftp_thr2_fetch_v_f) & thr2_is_empty_c))
    _ftp_thr2_room_is_less_t_3_23 = (_ftp_thr2_room_is_less_t_3_22 | ((ftp_thr2_fetch_v_wo_br_bf & ftp_thr2_fetch_v_c) & thr2_is_empty_c))
    _ftp_thr2_room_is_less_t_3_24 = ((_ftp_thr2_room_is_less_t_3_23 | ((ftp_thr2_fetch_v_f & ftp_thr2_fetch_v_c) & thr2_is_empty_c)) | (((~thr2_is_empty_c) & thr2_room_4ormore) & ftp_thr2_fetch_v_wo_br_bf))
    _ftp_thr2_room_is_less_t_3_25 = (_ftp_thr2_room_is_less_t_3_24 | (((~thr2_is_empty_c) & thr2_room_4ormore) & ftp_thr2_fetch_v_f))
    _ftp_thr2_room_is_less_t_3_26 = (_ftp_thr2_room_is_less_t_3_25 | (((~thr2_is_empty_c) & thr2_room_4ormore) & ftp_thr2_fetch_v_c))
    ftp_thr2_room_is_less_t_3 <= ((_ftp_thr2_room_is_less_t_3_26 & (~load_flush_w_2_2)) & (~br_room_reset_2_2))
    _ftp_thr3_room_is_less_t_3_27 = (((~thr3_is_empty_c) & (~thr3_room_4ormore)) | ((ftp_thr3_fetch_v_wo_br_bf & ftp_thr3_fetch_v_f) & ftp_thr3_fetch_v_c))
    _ftp_thr3_room_is_less_t_3_28 = (_ftp_thr3_room_is_less_t_3_27 | ((ftp_thr3_fetch_v_wo_br_bf & ftp_thr3_fetch_v_f) & thr3_is_empty_c))
    _ftp_thr3_room_is_less_t_3_29 = (_ftp_thr3_room_is_less_t_3_28 | ((ftp_thr3_fetch_v_wo_br_bf & ftp_thr3_fetch_v_c) & thr3_is_empty_c))
    _ftp_thr3_room_is_less_t_3_30 = ((_ftp_thr3_room_is_less_t_3_29 | ((ftp_thr3_fetch_v_f & ftp_thr3_fetch_v_c) & thr3_is_empty_c)) | (((~thr3_is_empty_c) & thr3_room_4ormore) & ftp_thr3_fetch_v_wo_br_bf))
    _ftp_thr3_room_is_less_t_3_31 = (_ftp_thr3_room_is_less_t_3_30 | (((~thr3_is_empty_c) & thr3_room_4ormore) & ftp_thr3_fetch_v_f))
    _ftp_thr3_room_is_less_t_3_32 = (_ftp_thr3_room_is_less_t_3_31 | (((~thr3_is_empty_c) & thr3_room_4ormore) & ftp_thr3_fetch_v_c))
    ftp_thr3_room_is_less_t_3 <= ((_ftp_thr3_room_is_less_t_3_32 & (~load_flush_w_3_3)) & (~br_room_reset_3_3))
    _ftp_thr4_room_is_less_t_3_33 = (((~thr4_is_empty_c) & (~thr4_room_4ormore)) | ((ftp_thr4_fetch_v_wo_br_bf & ftp_thr4_fetch_v_f) & ftp_thr4_fetch_v_c))
    _ftp_thr4_room_is_less_t_3_34 = (_ftp_thr4_room_is_less_t_3_33 | ((ftp_thr4_fetch_v_wo_br_bf & ftp_thr4_fetch_v_f) & thr4_is_empty_c))
    _ftp_thr4_room_is_less_t_3_35 = (_ftp_thr4_room_is_less_t_3_34 | ((ftp_thr4_fetch_v_wo_br_bf & ftp_thr4_fetch_v_c) & thr4_is_empty_c))
    _ftp_thr4_room_is_less_t_3_36 = ((_ftp_thr4_room_is_less_t_3_35 | ((ftp_thr4_fetch_v_f & ftp_thr4_fetch_v_c) & thr4_is_empty_c)) | (((~thr4_is_empty_c) & thr4_room_4ormore) & ftp_thr4_fetch_v_wo_br_bf))
    _ftp_thr4_room_is_less_t_3_37 = (_ftp_thr4_room_is_less_t_3_36 | (((~thr4_is_empty_c) & thr4_room_4ormore) & ftp_thr4_fetch_v_f))
    _ftp_thr4_room_is_less_t_3_38 = (_ftp_thr4_room_is_less_t_3_37 | (((~thr4_is_empty_c) & thr4_room_4ormore) & ftp_thr4_fetch_v_c))
    ftp_thr4_room_is_less_t_3 <= ((_ftp_thr4_room_is_less_t_3_38 & (~load_flush_w_4_4)) & (~br_room_reset_4_4))
    _ftp_thr5_room_is_less_t_3_39 = (((~thr5_is_empty_c) & (~thr5_room_4ormore)) | ((ftp_thr5_fetch_v_wo_br_bf & ftp_thr5_fetch_v_f) & ftp_thr5_fetch_v_c))
    _ftp_thr5_room_is_less_t_3_40 = (_ftp_thr5_room_is_less_t_3_39 | ((ftp_thr5_fetch_v_wo_br_bf & ftp_thr5_fetch_v_f) & thr5_is_empty_c))
    _ftp_thr5_room_is_less_t_3_41 = (_ftp_thr5_room_is_less_t_3_40 | ((ftp_thr5_fetch_v_wo_br_bf & ftp_thr5_fetch_v_c) & thr5_is_empty_c))
    _ftp_thr5_room_is_less_t_3_42 = ((_ftp_thr5_room_is_less_t_3_41 | ((ftp_thr5_fetch_v_f & ftp_thr5_fetch_v_c) & thr5_is_empty_c)) | (((~thr5_is_empty_c) & thr5_room_4ormore) & ftp_thr5_fetch_v_wo_br_bf))
    _ftp_thr5_room_is_less_t_3_43 = (_ftp_thr5_room_is_less_t_3_42 | (((~thr5_is_empty_c) & thr5_room_4ormore) & ftp_thr5_fetch_v_f))
    _ftp_thr5_room_is_less_t_3_44 = (_ftp_thr5_room_is_less_t_3_43 | (((~thr5_is_empty_c) & thr5_room_4ormore) & ftp_thr5_fetch_v_c))
    ftp_thr5_room_is_less_t_3 <= ((_ftp_thr5_room_is_less_t_3_44 & (~load_flush_w_5_5)) & (~br_room_reset_5_5))
    _ftp_thr6_room_is_less_t_3_45 = (((~thr6_is_empty_c) & (~thr6_room_4ormore)) | ((ftp_thr6_fetch_v_wo_br_bf & ftp_thr6_fetch_v_f) & ftp_thr6_fetch_v_c))
    _ftp_thr6_room_is_less_t_3_46 = (_ftp_thr6_room_is_less_t_3_45 | ((ftp_thr6_fetch_v_wo_br_bf & ftp_thr6_fetch_v_f) & thr6_is_empty_c))
    _ftp_thr6_room_is_less_t_3_47 = (_ftp_thr6_room_is_less_t_3_46 | ((ftp_thr6_fetch_v_wo_br_bf & ftp_thr6_fetch_v_c) & thr6_is_empty_c))
    _ftp_thr6_room_is_less_t_3_48 = ((_ftp_thr6_room_is_less_t_3_47 | ((ftp_thr6_fetch_v_f & ftp_thr6_fetch_v_c) & thr6_is_empty_c)) | (((~thr6_is_empty_c) & thr6_room_4ormore) & ftp_thr6_fetch_v_wo_br_bf))
    _ftp_thr6_room_is_less_t_3_49 = (_ftp_thr6_room_is_less_t_3_48 | (((~thr6_is_empty_c) & thr6_room_4ormore) & ftp_thr6_fetch_v_f))
    _ftp_thr6_room_is_less_t_3_50 = (_ftp_thr6_room_is_less_t_3_49 | (((~thr6_is_empty_c) & thr6_room_4ormore) & ftp_thr6_fetch_v_c))
    ftp_thr6_room_is_less_t_3 <= ((_ftp_thr6_room_is_less_t_3_50 & (~load_flush_w_6_6)) & (~br_room_reset_6_6))
    _ftp_thr7_room_is_less_t_3_51 = (((~thr7_is_empty_c) & (~thr7_room_4ormore)) | ((ftp_thr7_fetch_v_wo_br_bf & ftp_thr7_fetch_v_f) & ftp_thr7_fetch_v_c))
    _ftp_thr7_room_is_less_t_3_52 = (_ftp_thr7_room_is_less_t_3_51 | ((ftp_thr7_fetch_v_wo_br_bf & ftp_thr7_fetch_v_f) & thr7_is_empty_c))
    _ftp_thr7_room_is_less_t_3_53 = (_ftp_thr7_room_is_less_t_3_52 | ((ftp_thr7_fetch_v_wo_br_bf & ftp_thr7_fetch_v_c) & thr7_is_empty_c))
    _ftp_thr7_room_is_less_t_3_54 = ((_ftp_thr7_room_is_less_t_3_53 | ((ftp_thr7_fetch_v_f & ftp_thr7_fetch_v_c) & thr7_is_empty_c)) | (((~thr7_is_empty_c) & thr7_room_4ormore) & ftp_thr7_fetch_v_wo_br_bf))
    _ftp_thr7_room_is_less_t_3_55 = (_ftp_thr7_room_is_less_t_3_54 | (((~thr7_is_empty_c) & thr7_room_4ormore) & ftp_thr7_fetch_v_f))
    _ftp_thr7_room_is_less_t_3_56 = (_ftp_thr7_room_is_less_t_3_55 | (((~thr7_is_empty_c) & thr7_room_4ormore) & ftp_thr7_fetch_v_c))
    ftp_thr7_room_is_less_t_3 <= ((_ftp_thr7_room_is_less_t_3_56 & (~load_flush_w_7_7)) & (~br_room_reset_7_7))
    tsm_thr0_ready_hp_bf <= ready_hp_bf[0]
    tsm_thr1_ready_hp_bf <= ready_hp_bf[1]
    tsm_thr2_ready_hp_bf <= ready_hp_bf[2]
    tsm_thr3_ready_hp_bf <= ready_hp_bf[3]
    tsm_thr4_ready_hp_bf <= ready_hp_bf[4]
    tsm_thr5_ready_hp_bf <= ready_hp_bf[5]
    tsm_thr6_ready_hp_bf <= ready_hp_bf[6]
    tsm_thr7_ready_hp_bf <= ready_hp_bf[7]
    ftp_unused <= cat(
      tsm_thr7_ready_hp_bf, tsm_thr6_ready_hp_bf, tsm_thr5_ready_hp_bf, tsm_thr4_ready_hp_bf,
      tsm_thr3_ready_hp_bf, tsm_thr2_ready_hp_bf, tsm_thr1_ready_hp_bf, tsm_thr0_ready_hp_bf
    )
    _ftp_reset_fill_wait_57 = ((((tsm_thr0_fill_rdy0 | tsm_thr1_fill_rdy0) | tsm_thr2_fill_rdy0) | tsm_thr3_fill_rdy0) | tsm_thr4_fill_rdy0)
    ftp_reset_fill_wait <= (((_ftp_reset_fill_wait_57 | tsm_thr5_fill_rdy0) | tsm_thr6_fill_rdy0) | tsm_thr7_fill_rdy0)
    thr0_kill_by_pass_bbf <= (cmu_thr0_data_ready & (tsm_thr0_ignore_by_pass | thr0_redirect_bf))
    thr1_kill_by_pass_bbf <= (cmu_thr1_data_ready & (tsm_thr1_ignore_by_pass | thr1_redirect_bf))
    thr2_kill_by_pass_bbf <= (cmu_thr2_data_ready & (tsm_thr2_ignore_by_pass | thr2_redirect_bf))
    thr3_kill_by_pass_bbf <= (cmu_thr3_data_ready & (tsm_thr3_ignore_by_pass | thr3_redirect_bf))
    thr4_kill_by_pass_bbf <= (cmu_thr4_data_ready & (tsm_thr4_ignore_by_pass | thr4_redirect_bf))
    thr5_kill_by_pass_bbf <= (cmu_thr5_data_ready & (tsm_thr5_ignore_by_pass | thr5_redirect_bf))
    thr6_kill_by_pass_bbf <= (cmu_thr6_data_ready & (tsm_thr6_ignore_by_pass | thr6_redirect_bf))
    thr7_kill_by_pass_bbf <= (cmu_thr7_data_ready & (tsm_thr7_ignore_by_pass | thr7_redirect_bf))
    _byp_valid_in_58 = (((thr0_kill_by_pass_bbf | thr1_kill_by_pass_bbf) | thr2_kill_by_pass_bbf) | thr3_kill_by_pass_bbf)
    _byp_valid_in_59 = ((((_byp_valid_in_58 | thr4_kill_by_pass_bbf) | thr5_kill_by_pass_bbf) | thr6_kill_by_pass_bbf) | thr7_kill_by_pass_bbf)
    byp_valid_in <= (cmu_any_data_ready & (~_byp_valid_in_59))
    _kill2_by_pass_bf_60 = (((by_pass_sel_bf[0] & thr0_redirect_bf) | (by_pass_sel_bf[1] & thr1_redirect_bf)) | (by_pass_sel_bf[2] & thr2_redirect_bf))
    _kill2_by_pass_bf_61 = ((_kill2_by_pass_bf_60 | (by_pass_sel_bf[3] & thr3_redirect_bf)) | (by_pass_sel_bf[4] & thr4_redirect_bf))
    _kill2_by_pass_bf_62 = ((_kill2_by_pass_bf_61 | (by_pass_sel_bf[5] & thr5_redirect_bf)) | (by_pass_sel_bf[6] & thr6_redirect_bf))
    kill2_by_pass_bf <= (_kill2_by_pass_bf_62 | (by_pass_sel_bf[7] & thr7_redirect_bf))
    _bypass_thread_killed_63 = ((((thr7_kill_by_pass_bf | thr6_kill_by_pass_bf) | thr5_kill_by_pass_bf) | thr4_kill_by_pass_bf) | thr3_kill_by_pass_bf)
    _bypass_thread_killed_64 = (((_bypass_thread_killed_63 | thr2_kill_by_pass_bf) | thr1_kill_by_pass_bf) | thr0_kill_by_pass_bf)
    bypass_thread_killed <= (_bypass_thread_killed_64 | kill2_by_pass_bf)
    by_pass_valid_bf <= (ftp_byp_valid & (~bypass_thread_killed))
    prev_by_pass_at_cycle_1 <= (cycle_2_by_pass_ok_f | cycle_3_by_pass_ok_c)
    prev_by_pass_at_cycle_2 <= cycle_3_by_pass_ok_f
    _cycle_2_by_pass_ok_bf_65 = ((ftp_fetch_v_c_unq | prev_by_pass_at_cycle_1) & (~(ftp_fetch_v_dup_f | prev_by_pass_at_cycle_2)))
    cycle_2_by_pass_ok_bf <= (_cycle_2_by_pass_ok_bf_65 & by_pass_valid_bf)
    cycle_3_by_pass_ok_bf <= (((ftp_fetch_v_c_unq | prev_by_pass_at_cycle_1) & (ftp_fetch_v_dup_f | prev_by_pass_at_cycle_2)) & by_pass_valid_bf)
    by_pass_valid_f <= (by_pass_valid_unq_f & (~bypass_thread_redirected_p_f))
    _bypass_thread_redirected_p_f_66 = (((thr0_redirect_bf & by_pass_sel_f[0]) | (thr1_redirect_bf & by_pass_sel_f[1])) | (thr2_redirect_bf & by_pass_sel_f[2]))
    _bypass_thread_redirected_p_f_67 = ((_bypass_thread_redirected_p_f_66 | (thr3_redirect_bf & by_pass_sel_f[3])) | (thr4_redirect_bf & by_pass_sel_f[4]))
    _bypass_thread_redirected_p_f_68 = ((_bypass_thread_redirected_p_f_67 | (thr5_redirect_bf & by_pass_sel_f[5])) | (thr6_redirect_bf & by_pass_sel_f[6]))
    bypass_thread_redirected_p_f <= (_bypass_thread_redirected_p_f_68 | (thr7_redirect_bf & by_pass_sel_f[7]))
    _bypass_thread_redirected_f_69 = (((thr0_red_no_br_bf | thr0_redirect_bf) & by_pass_sel_f[0]) | ((thr1_red_no_br_bf | thr1_redirect_bf) & by_pass_sel_f[1]))
    _bypass_thread_redirected_f_70 = ((_bypass_thread_redirected_f_69 | ((thr2_red_no_br_bf | thr2_redirect_bf) & by_pass_sel_f[2])) | ((thr3_red_no_br_bf | thr3_redirect_bf) & by_pass_sel_f[3]))
    _bypass_thread_redirected_f_71 = ((_bypass_thread_redirected_f_70 | ((thr4_red_no_br_bf | thr4_redirect_bf) & by_pass_sel_f[4])) | ((thr5_red_no_br_bf | thr5_redirect_bf) & by_pass_sel_f[5]))
    bypass_thread_redirected_f <= ((_bypass_thread_redirected_f_71 | ((thr6_red_no_br_bf | thr6_redirect_bf) & by_pass_sel_f[6])) | ((thr7_red_no_br_bf | thr7_redirect_bf) & by_pass_sel_f[7]))
    next_by_pass_c_valid <= (by_pass_valid_f & (~bypass_thread_redirected_f))
    sel_by_pass_cycle_2_int_f <= (cycle_2_by_pass_ok_f & by_pass_valid_f)
    sel_by_pass_cycle_3_int_c <= (cycle_3_by_pass_ok_c & by_pass_valid_c)
    thr0_by_pass_valid_bf <= by_pass_sel_bf[0]
    thr1_by_pass_valid_bf <= by_pass_sel_bf[1]
    thr2_by_pass_valid_bf <= by_pass_sel_bf[2]
    thr3_by_pass_valid_bf <= by_pass_sel_bf[3]
    thr4_by_pass_valid_bf <= by_pass_sel_bf[4]
    thr5_by_pass_valid_bf <= by_pass_sel_bf[5]
    thr6_by_pass_valid_bf <= by_pass_sel_bf[6]
    thr7_by_pass_valid_bf <= by_pass_sel_bf[7]
    thr0_by_pass_valid_f <= (by_pass_sel_f[0] & sel_by_pass_cycle_2_int_f)
    thr1_by_pass_valid_f <= (by_pass_sel_f[1] & sel_by_pass_cycle_2_int_f)
    thr2_by_pass_valid_f <= (by_pass_sel_f[2] & sel_by_pass_cycle_2_int_f)
    thr3_by_pass_valid_f <= (by_pass_sel_f[3] & sel_by_pass_cycle_2_int_f)
    thr4_by_pass_valid_f <= (by_pass_sel_f[4] & sel_by_pass_cycle_2_int_f)
    thr5_by_pass_valid_f <= (by_pass_sel_f[5] & sel_by_pass_cycle_2_int_f)
    thr6_by_pass_valid_f <= (by_pass_sel_f[6] & sel_by_pass_cycle_2_int_f)
    thr7_by_pass_valid_f <= (by_pass_sel_f[7] & sel_by_pass_cycle_2_int_f)
    thr0_by_pass_valid_c <= (by_pass_sel_c[0] & sel_by_pass_cycle_3_int_c)
    thr1_by_pass_valid_c <= (by_pass_sel_c[1] & sel_by_pass_cycle_3_int_c)
    thr2_by_pass_valid_c <= (by_pass_sel_c[2] & sel_by_pass_cycle_3_int_c)
    thr3_by_pass_valid_c <= (by_pass_sel_c[3] & sel_by_pass_cycle_3_int_c)
    thr4_by_pass_valid_c <= (by_pass_sel_c[4] & sel_by_pass_cycle_3_int_c)
    thr5_by_pass_valid_c <= (by_pass_sel_c[5] & sel_by_pass_cycle_3_int_c)
    thr6_by_pass_valid_c <= (by_pass_sel_c[6] & sel_by_pass_cycle_3_int_c)
    thr7_by_pass_valid_c <= (by_pass_sel_c[7] & sel_by_pass_cycle_3_int_c)
    thr0_by_pass_is_at_c <= ((thr0_by_pass_valid_bf | thr0_by_pass_valid_f) | thr0_by_pass_valid_c)
    thr1_by_pass_is_at_c <= ((thr1_by_pass_valid_bf | thr1_by_pass_valid_f) | thr1_by_pass_valid_c)
    thr2_by_pass_is_at_c <= ((thr2_by_pass_valid_bf | thr2_by_pass_valid_f) | thr2_by_pass_valid_c)
    thr3_by_pass_is_at_c <= ((thr3_by_pass_valid_bf | thr3_by_pass_valid_f) | thr3_by_pass_valid_c)
    thr4_by_pass_is_at_c <= ((thr4_by_pass_valid_bf | thr4_by_pass_valid_f) | thr4_by_pass_valid_c)
    thr5_by_pass_is_at_c <= ((thr5_by_pass_valid_bf | thr5_by_pass_valid_f) | thr5_by_pass_valid_c)
    thr6_by_pass_is_at_c <= ((thr6_by_pass_valid_bf | thr6_by_pass_valid_f) | thr6_by_pass_valid_c)
    thr7_by_pass_is_at_c <= ((thr7_by_pass_valid_bf | thr7_by_pass_valid_f) | thr7_by_pass_valid_c)
    thr0_by_pass_cycle_2_bf <= (by_pass_sel_bf[0] & cycle_2_by_pass_ok_bf)
    thr0_by_pass_cycle_3_f <= (by_pass_sel_f[0] & cycle_3_by_pass_ok_f)
    thr1_by_pass_cycle_2_bf <= (by_pass_sel_bf[1] & cycle_2_by_pass_ok_bf)
    thr1_by_pass_cycle_3_f <= (by_pass_sel_f[1] & cycle_3_by_pass_ok_f)
    thr2_by_pass_cycle_2_bf <= (by_pass_sel_bf[2] & cycle_2_by_pass_ok_bf)
    thr2_by_pass_cycle_3_f <= (by_pass_sel_f[2] & cycle_3_by_pass_ok_f)
    thr3_by_pass_cycle_2_bf <= (by_pass_sel_bf[3] & cycle_2_by_pass_ok_bf)
    thr3_by_pass_cycle_3_f <= (by_pass_sel_f[3] & cycle_3_by_pass_ok_f)
    thr4_by_pass_cycle_2_bf <= (by_pass_sel_bf[4] & cycle_2_by_pass_ok_bf)
    thr4_by_pass_cycle_3_f <= (by_pass_sel_f[4] & cycle_3_by_pass_ok_f)
    thr5_by_pass_cycle_2_bf <= (by_pass_sel_bf[5] & cycle_2_by_pass_ok_bf)
    thr5_by_pass_cycle_3_f <= (by_pass_sel_f[5] & cycle_3_by_pass_ok_f)
    thr6_by_pass_cycle_2_bf <= (by_pass_sel_bf[6] & cycle_2_by_pass_ok_bf)
    thr6_by_pass_cycle_3_f <= (by_pass_sel_f[6] & cycle_3_by_pass_ok_f)
    thr7_by_pass_cycle_2_bf <= (by_pass_sel_bf[7] & cycle_2_by_pass_ok_bf)
    thr7_by_pass_cycle_3_f <= (by_pass_sel_f[7] & cycle_3_by_pass_ok_f)
    thr0_by_pass_next_cycle_at_c <= (thr0_by_pass_cycle_2_bf | thr0_by_pass_cycle_3_f)
    thr1_by_pass_next_cycle_at_c <= (thr1_by_pass_cycle_2_bf | thr1_by_pass_cycle_3_f)
    thr2_by_pass_next_cycle_at_c <= (thr2_by_pass_cycle_2_bf | thr2_by_pass_cycle_3_f)
    thr3_by_pass_next_cycle_at_c <= (thr3_by_pass_cycle_2_bf | thr3_by_pass_cycle_3_f)
    thr4_by_pass_next_cycle_at_c <= (thr4_by_pass_cycle_2_bf | thr4_by_pass_cycle_3_f)
    thr5_by_pass_next_cycle_at_c <= (thr5_by_pass_cycle_2_bf | thr5_by_pass_cycle_3_f)
    thr6_by_pass_next_cycle_at_c <= (thr6_by_pass_cycle_2_bf | thr6_by_pass_cycle_3_f)
    thr7_by_pass_next_cycle_at_c <= (thr7_by_pass_cycle_2_bf | thr7_by_pass_cycle_3_f)
    thr0_by_pass_2_cycles_at_c <= (by_pass_sel_bf[0] & cycle_3_by_pass_ok_bf)
    thr1_by_pass_2_cycles_at_c <= (by_pass_sel_bf[1] & cycle_3_by_pass_ok_bf)
    thr2_by_pass_2_cycles_at_c <= (by_pass_sel_bf[2] & cycle_3_by_pass_ok_bf)
    thr3_by_pass_2_cycles_at_c <= (by_pass_sel_bf[3] & cycle_3_by_pass_ok_bf)
    thr4_by_pass_2_cycles_at_c <= (by_pass_sel_bf[4] & cycle_3_by_pass_ok_bf)
    thr5_by_pass_2_cycles_at_c <= (by_pass_sel_bf[5] & cycle_3_by_pass_ok_bf)
    thr6_by_pass_2_cycles_at_c <= (by_pass_sel_bf[6] & cycle_3_by_pass_ok_bf)
    thr7_by_pass_2_cycles_at_c <= (by_pass_sel_bf[7] & cycle_3_by_pass_ok_bf)
    _fetch_same_thr_again_bf_72 = ((ftp_curr_fetch_thr_bf[0] & ftp_curr_fetch_thr_f[0]) | (ftp_curr_fetch_thr_bf[1] & ftp_curr_fetch_thr_f[1]))
    _fetch_same_thr_again_bf_73 = ((_fetch_same_thr_again_bf_72 | (ftp_curr_fetch_thr_bf[2] & ftp_curr_fetch_thr_f[2])) | (ftp_curr_fetch_thr_bf[3] & ftp_curr_fetch_thr_f[3]))
    _fetch_same_thr_again_bf_74 = ((_fetch_same_thr_again_bf_73 | (ftp_curr_fetch_thr_bf[4] & ftp_curr_fetch_thr_f[4])) | (ftp_curr_fetch_thr_bf[5] & ftp_curr_fetch_thr_f[5]))
    _fetch_same_thr_again_bf_75 = ((_fetch_same_thr_again_bf_74 | (ftp_curr_fetch_thr_bf[6] & ftp_curr_fetch_thr_f[6])) | (ftp_curr_fetch_thr_bf[7] & ftp_curr_fetch_thr_f[7]))
    fetch_same_thr_again_bf <= (_fetch_same_thr_again_bf_75 & ftp_fetch_v_dup_f)
    _br0_matches_curr_76 = ((((~ftp_tid0_e[1]) & (~ftp_tid0_e[0])) & ftp_curr_fetch_thr_bf[0]) | (((~ftp_tid0_e[1]) & ftp_tid0_e[0]) & ftp_curr_fetch_thr_bf[1]))
    br0_matches_curr <= ((_br0_matches_curr_76 | ((ftp_tid0_e[1] & (~ftp_tid0_e[0])) & ftp_curr_fetch_thr_bf[2])) | ((ftp_tid0_e[1] & ftp_tid0_e[0]) & ftp_curr_fetch_thr_bf[3]))
    _br1_matches_curr_77 = ((((~ftp_tid1_e[1]) & (~ftp_tid1_e[0])) & ftp_curr_fetch_thr_bf[4]) | (((~ftp_tid1_e[1]) & ftp_tid1_e[0]) & ftp_curr_fetch_thr_bf[5]))
    br1_matches_curr <= ((_br1_matches_curr_77 | ((ftp_tid1_e[1] & (~ftp_tid1_e[0])) & ftp_curr_fetch_thr_bf[6])) | ((ftp_tid1_e[1] & ftp_tid1_e[0]) & ftp_curr_fetch_thr_bf[7]))
    next_pstate_am_ <= (~tlu_pstate_am)
    _ftp_curr_pstate_am_bf__78 = ((ftp_curr_fetch_thr_bf[0] & ftp_pstate_am_bf_[0]) | (ftp_curr_fetch_thr_bf[1] & ftp_pstate_am_bf_[1]))
    _ftp_curr_pstate_am_bf__79 = ((_ftp_curr_pstate_am_bf__78 | (ftp_curr_fetch_thr_bf[2] & ftp_pstate_am_bf_[2])) | (ftp_curr_fetch_thr_bf[3] & ftp_pstate_am_bf_[3]))
    _ftp_curr_pstate_am_bf__80 = ((_ftp_curr_pstate_am_bf__79 | (ftp_curr_fetch_thr_bf[4] & ftp_pstate_am_bf_[4])) | (ftp_curr_fetch_thr_bf[5] & ftp_pstate_am_bf_[5]))
    ftp_curr_pstate_am_bf_ <= ((_ftp_curr_pstate_am_bf__80 | (ftp_curr_fetch_thr_bf[6] & ftp_pstate_am_bf_[6])) | (ftp_curr_fetch_thr_bf[7] & ftp_pstate_am_bf_[7]))
    reload_in <= itc_demap_next
    next_ftp_ith_det_req_bf <= (next_ith_det_req & (~(reload_in | reload)))
    next_select_itc_va <= ((reload_in | reload) | mbi_run_bf)
    next_sel_am_5 <= (next_ftp_ith_det_req_bf & (~next_select_itc_va))
    next_thr0_pid_data <= mux((lsu_ifu_wr_pid & (lsu_ifu_tid_w == lit(0, width: 3))), lsu_ifu_pid_data, thr0_pid_data)
    next_thr1_pid_data <= mux((lsu_ifu_wr_pid & (lsu_ifu_tid_w == lit(1, width: 3))), lsu_ifu_pid_data, thr1_pid_data)
    next_thr2_pid_data <= mux((lsu_ifu_wr_pid & (lsu_ifu_tid_w == lit(2, width: 3))), lsu_ifu_pid_data, thr2_pid_data)
    next_thr3_pid_data <= mux((lsu_ifu_wr_pid & (lsu_ifu_tid_w == lit(3, width: 3))), lsu_ifu_pid_data, thr3_pid_data)
    next_thr4_pid_data <= mux((lsu_ifu_wr_pid & (lsu_ifu_tid_w == lit(4, width: 3))), lsu_ifu_pid_data, thr4_pid_data)
    next_thr5_pid_data <= mux((lsu_ifu_wr_pid & (lsu_ifu_tid_w == lit(5, width: 3))), lsu_ifu_pid_data, thr5_pid_data)
    next_thr6_pid_data <= mux((lsu_ifu_wr_pid & (lsu_ifu_tid_w == lit(6, width: 3))), lsu_ifu_pid_data, thr6_pid_data)
    next_thr7_pid_data <= mux((lsu_ifu_wr_pid & (lsu_ifu_tid_w == lit(7, width: 3))), lsu_ifu_pid_data, thr7_pid_data)
    _ftp_curr_pid_bf_81 = ((ftp_itb_fetch_thr_dup_bf[7].replicate(3) & thr7_pid_data) | (ftp_itb_fetch_thr_dup_bf[6].replicate(3) & thr6_pid_data))
    _ftp_curr_pid_bf_82 = ((_ftp_curr_pid_bf_81 | (ftp_itb_fetch_thr_dup_bf[5].replicate(3) & thr5_pid_data)) | (ftp_itb_fetch_thr_dup_bf[4].replicate(3) & thr4_pid_data))
    _ftp_curr_pid_bf_83 = ((_ftp_curr_pid_bf_82 | (ftp_itb_fetch_thr_dup_bf[3].replicate(3) & thr3_pid_data)) | (ftp_itb_fetch_thr_dup_bf[2].replicate(3) & thr2_pid_data))
    ftp_curr_pid_bf <= ((_ftp_curr_pid_bf_83 | (ftp_itb_fetch_thr_dup_bf[1].replicate(3) & thr1_pid_data)) | (ftp_itb_fetch_thr_dup_bf[0].replicate(3) & thr0_pid_data))
    ftp_thr7_pid_data <= thr7_pid_data
    ftp_thr6_pid_data <= thr6_pid_data
    ftp_thr5_pid_data <= thr5_pid_data
    ftp_thr4_pid_data <= thr4_pid_data
    ftp_thr3_pid_data <= thr3_pid_data
    ftp_thr2_pid_data <= thr2_pid_data
    ftp_thr1_pid_data <= thr1_pid_data
    ftp_thr0_pid_data <= thr0_pid_data
    ftp_thr0_go_to_sf_wait <= (((ftp_fetch_thr_q_f_0_0 & (~invalidation_req_f)) | (by_pass_valid_bf & by_pass_sel_bf[0])) & agc_thr0_sf_valid_f)
    ftp_thr1_go_to_sf_wait <= (((ftp_fetch_thr_q_f_1_1 & (~invalidation_req_f)) | (by_pass_valid_bf & by_pass_sel_bf[1])) & agc_thr1_sf_valid_f)
    ftp_thr2_go_to_sf_wait <= (((ftp_fetch_thr_q_f_2_2 & (~invalidation_req_f)) | (by_pass_valid_bf & by_pass_sel_bf[2])) & agc_thr2_sf_valid_f)
    ftp_thr3_go_to_sf_wait <= (((ftp_fetch_thr_q_f_3_3 & (~invalidation_req_f)) | (by_pass_valid_bf & by_pass_sel_bf[3])) & agc_thr3_sf_valid_f)
    ftp_thr4_go_to_sf_wait <= (((ftp_fetch_thr_q_f_4_4 & (~invalidation_req_f)) | (by_pass_valid_bf & by_pass_sel_bf[4])) & agc_thr4_sf_valid_f)
    ftp_thr5_go_to_sf_wait <= (((ftp_fetch_thr_q_f_5_5 & (~invalidation_req_f)) | (by_pass_valid_bf & by_pass_sel_bf[5])) & agc_thr5_sf_valid_f)
    ftp_thr6_go_to_sf_wait <= (((ftp_fetch_thr_q_f_6_6 & (~invalidation_req_f)) | (by_pass_valid_bf & by_pass_sel_bf[6])) & agc_thr6_sf_valid_f)
    ftp_thr7_go_to_sf_wait <= (((ftp_fetch_thr_q_f_7_7 & (~invalidation_req_f)) | (by_pass_valid_bf & by_pass_sel_bf[7])) & agc_thr7_sf_valid_f)
    _invalidation_req_f_84 = ((ftp_fetch_thr_q_f_0_0 & agc_invalidation_req_ff[0]) | (ftp_fetch_thr_q_f_1_1 & agc_invalidation_req_ff[1]))
    _invalidation_req_f_85 = ((_invalidation_req_f_84 | (ftp_fetch_thr_q_f_2_2 & agc_invalidation_req_ff[2])) | (ftp_fetch_thr_q_f_3_3 & agc_invalidation_req_ff[3]))
    _invalidation_req_f_86 = ((_invalidation_req_f_85 | (ftp_fetch_thr_q_f_4_4 & agc_invalidation_req_ff[4])) | (ftp_fetch_thr_q_f_5_5 & agc_invalidation_req_ff[5]))
    invalidation_req_f <= ((_invalidation_req_f_86 | (ftp_fetch_thr_q_f_6_6 & agc_invalidation_req_ff[6])) | (ftp_fetch_thr_q_f_7_7 & agc_invalidation_req_ff[7]))
    thr0_pc_muxed_f <= mux(ftp_thr0_sel_br_bf, agd_address0_m, agd_thr0_pc_4_2_f)
    thr1_pc_muxed_f <= mux(ftp_thr1_sel_br_bf, agd_address0_m, agd_thr1_pc_4_2_f)
    thr2_pc_muxed_f <= mux(ftp_thr2_sel_br_bf, agd_address0_m, agd_thr2_pc_4_2_f)
    thr3_pc_muxed_f <= mux(ftp_thr3_sel_br_bf, agd_address0_m, agd_thr3_pc_4_2_f)
    thr4_pc_muxed_f <= mux(ftp_thr4_sel_br_bf, agd_address1_m, agd_thr4_pc_4_2_f)
    thr5_pc_muxed_f <= mux(ftp_thr5_sel_br_bf, agd_address1_m, agd_thr5_pc_4_2_f)
    thr6_pc_muxed_f <= mux(ftp_thr6_sel_br_bf, agd_address1_m, agd_thr6_pc_4_2_f)
    thr7_pc_muxed_f <= mux(ftp_thr7_sel_br_bf, agd_address1_m, agd_thr7_pc_4_2_f)
    _new_thr_pc_bf_87 = ((ftp_curr_fetch_thr_bf[0].replicate(3) & thr0_pc_muxed_f) | (ftp_curr_fetch_thr_bf[1].replicate(3) & thr1_pc_muxed_f))
    _new_thr_pc_bf_88 = ((_new_thr_pc_bf_87 | (ftp_curr_fetch_thr_bf[2].replicate(3) & thr2_pc_muxed_f)) | (ftp_curr_fetch_thr_bf[3].replicate(3) & thr3_pc_muxed_f))
    _new_thr_pc_bf_89 = ((_new_thr_pc_bf_88 | (ftp_curr_fetch_thr_bf[4].replicate(3) & thr4_pc_muxed_f)) | (ftp_curr_fetch_thr_bf[5].replicate(3) & thr5_pc_muxed_f))
    new_thr_pc_bf <= ((_new_thr_pc_bf_89 | (ftp_curr_fetch_thr_bf[6].replicate(3) & thr6_pc_muxed_f)) | (ftp_curr_fetch_thr_bf[7].replicate(3) & thr7_pc_muxed_f))
    _ic_index_bf_90 = ((ic_pwr_sel_index_0_0.replicate(3) & new_thr_pc_bf) | (ic_pwr_sel_index_1_1.replicate(3) & curr_thr_pc_bf))
    ic_index_bf <= (_ic_index_bf_90 | (ic_pwr_sel_index_2_2.replicate(3) & asi_addr_bf))
    ftp_icd_quad_3_en_bf <= ((((hp_pickready | ic_pwr_sel_index_2_2) | ftp_fill_req_q_bf) | (~ifu_ic_pmen)) | mbi_run_bf)
    _ftp_icd_quad_2_en_bf_91 = (((~(ic_index_bf == lit(7, width: 3))) & (hp_pickready | ic_pwr_sel_index_2_2)) | ftp_fill_req_q_bf)
    ftp_icd_quad_2_en_bf <= ((_ftp_icd_quad_2_en_bf_91 | (~ifu_ic_pmen)) | mbi_run_bf)
    _ftp_icd_quad_1_en_bf_92 = (((~(ic_index_bf[2..1] == lit(3, width: 2))) & (hp_pickready | ic_pwr_sel_index_2_2)) | ftp_fill_req_q_bf)
    ftp_icd_quad_1_en_bf <= ((_ftp_icd_quad_1_en_bf_92 | (~ifu_ic_pmen)) | mbi_run_bf)
    _ftp_icd_quad_0_en_bf_93 = ((~(cat(ic_index_bf[2], ic_index_bf[0]) == lit(3, width: 2))) & (hp_pickready | ic_pwr_sel_index_2_2))
    _ftp_icd_quad_0_en_bf_94 = (((~(ic_index_bf[2..1] == lit(3, width: 2))) & (hp_pickready | ic_pwr_sel_index_2_2)) | _ftp_icd_quad_0_en_bf_93)
    ftp_icd_quad_0_en_bf <= (((_ftp_icd_quad_0_en_bf_94 | ftp_fill_req_q_bf) | (~ifu_ic_pmen)) | mbi_run_bf)
    se <= tcu_scan_en
    br_reg_scanin <= scan_in
    tlu_flush_ifu_req_scanin <= br_reg_scanout
    br_tid_reg_scanin <= tlu_flush_ifu_req_scanout
    tid_dec_w_reg_scanin <= br_tid_reg_scanout
    tid_bf_reg_scanin <= tid_dec_w_reg_scanout
    top_lruf_scanin <= tid_bf_reg_scanout
    bot_lruf_scanin <= top_lruf_scanout
    favor_top_reg_scanin <= bot_lruf_scanout
    curr_fetch_thr_f_reg_scanin <= favor_top_reg_scanout
    curr_fetch_thr_c_reg_scanin <= curr_fetch_thr_f_reg_scanout
    inv_line_reg_scanin <= curr_fetch_thr_c_reg_scanout
    fill_req_bf_reg_scanin <= inv_line_reg_scanout
    rd_is_first_reg_scanin <= fill_req_bf_reg_scanout
    wr_request_pending_reg_scanin <= rd_is_first_reg_scanout
    ic_wr_req_ff_reg_scanin <= wr_request_pending_reg_scanout
    ic_rd_req_ff_reg_scanin <= ic_wr_req_ff_reg_scanout
    tg_wr_req_ff_reg_scanin <= ic_rd_req_ff_reg_scanout
    tg_rd_req_ff_reg_scanin <= tg_wr_req_ff_reg_scanout
    itt_rd_req_ff_reg_scanin <= tg_rd_req_ff_reg_scanout
    itd_rd_req_ff_reg_scanin <= itt_rd_req_ff_reg_scanout
    ith_det_req_ff_reg_scanin <= itd_rd_req_ff_reg_scanout
    itlb_probe_l_reg_scanin <= ith_det_req_ff_reg_scanout
    fill_req_bf_q_reg_scanin <= itlb_probe_l_reg_scanout
    mbist_in_reg_scanin <= fill_req_bf_q_reg_scanout
    itlb_cam_vld_reg_scanin <= mbist_in_reg_scanout
    itlb_bypass_lat_scanin <= itlb_cam_vld_reg_scanout
    ic_rd_done_f_reg_scanin <= itlb_bypass_lat_scanout
    ic_rd_done_c_reg_scanin <= ic_rd_done_f_reg_scanout
    ic_rd_done_p_reg_scanin <= ic_rd_done_c_reg_scanout
    ic_wr_done_f_reg_scanin <= ic_rd_done_p_reg_scanout
    tg_rd_done_f_reg_scanin <= ic_wr_done_f_reg_scanout
    tg_rd_done_c_reg_scanin <= tg_rd_done_f_reg_scanout
    tg_wr_done_f_reg_scanin <= tg_rd_done_c_reg_scanout
    it_rd_done_f_reg_scanin <= tg_wr_done_f_reg_scanout
    it_rd_done_c_reg_scanin <= it_rd_done_f_reg_scanout
    asi_rd_done_reg_scanin <= it_rd_done_c_reg_scanout
    asi_wr_done_reg_scanin <= asi_rd_done_reg_scanout
    asi_it_rd_done_reg_scanin <= asi_wr_done_reg_scanout
    itlb_sel_tag_f_reg_scanin <= asi_it_rd_done_reg_scanout
    itlb_sel_data_f_reg_scanin <= itlb_sel_tag_f_reg_scanout
    itlb_sel_pa_f_reg_scanin <= itlb_sel_data_f_reg_scanout
    itlb_sel_c_reg_scanin <= itlb_sel_pa_f_reg_scanout
    thrx_redirect_reg_scanin <= itlb_sel_c_reg_scanout
    fetch_v_f_reg_scanin <= thrx_redirect_reg_scanout
    fetch_v_f_dup_reg_scanin <= fetch_v_f_reg_scanout
    fetch_v_c_reg_scanin <= fetch_v_f_dup_reg_scanout
    enabled_thr_reg_scanin <= fetch_v_c_reg_scanout
    ready_fp_reg_scanin <= enabled_thr_reg_scanout
    cmu_fill_byp_thread_reg_scanin <= ready_fp_reg_scanout
    by_pass_sel_f_reg_scanin <= cmu_fill_byp_thread_reg_scanout
    by_pass_sel_c_reg_scanin <= by_pass_sel_f_reg_scanout
    byp_valid_reg_scanin <= by_pass_sel_c_reg_scanout
    thrx_kill_by_pass_reg_scanin <= byp_valid_reg_scanout
    cycle_2_by_pass_f_reg_scanin <= thrx_kill_by_pass_reg_scanout
    cycle_3_by_pass_f_reg_scanin <= cycle_2_by_pass_f_reg_scanout
    cycle_3_by_pass_c_reg_scanin <= cycle_3_by_pass_f_reg_scanout
    by_pass_v_f_reg_scanin <= cycle_3_by_pass_c_reg_scanout
    by_pass_v_c_reg_scanin <= by_pass_v_f_reg_scanout
    pstate_am_reg_scanin <= by_pass_v_c_reg_scanout
    reload_latch_scanin <= pstate_am_reg_scanout
    pre_sel_am_reg_scanin <= reload_latch_scanout
    thr0_pid_reg_scanin <= pre_sel_am_reg_scanout
    thr1_pid_reg_scanin <= thr0_pid_reg_scanout
    thr2_pid_reg_scanin <= thr1_pid_reg_scanout
    thr3_pid_reg_scanin <= thr2_pid_reg_scanout
    thr4_pid_reg_scanin <= thr3_pid_reg_scanout
    thr5_pid_reg_scanin <= thr4_pid_reg_scanout
    thr6_pid_reg_scanin <= thr5_pid_reg_scanout
    thr7_pid_reg_scanin <= thr6_pid_reg_scanout
    spares_scanin <= thr7_pid_reg_scanout
    scan_out <= spares_scanout
    clkgen_l1en <= lit(1, width: 1)
    br_reg_din <= cat(dec_br_taken_e, dec_valid_e, br0_matches_curr, br1_matches_curr)
    br1_matches_curr_f <= br_reg_dout[0]
    br0_matches_curr_f <= br_reg_dout[1]
    dec_valid_m <= br_reg_dout[3..2]
    dec_br_taken_m <= br_reg_dout[5..4]
    ftp_tlu_flush_f <= tlu_flush_ifu_req_dout
    br_tid_reg_din <= cat(dec_tid1_d, dec_tid0_d, ftp_tid1_e, ftp_tid0_e, tid1_m, tid0_m)
    tid0_b <= br_tid_reg_dout[1..0]
    tid1_b <= br_tid_reg_dout[3..2]
    tid0_m <= br_tid_reg_dout[5..4]
    tid1_m <= br_tid_reg_dout[7..6]
    ftp_tid0_e <= br_tid_reg_dout[9..8]
    ftp_tid1_e <= br_tid_reg_dout[11..10]
    tid_dec_w <= tid_dec_w_reg_dout
    ith_det_thr_id <= tid_bf_reg_dout
    top_lru_out <= top_lruf_dout
    bot_lru_out <= bot_lruf_dout
    ftp_curr_fetch_thr_f <= curr_fetch_thr_f_reg_dout
    ftp_curr_fetch_thr_c <= curr_fetch_thr_c_reg_dout
    wr_request_pending_reg_din <= cat(next_wr_request_pending, next_rd_request_pending)
    rd_request_pending <= wr_request_pending_reg_dout[0]
    wr_request_pending <= wr_request_pending_reg_dout[1]
    mbist_in_reg_din <= cat(
      mbi_run, mbi_icd_read_en, mbi_ict_read_en, mbi_icd_write_en, mbi_ict_write_en, mbi_cmpsel,
      mbi_icv_read_en, mbi_icv_write_en, mbi_itb_cam_en_pre, ftp_itb_cam_en_1
    )
    ftp_itb_cam_en_2 <= mbist_in_reg_dout[0]
    ftp_itb_cam_en_1 <= mbist_in_reg_dout[1]
    ftp_mbi_icv_write_en_bf <= mbist_in_reg_dout[2]
    ftp_mbi_icv_read_en_bf <= mbist_in_reg_dout[3]
    mbi_cmpsel_bf <= mbist_in_reg_dout[5..4]
    mbi_ict_write_en_bf <= mbist_in_reg_dout[6]
    mbi_icd_write_en_bf <= mbist_in_reg_dout[7]
    ftp_mbi_ict_read_en_bf <= mbist_in_reg_dout[8]
    ftp_mbi_icd_read_en_bf <= mbist_in_reg_dout[9]
    mbi_run_bf <= mbist_in_reg_dout[10]
    itlb_bypass <= itlb_bypass_lat_dout
    itlb_sel_tag_f_reg_din <= cat(
      next_sel_itlb_tag, next_sel_mbist_itb_cycle0, next_sel_mbist_itb_cycle1,
      next_sel_mbist_itb_cycle2, next_sel_mbist_itb_cycle3
    )
    ftp_sel_mbist_itb_cycle3 <= itlb_sel_tag_f_reg_dout[0]
    ftp_sel_mbist_itb_cycle2 <= itlb_sel_tag_f_reg_dout[1]
    ftp_sel_mbist_itb_cycle1 <= itlb_sel_tag_f_reg_dout[2]
    ftp_sel_mbist_itb_cycle0 <= itlb_sel_tag_f_reg_dout[3]
    ftp_sel_itlb_tag_f <= itlb_sel_tag_f_reg_dout[4]
    itlb_sel_c_reg_din <= cat(sel_itlb_tag_cntx0_f, sel_itlb_tag_cntx1_f, ftp_sel_itlb_data_f, ftp_sel_itlb_pa_f)
    ftp_sel_itlb_pa_c <= itlb_sel_c_reg_dout[0]
    ftp_sel_itlb_data_c <= itlb_sel_c_reg_dout[1]
    ftp_sel_itlb_tag_cntx1_c <= itlb_sel_c_reg_dout[2]
    ftp_sel_itlb_tag_cntx0_c <= itlb_sel_c_reg_dout[3]
    thrx_redirect_reg_din <= cat(
      thr7_red_no_br_bf, thr6_red_no_br_bf, thr5_red_no_br_bf, thr4_red_no_br_bf, thr3_red_no_br_bf,
      thr2_red_no_br_bf, thr1_red_no_br_bf, thr0_red_no_br_bf
    )
    thr0_redirect_part_bf <= thrx_redirect_reg_dout[0]
    thr1_redirect_part_bf <= thrx_redirect_reg_dout[1]
    thr2_redirect_part_bf <= thrx_redirect_reg_dout[2]
    thr3_redirect_part_bf <= thrx_redirect_reg_dout[3]
    thr4_redirect_part_bf <= thrx_redirect_reg_dout[4]
    thr5_redirect_part_bf <= thrx_redirect_reg_dout[5]
    thr6_redirect_part_bf <= thrx_redirect_reg_dout[6]
    thr7_redirect_part_bf <= thrx_redirect_reg_dout[7]
    enabled_thr_reg_din <= cat(next_enabled_thread, lsu_ifu_ftu_pmen, lsu_ic_pmen)
    ifu_ic_pmen <= enabled_thr_reg_dout[0]
    ifu_ftu_pmen <= enabled_thr_reg_dout[1]
    enabled_threads <= enabled_thr_reg_dout[9..2]
    ready_hp_bf <= ready_fp_reg_dout
    by_pass_sel_bf <= cmu_fill_byp_thread_reg_dout
    by_pass_sel_f <= by_pass_sel_f_reg_dout
    by_pass_sel_c <= by_pass_sel_c_reg_dout
    thrx_kill_by_pass_reg_din <= cat(
      thr7_kill_by_pass_bbf, thr6_kill_by_pass_bbf, thr5_kill_by_pass_bbf, thr4_kill_by_pass_bbf,
      thr3_kill_by_pass_bbf, thr2_kill_by_pass_bbf, thr1_kill_by_pass_bbf, thr0_kill_by_pass_bbf
    )
    thr0_kill_by_pass_bf <= thrx_kill_by_pass_reg_dout[0]
    thr1_kill_by_pass_bf <= thrx_kill_by_pass_reg_dout[1]
    thr2_kill_by_pass_bf <= thrx_kill_by_pass_reg_dout[2]
    thr3_kill_by_pass_bf <= thrx_kill_by_pass_reg_dout[3]
    thr4_kill_by_pass_bf <= thrx_kill_by_pass_reg_dout[4]
    thr5_kill_by_pass_bf <= thrx_kill_by_pass_reg_dout[5]
    thr6_kill_by_pass_bf <= thrx_kill_by_pass_reg_dout[6]
    thr7_kill_by_pass_bf <= thrx_kill_by_pass_reg_dout[7]
    ftp_pstate_am_bf_ <= pstate_am_reg_dout
    reload_latch_din <= cat(reload_in, reload)
    reload_last <= reload_latch_dout[0]
    reload <= reload_latch_dout[1]
    pre_sel_am_reg_din <= cat(next_select_itc_va, next_sel_am_5)
    sel_am_5 <= pre_sel_am_reg_dout[0]
    select_itc_va <= pre_sel_am_reg_dout[1]
    thr0_pid_data <= thr0_pid_reg_dout
    thr1_pid_data <= thr1_pid_reg_dout
    thr2_pid_data <= thr2_pid_reg_dout
    thr3_pid_data <= thr3_pid_reg_dout
    thr4_pid_data <= thr4_pid_reg_dout
    thr5_pid_data <= thr5_pid_reg_dout
    thr6_pid_data <= thr6_pid_reg_dout
    thr7_pid_data <= thr7_pid_reg_dout
    br_taken_ff_0_0 <= (dec_br_taken_m[0] & dec_valid_m[0])
    br_taken_ff_1_1 <= (dec_br_taken_m[1] & dec_valid_m[1])
    br_taken_ff <= cat(br_taken_ff_1_1, br_taken_ff_0_0)
    next_tid_dec_b_0_0 <= ((~tid0_b[1]) & (~tid0_b[0]))
    next_tid_dec_b_1_1 <= ((~tid0_b[1]) & tid0_b[0])
    next_tid_dec_b_2_2 <= (tid0_b[1] & (~tid0_b[0]))
    next_tid_dec_b_3_3 <= (tid0_b[1] & tid0_b[0])
    next_tid_dec_b_4_4 <= ((~tid1_b[1]) & (~tid1_b[0]))
    next_tid_dec_b_5_5 <= ((~tid1_b[1]) & tid1_b[0])
    next_tid_dec_b_6_6 <= (tid1_b[1] & (~tid1_b[0]))
    next_tid_dec_b_7_7 <= (tid1_b[1] & tid1_b[0])
    next_tid_dec_b <= cat(
      next_tid_dec_b_7_7, next_tid_dec_b_6_6, next_tid_dec_b_5_5, next_tid_dec_b_4_4,
      next_tid_dec_b_3_3, next_tid_dec_b_2_2, next_tid_dec_b_1_1, next_tid_dec_b_0_0
    )
    ftp_new_thr_sel_bf_0_0 <= (hp_pick[0] | (~ftp_any_thread_ready))
    ftp_new_thr_sel_bf_7_1 <= hp_pick[7..1]
    ftp_new_thr_sel_bf <= cat(ftp_new_thr_sel_bf_7_1, ftp_new_thr_sel_bf_0_0)
    next_ith_det_thr_id_0_0 <= mux(asi_ith_det_req, (((~asi_tid[2]) & (~asi_tid[1])) & (~asi_tid[0])), (ith_det_thr_id[0] & (~it_rd_req_done_f)))
    next_ith_det_thr_id_1_1 <= mux(asi_ith_det_req, (((~asi_tid[2]) & (~asi_tid[1])) & asi_tid[0]), (ith_det_thr_id[1] & (~it_rd_req_done_f)))
    next_ith_det_thr_id_2_2 <= mux(asi_ith_det_req, (((~asi_tid[2]) & asi_tid[1]) & (~asi_tid[0])), (ith_det_thr_id[2] & (~it_rd_req_done_f)))
    next_ith_det_thr_id_3_3 <= mux(asi_ith_det_req, (((~asi_tid[2]) & asi_tid[1]) & asi_tid[0]), (ith_det_thr_id[3] & (~it_rd_req_done_f)))
    next_ith_det_thr_id_4_4 <= mux(asi_ith_det_req, ((asi_tid[2] & (~asi_tid[1])) & (~asi_tid[0])), (ith_det_thr_id[4] & (~it_rd_req_done_f)))
    next_ith_det_thr_id_5_5 <= mux(asi_ith_det_req, ((asi_tid[2] & (~asi_tid[1])) & asi_tid[0]), (ith_det_thr_id[5] & (~it_rd_req_done_f)))
    next_ith_det_thr_id_6_6 <= mux(asi_ith_det_req, ((asi_tid[2] & asi_tid[1]) & (~asi_tid[0])), (ith_det_thr_id[6] & (~it_rd_req_done_f)))
    next_ith_det_thr_id_7_7 <= mux(asi_ith_det_req, ((asi_tid[2] & asi_tid[1]) & asi_tid[0]), (ith_det_thr_id[7] & (~it_rd_req_done_f)))
    next_ith_det_thr_id <= cat(
      next_ith_det_thr_id_7_7, next_ith_det_thr_id_6_6, next_ith_det_thr_id_5_5,
      next_ith_det_thr_id_4_4, next_ith_det_thr_id_3_3, next_ith_det_thr_id_2_2,
      next_ith_det_thr_id_1_1, next_ith_det_thr_id_0_0
    )
    _bot_hp_pick_0_0_95 = (((((~bot_hp_ready[3]) & (~bot_hp_ready[1])) & bot_hp_ready[0]) & (~bot_lru_out[1])) & (~(~bot_lru_out[0])))
    _bot_hp_pick_0_0_96 = (((((~bot_hp_ready[3]) & (~bot_hp_ready[2])) & bot_hp_ready[0]) & (~(~bot_lru_out[1]))) & (~bot_lru_out[0]))
    _bot_hp_pick_0_0_97 = ((_bot_hp_pick_0_0_95 | _bot_hp_pick_0_0_96) | ((((~bot_hp_ready[2]) & bot_hp_ready[0]) & bot_lru_out[2]) & (~bot_lru_out[0])))
    _bot_hp_pick_0_0_98 = (_bot_hp_pick_0_0_97 | ((((~bot_hp_ready[1]) & bot_hp_ready[0]) & (~bot_lru_out[3])) & (~bot_lru_out[1])))
    _bot_hp_pick_0_0_99 = (((((~bot_hp_ready[2]) & (~bot_hp_ready[1])) & bot_hp_ready[0]) & (~bot_lru_out[1])) & (~bot_lru_out[0]))
    _bot_hp_pick_0_0_100 = (((((~bot_hp_ready[3]) & bot_hp_ready[0]) & bot_lru_out[7]) & bot_lru_out[6]) & (~bot_lru_out[5]))
    _bot_hp_pick_0_0_101 = (((_bot_hp_pick_0_0_98 | _bot_hp_pick_0_0_99) | (_bot_hp_pick_0_0_100 & (~(~bot_lru_out[4])))) | ((bot_hp_ready[0] & (~bot_lru_out[7])) & (~bot_lru_out[6])))
    bot_hp_pick_0_0 <= (_bot_hp_pick_0_0_101 | ((((~bot_hp_ready[3]) & (~bot_hp_ready[2])) & (~bot_hp_ready[1])) & bot_hp_ready[0]))
    _bot_hp_pick_1_1_102 = (((((~bot_hp_ready[3]) & (~bot_hp_ready[2])) & bot_hp_ready[1]) & (~(~bot_lru_out[1]))) & (~(~bot_lru_out[0])))
    _bot_hp_pick_1_1_103 = (((((~bot_hp_ready[2]) & bot_hp_ready[1]) & (~bot_hp_ready[0])) & (~bot_lru_out[1])) & (~bot_lru_out[0]))
    _bot_hp_pick_1_1_104 = ((_bot_hp_pick_1_1_102 | _bot_hp_pick_1_1_103) | ((((~bot_hp_ready[3]) & bot_hp_ready[1]) & (~bot_lru_out[2])) & (~(~bot_lru_out[0]))))
    _bot_hp_pick_1_1_105 = (_bot_hp_pick_1_1_104 | (((bot_hp_ready[1] & (~bot_hp_ready[0])) & (~bot_lru_out[3])) & (~bot_lru_out[1])))
    _bot_hp_pick_1_1_106 = (((((~bot_hp_ready[3]) & bot_hp_ready[1]) & (~bot_hp_ready[0])) & (~bot_lru_out[1])) & (~(~bot_lru_out[0])))
    _bot_hp_pick_1_1_107 = (((((~bot_hp_ready[2]) & bot_hp_ready[1]) & bot_lru_out[7]) & (~bot_lru_out[6])) & (~bot_lru_out[5]))
    _bot_hp_pick_1_1_108 = (((_bot_hp_pick_1_1_105 | _bot_hp_pick_1_1_106) | (_bot_hp_pick_1_1_107 & (~bot_lru_out[4]))) | ((bot_hp_ready[1] & (~bot_lru_out[7])) & bot_lru_out[6]))
    bot_hp_pick_1_1 <= (_bot_hp_pick_1_1_108 | ((((~bot_hp_ready[3]) & (~bot_hp_ready[2])) & bot_hp_ready[1]) & (~bot_hp_ready[0])))
    _bot_hp_pick_2_2_109 = (((((~bot_hp_ready[3]) & bot_hp_ready[2]) & (~bot_hp_ready[1])) & (~(~bot_lru_out[1]))) & (~(~bot_lru_out[0])))
    _bot_hp_pick_2_2_110 = ((((bot_hp_ready[2] & (~bot_hp_ready[1])) & (~bot_hp_ready[0])) & (~bot_lru_out[1])) & (~bot_lru_out[0]))
    _bot_hp_pick_2_2_111 = ((_bot_hp_pick_2_2_109 | _bot_hp_pick_2_2_110) | (((bot_hp_ready[2] & (~bot_hp_ready[0])) & bot_lru_out[2]) & (~bot_lru_out[0])))
    _bot_hp_pick_2_2_112 = (_bot_hp_pick_2_2_111 | ((((~bot_hp_ready[3]) & bot_hp_ready[2]) & (~(~bot_lru_out[3]))) & (~(~bot_lru_out[1]))))
    _bot_hp_pick_2_2_113 = (((((~bot_hp_ready[3]) & bot_hp_ready[2]) & (~bot_hp_ready[0])) & (~(~bot_lru_out[1]))) & (~bot_lru_out[0]))
    _bot_hp_pick_2_2_114 = ((((bot_hp_ready[2] & (~bot_hp_ready[1])) & (~bot_lru_out[7])) & bot_lru_out[6]) & bot_lru_out[5])
    _bot_hp_pick_2_2_115 = (((_bot_hp_pick_2_2_112 | _bot_hp_pick_2_2_113) | (_bot_hp_pick_2_2_114 & (~(~bot_lru_out[4])))) | ((bot_hp_ready[2] & bot_lru_out[7]) & (~bot_lru_out[6])))
    bot_hp_pick_2_2 <= (_bot_hp_pick_2_2_115 | ((((~bot_hp_ready[3]) & bot_hp_ready[2]) & (~bot_hp_ready[1])) & (~bot_hp_ready[0])))
    _bot_hp_pick_3_3_116 = ((((bot_hp_ready[3] & (~bot_hp_ready[1])) & (~bot_hp_ready[0])) & (~bot_lru_out[1])) & (~(~bot_lru_out[0])))
    _bot_hp_pick_3_3_117 = ((((bot_hp_ready[3] & (~bot_hp_ready[2])) & (~bot_hp_ready[0])) & (~(~bot_lru_out[1]))) & (~bot_lru_out[0]))
    _bot_hp_pick_3_3_118 = ((_bot_hp_pick_3_3_116 | _bot_hp_pick_3_3_117) | (((bot_hp_ready[3] & (~bot_hp_ready[1])) & (~bot_lru_out[2])) & (~(~bot_lru_out[0]))))
    _bot_hp_pick_3_3_119 = (_bot_hp_pick_3_3_118 | (((bot_hp_ready[3] & (~bot_hp_ready[2])) & (~(~bot_lru_out[3]))) & (~(~bot_lru_out[1]))))
    _bot_hp_pick_3_3_120 = ((((bot_hp_ready[3] & (~bot_hp_ready[2])) & (~bot_hp_ready[1])) & (~(~bot_lru_out[1]))) & (~(~bot_lru_out[0])))
    _bot_hp_pick_3_3_121 = ((((bot_hp_ready[3] & (~bot_hp_ready[0])) & (~bot_lru_out[7])) & (~bot_lru_out[6])) & bot_lru_out[5])
    _bot_hp_pick_3_3_122 = (((_bot_hp_pick_3_3_119 | _bot_hp_pick_3_3_120) | (_bot_hp_pick_3_3_121 & (~bot_lru_out[4]))) | ((bot_hp_ready[3] & bot_lru_out[7]) & bot_lru_out[6]))
    bot_hp_pick_3_3 <= (_bot_hp_pick_3_3_122 | (((bot_hp_ready[3] & (~bot_hp_ready[2])) & (~bot_hp_ready[1])) & (~bot_hp_ready[0])))
    bot_hp_pick <= cat(bot_hp_pick_3_3, bot_hp_pick_2_2, bot_hp_pick_1_1, bot_hp_pick_0_0)
    _top_hp_pick_0_0_123 = (((((~top_hp_ready[3]) & (~top_hp_ready[1])) & top_hp_ready[0]) & (~top_lru_out[1])) & (~(~top_lru_out[0])))
    _top_hp_pick_0_0_124 = (((((~top_hp_ready[3]) & (~top_hp_ready[2])) & top_hp_ready[0]) & (~(~top_lru_out[1]))) & (~top_lru_out[0]))
    _top_hp_pick_0_0_125 = ((_top_hp_pick_0_0_123 | _top_hp_pick_0_0_124) | ((((~top_hp_ready[2]) & top_hp_ready[0]) & top_lru_out[2]) & (~top_lru_out[0])))
    _top_hp_pick_0_0_126 = (_top_hp_pick_0_0_125 | ((((~top_hp_ready[1]) & top_hp_ready[0]) & (~top_lru_out[3])) & (~top_lru_out[1])))
    _top_hp_pick_0_0_127 = (((((~top_hp_ready[2]) & (~top_hp_ready[1])) & top_hp_ready[0]) & (~top_lru_out[1])) & (~top_lru_out[0]))
    _top_hp_pick_0_0_128 = (((((~top_hp_ready[3]) & top_hp_ready[0]) & top_lru_out[7]) & top_lru_out[6]) & (~top_lru_out[5]))
    _top_hp_pick_0_0_129 = (((_top_hp_pick_0_0_126 | _top_hp_pick_0_0_127) | (_top_hp_pick_0_0_128 & (~(~top_lru_out[4])))) | ((top_hp_ready[0] & (~top_lru_out[7])) & (~top_lru_out[6])))
    top_hp_pick_0_0 <= (_top_hp_pick_0_0_129 | ((((~top_hp_ready[3]) & (~top_hp_ready[2])) & (~top_hp_ready[1])) & top_hp_ready[0]))
    _top_hp_pick_1_1_130 = (((((~top_hp_ready[3]) & (~top_hp_ready[2])) & top_hp_ready[1]) & (~(~top_lru_out[1]))) & (~(~top_lru_out[0])))
    _top_hp_pick_1_1_131 = (((((~top_hp_ready[2]) & top_hp_ready[1]) & (~top_hp_ready[0])) & (~top_lru_out[1])) & (~top_lru_out[0]))
    _top_hp_pick_1_1_132 = ((_top_hp_pick_1_1_130 | _top_hp_pick_1_1_131) | ((((~top_hp_ready[3]) & top_hp_ready[1]) & (~top_lru_out[2])) & (~(~top_lru_out[0]))))
    _top_hp_pick_1_1_133 = (_top_hp_pick_1_1_132 | (((top_hp_ready[1] & (~top_hp_ready[0])) & (~top_lru_out[3])) & (~top_lru_out[1])))
    _top_hp_pick_1_1_134 = (((((~top_hp_ready[3]) & top_hp_ready[1]) & (~top_hp_ready[0])) & (~top_lru_out[1])) & (~(~top_lru_out[0])))
    _top_hp_pick_1_1_135 = (((((~top_hp_ready[2]) & top_hp_ready[1]) & top_lru_out[7]) & (~top_lru_out[6])) & (~top_lru_out[5]))
    _top_hp_pick_1_1_136 = (((_top_hp_pick_1_1_133 | _top_hp_pick_1_1_134) | (_top_hp_pick_1_1_135 & (~top_lru_out[4]))) | ((top_hp_ready[1] & (~top_lru_out[7])) & top_lru_out[6]))
    top_hp_pick_1_1 <= (_top_hp_pick_1_1_136 | ((((~top_hp_ready[3]) & (~top_hp_ready[2])) & top_hp_ready[1]) & (~top_hp_ready[0])))
    _top_hp_pick_2_2_137 = (((((~top_hp_ready[3]) & top_hp_ready[2]) & (~top_hp_ready[1])) & (~(~top_lru_out[1]))) & (~(~top_lru_out[0])))
    _top_hp_pick_2_2_138 = ((((top_hp_ready[2] & (~top_hp_ready[1])) & (~top_hp_ready[0])) & (~top_lru_out[1])) & (~top_lru_out[0]))
    _top_hp_pick_2_2_139 = ((_top_hp_pick_2_2_137 | _top_hp_pick_2_2_138) | (((top_hp_ready[2] & (~top_hp_ready[0])) & top_lru_out[2]) & (~top_lru_out[0])))
    _top_hp_pick_2_2_140 = (_top_hp_pick_2_2_139 | ((((~top_hp_ready[3]) & top_hp_ready[2]) & (~(~top_lru_out[3]))) & (~(~top_lru_out[1]))))
    _top_hp_pick_2_2_141 = (((((~top_hp_ready[3]) & top_hp_ready[2]) & (~top_hp_ready[0])) & (~(~top_lru_out[1]))) & (~top_lru_out[0]))
    _top_hp_pick_2_2_142 = ((((top_hp_ready[2] & (~top_hp_ready[1])) & (~top_lru_out[7])) & top_lru_out[6]) & top_lru_out[5])
    _top_hp_pick_2_2_143 = (((_top_hp_pick_2_2_140 | _top_hp_pick_2_2_141) | (_top_hp_pick_2_2_142 & (~(~top_lru_out[4])))) | ((top_hp_ready[2] & top_lru_out[7]) & (~top_lru_out[6])))
    top_hp_pick_2_2 <= (_top_hp_pick_2_2_143 | ((((~top_hp_ready[3]) & top_hp_ready[2]) & (~top_hp_ready[1])) & (~top_hp_ready[0])))
    _top_hp_pick_3_3_144 = ((((top_hp_ready[3] & (~top_hp_ready[1])) & (~top_hp_ready[0])) & (~top_lru_out[1])) & (~(~top_lru_out[0])))
    _top_hp_pick_3_3_145 = ((((top_hp_ready[3] & (~top_hp_ready[2])) & (~top_hp_ready[0])) & (~(~top_lru_out[1]))) & (~top_lru_out[0]))
    _top_hp_pick_3_3_146 = ((_top_hp_pick_3_3_144 | _top_hp_pick_3_3_145) | (((top_hp_ready[3] & (~top_hp_ready[1])) & (~top_lru_out[2])) & (~(~top_lru_out[0]))))
    _top_hp_pick_3_3_147 = (_top_hp_pick_3_3_146 | (((top_hp_ready[3] & (~top_hp_ready[2])) & (~(~top_lru_out[3]))) & (~(~top_lru_out[1]))))
    _top_hp_pick_3_3_148 = ((((top_hp_ready[3] & (~top_hp_ready[2])) & (~top_hp_ready[1])) & (~(~top_lru_out[1]))) & (~(~top_lru_out[0])))
    _top_hp_pick_3_3_149 = ((((top_hp_ready[3] & (~top_hp_ready[0])) & (~top_lru_out[7])) & (~top_lru_out[6])) & top_lru_out[5])
    _top_hp_pick_3_3_150 = (((_top_hp_pick_3_3_147 | _top_hp_pick_3_3_148) | (_top_hp_pick_3_3_149 & (~top_lru_out[4]))) | ((top_hp_ready[3] & top_lru_out[7]) & top_lru_out[6]))
    top_hp_pick_3_3 <= (_top_hp_pick_3_3_150 | (((top_hp_ready[3] & (~top_hp_ready[2])) & (~top_hp_ready[1])) & (~top_hp_ready[0])))
    top_hp_pick <= cat(top_hp_pick_3_3, top_hp_pick_2_2, top_hp_pick_1_1, top_hp_pick_0_0)
    ntop_lru_0_0 <= (((((~top_fpick[2]) & (~top_fpick[0])) & (~top_lru_out[0])) | top_fpick[3]) | top_fpick[1])
    ntop_lru_1_1 <= (((((~top_fpick[1]) & (~top_fpick[0])) & (~top_lru_out[1])) | top_fpick[3]) | top_fpick[2])
    _ntop_lru_2_2_151 = (((top_fpick[3] & (~(~top_lru_out[1]))) & (~top_lru_out[0])) | ((top_fpick[1] & (~top_lru_out[1])) & (~top_lru_out[0])))
    _ntop_lru_2_2_152 = (((((~top_fpick[3]) & (~top_fpick[2])) & (~top_fpick[1])) & top_lru_out[2]) & (~(~top_lru_out[1])))
    _ntop_lru_2_2_153 = (((((~top_fpick[3]) & (~top_fpick[1])) & (~top_fpick[0])) & top_lru_out[2]) & (~top_lru_out[1]))
    _ntop_lru_2_2_154 = (((_ntop_lru_2_2_151 | (top_lru_out[2] & (~top_lru_out[0]))) | _ntop_lru_2_2_152) | _ntop_lru_2_2_153)
    ntop_lru_2_2 <= ((_ntop_lru_2_2_154 | (top_fpick[2] & (~top_lru_out[0]))) | (top_fpick[0] & (~top_lru_out[0])))
    _ntop_lru_3_3_155 = (((top_fpick[3] & (~top_lru_out[1])) & (~(~top_lru_out[0]))) | ((top_fpick[2] & (~top_lru_out[1])) & (~top_lru_out[0])))
    _ntop_lru_3_3_156 = (((((~top_fpick[3]) & (~top_fpick[2])) & (~top_fpick[1])) & (~top_lru_out[3])) & (~(~top_lru_out[0])))
    _ntop_lru_3_3_157 = (((((~top_fpick[3]) & (~top_fpick[2])) & (~top_fpick[0])) & (~top_lru_out[3])) & (~top_lru_out[0]))
    _ntop_lru_3_3_158 = (((_ntop_lru_3_3_155 | _ntop_lru_3_3_156) | _ntop_lru_3_3_157) | (top_fpick[1] & (~top_lru_out[1])))
    ntop_lru_3_3 <= ((_ntop_lru_3_3_158 | (top_fpick[0] & (~top_lru_out[1]))) | ((~top_lru_out[3]) & (~top_lru_out[1])))
    _ntop_lru_4_4_159 = (((top_fpick[0] & (~top_lru_out[1])) & (~(~top_lru_out[0]))) | ((top_fpick[2] & top_lru_out[2]) & (~top_lru_out[0])))
    _ntop_lru_4_4_160 = (((((~top_fpick[3]) & (~top_fpick[2])) & (~top_lru_out[4])) & (~(~top_lru_out[3]))) & (~(~top_lru_out[1])))
    _ntop_lru_4_4_161 = ((_ntop_lru_4_4_159 | _ntop_lru_4_4_160) | (((top_fpick[3] & (~(~top_lru_out[3]))) & top_lru_out[2]) & (~(~top_lru_out[0]))))
    _ntop_lru_4_4_162 = ((_ntop_lru_4_4_161 | ((top_fpick[0] & (~top_lru_out[6])) & top_lru_out[2])) | (((top_fpick[1] & (~top_lru_out[3])) & top_lru_out[2]) & (~(~top_lru_out[0]))))
    _ntop_lru_4_4_163 = (((((~top_fpick[3]) & (~top_fpick[0])) & (~top_lru_out[7])) & (~top_lru_out[6])) & top_lru_out[5])
    _ntop_lru_4_4_164 = ((_ntop_lru_4_4_162 | ((top_fpick[2] & top_lru_out[2]) & (~(~top_lru_out[1])))) | (_ntop_lru_4_4_163 & (~top_lru_out[4])))
    _ntop_lru_4_4_165 = (((((~top_fpick[1]) & (~top_fpick[0])) & (~top_lru_out[6])) & (~top_lru_out[5])) & (~top_lru_out[4]))
    _ntop_lru_4_4_166 = (((((~top_fpick[2]) & (~top_fpick[1])) & (~top_lru_out[6])) & (~top_lru_out[4])) & (~(~top_lru_out[3])))
    _ntop_lru_4_4_167 = ((_ntop_lru_4_4_164 | (_ntop_lru_4_4_165 & (~top_lru_out[3]))) | (_ntop_lru_4_4_166 & (~top_lru_out[1])))
    ntop_lru_4_4 <= (_ntop_lru_4_4_167 | ((((~top_fpick[3]) & (~top_fpick[1])) & (~top_lru_out[4])) & (~(~top_lru_out[0]))))
    _ntop_lru_5_5_168 = ((((((~top_fpick[3]) & (~top_fpick[0])) & top_lru_out[5]) & (~top_lru_out[4])) & top_lru_out[2]) & (~top_lru_out[1]))
    _ntop_lru_5_5_169 = ((_ntop_lru_5_5_168 | ((top_fpick[0] & (~(~top_lru_out[1]))) & (~top_lru_out[0]))) | ((top_fpick[1] & (~top_lru_out[3])) & (~top_lru_out[1])))
    _ntop_lru_5_5_170 = (_ntop_lru_5_5_169 | (((top_fpick[3] & (~top_lru_out[3])) & (~top_lru_out[2])) & (~(~top_lru_out[1]))))
    _ntop_lru_5_5_171 = ((_ntop_lru_5_5_170 | ((top_fpick[0] & (~top_lru_out[7])) & (~top_lru_out[3]))) | (((top_fpick[2] & (~top_lru_out[3])) & top_lru_out[2]) & (~(~top_lru_out[1]))))
    _ntop_lru_5_5_172 = (((((~top_fpick[2]) & (~top_fpick[0])) & (~top_lru_out[7])) & top_lru_out[5]) & (~(~top_lru_out[4])))
    _ntop_lru_5_5_173 = ((_ntop_lru_5_5_171 | ((top_fpick[1] & (~top_lru_out[3])) & (~(~top_lru_out[0])))) | (_ntop_lru_5_5_172 & top_lru_out[2]))
    _ntop_lru_5_5_174 = (((((~top_fpick[3]) & (~top_fpick[1])) & (~top_lru_out[7])) & top_lru_out[5]) & (~top_lru_out[4]))
    _ntop_lru_5_5_175 = (((((~top_fpick[2]) & (~top_fpick[1])) & (~top_lru_out[7])) & top_lru_out[5]) & (~top_lru_out[2]))
    _ntop_lru_5_5_176 = ((_ntop_lru_5_5_173 | (_ntop_lru_5_5_174 & (~top_lru_out[2]))) | (_ntop_lru_5_5_175 & (~top_lru_out[0])))
    ntop_lru_5_5 <= (_ntop_lru_5_5_176 | ((((~top_fpick[3]) & (~top_fpick[2])) & top_lru_out[5]) & (~(~top_lru_out[1]))))
    _ntop_lru_6_6_177 = (((top_fpick[0] & (~top_lru_out[7])) & (~top_lru_out[4])) | ((top_fpick[2] & top_lru_out[7]) & (~top_lru_out[4])))
    _ntop_lru_6_6_178 = ((_ntop_lru_6_6_177 | ((~top_lru_out[2]) & (~(~top_lru_out[0])))) | (((~top_fpick[1]) & (~top_lru_out[7])) & top_lru_out[6]))
    ntop_lru_6_6 <= (_ntop_lru_6_6_178 | (((~top_fpick[3]) & top_lru_out[7]) & top_lru_out[6]))
    _ntop_lru_7_7_179 = (((top_fpick[0] & (~top_lru_out[6])) & top_lru_out[5]) | ((top_fpick[1] & top_lru_out[6]) & top_lru_out[5]))
    _ntop_lru_7_7_180 = ((_ntop_lru_7_7_179 | ((~(~top_lru_out[3])) & (~(~top_lru_out[1])))) | (((~top_fpick[2]) & top_lru_out[7]) & (~top_lru_out[6])))
    ntop_lru_7_7 <= (_ntop_lru_7_7_180 | (((~top_fpick[3]) & top_lru_out[7]) & top_lru_out[6]))
    ntop_lru <= cat(
      ntop_lru_7_7, ntop_lru_6_6, ntop_lru_5_5, ntop_lru_4_4, ntop_lru_3_3, ntop_lru_2_2,
      ntop_lru_1_1, ntop_lru_0_0
    )
    nbot_lru_0_0 <= (((((~bot_fpick[2]) & (~bot_fpick[0])) & (~bot_lru_out[0])) | bot_fpick[3]) | bot_fpick[1])
    nbot_lru_1_1 <= (((((~bot_fpick[1]) & (~bot_fpick[0])) & (~bot_lru_out[1])) | bot_fpick[3]) | bot_fpick[2])
    _nbot_lru_2_2_181 = (((bot_fpick[3] & (~(~bot_lru_out[1]))) & (~bot_lru_out[0])) | ((bot_fpick[1] & (~bot_lru_out[1])) & (~bot_lru_out[0])))
    _nbot_lru_2_2_182 = (((((~bot_fpick[3]) & (~bot_fpick[2])) & (~bot_fpick[1])) & bot_lru_out[2]) & (~(~bot_lru_out[1])))
    _nbot_lru_2_2_183 = (((((~bot_fpick[3]) & (~bot_fpick[1])) & (~bot_fpick[0])) & bot_lru_out[2]) & (~bot_lru_out[1]))
    _nbot_lru_2_2_184 = (((_nbot_lru_2_2_181 | (bot_lru_out[2] & (~bot_lru_out[0]))) | _nbot_lru_2_2_182) | _nbot_lru_2_2_183)
    nbot_lru_2_2 <= ((_nbot_lru_2_2_184 | (bot_fpick[2] & (~bot_lru_out[0]))) | (bot_fpick[0] & (~bot_lru_out[0])))
    _nbot_lru_3_3_185 = (((bot_fpick[3] & (~bot_lru_out[1])) & (~(~bot_lru_out[0]))) | ((bot_fpick[2] & (~bot_lru_out[1])) & (~bot_lru_out[0])))
    _nbot_lru_3_3_186 = (((((~bot_fpick[3]) & (~bot_fpick[2])) & (~bot_fpick[1])) & (~bot_lru_out[3])) & (~(~bot_lru_out[0])))
    _nbot_lru_3_3_187 = (((((~bot_fpick[3]) & (~bot_fpick[2])) & (~bot_fpick[0])) & (~bot_lru_out[3])) & (~bot_lru_out[0]))
    _nbot_lru_3_3_188 = (((_nbot_lru_3_3_185 | _nbot_lru_3_3_186) | _nbot_lru_3_3_187) | (bot_fpick[1] & (~bot_lru_out[1])))
    nbot_lru_3_3 <= ((_nbot_lru_3_3_188 | (bot_fpick[0] & (~bot_lru_out[1]))) | ((~bot_lru_out[3]) & (~bot_lru_out[1])))
    _nbot_lru_4_4_189 = (((bot_fpick[0] & (~bot_lru_out[1])) & (~(~bot_lru_out[0]))) | ((bot_fpick[2] & bot_lru_out[2]) & (~bot_lru_out[0])))
    _nbot_lru_4_4_190 = (((((~bot_fpick[3]) & (~bot_fpick[2])) & (~bot_lru_out[4])) & (~(~bot_lru_out[3]))) & (~(~bot_lru_out[1])))
    _nbot_lru_4_4_191 = ((_nbot_lru_4_4_189 | _nbot_lru_4_4_190) | (((bot_fpick[3] & (~(~bot_lru_out[3]))) & bot_lru_out[2]) & (~(~bot_lru_out[0]))))
    _nbot_lru_4_4_192 = ((_nbot_lru_4_4_191 | ((bot_fpick[0] & (~bot_lru_out[6])) & bot_lru_out[2])) | (((bot_fpick[1] & (~bot_lru_out[3])) & bot_lru_out[2]) & (~(~bot_lru_out[0]))))
    _nbot_lru_4_4_193 = (((((~bot_fpick[3]) & (~bot_fpick[0])) & (~bot_lru_out[7])) & (~bot_lru_out[6])) & bot_lru_out[5])
    _nbot_lru_4_4_194 = ((_nbot_lru_4_4_192 | ((bot_fpick[2] & bot_lru_out[2]) & (~(~bot_lru_out[1])))) | (_nbot_lru_4_4_193 & (~bot_lru_out[4])))
    _nbot_lru_4_4_195 = (((((~bot_fpick[1]) & (~bot_fpick[0])) & (~bot_lru_out[6])) & (~bot_lru_out[5])) & (~bot_lru_out[4]))
    _nbot_lru_4_4_196 = (((((~bot_fpick[2]) & (~bot_fpick[1])) & (~bot_lru_out[6])) & (~bot_lru_out[4])) & (~(~bot_lru_out[3])))
    _nbot_lru_4_4_197 = ((_nbot_lru_4_4_194 | (_nbot_lru_4_4_195 & (~bot_lru_out[3]))) | (_nbot_lru_4_4_196 & (~bot_lru_out[1])))
    nbot_lru_4_4 <= (_nbot_lru_4_4_197 | ((((~bot_fpick[3]) & (~bot_fpick[1])) & (~bot_lru_out[4])) & (~(~bot_lru_out[0]))))
    _nbot_lru_5_5_198 = ((((((~bot_fpick[3]) & (~bot_fpick[0])) & bot_lru_out[5]) & (~bot_lru_out[4])) & bot_lru_out[2]) & (~bot_lru_out[1]))
    _nbot_lru_5_5_199 = ((_nbot_lru_5_5_198 | ((bot_fpick[0] & (~(~bot_lru_out[1]))) & (~bot_lru_out[0]))) | ((bot_fpick[1] & (~bot_lru_out[3])) & (~bot_lru_out[1])))
    _nbot_lru_5_5_200 = (_nbot_lru_5_5_199 | (((bot_fpick[3] & (~bot_lru_out[3])) & (~bot_lru_out[2])) & (~(~bot_lru_out[1]))))
    _nbot_lru_5_5_201 = ((_nbot_lru_5_5_200 | ((bot_fpick[0] & (~bot_lru_out[7])) & (~bot_lru_out[3]))) | (((bot_fpick[2] & (~bot_lru_out[3])) & bot_lru_out[2]) & (~(~bot_lru_out[1]))))
    _nbot_lru_5_5_202 = (((((~bot_fpick[2]) & (~bot_fpick[0])) & (~bot_lru_out[7])) & bot_lru_out[5]) & (~(~bot_lru_out[4])))
    _nbot_lru_5_5_203 = ((_nbot_lru_5_5_201 | ((bot_fpick[1] & (~bot_lru_out[3])) & (~(~bot_lru_out[0])))) | (_nbot_lru_5_5_202 & bot_lru_out[2]))
    _nbot_lru_5_5_204 = (((((~bot_fpick[3]) & (~bot_fpick[1])) & (~bot_lru_out[7])) & bot_lru_out[5]) & (~bot_lru_out[4]))
    _nbot_lru_5_5_205 = (((((~bot_fpick[2]) & (~bot_fpick[1])) & (~bot_lru_out[7])) & bot_lru_out[5]) & (~bot_lru_out[2]))
    _nbot_lru_5_5_206 = ((_nbot_lru_5_5_203 | (_nbot_lru_5_5_204 & (~bot_lru_out[2]))) | (_nbot_lru_5_5_205 & (~bot_lru_out[0])))
    nbot_lru_5_5 <= (_nbot_lru_5_5_206 | ((((~bot_fpick[3]) & (~bot_fpick[2])) & bot_lru_out[5]) & (~(~bot_lru_out[1]))))
    _nbot_lru_6_6_207 = (((bot_fpick[0] & (~bot_lru_out[7])) & (~bot_lru_out[4])) | ((bot_fpick[2] & bot_lru_out[7]) & (~bot_lru_out[4])))
    _nbot_lru_6_6_208 = ((_nbot_lru_6_6_207 | ((~bot_lru_out[2]) & (~(~bot_lru_out[0])))) | (((~bot_fpick[1]) & (~bot_lru_out[7])) & bot_lru_out[6]))
    nbot_lru_6_6 <= (_nbot_lru_6_6_208 | (((~bot_fpick[3]) & bot_lru_out[7]) & bot_lru_out[6]))
    _nbot_lru_7_7_209 = (((bot_fpick[0] & (~bot_lru_out[6])) & bot_lru_out[5]) | ((bot_fpick[1] & bot_lru_out[6]) & bot_lru_out[5]))
    _nbot_lru_7_7_210 = ((_nbot_lru_7_7_209 | ((~(~bot_lru_out[3])) & (~(~bot_lru_out[1])))) | (((~bot_fpick[2]) & bot_lru_out[7]) & (~bot_lru_out[6])))
    nbot_lru_7_7 <= (_nbot_lru_7_7_210 | (((~bot_fpick[3]) & bot_lru_out[7]) & bot_lru_out[6]))
    nbot_lru <= cat(
      nbot_lru_7_7, nbot_lru_6_6, nbot_lru_5_5, nbot_lru_4_4, nbot_lru_3_3, nbot_lru_2_2,
      nbot_lru_1_1, nbot_lru_0_0
    )
    ftp_fetch_thr_q_f_0_0 <= (ftp_curr_fetch_thr_f[0] & ftp_fetch_v_dup_f)
    ftp_fetch_thr_q_f_1_1 <= (ftp_curr_fetch_thr_f[1] & ftp_fetch_v_dup_f)
    ftp_fetch_thr_q_f_2_2 <= (ftp_curr_fetch_thr_f[2] & ftp_fetch_v_dup_f)
    ftp_fetch_thr_q_f_3_3 <= (ftp_curr_fetch_thr_f[3] & ftp_fetch_v_dup_f)
    ftp_fetch_thr_q_f_4_4 <= (ftp_curr_fetch_thr_f[4] & ftp_fetch_v_dup_f)
    ftp_fetch_thr_q_f_5_5 <= (ftp_curr_fetch_thr_f[5] & ftp_fetch_v_dup_f)
    ftp_fetch_thr_q_f_6_6 <= (ftp_curr_fetch_thr_f[6] & ftp_fetch_v_dup_f)
    ftp_fetch_thr_q_f_7_7 <= (ftp_curr_fetch_thr_f[7] & ftp_fetch_v_dup_f)
    ftp_fetch_thr_q_f <= cat(
      ftp_fetch_thr_q_f_7_7, ftp_fetch_thr_q_f_6_6, ftp_fetch_thr_q_f_5_5, ftp_fetch_thr_q_f_4_4,
      ftp_fetch_thr_q_f_3_3, ftp_fetch_thr_q_f_2_2, ftp_fetch_thr_q_f_1_1, ftp_fetch_thr_q_f_0_0
    )
    ftp_ict_data_sel_bf_0_0 <= (ftp_fill_req_q_bf & (~mbi_run_bf))
    ftp_ict_data_sel_bf_1_1 <= ((~ftp_fill_req_q_bf) & (~mbi_run_bf))
    ftp_ict_data_sel_bf <= cat(mbi_run_bf, ftp_ict_data_sel_bf_1_1, ftp_ict_data_sel_bf_0_0)
    trap_thread_g0_0_0 <= ((~tlu_trap_0_tid[1]) & (~tlu_trap_0_tid[0]))
    trap_thread_g0_1_1 <= ((~tlu_trap_0_tid[1]) & tlu_trap_0_tid[0])
    trap_thread_g0_2_2 <= (tlu_trap_0_tid[1] & (~tlu_trap_0_tid[0]))
    trap_thread_g0_3_3 <= (tlu_trap_0_tid[1] & tlu_trap_0_tid[0])
    trap_thread_g0 <= cat(trap_thread_g0_3_3, trap_thread_g0_2_2, trap_thread_g0_1_1, trap_thread_g0_0_0)
    trap_thread_g1_0_0 <= ((~tlu_trap_1_tid[1]) & (~tlu_trap_1_tid[0]))
    trap_thread_g1_1_1 <= ((~tlu_trap_1_tid[1]) & tlu_trap_1_tid[0])
    trap_thread_g1_2_2 <= (tlu_trap_1_tid[1] & (~tlu_trap_1_tid[0]))
    trap_thread_g1_3_3 <= (tlu_trap_1_tid[1] & tlu_trap_1_tid[0])
    trap_thread_g1 <= cat(trap_thread_g1_3_3, trap_thread_g1_2_2, trap_thread_g1_1_1, trap_thread_g1_0_0)
    load_flush_w_0_0 <= (dec_load_flush_w[0] & tid_dec_w[0])
    load_flush_w_1_1 <= (dec_load_flush_w[0] & tid_dec_w[1])
    load_flush_w_2_2 <= (dec_load_flush_w[0] & tid_dec_w[2])
    load_flush_w_3_3 <= (dec_load_flush_w[0] & tid_dec_w[3])
    load_flush_w_4_4 <= (dec_load_flush_w[1] & tid_dec_w[4])
    load_flush_w_5_5 <= (dec_load_flush_w[1] & tid_dec_w[5])
    load_flush_w_6_6 <= (dec_load_flush_w[1] & tid_dec_w[6])
    load_flush_w_7_7 <= (dec_load_flush_w[1] & tid_dec_w[7])
    load_flush_w <= cat(
      load_flush_w_7_7, load_flush_w_6_6, load_flush_w_5_5, load_flush_w_4_4, load_flush_w_3_3,
      load_flush_w_2_2, load_flush_w_1_1, load_flush_w_0_0
    )
    ftp_thr0_trprdpc_sel_bf_1_1 <= (load_flush_w_0_0 & (~thr0_trap_pcaddr_is_valid_bf))
    ftp_thr0_trprdpc_sel_bf_2_2 <= ((~load_flush_w_0_0) & (~thr0_trap_pcaddr_is_valid_bf))
    ftp_thr0_trprdpc_sel_bf <= cat(ftp_thr0_trprdpc_sel_bf_2_2, ftp_thr0_trprdpc_sel_bf_1_1, thr0_trap_pcaddr_is_valid_bf)
    ftp_thr1_trprdpc_sel_bf_1_1 <= (load_flush_w_1_1 & (~thr1_trap_pcaddr_is_valid_bf))
    ftp_thr1_trprdpc_sel_bf_2_2 <= ((~load_flush_w_1_1) & (~thr1_trap_pcaddr_is_valid_bf))
    ftp_thr1_trprdpc_sel_bf <= cat(ftp_thr1_trprdpc_sel_bf_2_2, ftp_thr1_trprdpc_sel_bf_1_1, thr1_trap_pcaddr_is_valid_bf)
    ftp_thr2_trprdpc_sel_bf_1_1 <= (load_flush_w_2_2 & (~thr2_trap_pcaddr_is_valid_bf))
    ftp_thr2_trprdpc_sel_bf_2_2 <= ((~load_flush_w_2_2) & (~thr2_trap_pcaddr_is_valid_bf))
    ftp_thr2_trprdpc_sel_bf <= cat(ftp_thr2_trprdpc_sel_bf_2_2, ftp_thr2_trprdpc_sel_bf_1_1, thr2_trap_pcaddr_is_valid_bf)
    ftp_thr3_trprdpc_sel_bf_1_1 <= (load_flush_w_3_3 & (~thr3_trap_pcaddr_is_valid_bf))
    ftp_thr3_trprdpc_sel_bf_2_2 <= ((~load_flush_w_3_3) & (~thr3_trap_pcaddr_is_valid_bf))
    ftp_thr3_trprdpc_sel_bf <= cat(ftp_thr3_trprdpc_sel_bf_2_2, ftp_thr3_trprdpc_sel_bf_1_1, thr3_trap_pcaddr_is_valid_bf)
    ftp_thr4_trprdpc_sel_bf_1_1 <= (load_flush_w_4_4 & (~thr4_trap_pcaddr_is_valid_bf))
    ftp_thr4_trprdpc_sel_bf_2_2 <= ((~load_flush_w_4_4) & (~thr4_trap_pcaddr_is_valid_bf))
    ftp_thr4_trprdpc_sel_bf <= cat(ftp_thr4_trprdpc_sel_bf_2_2, ftp_thr4_trprdpc_sel_bf_1_1, thr4_trap_pcaddr_is_valid_bf)
    ftp_thr5_trprdpc_sel_bf_1_1 <= (load_flush_w_5_5 & (~thr5_trap_pcaddr_is_valid_bf))
    ftp_thr5_trprdpc_sel_bf_2_2 <= ((~load_flush_w_5_5) & (~thr5_trap_pcaddr_is_valid_bf))
    ftp_thr5_trprdpc_sel_bf <= cat(ftp_thr5_trprdpc_sel_bf_2_2, ftp_thr5_trprdpc_sel_bf_1_1, thr5_trap_pcaddr_is_valid_bf)
    ftp_thr6_trprdpc_sel_bf_1_1 <= (load_flush_w_6_6 & (~thr6_trap_pcaddr_is_valid_bf))
    ftp_thr6_trprdpc_sel_bf_2_2 <= ((~load_flush_w_6_6) & (~thr6_trap_pcaddr_is_valid_bf))
    ftp_thr6_trprdpc_sel_bf <= cat(ftp_thr6_trprdpc_sel_bf_2_2, ftp_thr6_trprdpc_sel_bf_1_1, thr6_trap_pcaddr_is_valid_bf)
    ftp_thr7_trprdpc_sel_bf_1_1 <= (load_flush_w_7_7 & (~thr7_trap_pcaddr_is_valid_bf))
    ftp_thr7_trprdpc_sel_bf_2_2 <= ((~load_flush_w_7_7) & (~thr7_trap_pcaddr_is_valid_bf))
    ftp_thr7_trprdpc_sel_bf <= cat(ftp_thr7_trprdpc_sel_bf_2_2, ftp_thr7_trprdpc_sel_bf_1_1, thr7_trap_pcaddr_is_valid_bf)
    br_room_reset_0_0 <= (thr0_br_taken_ff & (~ftp_curr_fetch_thr_bf[0]))
    br_room_reset_1_1 <= (thr1_br_taken_ff & (~ftp_curr_fetch_thr_bf[1]))
    br_room_reset_2_2 <= (thr2_br_taken_ff & (~ftp_curr_fetch_thr_bf[2]))
    br_room_reset_3_3 <= (thr3_br_taken_ff & (~ftp_curr_fetch_thr_bf[3]))
    br_room_reset_4_4 <= (thr4_br_taken_ff & (~ftp_curr_fetch_thr_bf[4]))
    br_room_reset_5_5 <= (thr5_br_taken_ff & (~ftp_curr_fetch_thr_bf[5]))
    br_room_reset_6_6 <= (thr6_br_taken_ff & (~ftp_curr_fetch_thr_bf[6]))
    br_room_reset_7_7 <= (thr7_br_taken_ff & (~ftp_curr_fetch_thr_bf[7]))
    br_room_reset <= cat(
      br_room_reset_7_7, br_room_reset_6_6, br_room_reset_5_5, br_room_reset_4_4, br_room_reset_3_3,
      br_room_reset_2_2, br_room_reset_1_1, br_room_reset_0_0
    )
    ready_hp_in_0_0 <= (tsm_thr0_ready_hp_bf_in & (~ftp_thr0_room_is_less_t_3))
    ready_hp_in_1_1 <= (tsm_thr1_ready_hp_bf_in & (~ftp_thr1_room_is_less_t_3))
    ready_hp_in_2_2 <= (tsm_thr2_ready_hp_bf_in & (~ftp_thr2_room_is_less_t_3))
    ready_hp_in_3_3 <= (tsm_thr3_ready_hp_bf_in & (~ftp_thr3_room_is_less_t_3))
    ready_hp_in_4_4 <= (tsm_thr4_ready_hp_bf_in & (~ftp_thr4_room_is_less_t_3))
    ready_hp_in_5_5 <= (tsm_thr5_ready_hp_bf_in & (~ftp_thr5_room_is_less_t_3))
    ready_hp_in_6_6 <= (tsm_thr6_ready_hp_bf_in & (~ftp_thr6_room_is_less_t_3))
    ready_hp_in_7_7 <= (tsm_thr7_ready_hp_bf_in & (~ftp_thr7_room_is_less_t_3))
    ready_hp_in <= cat(
      ready_hp_in_7_7, ready_hp_in_6_6, ready_hp_in_5_5, ready_hp_in_4_4, ready_hp_in_3_3,
      ready_hp_in_2_2, ready_hp_in_1_1, ready_hp_in_0_0
    )
    next_by_pass_sel_bbf <= cat(
      cmu_thr7_data_ready, cmu_thr6_data_ready, cmu_thr5_data_ready, cmu_thr4_data_ready,
      cmu_thr3_data_ready, cmu_thr2_data_ready, cmu_thr1_data_ready, cmu_thr0_data_ready
    )
    _ftp_pc_sel_am_0_0_211 = (((ftp_any_thread_ready & (~fetch_same_thr_again_bf)) & ftp_curr_pstate_am_bf_) & (~select_itc_va))
    ftp_pc_sel_am_0_0 <= (_ftp_pc_sel_am_0_0_211 & (~sel_am_5))
    _ftp_pc_sel_am_1_1_212 = (((ftp_any_thread_ready & fetch_same_thr_again_bf) & ftp_curr_pstate_am_bf_) & (~select_itc_va))
    ftp_pc_sel_am_1_1 <= (_ftp_pc_sel_am_1_1_212 & (~sel_am_5))
    _ftp_pc_sel_am_2_2_213 = (((ftp_any_thread_ready & (~fetch_same_thr_again_bf)) & (~ftp_curr_pstate_am_bf_)) & (~select_itc_va))
    ftp_pc_sel_am_2_2 <= (_ftp_pc_sel_am_2_2_213 & (~sel_am_5))
    _ftp_pc_sel_am_3_3_214 = (((ftp_any_thread_ready & fetch_same_thr_again_bf) & (~ftp_curr_pstate_am_bf_)) & (~select_itc_va))
    ftp_pc_sel_am_3_3 <= (_ftp_pc_sel_am_3_3_214 & (~sel_am_5))
    ftp_pc_sel_am_4_4 <= (select_itc_va & (~sel_am_5))
    ftp_pc_sel_am_5_5 <= (sel_am_5 | ((~ftp_any_thread_ready) & (~select_itc_va)))
    ftp_pc_sel_am <= cat(
      ftp_pc_sel_am_5_5, ftp_pc_sel_am_4_4, ftp_pc_sel_am_3_3, ftp_pc_sel_am_2_2, ftp_pc_sel_am_1_1,
      ftp_pc_sel_am_0_0
    )
    ftp_pc_sel_tag_part1_0_0 <= ((ftp_any_thread_ready & (~select_itc_va)) & (~sel_am_5))
    ftp_pc_sel_tag_part1_1_1 <= (select_itc_va & (~sel_am_5))
    ftp_pc_sel_tag_part1_2_2 <= ((~ftp_pc_sel_tag_part1_1_1) & (~ftp_pc_sel_tag_part1_0_0))
    ftp_pc_sel_tag_part1 <= cat(ftp_pc_sel_tag_part1_2_2, ftp_pc_sel_tag_part1_1_1, ftp_pc_sel_tag_part1_0_0)
    ftp_pc_sel_tag_part2_0_0 <= (((ftp_any_thread_ready & (~select_itc_va)) & ftp_curr_pstate_am_bf_) & (~sel_am_5))
    ftp_pc_sel_tag_part2_1_1 <= (select_itc_va & (~sel_am_5))
    ftp_pc_sel_tag_part2_2_2 <= (((~ftp_pc_sel_tag_part2_0_0) & (~ftp_pc_sel_tag_part2_1_1)) & (~ftp_pc_sel_tag_part2_3_3))
    ftp_pc_sel_tag_part2_3_3 <= (((ftp_any_thread_ready & (~select_itc_va)) & (~ftp_curr_pstate_am_bf_)) & (~sel_am_5))
    ftp_pc_sel_tag_part2 <= cat(
      ftp_pc_sel_tag_part2_3_3, ftp_pc_sel_tag_part2_2_2, ftp_pc_sel_tag_part2_1_1,
      ftp_pc_sel_tag_part2_0_0
    )
    ftp_pc_sel_tag_pc_bot_0_0 <= ((ftp_any_thread_ready & (~fetch_same_thr_again_bf)) & (~select_itc_va))
    ftp_pc_sel_tag_pc_bot_1_1 <= (~((ftp_any_thread_ready & (~fetch_same_thr_again_bf)) & (~select_itc_va)))
    ftp_pc_sel_tag_pc_bot <= cat(ftp_pc_sel_tag_pc_bot_1_1, ftp_pc_sel_tag_pc_bot_0_0)
    ftp_pc_sel_tag_pc_top_0_0 <= _ftp_pc_sel_am_0_0_211
    ftp_pc_sel_tag_pc_top_1_1 <= (~_ftp_pc_sel_am_0_0_211)
    ftp_pc_sel_tag_pc_top <= cat(ftp_pc_sel_tag_pc_top_1_1, ftp_pc_sel_tag_pc_top_0_0)
    _ftp_icaddr_sel_first_mux_0_0_215 = (((((~fetch_same_thr_again_bf) & (~ftp_fill_req_q_bf)) & (~ic_rd_req_ff)) & (~ic_wr_req_ff)) & (~mbi_run_bf))
    ftp_icaddr_sel_first_mux_0_0 <= ((_ftp_icaddr_sel_first_mux_0_0_215 & (~tg_rd_req_ff)) & (~tg_wr_req_ff))
    _ftp_icaddr_sel_first_mux_1_1_216 = ((((fetch_same_thr_again_bf & (~ftp_fill_req_q_bf)) & (~ic_rd_req_ff)) & (~ic_wr_req_ff)) & (~mbi_run_bf))
    ftp_icaddr_sel_first_mux_1_1 <= ((_ftp_icaddr_sel_first_mux_1_1_216 & (~tg_rd_req_ff)) & (~tg_wr_req_ff))
    ftp_icaddr_sel_first_mux_2_2 <= (ftp_fill_req_q_bf & (~mbi_run_bf))
    ftp_icaddr_sel_first_mux_3_3 <= (((((ic_rd_req_ff | ic_wr_req_ff) | tg_rd_req_ff) | tg_wr_req_ff) & (~ftp_fill_req_q_bf)) & (~mbi_run_bf))
    ftp_icaddr_sel_first_mux <= cat(
      mbi_run_bf, ftp_icaddr_sel_first_mux_3_3, ftp_icaddr_sel_first_mux_2_2,
      ftp_icaddr_sel_first_mux_1_1, ftp_icaddr_sel_first_mux_0_0
    )
    curr_thr_pc_bf_0_0 <= ((~ifu_agd_pc_f[2]) & ifu_agd_pc_f[0])
    curr_thr_pc_bf_1_1 <= ((~ifu_agd_pc_f[2]) & ifu_agd_pc_f[1])
    curr_thr_pc_bf_2_2 <= (~ifu_agd_pc_f[2])
    curr_thr_pc_bf <= cat(curr_thr_pc_bf_2_2, curr_thr_pc_bf_1_1, curr_thr_pc_bf_0_0)
    ic_pwr_sel_index_0_0 <= (((((~fetch_same_thr_again_bf) & (~ic_rd_req_ff)) & (~ic_wr_req_ff)) & (~tg_rd_req_ff)) & (~tg_wr_req_ff))
    ic_pwr_sel_index_1_1 <= ((((fetch_same_thr_again_bf & (~ic_rd_req_ff)) & (~ic_wr_req_ff)) & (~tg_rd_req_ff)) & (~tg_wr_req_ff))
    ic_pwr_sel_index_2_2 <= (((ic_rd_req_ff | ic_wr_req_ff) | tg_rd_req_ff) | tg_wr_req_ff)
    ic_pwr_sel_index <= cat(ic_pwr_sel_index_2_2, ic_pwr_sel_index_1_1, ic_pwr_sel_index_0_0)
  end
end
