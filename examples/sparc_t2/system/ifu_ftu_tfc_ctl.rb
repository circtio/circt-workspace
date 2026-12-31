# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_ftu_tfc_ctl.v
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

# design/sys/iop/spc/ifu/rtl/ifu_ftu_tfc_ctl.v:35 (fixed configuration)
class IfuFtuTfcCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_ftu_tfc_ctl"
  end

  input :tcu_scan_en
  input :l2clk
  input :scan_in
  input :spc_aclk
  input :spc_bclk
  input :tcu_pce_ov
  input :ftu_thr0_redirect_bf
  input :ftu_thr1_redirect_bf
  input :ftu_thr2_redirect_bf
  input :ftu_thr3_redirect_bf
  input :ftu_thr4_redirect_bf
  input :ftu_thr5_redirect_bf
  input :ftu_thr6_redirect_bf
  input :ftu_thr7_redirect_bf
  input :agc_thr0_err_detect_c
  input :agc_thr1_err_detect_c
  input :agc_thr2_err_detect_c
  input :agc_thr3_err_detect_c
  input :agc_thr4_err_detect_c
  input :agc_thr5_err_detect_c
  input :agc_thr6_err_detect_c
  input :agc_thr7_err_detect_c
  input :ftu_thr0_inv_req_c
  input :ftu_thr1_inv_req_c
  input :ftu_thr2_inv_req_c
  input :ftu_thr3_inv_req_c
  input :ftu_thr4_inv_req_c
  input :ftu_thr5_inv_req_c
  input :ftu_thr6_inv_req_c
  input :ftu_thr7_inv_req_c
  input :agc_thr0_lsu_no_ic_miss
  input :agc_thr1_lsu_no_ic_miss
  input :agc_thr2_lsu_no_ic_miss
  input :agc_thr3_lsu_no_ic_miss
  input :agc_thr4_lsu_no_ic_miss
  input :agc_thr5_lsu_no_ic_miss
  input :agc_thr6_lsu_no_ic_miss
  input :agc_thr7_lsu_no_ic_miss
  input :agc_thr0_tlu_redirect_bf
  input :agc_thr1_tlu_redirect_bf
  input :agc_thr2_tlu_redirect_bf
  input :agc_thr3_tlu_redirect_bf
  input :agc_thr4_tlu_redirect_bf
  input :agc_thr5_tlu_redirect_bf
  input :agc_thr6_tlu_redirect_bf
  input :agc_thr7_tlu_redirect_bf
  input :ftp_thr0_go_to_sf_wait
  input :ftp_thr1_go_to_sf_wait
  input :ftp_thr2_go_to_sf_wait
  input :ftp_thr3_go_to_sf_wait
  input :ftp_thr4_go_to_sf_wait
  input :ftp_thr5_go_to_sf_wait
  input :ftp_thr6_go_to_sf_wait
  input :ftp_thr7_go_to_sf_wait
  input :cmu_inval_ack, width: 8
  input :cmu_rst_dupmiss, width: 8
  input :cmu_null_st, width: 8
  input :cmu_dupmiss_st, width: 8
  input :cmu_thr0_data_ready
  input :cmu_thr1_data_ready
  input :cmu_thr2_data_ready
  input :cmu_thr3_data_ready
  input :cmu_thr4_data_ready
  input :cmu_thr5_data_ready
  input :cmu_thr6_data_ready
  input :cmu_thr7_data_ready
  input :agc_thr0_cmiss_stm_c
  input :agc_thr1_cmiss_stm_c
  input :agc_thr2_cmiss_stm_c
  input :agc_thr3_cmiss_stm_c
  input :agc_thr4_cmiss_stm_c
  input :agc_thr5_cmiss_stm_c
  input :agc_thr6_cmiss_stm_c
  input :agc_thr7_cmiss_stm_c
  input :agc_thr0_itb_miss_c
  input :agc_thr1_itb_miss_c
  input :agc_thr2_itb_miss_c
  input :agc_thr3_itb_miss_c
  input :agc_thr4_itb_miss_c
  input :agc_thr5_itb_miss_c
  input :agc_thr6_itb_miss_c
  input :agc_thr7_itb_miss_c
  input :cmu_any_data_ready
  input :ftp_reset_fill_wait
  input :ftp_thr0_room_is_less_t_3
  input :ftp_thr1_room_is_less_t_3
  input :ftp_thr2_room_is_less_t_3
  input :ftp_thr3_room_is_less_t_3
  input :ftp_thr4_room_is_less_t_3
  input :ftp_thr5_room_is_less_t_3
  input :ftp_thr6_room_is_less_t_3
  input :ftp_thr7_room_is_less_t_3
  input :itc_demap_next
  input :tlu_flush_ifu, width: 8
  input :asi_wr_request
  input :asi_rd_request
  input :ftp_asi_rd_done
  input :ftp_asi_wr_done
  output :tsm_thr0_fill_rdy0
  output :tsm_thr1_fill_rdy0
  output :tsm_thr2_fill_rdy0
  output :tsm_thr3_fill_rdy0
  output :tsm_thr4_fill_rdy0
  output :tsm_thr5_fill_rdy0
  output :tsm_thr6_fill_rdy0
  output :tsm_thr7_fill_rdy0
  output :tsm_thr0_no_new_miss
  output :tsm_thr1_no_new_miss
  output :tsm_thr2_no_new_miss
  output :tsm_thr3_no_new_miss
  output :tsm_thr4_no_new_miss
  output :tsm_thr5_no_new_miss
  output :tsm_thr6_no_new_miss
  output :tsm_thr7_no_new_miss
  output :tsm_thr0_ignore_by_pass
  output :tsm_thr1_ignore_by_pass
  output :tsm_thr2_ignore_by_pass
  output :tsm_thr3_ignore_by_pass
  output :tsm_thr4_ignore_by_pass
  output :tsm_thr5_ignore_by_pass
  output :tsm_thr6_ignore_by_pass
  output :tsm_thr7_ignore_by_pass
  output :tsm_thr0_ready_hp_bf_in
  output :tsm_thr1_ready_hp_bf_in
  output :tsm_thr2_ready_hp_bf_in
  output :tsm_thr3_ready_hp_bf_in
  output :tsm_thr4_ready_hp_bf_in
  output :tsm_thr5_ready_hp_bf_in
  output :tsm_thr6_ready_hp_bf_in
  output :tsm_thr7_ready_hp_bf_in
  output :ftu_ifu_quiesce, width: 8
  output :scan_out

  wire :pce_ov
  wire :stop
  wire :l1clk
  wire :tsm0_scanin
  wire :tsm0_scanout
  wire :tsm1_scanin
  wire :tsm1_scanout
  wire :tsm2_scanin
  wire :tsm2_scanout
  wire :tsm3_scanin
  wire :tsm3_scanout
  wire :tsm4_scanin
  wire :tsm4_scanout
  wire :tsm5_scanin
  wire :tsm5_scanout
  wire :tsm6_scanin
  wire :tsm6_scanout
  wire :tsm7_scanin
  wire :tsm7_scanout
  wire :se
  wire :vss
  wire :vdd
  wire :clkgen_l1en
  wire :tsm0_thrx_is_null
  wire :tsm0_thrx_is_dupmiss
  wire :tsm0_cmu_inv_req_ack
  wire :tsm0_tlu_flush_thrx_ifu
  wire :tsm0_reset_dmiss_bf
  wire :tsm0_tsm_thrx_ifu_quiesce
  wire :tsm1_thrx_is_null
  wire :tsm1_thrx_is_dupmiss
  wire :tsm1_cmu_inv_req_ack
  wire :tsm1_tlu_flush_thrx_ifu
  wire :tsm1_reset_dmiss_bf
  wire :tsm1_tsm_thrx_ifu_quiesce
  wire :tsm2_thrx_is_null
  wire :tsm2_thrx_is_dupmiss
  wire :tsm2_cmu_inv_req_ack
  wire :tsm2_tlu_flush_thrx_ifu
  wire :tsm2_reset_dmiss_bf
  wire :tsm2_tsm_thrx_ifu_quiesce
  wire :tsm3_thrx_is_null
  wire :tsm3_thrx_is_dupmiss
  wire :tsm3_cmu_inv_req_ack
  wire :tsm3_tlu_flush_thrx_ifu
  wire :tsm3_reset_dmiss_bf
  wire :tsm3_tsm_thrx_ifu_quiesce
  wire :tsm4_thrx_is_null
  wire :tsm4_thrx_is_dupmiss
  wire :tsm4_cmu_inv_req_ack
  wire :tsm4_tlu_flush_thrx_ifu
  wire :tsm4_reset_dmiss_bf
  wire :tsm4_tsm_thrx_ifu_quiesce
  wire :tsm5_thrx_is_null
  wire :tsm5_thrx_is_dupmiss
  wire :tsm5_cmu_inv_req_ack
  wire :tsm5_tlu_flush_thrx_ifu
  wire :tsm5_reset_dmiss_bf
  wire :tsm5_tsm_thrx_ifu_quiesce
  wire :tsm6_thrx_is_null
  wire :tsm6_thrx_is_dupmiss
  wire :tsm6_cmu_inv_req_ack
  wire :tsm6_tlu_flush_thrx_ifu
  wire :tsm6_reset_dmiss_bf
  wire :tsm6_tsm_thrx_ifu_quiesce
  wire :tsm7_thrx_is_null
  wire :tsm7_thrx_is_dupmiss
  wire :tsm7_cmu_inv_req_ack
  wire :tsm7_tlu_flush_thrx_ifu
  wire :tsm7_reset_dmiss_bf
  wire :tsm7_tsm_thrx_ifu_quiesce

  instance :clkgen, IfuFtuTfcCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :tsm0, IfuFtuTsmCtl
  port :l1clk => [:tsm0, :l1clk]
  port :tsm0_scanin => [:tsm0, :scan_in]
  port :spc_aclk => [:tsm0, :spc_aclk]
  port :spc_bclk => [:tsm0, :spc_bclk]
  port :asi_rd_request => [:tsm0, :asi_rd_request]
  port :asi_wr_request => [:tsm0, :asi_wr_request]
  port :tsm0_thrx_is_null => [:tsm0, :thrx_is_null]
  port :tsm0_thrx_is_dupmiss => [:tsm0, :thrx_is_dupmiss]
  port :ftp_asi_rd_done => [:tsm0, :ftp_asi_rd_done]
  port :ftp_asi_wr_done => [:tsm0, :ftp_asi_wr_done]
  port :ftu_thr0_redirect_bf => [:tsm0, :agc_redirect_bf]
  port :agc_thr0_lsu_no_ic_miss => [:tsm0, :agc_lsu_no_ic_miss]
  port :agc_thr0_tlu_redirect_bf => [:tsm0, :agc_tlu_redirect_bf]
  port :ftu_thr0_inv_req_c => [:tsm0, :inv_req_c]
  port :agc_thr0_err_detect_c => [:tsm0, :err_detect_c]
  port :tsm0_cmu_inv_req_ack => [:tsm0, :cmu_inv_req_ack]
  port :agc_thr0_cmiss_stm_c => [:tsm0, :ftu_agc_cmiss_c]
  port :cmu_thr0_data_ready => [:tsm0, :data_ready]
  port :cmu_any_data_ready => [:tsm0, :cmu_any_data_ready]
  port :agc_thr0_itb_miss_c => [:tsm0, :itb_miss_c]
  port :ftp_thr0_room_is_less_t_3 => [:tsm0, :ftp_room_is_less_t_3]
  port :tsm0_tlu_flush_thrx_ifu => [:tsm0, :tlu_flush_thrx_ifu]
  port :ftp_thr0_go_to_sf_wait => [:tsm0, :thrx_go_to_sf_wait]
  port :itc_demap_next => [:tsm0, :itc_demap_next]
  port :tsm0_reset_dmiss_bf => [:tsm0, :reset_dmiss_bf]
  port :ftp_reset_fill_wait => [:tsm0, :ftp_reset_fill_wait]
  port [:tsm0, :tsm_fill_rdy0] => :tsm_thr0_fill_rdy0
  port [:tsm0, :next_thrx_is_ready] => :tsm_thr0_ready_hp_bf_in
  port [:tsm0, :tsm_no_new_miss] => :tsm_thr0_no_new_miss
  port [:tsm0, :tsm_ignore_by_pass] => :tsm_thr0_ignore_by_pass
  port [:tsm0, :tsm_thrx_ifu_quiesce] => :tsm0_tsm_thrx_ifu_quiesce
  port [:tsm0, :scan_out] => :tsm0_scanout

  instance :tsm1, IfuFtuTsmCtl
  port :l1clk => [:tsm1, :l1clk]
  port :tsm1_scanin => [:tsm1, :scan_in]
  port :spc_aclk => [:tsm1, :spc_aclk]
  port :spc_bclk => [:tsm1, :spc_bclk]
  port :asi_rd_request => [:tsm1, :asi_rd_request]
  port :asi_wr_request => [:tsm1, :asi_wr_request]
  port :tsm1_thrx_is_null => [:tsm1, :thrx_is_null]
  port :tsm1_thrx_is_dupmiss => [:tsm1, :thrx_is_dupmiss]
  port :ftp_asi_rd_done => [:tsm1, :ftp_asi_rd_done]
  port :ftp_asi_wr_done => [:tsm1, :ftp_asi_wr_done]
  port :ftu_thr1_redirect_bf => [:tsm1, :agc_redirect_bf]
  port :agc_thr1_lsu_no_ic_miss => [:tsm1, :agc_lsu_no_ic_miss]
  port :agc_thr1_tlu_redirect_bf => [:tsm1, :agc_tlu_redirect_bf]
  port :ftu_thr1_inv_req_c => [:tsm1, :inv_req_c]
  port :agc_thr1_err_detect_c => [:tsm1, :err_detect_c]
  port :tsm1_cmu_inv_req_ack => [:tsm1, :cmu_inv_req_ack]
  port :agc_thr1_cmiss_stm_c => [:tsm1, :ftu_agc_cmiss_c]
  port :cmu_thr1_data_ready => [:tsm1, :data_ready]
  port :cmu_any_data_ready => [:tsm1, :cmu_any_data_ready]
  port :agc_thr1_itb_miss_c => [:tsm1, :itb_miss_c]
  port :ftp_thr1_room_is_less_t_3 => [:tsm1, :ftp_room_is_less_t_3]
  port :tsm1_tlu_flush_thrx_ifu => [:tsm1, :tlu_flush_thrx_ifu]
  port :ftp_thr1_go_to_sf_wait => [:tsm1, :thrx_go_to_sf_wait]
  port :itc_demap_next => [:tsm1, :itc_demap_next]
  port :tsm1_reset_dmiss_bf => [:tsm1, :reset_dmiss_bf]
  port :ftp_reset_fill_wait => [:tsm1, :ftp_reset_fill_wait]
  port [:tsm1, :tsm_fill_rdy0] => :tsm_thr1_fill_rdy0
  port [:tsm1, :next_thrx_is_ready] => :tsm_thr1_ready_hp_bf_in
  port [:tsm1, :tsm_no_new_miss] => :tsm_thr1_no_new_miss
  port [:tsm1, :tsm_ignore_by_pass] => :tsm_thr1_ignore_by_pass
  port [:tsm1, :tsm_thrx_ifu_quiesce] => :tsm1_tsm_thrx_ifu_quiesce
  port [:tsm1, :scan_out] => :tsm1_scanout

  instance :tsm2, IfuFtuTsmCtl
  port :l1clk => [:tsm2, :l1clk]
  port :tsm2_scanin => [:tsm2, :scan_in]
  port :spc_aclk => [:tsm2, :spc_aclk]
  port :spc_bclk => [:tsm2, :spc_bclk]
  port :asi_rd_request => [:tsm2, :asi_rd_request]
  port :asi_wr_request => [:tsm2, :asi_wr_request]
  port :tsm2_thrx_is_null => [:tsm2, :thrx_is_null]
  port :tsm2_thrx_is_dupmiss => [:tsm2, :thrx_is_dupmiss]
  port :ftp_asi_rd_done => [:tsm2, :ftp_asi_rd_done]
  port :ftp_asi_wr_done => [:tsm2, :ftp_asi_wr_done]
  port :ftu_thr2_redirect_bf => [:tsm2, :agc_redirect_bf]
  port :agc_thr2_lsu_no_ic_miss => [:tsm2, :agc_lsu_no_ic_miss]
  port :agc_thr2_tlu_redirect_bf => [:tsm2, :agc_tlu_redirect_bf]
  port :ftu_thr2_inv_req_c => [:tsm2, :inv_req_c]
  port :agc_thr2_err_detect_c => [:tsm2, :err_detect_c]
  port :tsm2_cmu_inv_req_ack => [:tsm2, :cmu_inv_req_ack]
  port :agc_thr2_cmiss_stm_c => [:tsm2, :ftu_agc_cmiss_c]
  port :cmu_thr2_data_ready => [:tsm2, :data_ready]
  port :cmu_any_data_ready => [:tsm2, :cmu_any_data_ready]
  port :agc_thr2_itb_miss_c => [:tsm2, :itb_miss_c]
  port :ftp_thr2_room_is_less_t_3 => [:tsm2, :ftp_room_is_less_t_3]
  port :tsm2_tlu_flush_thrx_ifu => [:tsm2, :tlu_flush_thrx_ifu]
  port :ftp_thr2_go_to_sf_wait => [:tsm2, :thrx_go_to_sf_wait]
  port :itc_demap_next => [:tsm2, :itc_demap_next]
  port :tsm2_reset_dmiss_bf => [:tsm2, :reset_dmiss_bf]
  port :ftp_reset_fill_wait => [:tsm2, :ftp_reset_fill_wait]
  port [:tsm2, :tsm_fill_rdy0] => :tsm_thr2_fill_rdy0
  port [:tsm2, :next_thrx_is_ready] => :tsm_thr2_ready_hp_bf_in
  port [:tsm2, :tsm_no_new_miss] => :tsm_thr2_no_new_miss
  port [:tsm2, :tsm_ignore_by_pass] => :tsm_thr2_ignore_by_pass
  port [:tsm2, :tsm_thrx_ifu_quiesce] => :tsm2_tsm_thrx_ifu_quiesce
  port [:tsm2, :scan_out] => :tsm2_scanout

  instance :tsm3, IfuFtuTsmCtl
  port :l1clk => [:tsm3, :l1clk]
  port :tsm3_scanin => [:tsm3, :scan_in]
  port :spc_aclk => [:tsm3, :spc_aclk]
  port :spc_bclk => [:tsm3, :spc_bclk]
  port :asi_rd_request => [:tsm3, :asi_rd_request]
  port :asi_wr_request => [:tsm3, :asi_wr_request]
  port :tsm3_thrx_is_null => [:tsm3, :thrx_is_null]
  port :tsm3_thrx_is_dupmiss => [:tsm3, :thrx_is_dupmiss]
  port :ftp_asi_rd_done => [:tsm3, :ftp_asi_rd_done]
  port :ftp_asi_wr_done => [:tsm3, :ftp_asi_wr_done]
  port :ftu_thr3_redirect_bf => [:tsm3, :agc_redirect_bf]
  port :agc_thr3_lsu_no_ic_miss => [:tsm3, :agc_lsu_no_ic_miss]
  port :agc_thr3_tlu_redirect_bf => [:tsm3, :agc_tlu_redirect_bf]
  port :ftu_thr3_inv_req_c => [:tsm3, :inv_req_c]
  port :agc_thr3_err_detect_c => [:tsm3, :err_detect_c]
  port :tsm3_cmu_inv_req_ack => [:tsm3, :cmu_inv_req_ack]
  port :agc_thr3_cmiss_stm_c => [:tsm3, :ftu_agc_cmiss_c]
  port :cmu_thr3_data_ready => [:tsm3, :data_ready]
  port :cmu_any_data_ready => [:tsm3, :cmu_any_data_ready]
  port :agc_thr3_itb_miss_c => [:tsm3, :itb_miss_c]
  port :ftp_thr3_room_is_less_t_3 => [:tsm3, :ftp_room_is_less_t_3]
  port :tsm3_tlu_flush_thrx_ifu => [:tsm3, :tlu_flush_thrx_ifu]
  port :ftp_thr3_go_to_sf_wait => [:tsm3, :thrx_go_to_sf_wait]
  port :itc_demap_next => [:tsm3, :itc_demap_next]
  port :tsm3_reset_dmiss_bf => [:tsm3, :reset_dmiss_bf]
  port :ftp_reset_fill_wait => [:tsm3, :ftp_reset_fill_wait]
  port [:tsm3, :tsm_fill_rdy0] => :tsm_thr3_fill_rdy0
  port [:tsm3, :next_thrx_is_ready] => :tsm_thr3_ready_hp_bf_in
  port [:tsm3, :tsm_no_new_miss] => :tsm_thr3_no_new_miss
  port [:tsm3, :tsm_ignore_by_pass] => :tsm_thr3_ignore_by_pass
  port [:tsm3, :tsm_thrx_ifu_quiesce] => :tsm3_tsm_thrx_ifu_quiesce
  port [:tsm3, :scan_out] => :tsm3_scanout

  instance :tsm4, IfuFtuTsmCtl
  port :l1clk => [:tsm4, :l1clk]
  port :tsm4_scanin => [:tsm4, :scan_in]
  port :spc_aclk => [:tsm4, :spc_aclk]
  port :spc_bclk => [:tsm4, :spc_bclk]
  port :asi_rd_request => [:tsm4, :asi_rd_request]
  port :asi_wr_request => [:tsm4, :asi_wr_request]
  port :tsm4_thrx_is_null => [:tsm4, :thrx_is_null]
  port :tsm4_thrx_is_dupmiss => [:tsm4, :thrx_is_dupmiss]
  port :ftp_asi_rd_done => [:tsm4, :ftp_asi_rd_done]
  port :ftp_asi_wr_done => [:tsm4, :ftp_asi_wr_done]
  port :ftu_thr4_redirect_bf => [:tsm4, :agc_redirect_bf]
  port :agc_thr4_lsu_no_ic_miss => [:tsm4, :agc_lsu_no_ic_miss]
  port :agc_thr4_tlu_redirect_bf => [:tsm4, :agc_tlu_redirect_bf]
  port :ftu_thr4_inv_req_c => [:tsm4, :inv_req_c]
  port :agc_thr4_err_detect_c => [:tsm4, :err_detect_c]
  port :tsm4_cmu_inv_req_ack => [:tsm4, :cmu_inv_req_ack]
  port :agc_thr4_cmiss_stm_c => [:tsm4, :ftu_agc_cmiss_c]
  port :cmu_thr4_data_ready => [:tsm4, :data_ready]
  port :cmu_any_data_ready => [:tsm4, :cmu_any_data_ready]
  port :agc_thr4_itb_miss_c => [:tsm4, :itb_miss_c]
  port :ftp_thr4_room_is_less_t_3 => [:tsm4, :ftp_room_is_less_t_3]
  port :tsm4_tlu_flush_thrx_ifu => [:tsm4, :tlu_flush_thrx_ifu]
  port :ftp_thr4_go_to_sf_wait => [:tsm4, :thrx_go_to_sf_wait]
  port :itc_demap_next => [:tsm4, :itc_demap_next]
  port :tsm4_reset_dmiss_bf => [:tsm4, :reset_dmiss_bf]
  port :ftp_reset_fill_wait => [:tsm4, :ftp_reset_fill_wait]
  port [:tsm4, :tsm_fill_rdy0] => :tsm_thr4_fill_rdy0
  port [:tsm4, :next_thrx_is_ready] => :tsm_thr4_ready_hp_bf_in
  port [:tsm4, :tsm_no_new_miss] => :tsm_thr4_no_new_miss
  port [:tsm4, :tsm_ignore_by_pass] => :tsm_thr4_ignore_by_pass
  port [:tsm4, :tsm_thrx_ifu_quiesce] => :tsm4_tsm_thrx_ifu_quiesce
  port [:tsm4, :scan_out] => :tsm4_scanout

  instance :tsm5, IfuFtuTsmCtl
  port :l1clk => [:tsm5, :l1clk]
  port :tsm5_scanin => [:tsm5, :scan_in]
  port :spc_aclk => [:tsm5, :spc_aclk]
  port :spc_bclk => [:tsm5, :spc_bclk]
  port :asi_rd_request => [:tsm5, :asi_rd_request]
  port :asi_wr_request => [:tsm5, :asi_wr_request]
  port :tsm5_thrx_is_null => [:tsm5, :thrx_is_null]
  port :tsm5_thrx_is_dupmiss => [:tsm5, :thrx_is_dupmiss]
  port :ftp_asi_rd_done => [:tsm5, :ftp_asi_rd_done]
  port :ftp_asi_wr_done => [:tsm5, :ftp_asi_wr_done]
  port :ftu_thr5_redirect_bf => [:tsm5, :agc_redirect_bf]
  port :agc_thr5_lsu_no_ic_miss => [:tsm5, :agc_lsu_no_ic_miss]
  port :agc_thr5_tlu_redirect_bf => [:tsm5, :agc_tlu_redirect_bf]
  port :ftu_thr5_inv_req_c => [:tsm5, :inv_req_c]
  port :agc_thr5_err_detect_c => [:tsm5, :err_detect_c]
  port :tsm5_cmu_inv_req_ack => [:tsm5, :cmu_inv_req_ack]
  port :agc_thr5_cmiss_stm_c => [:tsm5, :ftu_agc_cmiss_c]
  port :cmu_thr5_data_ready => [:tsm5, :data_ready]
  port :cmu_any_data_ready => [:tsm5, :cmu_any_data_ready]
  port :agc_thr5_itb_miss_c => [:tsm5, :itb_miss_c]
  port :ftp_thr5_room_is_less_t_3 => [:tsm5, :ftp_room_is_less_t_3]
  port :tsm5_tlu_flush_thrx_ifu => [:tsm5, :tlu_flush_thrx_ifu]
  port :ftp_thr5_go_to_sf_wait => [:tsm5, :thrx_go_to_sf_wait]
  port :itc_demap_next => [:tsm5, :itc_demap_next]
  port :tsm5_reset_dmiss_bf => [:tsm5, :reset_dmiss_bf]
  port :ftp_reset_fill_wait => [:tsm5, :ftp_reset_fill_wait]
  port [:tsm5, :tsm_fill_rdy0] => :tsm_thr5_fill_rdy0
  port [:tsm5, :next_thrx_is_ready] => :tsm_thr5_ready_hp_bf_in
  port [:tsm5, :tsm_no_new_miss] => :tsm_thr5_no_new_miss
  port [:tsm5, :tsm_ignore_by_pass] => :tsm_thr5_ignore_by_pass
  port [:tsm5, :tsm_thrx_ifu_quiesce] => :tsm5_tsm_thrx_ifu_quiesce
  port [:tsm5, :scan_out] => :tsm5_scanout

  instance :tsm6, IfuFtuTsmCtl
  port :l1clk => [:tsm6, :l1clk]
  port :tsm6_scanin => [:tsm6, :scan_in]
  port :spc_aclk => [:tsm6, :spc_aclk]
  port :spc_bclk => [:tsm6, :spc_bclk]
  port :asi_rd_request => [:tsm6, :asi_rd_request]
  port :asi_wr_request => [:tsm6, :asi_wr_request]
  port :tsm6_thrx_is_null => [:tsm6, :thrx_is_null]
  port :tsm6_thrx_is_dupmiss => [:tsm6, :thrx_is_dupmiss]
  port :ftp_asi_rd_done => [:tsm6, :ftp_asi_rd_done]
  port :ftp_asi_wr_done => [:tsm6, :ftp_asi_wr_done]
  port :ftu_thr6_redirect_bf => [:tsm6, :agc_redirect_bf]
  port :agc_thr6_lsu_no_ic_miss => [:tsm6, :agc_lsu_no_ic_miss]
  port :agc_thr6_tlu_redirect_bf => [:tsm6, :agc_tlu_redirect_bf]
  port :ftu_thr6_inv_req_c => [:tsm6, :inv_req_c]
  port :agc_thr6_err_detect_c => [:tsm6, :err_detect_c]
  port :tsm6_cmu_inv_req_ack => [:tsm6, :cmu_inv_req_ack]
  port :agc_thr6_cmiss_stm_c => [:tsm6, :ftu_agc_cmiss_c]
  port :cmu_thr6_data_ready => [:tsm6, :data_ready]
  port :cmu_any_data_ready => [:tsm6, :cmu_any_data_ready]
  port :agc_thr6_itb_miss_c => [:tsm6, :itb_miss_c]
  port :ftp_thr6_room_is_less_t_3 => [:tsm6, :ftp_room_is_less_t_3]
  port :tsm6_tlu_flush_thrx_ifu => [:tsm6, :tlu_flush_thrx_ifu]
  port :ftp_thr6_go_to_sf_wait => [:tsm6, :thrx_go_to_sf_wait]
  port :itc_demap_next => [:tsm6, :itc_demap_next]
  port :tsm6_reset_dmiss_bf => [:tsm6, :reset_dmiss_bf]
  port :ftp_reset_fill_wait => [:tsm6, :ftp_reset_fill_wait]
  port [:tsm6, :tsm_fill_rdy0] => :tsm_thr6_fill_rdy0
  port [:tsm6, :next_thrx_is_ready] => :tsm_thr6_ready_hp_bf_in
  port [:tsm6, :tsm_no_new_miss] => :tsm_thr6_no_new_miss
  port [:tsm6, :tsm_ignore_by_pass] => :tsm_thr6_ignore_by_pass
  port [:tsm6, :tsm_thrx_ifu_quiesce] => :tsm6_tsm_thrx_ifu_quiesce
  port [:tsm6, :scan_out] => :tsm6_scanout

  instance :tsm7, IfuFtuTsmCtl
  port :l1clk => [:tsm7, :l1clk]
  port :tsm7_scanin => [:tsm7, :scan_in]
  port :spc_aclk => [:tsm7, :spc_aclk]
  port :spc_bclk => [:tsm7, :spc_bclk]
  port :asi_rd_request => [:tsm7, :asi_rd_request]
  port :asi_wr_request => [:tsm7, :asi_wr_request]
  port :tsm7_thrx_is_null => [:tsm7, :thrx_is_null]
  port :tsm7_thrx_is_dupmiss => [:tsm7, :thrx_is_dupmiss]
  port :ftp_asi_rd_done => [:tsm7, :ftp_asi_rd_done]
  port :ftp_asi_wr_done => [:tsm7, :ftp_asi_wr_done]
  port :ftu_thr7_redirect_bf => [:tsm7, :agc_redirect_bf]
  port :agc_thr7_lsu_no_ic_miss => [:tsm7, :agc_lsu_no_ic_miss]
  port :agc_thr7_tlu_redirect_bf => [:tsm7, :agc_tlu_redirect_bf]
  port :ftu_thr7_inv_req_c => [:tsm7, :inv_req_c]
  port :agc_thr7_err_detect_c => [:tsm7, :err_detect_c]
  port :tsm7_cmu_inv_req_ack => [:tsm7, :cmu_inv_req_ack]
  port :agc_thr7_cmiss_stm_c => [:tsm7, :ftu_agc_cmiss_c]
  port :cmu_thr7_data_ready => [:tsm7, :data_ready]
  port :cmu_any_data_ready => [:tsm7, :cmu_any_data_ready]
  port :agc_thr7_itb_miss_c => [:tsm7, :itb_miss_c]
  port :ftp_thr7_room_is_less_t_3 => [:tsm7, :ftp_room_is_less_t_3]
  port :tsm7_tlu_flush_thrx_ifu => [:tsm7, :tlu_flush_thrx_ifu]
  port :ftp_thr7_go_to_sf_wait => [:tsm7, :thrx_go_to_sf_wait]
  port :itc_demap_next => [:tsm7, :itc_demap_next]
  port :tsm7_reset_dmiss_bf => [:tsm7, :reset_dmiss_bf]
  port :ftp_reset_fill_wait => [:tsm7, :ftp_reset_fill_wait]
  port [:tsm7, :tsm_fill_rdy0] => :tsm_thr7_fill_rdy0
  port [:tsm7, :next_thrx_is_ready] => :tsm_thr7_ready_hp_bf_in
  port [:tsm7, :tsm_no_new_miss] => :tsm_thr7_no_new_miss
  port [:tsm7, :tsm_ignore_by_pass] => :tsm_thr7_ignore_by_pass
  port [:tsm7, :tsm_thrx_ifu_quiesce] => :tsm7_tsm_thrx_ifu_quiesce
  port [:tsm7, :scan_out] => :tsm7_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    tsm0_scanin <= scan_in
    tsm1_scanin <= tsm0_scanout
    tsm2_scanin <= tsm1_scanout
    tsm3_scanin <= tsm2_scanout
    tsm4_scanin <= tsm3_scanout
    tsm5_scanin <= tsm4_scanout
    tsm6_scanin <= tsm5_scanout
    tsm7_scanin <= tsm6_scanout
    scan_out <= tsm7_scanout
    se <= tcu_scan_en
    clkgen_l1en <= lit(1, width: 1)
    tsm0_thrx_is_null <= cmu_null_st[0]
    tsm0_thrx_is_dupmiss <= cmu_dupmiss_st[0]
    tsm0_cmu_inv_req_ack <= cmu_inval_ack[0]
    tsm0_tlu_flush_thrx_ifu <= tlu_flush_ifu[0]
    tsm0_reset_dmiss_bf <= cmu_rst_dupmiss[0]
    tsm1_thrx_is_null <= cmu_null_st[1]
    tsm1_thrx_is_dupmiss <= cmu_dupmiss_st[1]
    tsm1_cmu_inv_req_ack <= cmu_inval_ack[1]
    tsm1_tlu_flush_thrx_ifu <= tlu_flush_ifu[1]
    tsm1_reset_dmiss_bf <= cmu_rst_dupmiss[1]
    tsm2_thrx_is_null <= cmu_null_st[2]
    tsm2_thrx_is_dupmiss <= cmu_dupmiss_st[2]
    tsm2_cmu_inv_req_ack <= cmu_inval_ack[2]
    tsm2_tlu_flush_thrx_ifu <= tlu_flush_ifu[2]
    tsm2_reset_dmiss_bf <= cmu_rst_dupmiss[2]
    tsm3_thrx_is_null <= cmu_null_st[3]
    tsm3_thrx_is_dupmiss <= cmu_dupmiss_st[3]
    tsm3_cmu_inv_req_ack <= cmu_inval_ack[3]
    tsm3_tlu_flush_thrx_ifu <= tlu_flush_ifu[3]
    tsm3_reset_dmiss_bf <= cmu_rst_dupmiss[3]
    tsm4_thrx_is_null <= cmu_null_st[4]
    tsm4_thrx_is_dupmiss <= cmu_dupmiss_st[4]
    tsm4_cmu_inv_req_ack <= cmu_inval_ack[4]
    tsm4_tlu_flush_thrx_ifu <= tlu_flush_ifu[4]
    tsm4_reset_dmiss_bf <= cmu_rst_dupmiss[4]
    tsm5_thrx_is_null <= cmu_null_st[5]
    tsm5_thrx_is_dupmiss <= cmu_dupmiss_st[5]
    tsm5_cmu_inv_req_ack <= cmu_inval_ack[5]
    tsm5_tlu_flush_thrx_ifu <= tlu_flush_ifu[5]
    tsm5_reset_dmiss_bf <= cmu_rst_dupmiss[5]
    tsm6_thrx_is_null <= cmu_null_st[6]
    tsm6_thrx_is_dupmiss <= cmu_dupmiss_st[6]
    tsm6_cmu_inv_req_ack <= cmu_inval_ack[6]
    tsm6_tlu_flush_thrx_ifu <= tlu_flush_ifu[6]
    tsm6_reset_dmiss_bf <= cmu_rst_dupmiss[6]
    tsm7_thrx_is_null <= cmu_null_st[7]
    tsm7_thrx_is_dupmiss <= cmu_dupmiss_st[7]
    tsm7_cmu_inv_req_ack <= cmu_inval_ack[7]
    tsm7_tlu_flush_thrx_ifu <= tlu_flush_ifu[7]
    tsm7_reset_dmiss_bf <= cmu_rst_dupmiss[7]
    ftu_ifu_quiesce <= cat(
      tsm7_tsm_thrx_ifu_quiesce, tsm6_tsm_thrx_ifu_quiesce, tsm5_tsm_thrx_ifu_quiesce,
      tsm4_tsm_thrx_ifu_quiesce, tsm3_tsm_thrx_ifu_quiesce, tsm2_tsm_thrx_ifu_quiesce,
      tsm1_tsm_thrx_ifu_quiesce, tsm0_tsm_thrx_ifu_quiesce
    )
  end
end
