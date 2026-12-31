# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: pku.v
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

# design/sys/iop/spc/pku/rtl/pku.v:35 (fixed configuration)
class Pku < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pku"
  end

  input :tlu_halted, width: 8
  input :tcu_do_mode
  input :dec_block_store_stall, width: 8
  input :dec_ierr_d, width: 2
  input :lsu_spec_enable, width: 8
  input :spc_core_running_status, width: 8
  input :lsu_pku_pmen
  input :tlu_retry_state, width: 8
  input :tlu_flush_ifu, width: 8
  input :dec_true_valid_e, width: 2
  input :dec_decode0_d
  input :dec_decode1_d
  input :dec_valid0_d
  input :dec_valid1_d
  input :lsu_sync, width: 8
  input :lsu_complete, width: 8
  input :dec_br_taken_e, width: 2
  input :fgu_divide_completion, width: 8
  input :ifu_ibuffer_write_c, width: 8
  input :lsu_stb_alloc, width: 8
  input :lsu_stb_dealloc, width: 8
  input :lsu_block_store_kill, width: 8
  input :ifu_buf0_inst0, width: 32
  input :ifu_buf0_inst1, width: 32
  input :ifu_buf0_inst2, width: 32
  input :ifu_buf0_inst3, width: 32
  input :ifu_buf0_inst4, width: 32
  input :ifu_buf0_inst5, width: 32
  input :ifu_buf0_inst6, width: 32
  input :ifu_buf0_inst7, width: 32
  input :ifu_buf0_valid_p, width: 8
  input :ifu_upper_buffer_valid_p, width: 8
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  output :pku_raw_pick0_p, width: 4
  output :pku_raw_pick1_p, width: 4
  output :pku_base_pick_p, width: 8
  output :pku_pick_p, width: 8
  output :pku_lsu_p, width: 8
  output :pku_fgu_p, width: 8
  output :pku_pdist_p, width: 8
  output :pku_twocycle_p, width: 8
  output :pku_idest_p, width: 8
  output :pku_fdest_p, width: 8
  output :pku_fsrc_rd_p, width: 8
  output :pku_isrc_rs1_p, width: 8
  output :pku_isrc_rs2_p, width: 8
  output :pku_isrc_rd_p, width: 8
  output :pku_valid_e, width: 8
  output :pku_annul_ds_dcti_brtaken0_e, width: 8
  output :pku_annul_ds_dcti_brtaken1_e, width: 8
  output :pku_flush_f1, width: 8
  output :pku_flush_f2, width: 8
  output :pku_flush_lb, width: 8
  output :pku_flush_lm, width: 8
  output :pku_flush_m, width: 8
  output :pku_flush_b, width: 8
  output :pku_load_flush_w, width: 8
  output :pku_ds_e, width: 8
  output :pku_flush_upper_buffer, width: 8
  output :pku_flush_buffer0, width: 8
  output :pku_quiesce, width: 8
  output :pku_inst_cnt_brtaken00, width: 2
  output :pku_inst_cnt_brtaken01, width: 2
  output :pku_inst_cnt_brtaken02, width: 2
  output :pku_inst_cnt_brtaken03, width: 2
  output :pku_inst_cnt_brtaken04, width: 2
  output :pku_inst_cnt_brtaken05, width: 2
  output :pku_inst_cnt_brtaken06, width: 2
  output :pku_inst_cnt_brtaken07, width: 2
  output :pku_inst_cnt_brtaken10, width: 2
  output :pku_inst_cnt_brtaken11, width: 2
  output :pku_inst_cnt_brtaken12, width: 2
  output :pku_inst_cnt_brtaken13, width: 2
  output :pku_inst_cnt_brtaken14, width: 2
  output :pku_inst_cnt_brtaken15, width: 2
  output :pku_inst_cnt_brtaken16, width: 2
  output :pku_inst_cnt_brtaken17, width: 2
  output :scan_out

  wire :swl_divide_wait, width: 8
  wire :swl0_scanin
  wire :swl0_scanout
  wire :swl_ready_p, width: 8
  wire :swl_spec_ready_p, width: 8
  wire :swl_cancel_pick_p, width: 8
  wire :swl1_scanin
  wire :swl1_scanout
  wire :swl2_scanin
  wire :swl2_scanout
  wire :swl3_scanin
  wire :swl3_scanout
  wire :pck0_scanin
  wire :pck0_scanout
  wire :swl4_scanin
  wire :swl4_scanout
  wire :swl5_scanin
  wire :swl5_scanout
  wire :swl6_scanin
  wire :swl6_scanout
  wire :swl7_scanin
  wire :swl7_scanout
  wire :pck1_scanin
  wire :pck1_scanout
  wire :swl0_tlu_halted
  wire :swl0_dec_block_store_stall
  wire :swl0_dec_ierr_d
  wire :swl0_spc_core_running_status
  wire :swl0_lsu_spec_enable
  wire :swl0_ifu_ibuffer_write_c
  wire :swl0_lsu_stb_alloc
  wire :swl0_lsu_stb_dealloc
  wire :swl0_lsu_block_store_kill
  wire :swl0_fgu_divide_completion
  wire :swl0_ifu_buf0_valid_p
  wire :swl0_ifu_upper_buffer_valid_p
  wire :swl0_pku_raw_pick_p
  wire :swl0_tlu_flush_ifu
  wire :swl0_tlu_retry_state
  wire :swl0_dec_true_valid_e
  wire :swl0_lsu_sync
  wire :swl0_lsu_complete
  wire :swl0_dec_br_taken_e
  wire :swl0_swl_ready_p
  wire :swl0_swl_spec_ready_p
  wire :swl0_pku_inst_cnt_brtaken0, width: 2
  wire :swl0_pku_inst_cnt_brtaken1, width: 2
  wire :swl0_pku_annul_ds_dcti_brtaken0_e
  wire :swl0_pku_annul_ds_dcti_brtaken1_e
  wire :swl0_pku_load_flush_w
  wire :swl0_pku_flush_upper_buffer
  wire :swl0_pku_flush_buffer0
  wire :swl0_pku_valid_e
  wire :swl0_pku_flush_m
  wire :swl0_pku_flush_b
  wire :swl0_pku_flush_lm
  wire :swl0_pku_flush_lb
  wire :swl0_pku_flush_f1
  wire :swl0_pku_flush_f2
  wire :swl0_pku_ds_e
  wire :swl0_swl_divide_wait
  wire :swl0_swl_cancel_pick_p
  wire :swl0_pku_quiesce
  wire :swl0_pku_lsu_p
  wire :swl0_pku_fgu_p
  wire :swl0_pku_pdist_p
  wire :swl0_pku_twocycle_p
  wire :swl0_pku_idest_p
  wire :swl0_pku_fdest_p
  wire :swl0_pku_fsrc_rd_p
  wire :swl0_pku_isrc_rs1_p
  wire :swl0_pku_isrc_rs2_p
  wire :swl0_pku_isrc_rd_p
  wire :swl1_tlu_halted
  wire :swl1_dec_block_store_stall
  wire :swl1_dec_ierr_d
  wire :swl1_spc_core_running_status
  wire :swl1_lsu_spec_enable
  wire :swl1_ifu_ibuffer_write_c
  wire :swl1_lsu_stb_alloc
  wire :swl1_lsu_stb_dealloc
  wire :swl1_lsu_block_store_kill
  wire :swl1_fgu_divide_completion
  wire :swl1_ifu_buf0_valid_p
  wire :swl1_ifu_upper_buffer_valid_p
  wire :swl1_pku_raw_pick_p
  wire :swl1_tlu_flush_ifu
  wire :swl1_tlu_retry_state
  wire :swl1_dec_true_valid_e
  wire :swl1_lsu_sync
  wire :swl1_lsu_complete
  wire :swl1_dec_br_taken_e
  wire :swl1_swl_ready_p
  wire :swl1_swl_spec_ready_p
  wire :swl1_pku_inst_cnt_brtaken0, width: 2
  wire :swl1_pku_inst_cnt_brtaken1, width: 2
  wire :swl1_pku_annul_ds_dcti_brtaken0_e
  wire :swl1_pku_annul_ds_dcti_brtaken1_e
  wire :swl1_pku_load_flush_w
  wire :swl1_pku_flush_upper_buffer
  wire :swl1_pku_flush_buffer0
  wire :swl1_pku_valid_e
  wire :swl1_pku_flush_m
  wire :swl1_pku_flush_b
  wire :swl1_pku_flush_lm
  wire :swl1_pku_flush_lb
  wire :swl1_pku_flush_f1
  wire :swl1_pku_flush_f2
  wire :swl1_pku_ds_e
  wire :swl1_swl_divide_wait
  wire :swl1_swl_cancel_pick_p
  wire :swl1_pku_quiesce
  wire :swl1_pku_lsu_p
  wire :swl1_pku_fgu_p
  wire :swl1_pku_pdist_p
  wire :swl1_pku_twocycle_p
  wire :swl1_pku_idest_p
  wire :swl1_pku_fdest_p
  wire :swl1_pku_fsrc_rd_p
  wire :swl1_pku_isrc_rs1_p
  wire :swl1_pku_isrc_rs2_p
  wire :swl1_pku_isrc_rd_p
  wire :swl2_tlu_halted
  wire :swl2_dec_block_store_stall
  wire :swl2_dec_ierr_d
  wire :swl2_spc_core_running_status
  wire :swl2_lsu_spec_enable
  wire :swl2_ifu_ibuffer_write_c
  wire :swl2_lsu_stb_alloc
  wire :swl2_lsu_stb_dealloc
  wire :swl2_lsu_block_store_kill
  wire :swl2_fgu_divide_completion
  wire :swl2_ifu_buf0_valid_p
  wire :swl2_ifu_upper_buffer_valid_p
  wire :swl2_pku_raw_pick_p
  wire :swl2_tlu_flush_ifu
  wire :swl2_tlu_retry_state
  wire :swl2_dec_true_valid_e
  wire :swl2_lsu_sync
  wire :swl2_lsu_complete
  wire :swl2_dec_br_taken_e
  wire :swl2_swl_ready_p
  wire :swl2_swl_spec_ready_p
  wire :swl2_pku_inst_cnt_brtaken0, width: 2
  wire :swl2_pku_inst_cnt_brtaken1, width: 2
  wire :swl2_pku_annul_ds_dcti_brtaken0_e
  wire :swl2_pku_annul_ds_dcti_brtaken1_e
  wire :swl2_pku_load_flush_w
  wire :swl2_pku_flush_upper_buffer
  wire :swl2_pku_flush_buffer0
  wire :swl2_pku_valid_e
  wire :swl2_pku_flush_m
  wire :swl2_pku_flush_b
  wire :swl2_pku_flush_lm
  wire :swl2_pku_flush_lb
  wire :swl2_pku_flush_f1
  wire :swl2_pku_flush_f2
  wire :swl2_pku_ds_e
  wire :swl2_swl_divide_wait
  wire :swl2_swl_cancel_pick_p
  wire :swl2_pku_quiesce
  wire :swl2_pku_lsu_p
  wire :swl2_pku_fgu_p
  wire :swl2_pku_pdist_p
  wire :swl2_pku_twocycle_p
  wire :swl2_pku_idest_p
  wire :swl2_pku_fdest_p
  wire :swl2_pku_fsrc_rd_p
  wire :swl2_pku_isrc_rs1_p
  wire :swl2_pku_isrc_rs2_p
  wire :swl2_pku_isrc_rd_p
  wire :swl3_tlu_halted
  wire :swl3_dec_block_store_stall
  wire :swl3_dec_ierr_d
  wire :swl3_spc_core_running_status
  wire :swl3_lsu_spec_enable
  wire :swl3_ifu_ibuffer_write_c
  wire :swl3_lsu_stb_alloc
  wire :swl3_lsu_stb_dealloc
  wire :swl3_lsu_block_store_kill
  wire :swl3_fgu_divide_completion
  wire :swl3_ifu_buf0_valid_p
  wire :swl3_ifu_upper_buffer_valid_p
  wire :swl3_pku_raw_pick_p
  wire :swl3_tlu_flush_ifu
  wire :swl3_tlu_retry_state
  wire :swl3_dec_true_valid_e
  wire :swl3_lsu_sync
  wire :swl3_lsu_complete
  wire :swl3_dec_br_taken_e
  wire :swl3_swl_ready_p
  wire :swl3_swl_spec_ready_p
  wire :swl3_pku_inst_cnt_brtaken0, width: 2
  wire :swl3_pku_inst_cnt_brtaken1, width: 2
  wire :swl3_pku_annul_ds_dcti_brtaken0_e
  wire :swl3_pku_annul_ds_dcti_brtaken1_e
  wire :swl3_pku_load_flush_w
  wire :swl3_pku_flush_upper_buffer
  wire :swl3_pku_flush_buffer0
  wire :swl3_pku_valid_e
  wire :swl3_pku_flush_m
  wire :swl3_pku_flush_b
  wire :swl3_pku_flush_lm
  wire :swl3_pku_flush_lb
  wire :swl3_pku_flush_f1
  wire :swl3_pku_flush_f2
  wire :swl3_pku_ds_e
  wire :swl3_swl_divide_wait
  wire :swl3_swl_cancel_pick_p
  wire :swl3_pku_quiesce
  wire :swl3_pku_lsu_p
  wire :swl3_pku_fgu_p
  wire :swl3_pku_pdist_p
  wire :swl3_pku_twocycle_p
  wire :swl3_pku_idest_p
  wire :swl3_pku_fdest_p
  wire :swl3_pku_fsrc_rd_p
  wire :swl3_pku_isrc_rs1_p
  wire :swl3_pku_isrc_rs2_p
  wire :swl3_pku_isrc_rd_p
  wire :pkd0_swl_cancel_pick_p, width: 4
  wire :pkd0_pku_flush_buffer0, width: 4
  wire :pkd0_pku_base_pick_p, width: 4
  wire :pkd0_pku_pick_p, width: 4
  wire :pck0_pku_pick_p, width: 4
  wire :pck0_swl_ready_p, width: 4
  wire :pck0_swl_spec_ready_p, width: 4
  wire :pck0_ifu_buf0_valid_p, width: 4
  wire :pck0_pku_raw_pick_p, width: 4
  wire :swl4_tlu_halted
  wire :swl4_dec_block_store_stall
  wire :swl4_dec_ierr_d
  wire :swl4_spc_core_running_status
  wire :swl4_lsu_spec_enable
  wire :swl4_ifu_ibuffer_write_c
  wire :swl4_lsu_stb_alloc
  wire :swl4_lsu_stb_dealloc
  wire :swl4_lsu_block_store_kill
  wire :swl4_fgu_divide_completion
  wire :swl4_ifu_buf0_valid_p
  wire :swl4_ifu_upper_buffer_valid_p
  wire :swl4_pku_raw_pick_p
  wire :swl4_tlu_flush_ifu
  wire :swl4_tlu_retry_state
  wire :swl4_dec_true_valid_e
  wire :swl4_lsu_sync
  wire :swl4_lsu_complete
  wire :swl4_dec_br_taken_e
  wire :swl4_swl_ready_p
  wire :swl4_swl_spec_ready_p
  wire :swl4_pku_inst_cnt_brtaken0, width: 2
  wire :swl4_pku_inst_cnt_brtaken1, width: 2
  wire :swl4_pku_annul_ds_dcti_brtaken0_e
  wire :swl4_pku_annul_ds_dcti_brtaken1_e
  wire :swl4_pku_load_flush_w
  wire :swl4_pku_flush_upper_buffer
  wire :swl4_pku_flush_buffer0
  wire :swl4_pku_valid_e
  wire :swl4_pku_flush_m
  wire :swl4_pku_flush_b
  wire :swl4_pku_flush_lm
  wire :swl4_pku_flush_lb
  wire :swl4_pku_flush_f1
  wire :swl4_pku_flush_f2
  wire :swl4_pku_ds_e
  wire :swl4_swl_divide_wait
  wire :swl4_swl_cancel_pick_p
  wire :swl4_pku_quiesce
  wire :swl4_pku_lsu_p
  wire :swl4_pku_fgu_p
  wire :swl4_pku_pdist_p
  wire :swl4_pku_twocycle_p
  wire :swl4_pku_idest_p
  wire :swl4_pku_fdest_p
  wire :swl4_pku_fsrc_rd_p
  wire :swl4_pku_isrc_rs1_p
  wire :swl4_pku_isrc_rs2_p
  wire :swl4_pku_isrc_rd_p
  wire :swl5_tlu_halted
  wire :swl5_dec_block_store_stall
  wire :swl5_dec_ierr_d
  wire :swl5_spc_core_running_status
  wire :swl5_lsu_spec_enable
  wire :swl5_ifu_ibuffer_write_c
  wire :swl5_lsu_stb_alloc
  wire :swl5_lsu_stb_dealloc
  wire :swl5_lsu_block_store_kill
  wire :swl5_fgu_divide_completion
  wire :swl5_ifu_buf0_valid_p
  wire :swl5_ifu_upper_buffer_valid_p
  wire :swl5_pku_raw_pick_p
  wire :swl5_tlu_flush_ifu
  wire :swl5_tlu_retry_state
  wire :swl5_dec_true_valid_e
  wire :swl5_lsu_sync
  wire :swl5_lsu_complete
  wire :swl5_dec_br_taken_e
  wire :swl5_swl_ready_p
  wire :swl5_swl_spec_ready_p
  wire :swl5_pku_inst_cnt_brtaken0, width: 2
  wire :swl5_pku_inst_cnt_brtaken1, width: 2
  wire :swl5_pku_annul_ds_dcti_brtaken0_e
  wire :swl5_pku_annul_ds_dcti_brtaken1_e
  wire :swl5_pku_load_flush_w
  wire :swl5_pku_flush_upper_buffer
  wire :swl5_pku_flush_buffer0
  wire :swl5_pku_valid_e
  wire :swl5_pku_flush_m
  wire :swl5_pku_flush_b
  wire :swl5_pku_flush_lm
  wire :swl5_pku_flush_lb
  wire :swl5_pku_flush_f1
  wire :swl5_pku_flush_f2
  wire :swl5_pku_ds_e
  wire :swl5_swl_divide_wait
  wire :swl5_swl_cancel_pick_p
  wire :swl5_pku_quiesce
  wire :swl5_pku_lsu_p
  wire :swl5_pku_fgu_p
  wire :swl5_pku_pdist_p
  wire :swl5_pku_twocycle_p
  wire :swl5_pku_idest_p
  wire :swl5_pku_fdest_p
  wire :swl5_pku_fsrc_rd_p
  wire :swl5_pku_isrc_rs1_p
  wire :swl5_pku_isrc_rs2_p
  wire :swl5_pku_isrc_rd_p
  wire :swl6_tlu_halted
  wire :swl6_dec_block_store_stall
  wire :swl6_dec_ierr_d
  wire :swl6_spc_core_running_status
  wire :swl6_lsu_spec_enable
  wire :swl6_ifu_ibuffer_write_c
  wire :swl6_lsu_stb_alloc
  wire :swl6_lsu_stb_dealloc
  wire :swl6_lsu_block_store_kill
  wire :swl6_fgu_divide_completion
  wire :swl6_ifu_buf0_valid_p
  wire :swl6_ifu_upper_buffer_valid_p
  wire :swl6_pku_raw_pick_p
  wire :swl6_tlu_flush_ifu
  wire :swl6_tlu_retry_state
  wire :swl6_dec_true_valid_e
  wire :swl6_lsu_sync
  wire :swl6_lsu_complete
  wire :swl6_dec_br_taken_e
  wire :swl6_swl_ready_p
  wire :swl6_swl_spec_ready_p
  wire :swl6_pku_inst_cnt_brtaken0, width: 2
  wire :swl6_pku_inst_cnt_brtaken1, width: 2
  wire :swl6_pku_annul_ds_dcti_brtaken0_e
  wire :swl6_pku_annul_ds_dcti_brtaken1_e
  wire :swl6_pku_load_flush_w
  wire :swl6_pku_flush_upper_buffer
  wire :swl6_pku_flush_buffer0
  wire :swl6_pku_valid_e
  wire :swl6_pku_flush_m
  wire :swl6_pku_flush_b
  wire :swl6_pku_flush_lm
  wire :swl6_pku_flush_lb
  wire :swl6_pku_flush_f1
  wire :swl6_pku_flush_f2
  wire :swl6_pku_ds_e
  wire :swl6_swl_divide_wait
  wire :swl6_swl_cancel_pick_p
  wire :swl6_pku_quiesce
  wire :swl6_pku_lsu_p
  wire :swl6_pku_fgu_p
  wire :swl6_pku_pdist_p
  wire :swl6_pku_twocycle_p
  wire :swl6_pku_idest_p
  wire :swl6_pku_fdest_p
  wire :swl6_pku_fsrc_rd_p
  wire :swl6_pku_isrc_rs1_p
  wire :swl6_pku_isrc_rs2_p
  wire :swl6_pku_isrc_rd_p
  wire :swl7_tlu_halted
  wire :swl7_dec_block_store_stall
  wire :swl7_dec_ierr_d
  wire :swl7_spc_core_running_status
  wire :swl7_lsu_spec_enable
  wire :swl7_ifu_ibuffer_write_c
  wire :swl7_lsu_stb_alloc
  wire :swl7_lsu_stb_dealloc
  wire :swl7_lsu_block_store_kill
  wire :swl7_fgu_divide_completion
  wire :swl7_ifu_buf0_valid_p
  wire :swl7_ifu_upper_buffer_valid_p
  wire :swl7_pku_raw_pick_p
  wire :swl7_tlu_flush_ifu
  wire :swl7_tlu_retry_state
  wire :swl7_dec_true_valid_e
  wire :swl7_lsu_sync
  wire :swl7_lsu_complete
  wire :swl7_dec_br_taken_e
  wire :swl7_swl_ready_p
  wire :swl7_swl_spec_ready_p
  wire :swl7_pku_inst_cnt_brtaken0, width: 2
  wire :swl7_pku_inst_cnt_brtaken1, width: 2
  wire :swl7_pku_annul_ds_dcti_brtaken0_e
  wire :swl7_pku_annul_ds_dcti_brtaken1_e
  wire :swl7_pku_load_flush_w
  wire :swl7_pku_flush_upper_buffer
  wire :swl7_pku_flush_buffer0
  wire :swl7_pku_valid_e
  wire :swl7_pku_flush_m
  wire :swl7_pku_flush_b
  wire :swl7_pku_flush_lm
  wire :swl7_pku_flush_lb
  wire :swl7_pku_flush_f1
  wire :swl7_pku_flush_f2
  wire :swl7_pku_ds_e
  wire :swl7_swl_divide_wait
  wire :swl7_swl_cancel_pick_p
  wire :swl7_pku_quiesce
  wire :swl7_pku_lsu_p
  wire :swl7_pku_fgu_p
  wire :swl7_pku_pdist_p
  wire :swl7_pku_twocycle_p
  wire :swl7_pku_idest_p
  wire :swl7_pku_fdest_p
  wire :swl7_pku_fsrc_rd_p
  wire :swl7_pku_isrc_rs1_p
  wire :swl7_pku_isrc_rs2_p
  wire :swl7_pku_isrc_rd_p
  wire :pkd1_swl_cancel_pick_p, width: 4
  wire :pkd1_pku_flush_buffer0, width: 4
  wire :pkd1_pku_base_pick_p, width: 4
  wire :pkd1_pku_pick_p, width: 4
  wire :pck1_pku_pick_p, width: 4
  wire :pck1_swl_ready_p, width: 4
  wire :pck1_swl_spec_ready_p, width: 4
  wire :pck1_ifu_buf0_valid_p, width: 4
  wire :pck1_pku_raw_pick_p, width: 4

  instance :swl0, PkuSwlCtl
  port :swl0_tlu_halted => [:swl0, :tlu_halted]
  port :swl0_dec_block_store_stall => [:swl0, :dec_block_store_stall]
  port :swl0_dec_ierr_d => [:swl0, :dec_ierr_d]
  port :tcu_do_mode => [:swl0, :tcu_do_mode]
  port :lsu_pku_pmen => [:swl0, :lsu_pku_pmen]
  port :swl0_spc_core_running_status => [:swl0, :spc_core_running_status]
  port :swl0_lsu_spec_enable => [:swl0, :lsu_spec_enable]
  port :swl0_ifu_ibuffer_write_c => [:swl0, :ifu_ibuffer_write_c]
  port :ifu_buf0_inst0 => [:swl0, :ifu_buf0_inst]
  port :swl0_lsu_stb_alloc => [:swl0, :lsu_stb_alloc]
  port :swl0_lsu_stb_dealloc => [:swl0, :lsu_stb_dealloc]
  port :swl0_lsu_block_store_kill => [:swl0, :lsu_block_store_kill]
  port :swl_divide_wait => [:swl0, :swl_divide_wait_all]
  port :swl0_fgu_divide_completion => [:swl0, :fgu_divide_completion]
  port :swl0_ifu_buf0_valid_p => [:swl0, :ifu_buf0_valid_p]
  port :swl0_ifu_upper_buffer_valid_p => [:swl0, :ifu_upper_buffer_valid_p]
  port :swl0_pku_raw_pick_p => [:swl0, :pku_raw_pick_p]
  port :swl0_tlu_flush_ifu => [:swl0, :tlu_flush_ifu]
  port :swl0_tlu_retry_state => [:swl0, :tlu_retry_state]
  port :dec_valid0_d => [:swl0, :dec_valid_d]
  port :dec_decode0_d => [:swl0, :dec_decode_d]
  port :swl0_dec_true_valid_e => [:swl0, :dec_true_valid_e]
  port :swl0_lsu_sync => [:swl0, :lsu_sync]
  port :swl0_lsu_complete => [:swl0, :lsu_complete]
  port :swl0_dec_br_taken_e => [:swl0, :dec_br_taken_e]
  port :l2clk => [:swl0, :l2clk]
  port :swl0_scanin => [:swl0, :scan_in]
  port :tcu_pce_ov => [:swl0, :tcu_pce_ov]
  port :spc_aclk => [:swl0, :spc_aclk]
  port :spc_bclk => [:swl0, :spc_bclk]
  port :tcu_scan_en => [:swl0, :tcu_scan_en]
  port [:swl0, :swl_ready_p] => :swl0_swl_ready_p
  port [:swl0, :swl_spec_ready_p] => :swl0_swl_spec_ready_p
  port [:swl0, :pku_inst_cnt_brtaken0] => :swl0_pku_inst_cnt_brtaken0
  port [:swl0, :pku_inst_cnt_brtaken1] => :swl0_pku_inst_cnt_brtaken1
  port [:swl0, :pku_annul_ds_dcti_brtaken0_e] => :swl0_pku_annul_ds_dcti_brtaken0_e
  port [:swl0, :pku_annul_ds_dcti_brtaken1_e] => :swl0_pku_annul_ds_dcti_brtaken1_e
  port [:swl0, :pku_load_flush_w] => :swl0_pku_load_flush_w
  port [:swl0, :pku_flush_upper_buffer] => :swl0_pku_flush_upper_buffer
  port [:swl0, :pku_flush_buffer0] => :swl0_pku_flush_buffer0
  port [:swl0, :pku_valid_e] => :swl0_pku_valid_e
  port [:swl0, :pku_flush_m] => :swl0_pku_flush_m
  port [:swl0, :pku_flush_b] => :swl0_pku_flush_b
  port [:swl0, :pku_flush_lm] => :swl0_pku_flush_lm
  port [:swl0, :pku_flush_lb] => :swl0_pku_flush_lb
  port [:swl0, :pku_flush_f1] => :swl0_pku_flush_f1
  port [:swl0, :pku_flush_f2] => :swl0_pku_flush_f2
  port [:swl0, :pku_ds_e] => :swl0_pku_ds_e
  port [:swl0, :swl_divide_wait] => :swl0_swl_divide_wait
  port [:swl0, :swl_cancel_pick_p] => :swl0_swl_cancel_pick_p
  port [:swl0, :pku_quiesce] => :swl0_pku_quiesce
  port [:swl0, :scan_out] => :swl0_scanout
  port [:swl0, :pku_lsu_p] => :swl0_pku_lsu_p
  port [:swl0, :pku_fgu_p] => :swl0_pku_fgu_p
  port [:swl0, :pku_pdist_p] => :swl0_pku_pdist_p
  port [:swl0, :pku_twocycle_p] => :swl0_pku_twocycle_p
  port [:swl0, :pku_idest_p] => :swl0_pku_idest_p
  port [:swl0, :pku_fdest_p] => :swl0_pku_fdest_p
  port [:swl0, :pku_fsrc_rd_p] => :swl0_pku_fsrc_rd_p
  port [:swl0, :pku_isrc_rs1_p] => :swl0_pku_isrc_rs1_p
  port [:swl0, :pku_isrc_rs2_p] => :swl0_pku_isrc_rs2_p
  port [:swl0, :pku_isrc_rd_p] => :swl0_pku_isrc_rd_p

  instance :swl1, PkuSwlCtl
  port :swl1_tlu_halted => [:swl1, :tlu_halted]
  port :swl1_dec_block_store_stall => [:swl1, :dec_block_store_stall]
  port :swl1_dec_ierr_d => [:swl1, :dec_ierr_d]
  port :tcu_do_mode => [:swl1, :tcu_do_mode]
  port :lsu_pku_pmen => [:swl1, :lsu_pku_pmen]
  port :swl1_spc_core_running_status => [:swl1, :spc_core_running_status]
  port :swl1_lsu_spec_enable => [:swl1, :lsu_spec_enable]
  port :swl1_ifu_ibuffer_write_c => [:swl1, :ifu_ibuffer_write_c]
  port :ifu_buf0_inst1 => [:swl1, :ifu_buf0_inst]
  port :swl1_lsu_stb_alloc => [:swl1, :lsu_stb_alloc]
  port :swl1_lsu_stb_dealloc => [:swl1, :lsu_stb_dealloc]
  port :swl1_lsu_block_store_kill => [:swl1, :lsu_block_store_kill]
  port :swl_divide_wait => [:swl1, :swl_divide_wait_all]
  port :swl1_fgu_divide_completion => [:swl1, :fgu_divide_completion]
  port :swl1_ifu_buf0_valid_p => [:swl1, :ifu_buf0_valid_p]
  port :swl1_ifu_upper_buffer_valid_p => [:swl1, :ifu_upper_buffer_valid_p]
  port :swl1_pku_raw_pick_p => [:swl1, :pku_raw_pick_p]
  port :swl1_tlu_flush_ifu => [:swl1, :tlu_flush_ifu]
  port :swl1_tlu_retry_state => [:swl1, :tlu_retry_state]
  port :dec_valid0_d => [:swl1, :dec_valid_d]
  port :dec_decode0_d => [:swl1, :dec_decode_d]
  port :swl1_dec_true_valid_e => [:swl1, :dec_true_valid_e]
  port :swl1_lsu_sync => [:swl1, :lsu_sync]
  port :swl1_lsu_complete => [:swl1, :lsu_complete]
  port :swl1_dec_br_taken_e => [:swl1, :dec_br_taken_e]
  port :l2clk => [:swl1, :l2clk]
  port :swl1_scanin => [:swl1, :scan_in]
  port :tcu_pce_ov => [:swl1, :tcu_pce_ov]
  port :spc_aclk => [:swl1, :spc_aclk]
  port :spc_bclk => [:swl1, :spc_bclk]
  port :tcu_scan_en => [:swl1, :tcu_scan_en]
  port [:swl1, :swl_ready_p] => :swl1_swl_ready_p
  port [:swl1, :swl_spec_ready_p] => :swl1_swl_spec_ready_p
  port [:swl1, :pku_inst_cnt_brtaken0] => :swl1_pku_inst_cnt_brtaken0
  port [:swl1, :pku_inst_cnt_brtaken1] => :swl1_pku_inst_cnt_brtaken1
  port [:swl1, :pku_annul_ds_dcti_brtaken0_e] => :swl1_pku_annul_ds_dcti_brtaken0_e
  port [:swl1, :pku_annul_ds_dcti_brtaken1_e] => :swl1_pku_annul_ds_dcti_brtaken1_e
  port [:swl1, :pku_load_flush_w] => :swl1_pku_load_flush_w
  port [:swl1, :pku_flush_upper_buffer] => :swl1_pku_flush_upper_buffer
  port [:swl1, :pku_flush_buffer0] => :swl1_pku_flush_buffer0
  port [:swl1, :pku_valid_e] => :swl1_pku_valid_e
  port [:swl1, :pku_flush_m] => :swl1_pku_flush_m
  port [:swl1, :pku_flush_b] => :swl1_pku_flush_b
  port [:swl1, :pku_flush_lm] => :swl1_pku_flush_lm
  port [:swl1, :pku_flush_lb] => :swl1_pku_flush_lb
  port [:swl1, :pku_flush_f1] => :swl1_pku_flush_f1
  port [:swl1, :pku_flush_f2] => :swl1_pku_flush_f2
  port [:swl1, :pku_ds_e] => :swl1_pku_ds_e
  port [:swl1, :swl_divide_wait] => :swl1_swl_divide_wait
  port [:swl1, :swl_cancel_pick_p] => :swl1_swl_cancel_pick_p
  port [:swl1, :pku_quiesce] => :swl1_pku_quiesce
  port [:swl1, :scan_out] => :swl1_scanout
  port [:swl1, :pku_lsu_p] => :swl1_pku_lsu_p
  port [:swl1, :pku_fgu_p] => :swl1_pku_fgu_p
  port [:swl1, :pku_pdist_p] => :swl1_pku_pdist_p
  port [:swl1, :pku_twocycle_p] => :swl1_pku_twocycle_p
  port [:swl1, :pku_idest_p] => :swl1_pku_idest_p
  port [:swl1, :pku_fdest_p] => :swl1_pku_fdest_p
  port [:swl1, :pku_fsrc_rd_p] => :swl1_pku_fsrc_rd_p
  port [:swl1, :pku_isrc_rs1_p] => :swl1_pku_isrc_rs1_p
  port [:swl1, :pku_isrc_rs2_p] => :swl1_pku_isrc_rs2_p
  port [:swl1, :pku_isrc_rd_p] => :swl1_pku_isrc_rd_p

  instance :swl2, PkuSwlCtl
  port :swl2_tlu_halted => [:swl2, :tlu_halted]
  port :swl2_dec_block_store_stall => [:swl2, :dec_block_store_stall]
  port :swl2_dec_ierr_d => [:swl2, :dec_ierr_d]
  port :tcu_do_mode => [:swl2, :tcu_do_mode]
  port :lsu_pku_pmen => [:swl2, :lsu_pku_pmen]
  port :swl2_spc_core_running_status => [:swl2, :spc_core_running_status]
  port :swl2_lsu_spec_enable => [:swl2, :lsu_spec_enable]
  port :swl2_ifu_ibuffer_write_c => [:swl2, :ifu_ibuffer_write_c]
  port :ifu_buf0_inst2 => [:swl2, :ifu_buf0_inst]
  port :swl2_lsu_stb_alloc => [:swl2, :lsu_stb_alloc]
  port :swl2_lsu_stb_dealloc => [:swl2, :lsu_stb_dealloc]
  port :swl2_lsu_block_store_kill => [:swl2, :lsu_block_store_kill]
  port :swl_divide_wait => [:swl2, :swl_divide_wait_all]
  port :swl2_fgu_divide_completion => [:swl2, :fgu_divide_completion]
  port :swl2_ifu_buf0_valid_p => [:swl2, :ifu_buf0_valid_p]
  port :swl2_ifu_upper_buffer_valid_p => [:swl2, :ifu_upper_buffer_valid_p]
  port :swl2_pku_raw_pick_p => [:swl2, :pku_raw_pick_p]
  port :swl2_tlu_flush_ifu => [:swl2, :tlu_flush_ifu]
  port :swl2_tlu_retry_state => [:swl2, :tlu_retry_state]
  port :dec_valid0_d => [:swl2, :dec_valid_d]
  port :dec_decode0_d => [:swl2, :dec_decode_d]
  port :swl2_dec_true_valid_e => [:swl2, :dec_true_valid_e]
  port :swl2_lsu_sync => [:swl2, :lsu_sync]
  port :swl2_lsu_complete => [:swl2, :lsu_complete]
  port :swl2_dec_br_taken_e => [:swl2, :dec_br_taken_e]
  port :l2clk => [:swl2, :l2clk]
  port :swl2_scanin => [:swl2, :scan_in]
  port :tcu_pce_ov => [:swl2, :tcu_pce_ov]
  port :spc_aclk => [:swl2, :spc_aclk]
  port :spc_bclk => [:swl2, :spc_bclk]
  port :tcu_scan_en => [:swl2, :tcu_scan_en]
  port [:swl2, :swl_ready_p] => :swl2_swl_ready_p
  port [:swl2, :swl_spec_ready_p] => :swl2_swl_spec_ready_p
  port [:swl2, :pku_inst_cnt_brtaken0] => :swl2_pku_inst_cnt_brtaken0
  port [:swl2, :pku_inst_cnt_brtaken1] => :swl2_pku_inst_cnt_brtaken1
  port [:swl2, :pku_annul_ds_dcti_brtaken0_e] => :swl2_pku_annul_ds_dcti_brtaken0_e
  port [:swl2, :pku_annul_ds_dcti_brtaken1_e] => :swl2_pku_annul_ds_dcti_brtaken1_e
  port [:swl2, :pku_load_flush_w] => :swl2_pku_load_flush_w
  port [:swl2, :pku_flush_upper_buffer] => :swl2_pku_flush_upper_buffer
  port [:swl2, :pku_flush_buffer0] => :swl2_pku_flush_buffer0
  port [:swl2, :pku_valid_e] => :swl2_pku_valid_e
  port [:swl2, :pku_flush_m] => :swl2_pku_flush_m
  port [:swl2, :pku_flush_b] => :swl2_pku_flush_b
  port [:swl2, :pku_flush_lm] => :swl2_pku_flush_lm
  port [:swl2, :pku_flush_lb] => :swl2_pku_flush_lb
  port [:swl2, :pku_flush_f1] => :swl2_pku_flush_f1
  port [:swl2, :pku_flush_f2] => :swl2_pku_flush_f2
  port [:swl2, :pku_ds_e] => :swl2_pku_ds_e
  port [:swl2, :swl_divide_wait] => :swl2_swl_divide_wait
  port [:swl2, :swl_cancel_pick_p] => :swl2_swl_cancel_pick_p
  port [:swl2, :pku_quiesce] => :swl2_pku_quiesce
  port [:swl2, :scan_out] => :swl2_scanout
  port [:swl2, :pku_lsu_p] => :swl2_pku_lsu_p
  port [:swl2, :pku_fgu_p] => :swl2_pku_fgu_p
  port [:swl2, :pku_pdist_p] => :swl2_pku_pdist_p
  port [:swl2, :pku_twocycle_p] => :swl2_pku_twocycle_p
  port [:swl2, :pku_idest_p] => :swl2_pku_idest_p
  port [:swl2, :pku_fdest_p] => :swl2_pku_fdest_p
  port [:swl2, :pku_fsrc_rd_p] => :swl2_pku_fsrc_rd_p
  port [:swl2, :pku_isrc_rs1_p] => :swl2_pku_isrc_rs1_p
  port [:swl2, :pku_isrc_rs2_p] => :swl2_pku_isrc_rs2_p
  port [:swl2, :pku_isrc_rd_p] => :swl2_pku_isrc_rd_p

  instance :swl3, PkuSwlCtl
  port :swl3_tlu_halted => [:swl3, :tlu_halted]
  port :swl3_dec_block_store_stall => [:swl3, :dec_block_store_stall]
  port :swl3_dec_ierr_d => [:swl3, :dec_ierr_d]
  port :tcu_do_mode => [:swl3, :tcu_do_mode]
  port :lsu_pku_pmen => [:swl3, :lsu_pku_pmen]
  port :swl3_spc_core_running_status => [:swl3, :spc_core_running_status]
  port :swl3_lsu_spec_enable => [:swl3, :lsu_spec_enable]
  port :swl3_ifu_ibuffer_write_c => [:swl3, :ifu_ibuffer_write_c]
  port :ifu_buf0_inst3 => [:swl3, :ifu_buf0_inst]
  port :swl3_lsu_stb_alloc => [:swl3, :lsu_stb_alloc]
  port :swl3_lsu_stb_dealloc => [:swl3, :lsu_stb_dealloc]
  port :swl3_lsu_block_store_kill => [:swl3, :lsu_block_store_kill]
  port :swl_divide_wait => [:swl3, :swl_divide_wait_all]
  port :swl3_fgu_divide_completion => [:swl3, :fgu_divide_completion]
  port :swl3_ifu_buf0_valid_p => [:swl3, :ifu_buf0_valid_p]
  port :swl3_ifu_upper_buffer_valid_p => [:swl3, :ifu_upper_buffer_valid_p]
  port :swl3_pku_raw_pick_p => [:swl3, :pku_raw_pick_p]
  port :swl3_tlu_flush_ifu => [:swl3, :tlu_flush_ifu]
  port :swl3_tlu_retry_state => [:swl3, :tlu_retry_state]
  port :dec_valid0_d => [:swl3, :dec_valid_d]
  port :dec_decode0_d => [:swl3, :dec_decode_d]
  port :swl3_dec_true_valid_e => [:swl3, :dec_true_valid_e]
  port :swl3_lsu_sync => [:swl3, :lsu_sync]
  port :swl3_lsu_complete => [:swl3, :lsu_complete]
  port :swl3_dec_br_taken_e => [:swl3, :dec_br_taken_e]
  port :l2clk => [:swl3, :l2clk]
  port :swl3_scanin => [:swl3, :scan_in]
  port :tcu_pce_ov => [:swl3, :tcu_pce_ov]
  port :spc_aclk => [:swl3, :spc_aclk]
  port :spc_bclk => [:swl3, :spc_bclk]
  port :tcu_scan_en => [:swl3, :tcu_scan_en]
  port [:swl3, :swl_ready_p] => :swl3_swl_ready_p
  port [:swl3, :swl_spec_ready_p] => :swl3_swl_spec_ready_p
  port [:swl3, :pku_inst_cnt_brtaken0] => :swl3_pku_inst_cnt_brtaken0
  port [:swl3, :pku_inst_cnt_brtaken1] => :swl3_pku_inst_cnt_brtaken1
  port [:swl3, :pku_annul_ds_dcti_brtaken0_e] => :swl3_pku_annul_ds_dcti_brtaken0_e
  port [:swl3, :pku_annul_ds_dcti_brtaken1_e] => :swl3_pku_annul_ds_dcti_brtaken1_e
  port [:swl3, :pku_load_flush_w] => :swl3_pku_load_flush_w
  port [:swl3, :pku_flush_upper_buffer] => :swl3_pku_flush_upper_buffer
  port [:swl3, :pku_flush_buffer0] => :swl3_pku_flush_buffer0
  port [:swl3, :pku_valid_e] => :swl3_pku_valid_e
  port [:swl3, :pku_flush_m] => :swl3_pku_flush_m
  port [:swl3, :pku_flush_b] => :swl3_pku_flush_b
  port [:swl3, :pku_flush_lm] => :swl3_pku_flush_lm
  port [:swl3, :pku_flush_lb] => :swl3_pku_flush_lb
  port [:swl3, :pku_flush_f1] => :swl3_pku_flush_f1
  port [:swl3, :pku_flush_f2] => :swl3_pku_flush_f2
  port [:swl3, :pku_ds_e] => :swl3_pku_ds_e
  port [:swl3, :swl_divide_wait] => :swl3_swl_divide_wait
  port [:swl3, :swl_cancel_pick_p] => :swl3_swl_cancel_pick_p
  port [:swl3, :pku_quiesce] => :swl3_pku_quiesce
  port [:swl3, :scan_out] => :swl3_scanout
  port [:swl3, :pku_lsu_p] => :swl3_pku_lsu_p
  port [:swl3, :pku_fgu_p] => :swl3_pku_fgu_p
  port [:swl3, :pku_pdist_p] => :swl3_pku_pdist_p
  port [:swl3, :pku_twocycle_p] => :swl3_pku_twocycle_p
  port [:swl3, :pku_idest_p] => :swl3_pku_idest_p
  port [:swl3, :pku_fdest_p] => :swl3_pku_fdest_p
  port [:swl3, :pku_fsrc_rd_p] => :swl3_pku_fsrc_rd_p
  port [:swl3, :pku_isrc_rs1_p] => :swl3_pku_isrc_rs1_p
  port [:swl3, :pku_isrc_rs2_p] => :swl3_pku_isrc_rs2_p
  port [:swl3, :pku_isrc_rd_p] => :swl3_pku_isrc_rd_p

  instance :pkd0, PkuPkdDp
  port :dec_valid0_d => [:pkd0, :dec_valid_d]
  port :dec_decode0_d => [:pkd0, :dec_decode_d]
  port :pkd0_swl_cancel_pick_p => [:pkd0, :swl_cancel_pick_p]
  port :pkd0_pku_flush_buffer0 => [:pkd0, :pku_flush_buffer0]
  port :pku_raw_pick0_p => [:pkd0, :pku_raw_pick_p]
  port [:pkd0, :pku_base_pick_p] => :pkd0_pku_base_pick_p
  port [:pkd0, :pku_pick_p] => :pkd0_pku_pick_p

  instance :pck0, PkuPckCtl
  port :lsu_pku_pmen => [:pck0, :lsu_pku_pmen]
  port :pck0_pku_pick_p => [:pck0, :pku_pick_p]
  port :pck0_swl_ready_p => [:pck0, :swl_ready_p]
  port :pck0_swl_spec_ready_p => [:pck0, :swl_spec_ready_p]
  port :pck0_ifu_buf0_valid_p => [:pck0, :ifu_buf0_valid_p]
  port :pck0_scanin => [:pck0, :scan_in]
  port :l2clk => [:pck0, :l2clk]
  port :tcu_pce_ov => [:pck0, :tcu_pce_ov]
  port :spc_aclk => [:pck0, :spc_aclk]
  port :spc_bclk => [:pck0, :spc_bclk]
  port :tcu_scan_en => [:pck0, :tcu_scan_en]
  port [:pck0, :pku_raw_pick_p] => :pck0_pku_raw_pick_p
  port [:pck0, :scan_out] => :pck0_scanout

  instance :swl4, PkuSwlCtl
  port :swl4_tlu_halted => [:swl4, :tlu_halted]
  port :swl4_dec_block_store_stall => [:swl4, :dec_block_store_stall]
  port :swl4_dec_ierr_d => [:swl4, :dec_ierr_d]
  port :tcu_do_mode => [:swl4, :tcu_do_mode]
  port :lsu_pku_pmen => [:swl4, :lsu_pku_pmen]
  port :swl4_spc_core_running_status => [:swl4, :spc_core_running_status]
  port :swl4_lsu_spec_enable => [:swl4, :lsu_spec_enable]
  port :swl4_ifu_ibuffer_write_c => [:swl4, :ifu_ibuffer_write_c]
  port :ifu_buf0_inst4 => [:swl4, :ifu_buf0_inst]
  port :swl4_lsu_stb_alloc => [:swl4, :lsu_stb_alloc]
  port :swl4_lsu_stb_dealloc => [:swl4, :lsu_stb_dealloc]
  port :swl4_lsu_block_store_kill => [:swl4, :lsu_block_store_kill]
  port :swl_divide_wait => [:swl4, :swl_divide_wait_all]
  port :swl4_fgu_divide_completion => [:swl4, :fgu_divide_completion]
  port :swl4_ifu_buf0_valid_p => [:swl4, :ifu_buf0_valid_p]
  port :swl4_ifu_upper_buffer_valid_p => [:swl4, :ifu_upper_buffer_valid_p]
  port :swl4_pku_raw_pick_p => [:swl4, :pku_raw_pick_p]
  port :swl4_tlu_flush_ifu => [:swl4, :tlu_flush_ifu]
  port :swl4_tlu_retry_state => [:swl4, :tlu_retry_state]
  port :dec_valid1_d => [:swl4, :dec_valid_d]
  port :dec_decode1_d => [:swl4, :dec_decode_d]
  port :swl4_dec_true_valid_e => [:swl4, :dec_true_valid_e]
  port :swl4_lsu_sync => [:swl4, :lsu_sync]
  port :swl4_lsu_complete => [:swl4, :lsu_complete]
  port :swl4_dec_br_taken_e => [:swl4, :dec_br_taken_e]
  port :l2clk => [:swl4, :l2clk]
  port :swl4_scanin => [:swl4, :scan_in]
  port :tcu_pce_ov => [:swl4, :tcu_pce_ov]
  port :spc_aclk => [:swl4, :spc_aclk]
  port :spc_bclk => [:swl4, :spc_bclk]
  port :tcu_scan_en => [:swl4, :tcu_scan_en]
  port [:swl4, :swl_ready_p] => :swl4_swl_ready_p
  port [:swl4, :swl_spec_ready_p] => :swl4_swl_spec_ready_p
  port [:swl4, :pku_inst_cnt_brtaken0] => :swl4_pku_inst_cnt_brtaken0
  port [:swl4, :pku_inst_cnt_brtaken1] => :swl4_pku_inst_cnt_brtaken1
  port [:swl4, :pku_annul_ds_dcti_brtaken0_e] => :swl4_pku_annul_ds_dcti_brtaken0_e
  port [:swl4, :pku_annul_ds_dcti_brtaken1_e] => :swl4_pku_annul_ds_dcti_brtaken1_e
  port [:swl4, :pku_load_flush_w] => :swl4_pku_load_flush_w
  port [:swl4, :pku_flush_upper_buffer] => :swl4_pku_flush_upper_buffer
  port [:swl4, :pku_flush_buffer0] => :swl4_pku_flush_buffer0
  port [:swl4, :pku_valid_e] => :swl4_pku_valid_e
  port [:swl4, :pku_flush_m] => :swl4_pku_flush_m
  port [:swl4, :pku_flush_b] => :swl4_pku_flush_b
  port [:swl4, :pku_flush_lm] => :swl4_pku_flush_lm
  port [:swl4, :pku_flush_lb] => :swl4_pku_flush_lb
  port [:swl4, :pku_flush_f1] => :swl4_pku_flush_f1
  port [:swl4, :pku_flush_f2] => :swl4_pku_flush_f2
  port [:swl4, :pku_ds_e] => :swl4_pku_ds_e
  port [:swl4, :swl_divide_wait] => :swl4_swl_divide_wait
  port [:swl4, :swl_cancel_pick_p] => :swl4_swl_cancel_pick_p
  port [:swl4, :pku_quiesce] => :swl4_pku_quiesce
  port [:swl4, :scan_out] => :swl4_scanout
  port [:swl4, :pku_lsu_p] => :swl4_pku_lsu_p
  port [:swl4, :pku_fgu_p] => :swl4_pku_fgu_p
  port [:swl4, :pku_pdist_p] => :swl4_pku_pdist_p
  port [:swl4, :pku_twocycle_p] => :swl4_pku_twocycle_p
  port [:swl4, :pku_idest_p] => :swl4_pku_idest_p
  port [:swl4, :pku_fdest_p] => :swl4_pku_fdest_p
  port [:swl4, :pku_fsrc_rd_p] => :swl4_pku_fsrc_rd_p
  port [:swl4, :pku_isrc_rs1_p] => :swl4_pku_isrc_rs1_p
  port [:swl4, :pku_isrc_rs2_p] => :swl4_pku_isrc_rs2_p
  port [:swl4, :pku_isrc_rd_p] => :swl4_pku_isrc_rd_p

  instance :swl5, PkuSwlCtl
  port :swl5_tlu_halted => [:swl5, :tlu_halted]
  port :swl5_dec_block_store_stall => [:swl5, :dec_block_store_stall]
  port :swl5_dec_ierr_d => [:swl5, :dec_ierr_d]
  port :tcu_do_mode => [:swl5, :tcu_do_mode]
  port :lsu_pku_pmen => [:swl5, :lsu_pku_pmen]
  port :swl5_spc_core_running_status => [:swl5, :spc_core_running_status]
  port :swl5_lsu_spec_enable => [:swl5, :lsu_spec_enable]
  port :swl5_ifu_ibuffer_write_c => [:swl5, :ifu_ibuffer_write_c]
  port :ifu_buf0_inst5 => [:swl5, :ifu_buf0_inst]
  port :swl5_lsu_stb_alloc => [:swl5, :lsu_stb_alloc]
  port :swl5_lsu_stb_dealloc => [:swl5, :lsu_stb_dealloc]
  port :swl5_lsu_block_store_kill => [:swl5, :lsu_block_store_kill]
  port :swl_divide_wait => [:swl5, :swl_divide_wait_all]
  port :swl5_fgu_divide_completion => [:swl5, :fgu_divide_completion]
  port :swl5_ifu_buf0_valid_p => [:swl5, :ifu_buf0_valid_p]
  port :swl5_ifu_upper_buffer_valid_p => [:swl5, :ifu_upper_buffer_valid_p]
  port :swl5_pku_raw_pick_p => [:swl5, :pku_raw_pick_p]
  port :swl5_tlu_flush_ifu => [:swl5, :tlu_flush_ifu]
  port :swl5_tlu_retry_state => [:swl5, :tlu_retry_state]
  port :dec_valid1_d => [:swl5, :dec_valid_d]
  port :dec_decode1_d => [:swl5, :dec_decode_d]
  port :swl5_dec_true_valid_e => [:swl5, :dec_true_valid_e]
  port :swl5_lsu_sync => [:swl5, :lsu_sync]
  port :swl5_lsu_complete => [:swl5, :lsu_complete]
  port :swl5_dec_br_taken_e => [:swl5, :dec_br_taken_e]
  port :l2clk => [:swl5, :l2clk]
  port :swl5_scanin => [:swl5, :scan_in]
  port :tcu_pce_ov => [:swl5, :tcu_pce_ov]
  port :spc_aclk => [:swl5, :spc_aclk]
  port :spc_bclk => [:swl5, :spc_bclk]
  port :tcu_scan_en => [:swl5, :tcu_scan_en]
  port [:swl5, :swl_ready_p] => :swl5_swl_ready_p
  port [:swl5, :swl_spec_ready_p] => :swl5_swl_spec_ready_p
  port [:swl5, :pku_inst_cnt_brtaken0] => :swl5_pku_inst_cnt_brtaken0
  port [:swl5, :pku_inst_cnt_brtaken1] => :swl5_pku_inst_cnt_brtaken1
  port [:swl5, :pku_annul_ds_dcti_brtaken0_e] => :swl5_pku_annul_ds_dcti_brtaken0_e
  port [:swl5, :pku_annul_ds_dcti_brtaken1_e] => :swl5_pku_annul_ds_dcti_brtaken1_e
  port [:swl5, :pku_load_flush_w] => :swl5_pku_load_flush_w
  port [:swl5, :pku_flush_upper_buffer] => :swl5_pku_flush_upper_buffer
  port [:swl5, :pku_flush_buffer0] => :swl5_pku_flush_buffer0
  port [:swl5, :pku_valid_e] => :swl5_pku_valid_e
  port [:swl5, :pku_flush_m] => :swl5_pku_flush_m
  port [:swl5, :pku_flush_b] => :swl5_pku_flush_b
  port [:swl5, :pku_flush_lm] => :swl5_pku_flush_lm
  port [:swl5, :pku_flush_lb] => :swl5_pku_flush_lb
  port [:swl5, :pku_flush_f1] => :swl5_pku_flush_f1
  port [:swl5, :pku_flush_f2] => :swl5_pku_flush_f2
  port [:swl5, :pku_ds_e] => :swl5_pku_ds_e
  port [:swl5, :swl_divide_wait] => :swl5_swl_divide_wait
  port [:swl5, :swl_cancel_pick_p] => :swl5_swl_cancel_pick_p
  port [:swl5, :pku_quiesce] => :swl5_pku_quiesce
  port [:swl5, :scan_out] => :swl5_scanout
  port [:swl5, :pku_lsu_p] => :swl5_pku_lsu_p
  port [:swl5, :pku_fgu_p] => :swl5_pku_fgu_p
  port [:swl5, :pku_pdist_p] => :swl5_pku_pdist_p
  port [:swl5, :pku_twocycle_p] => :swl5_pku_twocycle_p
  port [:swl5, :pku_idest_p] => :swl5_pku_idest_p
  port [:swl5, :pku_fdest_p] => :swl5_pku_fdest_p
  port [:swl5, :pku_fsrc_rd_p] => :swl5_pku_fsrc_rd_p
  port [:swl5, :pku_isrc_rs1_p] => :swl5_pku_isrc_rs1_p
  port [:swl5, :pku_isrc_rs2_p] => :swl5_pku_isrc_rs2_p
  port [:swl5, :pku_isrc_rd_p] => :swl5_pku_isrc_rd_p

  instance :swl6, PkuSwlCtl
  port :swl6_tlu_halted => [:swl6, :tlu_halted]
  port :swl6_dec_block_store_stall => [:swl6, :dec_block_store_stall]
  port :swl6_dec_ierr_d => [:swl6, :dec_ierr_d]
  port :tcu_do_mode => [:swl6, :tcu_do_mode]
  port :lsu_pku_pmen => [:swl6, :lsu_pku_pmen]
  port :swl6_spc_core_running_status => [:swl6, :spc_core_running_status]
  port :swl6_lsu_spec_enable => [:swl6, :lsu_spec_enable]
  port :swl6_ifu_ibuffer_write_c => [:swl6, :ifu_ibuffer_write_c]
  port :ifu_buf0_inst6 => [:swl6, :ifu_buf0_inst]
  port :swl6_lsu_stb_alloc => [:swl6, :lsu_stb_alloc]
  port :swl6_lsu_stb_dealloc => [:swl6, :lsu_stb_dealloc]
  port :swl6_lsu_block_store_kill => [:swl6, :lsu_block_store_kill]
  port :swl_divide_wait => [:swl6, :swl_divide_wait_all]
  port :swl6_fgu_divide_completion => [:swl6, :fgu_divide_completion]
  port :swl6_ifu_buf0_valid_p => [:swl6, :ifu_buf0_valid_p]
  port :swl6_ifu_upper_buffer_valid_p => [:swl6, :ifu_upper_buffer_valid_p]
  port :swl6_pku_raw_pick_p => [:swl6, :pku_raw_pick_p]
  port :swl6_tlu_flush_ifu => [:swl6, :tlu_flush_ifu]
  port :swl6_tlu_retry_state => [:swl6, :tlu_retry_state]
  port :dec_valid1_d => [:swl6, :dec_valid_d]
  port :dec_decode1_d => [:swl6, :dec_decode_d]
  port :swl6_dec_true_valid_e => [:swl6, :dec_true_valid_e]
  port :swl6_lsu_sync => [:swl6, :lsu_sync]
  port :swl6_lsu_complete => [:swl6, :lsu_complete]
  port :swl6_dec_br_taken_e => [:swl6, :dec_br_taken_e]
  port :l2clk => [:swl6, :l2clk]
  port :swl6_scanin => [:swl6, :scan_in]
  port :tcu_pce_ov => [:swl6, :tcu_pce_ov]
  port :spc_aclk => [:swl6, :spc_aclk]
  port :spc_bclk => [:swl6, :spc_bclk]
  port :tcu_scan_en => [:swl6, :tcu_scan_en]
  port [:swl6, :swl_ready_p] => :swl6_swl_ready_p
  port [:swl6, :swl_spec_ready_p] => :swl6_swl_spec_ready_p
  port [:swl6, :pku_inst_cnt_brtaken0] => :swl6_pku_inst_cnt_brtaken0
  port [:swl6, :pku_inst_cnt_brtaken1] => :swl6_pku_inst_cnt_brtaken1
  port [:swl6, :pku_annul_ds_dcti_brtaken0_e] => :swl6_pku_annul_ds_dcti_brtaken0_e
  port [:swl6, :pku_annul_ds_dcti_brtaken1_e] => :swl6_pku_annul_ds_dcti_brtaken1_e
  port [:swl6, :pku_load_flush_w] => :swl6_pku_load_flush_w
  port [:swl6, :pku_flush_upper_buffer] => :swl6_pku_flush_upper_buffer
  port [:swl6, :pku_flush_buffer0] => :swl6_pku_flush_buffer0
  port [:swl6, :pku_valid_e] => :swl6_pku_valid_e
  port [:swl6, :pku_flush_m] => :swl6_pku_flush_m
  port [:swl6, :pku_flush_b] => :swl6_pku_flush_b
  port [:swl6, :pku_flush_lm] => :swl6_pku_flush_lm
  port [:swl6, :pku_flush_lb] => :swl6_pku_flush_lb
  port [:swl6, :pku_flush_f1] => :swl6_pku_flush_f1
  port [:swl6, :pku_flush_f2] => :swl6_pku_flush_f2
  port [:swl6, :pku_ds_e] => :swl6_pku_ds_e
  port [:swl6, :swl_divide_wait] => :swl6_swl_divide_wait
  port [:swl6, :swl_cancel_pick_p] => :swl6_swl_cancel_pick_p
  port [:swl6, :pku_quiesce] => :swl6_pku_quiesce
  port [:swl6, :scan_out] => :swl6_scanout
  port [:swl6, :pku_lsu_p] => :swl6_pku_lsu_p
  port [:swl6, :pku_fgu_p] => :swl6_pku_fgu_p
  port [:swl6, :pku_pdist_p] => :swl6_pku_pdist_p
  port [:swl6, :pku_twocycle_p] => :swl6_pku_twocycle_p
  port [:swl6, :pku_idest_p] => :swl6_pku_idest_p
  port [:swl6, :pku_fdest_p] => :swl6_pku_fdest_p
  port [:swl6, :pku_fsrc_rd_p] => :swl6_pku_fsrc_rd_p
  port [:swl6, :pku_isrc_rs1_p] => :swl6_pku_isrc_rs1_p
  port [:swl6, :pku_isrc_rs2_p] => :swl6_pku_isrc_rs2_p
  port [:swl6, :pku_isrc_rd_p] => :swl6_pku_isrc_rd_p

  instance :swl7, PkuSwlCtl
  port :swl7_tlu_halted => [:swl7, :tlu_halted]
  port :swl7_dec_block_store_stall => [:swl7, :dec_block_store_stall]
  port :swl7_dec_ierr_d => [:swl7, :dec_ierr_d]
  port :tcu_do_mode => [:swl7, :tcu_do_mode]
  port :lsu_pku_pmen => [:swl7, :lsu_pku_pmen]
  port :swl7_spc_core_running_status => [:swl7, :spc_core_running_status]
  port :swl7_lsu_spec_enable => [:swl7, :lsu_spec_enable]
  port :swl7_ifu_ibuffer_write_c => [:swl7, :ifu_ibuffer_write_c]
  port :ifu_buf0_inst7 => [:swl7, :ifu_buf0_inst]
  port :swl7_lsu_stb_alloc => [:swl7, :lsu_stb_alloc]
  port :swl7_lsu_stb_dealloc => [:swl7, :lsu_stb_dealloc]
  port :swl7_lsu_block_store_kill => [:swl7, :lsu_block_store_kill]
  port :swl_divide_wait => [:swl7, :swl_divide_wait_all]
  port :swl7_fgu_divide_completion => [:swl7, :fgu_divide_completion]
  port :swl7_ifu_buf0_valid_p => [:swl7, :ifu_buf0_valid_p]
  port :swl7_ifu_upper_buffer_valid_p => [:swl7, :ifu_upper_buffer_valid_p]
  port :swl7_pku_raw_pick_p => [:swl7, :pku_raw_pick_p]
  port :swl7_tlu_flush_ifu => [:swl7, :tlu_flush_ifu]
  port :swl7_tlu_retry_state => [:swl7, :tlu_retry_state]
  port :dec_valid1_d => [:swl7, :dec_valid_d]
  port :dec_decode1_d => [:swl7, :dec_decode_d]
  port :swl7_dec_true_valid_e => [:swl7, :dec_true_valid_e]
  port :swl7_lsu_sync => [:swl7, :lsu_sync]
  port :swl7_lsu_complete => [:swl7, :lsu_complete]
  port :swl7_dec_br_taken_e => [:swl7, :dec_br_taken_e]
  port :l2clk => [:swl7, :l2clk]
  port :swl7_scanin => [:swl7, :scan_in]
  port :tcu_pce_ov => [:swl7, :tcu_pce_ov]
  port :spc_aclk => [:swl7, :spc_aclk]
  port :spc_bclk => [:swl7, :spc_bclk]
  port :tcu_scan_en => [:swl7, :tcu_scan_en]
  port [:swl7, :swl_ready_p] => :swl7_swl_ready_p
  port [:swl7, :swl_spec_ready_p] => :swl7_swl_spec_ready_p
  port [:swl7, :pku_inst_cnt_brtaken0] => :swl7_pku_inst_cnt_brtaken0
  port [:swl7, :pku_inst_cnt_brtaken1] => :swl7_pku_inst_cnt_brtaken1
  port [:swl7, :pku_annul_ds_dcti_brtaken0_e] => :swl7_pku_annul_ds_dcti_brtaken0_e
  port [:swl7, :pku_annul_ds_dcti_brtaken1_e] => :swl7_pku_annul_ds_dcti_brtaken1_e
  port [:swl7, :pku_load_flush_w] => :swl7_pku_load_flush_w
  port [:swl7, :pku_flush_upper_buffer] => :swl7_pku_flush_upper_buffer
  port [:swl7, :pku_flush_buffer0] => :swl7_pku_flush_buffer0
  port [:swl7, :pku_valid_e] => :swl7_pku_valid_e
  port [:swl7, :pku_flush_m] => :swl7_pku_flush_m
  port [:swl7, :pku_flush_b] => :swl7_pku_flush_b
  port [:swl7, :pku_flush_lm] => :swl7_pku_flush_lm
  port [:swl7, :pku_flush_lb] => :swl7_pku_flush_lb
  port [:swl7, :pku_flush_f1] => :swl7_pku_flush_f1
  port [:swl7, :pku_flush_f2] => :swl7_pku_flush_f2
  port [:swl7, :pku_ds_e] => :swl7_pku_ds_e
  port [:swl7, :swl_divide_wait] => :swl7_swl_divide_wait
  port [:swl7, :swl_cancel_pick_p] => :swl7_swl_cancel_pick_p
  port [:swl7, :pku_quiesce] => :swl7_pku_quiesce
  port [:swl7, :scan_out] => :swl7_scanout
  port [:swl7, :pku_lsu_p] => :swl7_pku_lsu_p
  port [:swl7, :pku_fgu_p] => :swl7_pku_fgu_p
  port [:swl7, :pku_pdist_p] => :swl7_pku_pdist_p
  port [:swl7, :pku_twocycle_p] => :swl7_pku_twocycle_p
  port [:swl7, :pku_idest_p] => :swl7_pku_idest_p
  port [:swl7, :pku_fdest_p] => :swl7_pku_fdest_p
  port [:swl7, :pku_fsrc_rd_p] => :swl7_pku_fsrc_rd_p
  port [:swl7, :pku_isrc_rs1_p] => :swl7_pku_isrc_rs1_p
  port [:swl7, :pku_isrc_rs2_p] => :swl7_pku_isrc_rs2_p
  port [:swl7, :pku_isrc_rd_p] => :swl7_pku_isrc_rd_p

  instance :pkd1, PkuPkdDp
  port :dec_valid1_d => [:pkd1, :dec_valid_d]
  port :dec_decode1_d => [:pkd1, :dec_decode_d]
  port :pkd1_swl_cancel_pick_p => [:pkd1, :swl_cancel_pick_p]
  port :pkd1_pku_flush_buffer0 => [:pkd1, :pku_flush_buffer0]
  port :pku_raw_pick1_p => [:pkd1, :pku_raw_pick_p]
  port [:pkd1, :pku_base_pick_p] => :pkd1_pku_base_pick_p
  port [:pkd1, :pku_pick_p] => :pkd1_pku_pick_p

  instance :pck1, PkuPckCtl
  port :lsu_pku_pmen => [:pck1, :lsu_pku_pmen]
  port :pck1_pku_pick_p => [:pck1, :pku_pick_p]
  port :pck1_swl_ready_p => [:pck1, :swl_ready_p]
  port :pck1_swl_spec_ready_p => [:pck1, :swl_spec_ready_p]
  port :pck1_ifu_buf0_valid_p => [:pck1, :ifu_buf0_valid_p]
  port :pck1_scanin => [:pck1, :scan_in]
  port :l2clk => [:pck1, :l2clk]
  port :tcu_pce_ov => [:pck1, :tcu_pce_ov]
  port :spc_aclk => [:pck1, :spc_aclk]
  port :spc_bclk => [:pck1, :spc_bclk]
  port :tcu_scan_en => [:pck1, :tcu_scan_en]
  port [:pck1, :pku_raw_pick_p] => :pck1_pku_raw_pick_p
  port [:pck1, :scan_out] => :pck1_scanout

  behavior do
    swl0_scanin <= scan_in
    swl1_scanin <= swl0_scanout
    swl2_scanin <= swl1_scanout
    swl3_scanin <= swl2_scanout
    pck0_scanin <= swl3_scanout
    swl4_scanin <= pck0_scanout
    swl5_scanin <= swl4_scanout
    swl6_scanin <= swl5_scanout
    swl7_scanin <= swl6_scanout
    pck1_scanin <= swl7_scanout
    scan_out <= pck1_scanout
    swl0_tlu_halted <= tlu_halted[0]
    swl0_dec_block_store_stall <= dec_block_store_stall[0]
    swl0_dec_ierr_d <= dec_ierr_d[0]
    swl0_spc_core_running_status <= spc_core_running_status[0]
    swl0_lsu_spec_enable <= lsu_spec_enable[0]
    swl0_ifu_ibuffer_write_c <= ifu_ibuffer_write_c[0]
    swl0_lsu_stb_alloc <= lsu_stb_alloc[0]
    swl0_lsu_stb_dealloc <= lsu_stb_dealloc[0]
    swl0_lsu_block_store_kill <= lsu_block_store_kill[0]
    swl0_fgu_divide_completion <= fgu_divide_completion[0]
    swl0_ifu_buf0_valid_p <= ifu_buf0_valid_p[0]
    swl0_ifu_upper_buffer_valid_p <= ifu_upper_buffer_valid_p[0]
    swl0_pku_raw_pick_p <= pku_raw_pick0_p[0]
    swl0_tlu_flush_ifu <= tlu_flush_ifu[0]
    swl0_tlu_retry_state <= tlu_retry_state[0]
    swl0_dec_true_valid_e <= dec_true_valid_e[0]
    swl0_lsu_sync <= lsu_sync[0]
    swl0_lsu_complete <= lsu_complete[0]
    swl0_dec_br_taken_e <= dec_br_taken_e[0]
    pku_inst_cnt_brtaken00 <= swl0_pku_inst_cnt_brtaken0
    pku_inst_cnt_brtaken10 <= swl0_pku_inst_cnt_brtaken1
    swl1_tlu_halted <= tlu_halted[1]
    swl1_dec_block_store_stall <= dec_block_store_stall[1]
    swl1_dec_ierr_d <= dec_ierr_d[0]
    swl1_spc_core_running_status <= spc_core_running_status[1]
    swl1_lsu_spec_enable <= lsu_spec_enable[1]
    swl1_ifu_ibuffer_write_c <= ifu_ibuffer_write_c[1]
    swl1_lsu_stb_alloc <= lsu_stb_alloc[1]
    swl1_lsu_stb_dealloc <= lsu_stb_dealloc[1]
    swl1_lsu_block_store_kill <= lsu_block_store_kill[1]
    swl1_fgu_divide_completion <= fgu_divide_completion[1]
    swl1_ifu_buf0_valid_p <= ifu_buf0_valid_p[1]
    swl1_ifu_upper_buffer_valid_p <= ifu_upper_buffer_valid_p[1]
    swl1_pku_raw_pick_p <= pku_raw_pick0_p[1]
    swl1_tlu_flush_ifu <= tlu_flush_ifu[1]
    swl1_tlu_retry_state <= tlu_retry_state[1]
    swl1_dec_true_valid_e <= dec_true_valid_e[0]
    swl1_lsu_sync <= lsu_sync[1]
    swl1_lsu_complete <= lsu_complete[1]
    swl1_dec_br_taken_e <= dec_br_taken_e[0]
    pku_inst_cnt_brtaken01 <= swl1_pku_inst_cnt_brtaken0
    pku_inst_cnt_brtaken11 <= swl1_pku_inst_cnt_brtaken1
    swl2_tlu_halted <= tlu_halted[2]
    swl2_dec_block_store_stall <= dec_block_store_stall[2]
    swl2_dec_ierr_d <= dec_ierr_d[0]
    swl2_spc_core_running_status <= spc_core_running_status[2]
    swl2_lsu_spec_enable <= lsu_spec_enable[2]
    swl2_ifu_ibuffer_write_c <= ifu_ibuffer_write_c[2]
    swl2_lsu_stb_alloc <= lsu_stb_alloc[2]
    swl2_lsu_stb_dealloc <= lsu_stb_dealloc[2]
    swl2_lsu_block_store_kill <= lsu_block_store_kill[2]
    swl2_fgu_divide_completion <= fgu_divide_completion[2]
    swl2_ifu_buf0_valid_p <= ifu_buf0_valid_p[2]
    swl2_ifu_upper_buffer_valid_p <= ifu_upper_buffer_valid_p[2]
    swl2_pku_raw_pick_p <= pku_raw_pick0_p[2]
    swl2_tlu_flush_ifu <= tlu_flush_ifu[2]
    swl2_tlu_retry_state <= tlu_retry_state[2]
    swl2_dec_true_valid_e <= dec_true_valid_e[0]
    swl2_lsu_sync <= lsu_sync[2]
    swl2_lsu_complete <= lsu_complete[2]
    swl2_dec_br_taken_e <= dec_br_taken_e[0]
    pku_inst_cnt_brtaken02 <= swl2_pku_inst_cnt_brtaken0
    pku_inst_cnt_brtaken12 <= swl2_pku_inst_cnt_brtaken1
    swl3_tlu_halted <= tlu_halted[3]
    swl3_dec_block_store_stall <= dec_block_store_stall[3]
    swl3_dec_ierr_d <= dec_ierr_d[0]
    swl3_spc_core_running_status <= spc_core_running_status[3]
    swl3_lsu_spec_enable <= lsu_spec_enable[3]
    swl3_ifu_ibuffer_write_c <= ifu_ibuffer_write_c[3]
    swl3_lsu_stb_alloc <= lsu_stb_alloc[3]
    swl3_lsu_stb_dealloc <= lsu_stb_dealloc[3]
    swl3_lsu_block_store_kill <= lsu_block_store_kill[3]
    swl3_fgu_divide_completion <= fgu_divide_completion[3]
    swl3_ifu_buf0_valid_p <= ifu_buf0_valid_p[3]
    swl3_ifu_upper_buffer_valid_p <= ifu_upper_buffer_valid_p[3]
    swl3_pku_raw_pick_p <= pku_raw_pick0_p[3]
    swl3_tlu_flush_ifu <= tlu_flush_ifu[3]
    swl3_tlu_retry_state <= tlu_retry_state[3]
    swl3_dec_true_valid_e <= dec_true_valid_e[0]
    swl3_lsu_sync <= lsu_sync[3]
    swl3_lsu_complete <= lsu_complete[3]
    swl3_dec_br_taken_e <= dec_br_taken_e[0]
    pku_inst_cnt_brtaken03 <= swl3_pku_inst_cnt_brtaken0
    pku_inst_cnt_brtaken13 <= swl3_pku_inst_cnt_brtaken1
    pkd0_swl_cancel_pick_p <= cat(
      swl3_swl_cancel_pick_p, swl2_swl_cancel_pick_p, swl1_swl_cancel_pick_p, swl0_swl_cancel_pick_p
    )
    pkd0_pku_flush_buffer0 <= cat(
      swl3_pku_flush_buffer0, swl2_pku_flush_buffer0, swl1_pku_flush_buffer0, swl0_pku_flush_buffer0
    )
    pck0_pku_pick_p <= pkd0_pku_pick_p
    pck0_swl_ready_p <= cat(swl3_swl_ready_p, swl2_swl_ready_p, swl1_swl_ready_p, swl0_swl_ready_p)
    pck0_swl_spec_ready_p <= cat(swl3_swl_spec_ready_p, swl2_swl_spec_ready_p, swl1_swl_spec_ready_p, swl0_swl_spec_ready_p)
    pck0_ifu_buf0_valid_p <= ifu_buf0_valid_p[3..0]
    pku_raw_pick0_p <= pck0_pku_raw_pick_p
    swl4_tlu_halted <= tlu_halted[4]
    swl4_dec_block_store_stall <= dec_block_store_stall[4]
    swl4_dec_ierr_d <= dec_ierr_d[1]
    swl4_spc_core_running_status <= spc_core_running_status[4]
    swl4_lsu_spec_enable <= lsu_spec_enable[4]
    swl4_ifu_ibuffer_write_c <= ifu_ibuffer_write_c[4]
    swl4_lsu_stb_alloc <= lsu_stb_alloc[4]
    swl4_lsu_stb_dealloc <= lsu_stb_dealloc[4]
    swl4_lsu_block_store_kill <= lsu_block_store_kill[4]
    swl4_fgu_divide_completion <= fgu_divide_completion[4]
    swl4_ifu_buf0_valid_p <= ifu_buf0_valid_p[4]
    swl4_ifu_upper_buffer_valid_p <= ifu_upper_buffer_valid_p[4]
    swl4_pku_raw_pick_p <= pku_raw_pick1_p[0]
    swl4_tlu_flush_ifu <= tlu_flush_ifu[4]
    swl4_tlu_retry_state <= tlu_retry_state[4]
    swl4_dec_true_valid_e <= dec_true_valid_e[1]
    swl4_lsu_sync <= lsu_sync[4]
    swl4_lsu_complete <= lsu_complete[4]
    swl4_dec_br_taken_e <= dec_br_taken_e[1]
    pku_inst_cnt_brtaken04 <= swl4_pku_inst_cnt_brtaken0
    pku_inst_cnt_brtaken14 <= swl4_pku_inst_cnt_brtaken1
    swl5_tlu_halted <= tlu_halted[5]
    swl5_dec_block_store_stall <= dec_block_store_stall[5]
    swl5_dec_ierr_d <= dec_ierr_d[1]
    swl5_spc_core_running_status <= spc_core_running_status[5]
    swl5_lsu_spec_enable <= lsu_spec_enable[5]
    swl5_ifu_ibuffer_write_c <= ifu_ibuffer_write_c[5]
    swl5_lsu_stb_alloc <= lsu_stb_alloc[5]
    swl5_lsu_stb_dealloc <= lsu_stb_dealloc[5]
    swl5_lsu_block_store_kill <= lsu_block_store_kill[5]
    swl5_fgu_divide_completion <= fgu_divide_completion[5]
    swl5_ifu_buf0_valid_p <= ifu_buf0_valid_p[5]
    swl5_ifu_upper_buffer_valid_p <= ifu_upper_buffer_valid_p[5]
    swl5_pku_raw_pick_p <= pku_raw_pick1_p[1]
    swl5_tlu_flush_ifu <= tlu_flush_ifu[5]
    swl5_tlu_retry_state <= tlu_retry_state[5]
    swl5_dec_true_valid_e <= dec_true_valid_e[1]
    swl5_lsu_sync <= lsu_sync[5]
    swl5_lsu_complete <= lsu_complete[5]
    swl5_dec_br_taken_e <= dec_br_taken_e[1]
    pku_inst_cnt_brtaken05 <= swl5_pku_inst_cnt_brtaken0
    pku_inst_cnt_brtaken15 <= swl5_pku_inst_cnt_brtaken1
    swl6_tlu_halted <= tlu_halted[6]
    swl6_dec_block_store_stall <= dec_block_store_stall[6]
    swl6_dec_ierr_d <= dec_ierr_d[1]
    swl6_spc_core_running_status <= spc_core_running_status[6]
    swl6_lsu_spec_enable <= lsu_spec_enable[6]
    swl6_ifu_ibuffer_write_c <= ifu_ibuffer_write_c[6]
    swl6_lsu_stb_alloc <= lsu_stb_alloc[6]
    swl6_lsu_stb_dealloc <= lsu_stb_dealloc[6]
    swl6_lsu_block_store_kill <= lsu_block_store_kill[6]
    swl6_fgu_divide_completion <= fgu_divide_completion[6]
    swl6_ifu_buf0_valid_p <= ifu_buf0_valid_p[6]
    swl6_ifu_upper_buffer_valid_p <= ifu_upper_buffer_valid_p[6]
    swl6_pku_raw_pick_p <= pku_raw_pick1_p[2]
    swl6_tlu_flush_ifu <= tlu_flush_ifu[6]
    swl6_tlu_retry_state <= tlu_retry_state[6]
    swl6_dec_true_valid_e <= dec_true_valid_e[1]
    swl6_lsu_sync <= lsu_sync[6]
    swl6_lsu_complete <= lsu_complete[6]
    swl6_dec_br_taken_e <= dec_br_taken_e[1]
    pku_inst_cnt_brtaken06 <= swl6_pku_inst_cnt_brtaken0
    pku_inst_cnt_brtaken16 <= swl6_pku_inst_cnt_brtaken1
    swl7_tlu_halted <= tlu_halted[7]
    swl7_dec_block_store_stall <= dec_block_store_stall[7]
    swl7_dec_ierr_d <= dec_ierr_d[1]
    swl7_spc_core_running_status <= spc_core_running_status[7]
    swl7_lsu_spec_enable <= lsu_spec_enable[7]
    swl7_ifu_ibuffer_write_c <= ifu_ibuffer_write_c[7]
    swl7_lsu_stb_alloc <= lsu_stb_alloc[7]
    swl7_lsu_stb_dealloc <= lsu_stb_dealloc[7]
    swl7_lsu_block_store_kill <= lsu_block_store_kill[7]
    swl7_fgu_divide_completion <= fgu_divide_completion[7]
    swl7_ifu_buf0_valid_p <= ifu_buf0_valid_p[7]
    swl7_ifu_upper_buffer_valid_p <= ifu_upper_buffer_valid_p[7]
    swl7_pku_raw_pick_p <= pku_raw_pick1_p[3]
    swl7_tlu_flush_ifu <= tlu_flush_ifu[7]
    swl7_tlu_retry_state <= tlu_retry_state[7]
    swl7_dec_true_valid_e <= dec_true_valid_e[1]
    swl7_lsu_sync <= lsu_sync[7]
    swl7_lsu_complete <= lsu_complete[7]
    swl7_dec_br_taken_e <= dec_br_taken_e[1]
    pku_inst_cnt_brtaken07 <= swl7_pku_inst_cnt_brtaken0
    pku_inst_cnt_brtaken17 <= swl7_pku_inst_cnt_brtaken1
    pkd1_swl_cancel_pick_p <= cat(
      swl7_swl_cancel_pick_p, swl6_swl_cancel_pick_p, swl5_swl_cancel_pick_p, swl4_swl_cancel_pick_p
    )
    pkd1_pku_flush_buffer0 <= cat(
      swl7_pku_flush_buffer0, swl6_pku_flush_buffer0, swl5_pku_flush_buffer0, swl4_pku_flush_buffer0
    )
    pck1_pku_pick_p <= pkd1_pku_pick_p
    pck1_swl_ready_p <= cat(swl7_swl_ready_p, swl6_swl_ready_p, swl5_swl_ready_p, swl4_swl_ready_p)
    pck1_swl_spec_ready_p <= cat(swl7_swl_spec_ready_p, swl6_swl_spec_ready_p, swl5_swl_spec_ready_p, swl4_swl_spec_ready_p)
    pck1_ifu_buf0_valid_p <= ifu_buf0_valid_p[7..4]
    pku_raw_pick1_p <= pck1_pku_raw_pick_p
    swl_ready_p <= cat(
      swl7_swl_ready_p, swl6_swl_ready_p, swl5_swl_ready_p, swl4_swl_ready_p, swl3_swl_ready_p,
      swl2_swl_ready_p, swl1_swl_ready_p, swl0_swl_ready_p
    )
    swl_spec_ready_p <= cat(
      swl7_swl_spec_ready_p, swl6_swl_spec_ready_p, swl5_swl_spec_ready_p, swl4_swl_spec_ready_p,
      swl3_swl_spec_ready_p, swl2_swl_spec_ready_p, swl1_swl_spec_ready_p, swl0_swl_spec_ready_p
    )
    pku_annul_ds_dcti_brtaken0_e <= cat(
      swl7_pku_annul_ds_dcti_brtaken0_e, swl6_pku_annul_ds_dcti_brtaken0_e,
      swl5_pku_annul_ds_dcti_brtaken0_e, swl4_pku_annul_ds_dcti_brtaken0_e,
      swl3_pku_annul_ds_dcti_brtaken0_e, swl2_pku_annul_ds_dcti_brtaken0_e,
      swl1_pku_annul_ds_dcti_brtaken0_e, swl0_pku_annul_ds_dcti_brtaken0_e
    )
    pku_annul_ds_dcti_brtaken1_e <= cat(
      swl7_pku_annul_ds_dcti_brtaken1_e, swl6_pku_annul_ds_dcti_brtaken1_e,
      swl5_pku_annul_ds_dcti_brtaken1_e, swl4_pku_annul_ds_dcti_brtaken1_e,
      swl3_pku_annul_ds_dcti_brtaken1_e, swl2_pku_annul_ds_dcti_brtaken1_e,
      swl1_pku_annul_ds_dcti_brtaken1_e, swl0_pku_annul_ds_dcti_brtaken1_e
    )
    pku_load_flush_w <= cat(
      swl7_pku_load_flush_w, swl6_pku_load_flush_w, swl5_pku_load_flush_w, swl4_pku_load_flush_w,
      swl3_pku_load_flush_w, swl2_pku_load_flush_w, swl1_pku_load_flush_w, swl0_pku_load_flush_w
    )
    pku_flush_upper_buffer <= cat(
      swl7_pku_flush_upper_buffer, swl6_pku_flush_upper_buffer, swl5_pku_flush_upper_buffer,
      swl4_pku_flush_upper_buffer, swl3_pku_flush_upper_buffer, swl2_pku_flush_upper_buffer,
      swl1_pku_flush_upper_buffer, swl0_pku_flush_upper_buffer
    )
    pku_flush_buffer0 <= cat(
      swl7_pku_flush_buffer0, swl6_pku_flush_buffer0, swl5_pku_flush_buffer0, swl4_pku_flush_buffer0,
      swl3_pku_flush_buffer0, swl2_pku_flush_buffer0, swl1_pku_flush_buffer0, swl0_pku_flush_buffer0
    )
    pku_valid_e <= cat(
      swl7_pku_valid_e, swl6_pku_valid_e, swl5_pku_valid_e, swl4_pku_valid_e, swl3_pku_valid_e,
      swl2_pku_valid_e, swl1_pku_valid_e, swl0_pku_valid_e
    )
    pku_flush_m <= cat(
      swl7_pku_flush_m, swl6_pku_flush_m, swl5_pku_flush_m, swl4_pku_flush_m, swl3_pku_flush_m,
      swl2_pku_flush_m, swl1_pku_flush_m, swl0_pku_flush_m
    )
    pku_flush_b <= cat(
      swl7_pku_flush_b, swl6_pku_flush_b, swl5_pku_flush_b, swl4_pku_flush_b, swl3_pku_flush_b,
      swl2_pku_flush_b, swl1_pku_flush_b, swl0_pku_flush_b
    )
    pku_flush_lm <= cat(
      swl7_pku_flush_lm, swl6_pku_flush_lm, swl5_pku_flush_lm, swl4_pku_flush_lm, swl3_pku_flush_lm,
      swl2_pku_flush_lm, swl1_pku_flush_lm, swl0_pku_flush_lm
    )
    pku_flush_lb <= cat(
      swl7_pku_flush_lb, swl6_pku_flush_lb, swl5_pku_flush_lb, swl4_pku_flush_lb, swl3_pku_flush_lb,
      swl2_pku_flush_lb, swl1_pku_flush_lb, swl0_pku_flush_lb
    )
    pku_flush_f1 <= cat(
      swl7_pku_flush_f1, swl6_pku_flush_f1, swl5_pku_flush_f1, swl4_pku_flush_f1, swl3_pku_flush_f1,
      swl2_pku_flush_f1, swl1_pku_flush_f1, swl0_pku_flush_f1
    )
    pku_flush_f2 <= cat(
      swl7_pku_flush_f2, swl6_pku_flush_f2, swl5_pku_flush_f2, swl4_pku_flush_f2, swl3_pku_flush_f2,
      swl2_pku_flush_f2, swl1_pku_flush_f2, swl0_pku_flush_f2
    )
    pku_ds_e <= cat(
      swl7_pku_ds_e, swl6_pku_ds_e, swl5_pku_ds_e, swl4_pku_ds_e, swl3_pku_ds_e, swl2_pku_ds_e,
      swl1_pku_ds_e, swl0_pku_ds_e
    )
    swl_divide_wait <= cat(
      swl7_swl_divide_wait, swl6_swl_divide_wait, swl5_swl_divide_wait, swl4_swl_divide_wait,
      swl3_swl_divide_wait, swl2_swl_divide_wait, swl1_swl_divide_wait, swl0_swl_divide_wait
    )
    swl_cancel_pick_p <= cat(
      swl7_swl_cancel_pick_p, swl6_swl_cancel_pick_p, swl5_swl_cancel_pick_p, swl4_swl_cancel_pick_p,
      swl3_swl_cancel_pick_p, swl2_swl_cancel_pick_p, swl1_swl_cancel_pick_p, swl0_swl_cancel_pick_p
    )
    pku_quiesce <= cat(
      swl7_pku_quiesce, swl6_pku_quiesce, swl5_pku_quiesce, swl4_pku_quiesce, swl3_pku_quiesce,
      swl2_pku_quiesce, swl1_pku_quiesce, swl0_pku_quiesce
    )
    pku_lsu_p <= cat(
      swl7_pku_lsu_p, swl6_pku_lsu_p, swl5_pku_lsu_p, swl4_pku_lsu_p, swl3_pku_lsu_p, swl2_pku_lsu_p,
      swl1_pku_lsu_p, swl0_pku_lsu_p
    )
    pku_fgu_p <= cat(
      swl7_pku_fgu_p, swl6_pku_fgu_p, swl5_pku_fgu_p, swl4_pku_fgu_p, swl3_pku_fgu_p, swl2_pku_fgu_p,
      swl1_pku_fgu_p, swl0_pku_fgu_p
    )
    pku_pdist_p <= cat(
      swl7_pku_pdist_p, swl6_pku_pdist_p, swl5_pku_pdist_p, swl4_pku_pdist_p, swl3_pku_pdist_p,
      swl2_pku_pdist_p, swl1_pku_pdist_p, swl0_pku_pdist_p
    )
    pku_twocycle_p <= cat(
      swl7_pku_twocycle_p, swl6_pku_twocycle_p, swl5_pku_twocycle_p, swl4_pku_twocycle_p,
      swl3_pku_twocycle_p, swl2_pku_twocycle_p, swl1_pku_twocycle_p, swl0_pku_twocycle_p
    )
    pku_idest_p <= cat(
      swl7_pku_idest_p, swl6_pku_idest_p, swl5_pku_idest_p, swl4_pku_idest_p, swl3_pku_idest_p,
      swl2_pku_idest_p, swl1_pku_idest_p, swl0_pku_idest_p
    )
    pku_fdest_p <= cat(
      swl7_pku_fdest_p, swl6_pku_fdest_p, swl5_pku_fdest_p, swl4_pku_fdest_p, swl3_pku_fdest_p,
      swl2_pku_fdest_p, swl1_pku_fdest_p, swl0_pku_fdest_p
    )
    pku_fsrc_rd_p <= cat(
      swl7_pku_fsrc_rd_p, swl6_pku_fsrc_rd_p, swl5_pku_fsrc_rd_p, swl4_pku_fsrc_rd_p,
      swl3_pku_fsrc_rd_p, swl2_pku_fsrc_rd_p, swl1_pku_fsrc_rd_p, swl0_pku_fsrc_rd_p
    )
    pku_isrc_rs1_p <= cat(
      swl7_pku_isrc_rs1_p, swl6_pku_isrc_rs1_p, swl5_pku_isrc_rs1_p, swl4_pku_isrc_rs1_p,
      swl3_pku_isrc_rs1_p, swl2_pku_isrc_rs1_p, swl1_pku_isrc_rs1_p, swl0_pku_isrc_rs1_p
    )
    pku_isrc_rs2_p <= cat(
      swl7_pku_isrc_rs2_p, swl6_pku_isrc_rs2_p, swl5_pku_isrc_rs2_p, swl4_pku_isrc_rs2_p,
      swl3_pku_isrc_rs2_p, swl2_pku_isrc_rs2_p, swl1_pku_isrc_rs2_p, swl0_pku_isrc_rs2_p
    )
    pku_isrc_rd_p <= cat(
      swl7_pku_isrc_rd_p, swl6_pku_isrc_rd_p, swl5_pku_isrc_rd_p, swl4_pku_isrc_rd_p,
      swl3_pku_isrc_rd_p, swl2_pku_isrc_rd_p, swl1_pku_isrc_rd_p, swl0_pku_isrc_rd_p
    )
    pku_base_pick_p <= cat(pkd1_pku_base_pick_p, pkd0_pku_base_pick_p)
    pku_pick_p <= cat(pkd1_pku_pick_p, pkd0_pku_pick_p)
  end
end
