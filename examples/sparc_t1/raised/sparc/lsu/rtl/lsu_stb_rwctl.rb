# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: lsu_stb_rwctl.v
# // Copyright (c) 2006 Sun Microsystems, Inc.  All Rights Reserved.
# // DO NOT ALTER OR REMOVE COPYRIGHT NOTICES.
# //
# // The above named program is free software; you can redistribute it and/or
# // modify it under the terms of the GNU General Public
# // License version 2 as published by the Free Software Foundation.
# //
# // The above named program is distributed in the hope that it will be
# // useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# // General Public License for more details.
# //
# // You should have received a copy of the GNU General Public
# // License along with this work; if not, write to the Free Software
# // Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/sparc/lsu/rtl/lsu_stb_rwctl.v:37 (fixed configuration)
class LsuStbRwctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_stb_rwctl"
  end

  output :so
  output :lsu_stbctl_flush_pipe_w
  output :stb_cam_wr_no_ivld_m
  output :ld_rawp_st_ced_w2
  output :stb_data_wr_ptr, width: 5
  output :stb_data_wptr_vld
  output :stb_data_rd_ptr, width: 5
  output :stb_data_rptr_vld
  output :stb_wdata_ramd_b75_b64, width: 12
  output :stb_cam_cm_tid, width: 2
  output :stb_ldst_byte_msk, width: 8
  output :stb_ldst_byte_msk_min, width: 8
  output :stb_cam_rw_ptr, width: 5
  output :stb_cam_wptr_vld
  output :stb_cam_rptr_vld
  output :lsu_st_sz_bhww_m
  output :lsu_st_sz_dw_m
  output :lsu_st_sz_bhw_m
  output :lsu_st_sz_wdw_m
  output :lsu_st_sz_b_m
  output :lsu_st_sz_w_m
  output :lsu_st_sz_hw_m
  output :lsu_st_sz_hww_m
  output :ld_rawp_st_ackid_w2, width: 3
  output :stb_flush_st_g, width: 4
  output :stb_cam_wvld_m, width: 4
  output :lsu_st_rq_type_m, width: 2
  output :lsu_stb_data_early_sel_e, width: 4
  output :lsu_stb_data_final_sel_m
  output :lsu_ldquad_inst_m
  output :stb_thrd_en_g, width: 4
  output :flsh_inst_m
  output :lsu_stb_va_m, width: 7
  output :lsu_stb_empty_buf, width: 4
  output :lsu_spu_stb_empty, width: 4
  output :ifu_tlu_inst_vld_m_bf1
  output :ifu_tlu_inst_vld_m_bf2
  output :lsu_ifu_stbcnt0, width: 4
  output :lsu_ifu_stbcnt1, width: 4
  output :lsu_ifu_stbcnt2, width: 4
  output :lsu_ifu_stbcnt3, width: 4
  output :lsu_ffu_stb_full0
  output :lsu_ffu_stb_full1
  output :lsu_ffu_stb_full2
  output :lsu_ffu_stb_full3
  input :rclk
  input :rst_tri_en
  input :si
  input :se
  input :ld_inst_vld_e
  input :ldst_sz_e, width: 2
  input :st_inst_vld_e
  input :stb_pcx_rptr0, width: 3
  input :stb_wrptr0, width: 3
  input :stb_pcx_rptr1, width: 3
  input :stb_wrptr1, width: 3
  input :stb_pcx_rptr2, width: 3
  input :stb_wrptr2, width: 3
  input :stb_pcx_rptr3, width: 3
  input :stb_wrptr3, width: 3
  input :stb_cam_hit_ptr, width: 3
  input :stb_cam_hit
  input :lsu_ldst_va_m, width: 10
  input :sta_internal_m
  input :ifu_tlu_thrid_e, width: 2
  input :tlu_exu_early_flush_pipe_w
  input :lsu_ttype_vld_m2
  input :ifu_lsu_flush_w
  input :lsu_defr_trp_taken_g
  input :ifu_lsu_casa_e
  input :ifu_lsu_ldstub_e
  input :ifu_lsu_swap_e
  input :ifu_lsu_ldst_dbl_e
  input :stb_state_ced0, width: 8
  input :stb_state_ced1, width: 8
  input :stb_state_ced2, width: 8
  input :stb_state_ced3, width: 8
  input :stb_ld_full_raw, width: 8
  input :stb_ld_partial_raw, width: 8
  input :stb_wrptr0_prev, width: 3
  input :stb_wrptr1_prev, width: 3
  input :stb_wrptr2_prev, width: 3
  input :stb_wrptr3_prev, width: 3
  input :ifu_lsu_alt_space_e
  input :ifu_lsu_ldst_fp_e
  input :lsu_quad_asi_e
  input :lsu_st_rmo_m
  input :lsu_bst_in_pipe_m
  input :ffu_lsu_kill_fst_w
  input :ffu_lsu_blk_st_e
  input :ffu_lsu_blk_st_tid_m, width: 2
  input :ffu_lsu_blk_st_va_e, width: 3
  input :lsu_snap_blk_st_m
  input :tlb_pgnum_b39_g
  input :lsu_stb_empty, width: 4
  input :ifu_tlu_flsh_inst_e
  input :stb_cam_mhit
  input :ifu_tlu_inst_vld_m
  input :lsu_st_pcx_rq_pick, width: 4
  input :lsu_st_pcx_rq_vld
  input :stb_rdata_ramc_b8t0, width: 9
  input :lsu_stbcnt0, width: 4
  input :lsu_stbcnt1, width: 4
  input :lsu_stbcnt2, width: 4
  input :lsu_stbcnt3, width: 4

  wire :stb_wptr_prev, width: 3
  wire :st_thrid_m, width: 2
  wire :st_thrid_g, width: 2
  wire :ld_any_raw_vld, width: 8
  wire :ld_any_raw_vld_d1, width: 8
  wire :st_rq_type_m, width: 3
  wire :st_rq_type_g, width: 3
  wire :ldst_sz_m, width: 2
  wire :ldst_sz_g, width: 2
  wire :pipe_ldst_sz_m, width: 2
  wire :ldst_byte
  wire :ldst_hwrd
  wire :ldst_word
  wire :ldst_dwrd
  wire :ldst_byte_mask, width: 8
  wire :stb_wptr, width: 3
  wire :thrid_m, width: 2
  wire :thrid_g, width: 2
  wire :ld_inst_vld_m
  wire :st_inst_vld_m
  wire :ldst_dbl_m
  wire :atomic_m
  wire :ldstub_m
  wire :casa_m
  wire :casa_g
  wire :swap_m
  wire :flush_st_g
  wire :cam_wptr_vld_g
  wire :cam_wptr_d1, width: 3
  wire :stb_rdptr0, width: 3
  wire :stb_rdptr1, width: 3
  wire :stb_rdptr2, width: 3
  wire :stb_rdptr3, width: 3
  wire :stb_select_rptr, width: 4
  wire :stb_rd_thrid, width: 2
  wire :ldst_va_m, width: 10
  wire :pipe_ldst_va_m, width: 10
  wire :ldst_va_g, width: 4
  wire :cam_wr_ptr, width: 3
  wire :thread0_m
  wire :thread1_m
  wire :thread2_m
  wire :thread3_m
  wire :thread0_g
  wire :thread1_g
  wire :thread2_g
  wire :thread3_g
  wire :ld_rawp_stb_id, width: 3
  wire :stb_state_ced, width: 8
  wire :stb_state_ced_d1, width: 8
  wire :ldst_fp_m
  wire :ldstub_e
  wire :casa_e
  wire :ldst_dbl_e
  wire :alt_space_e
  wire :alt_space_m
  wire :quad_asi_m
  wire :stdbl_e
  wire :blkst_m
  wire :blkst_g
  wire :stb_not_empty
  wire :clk
  wire :stb_rdata_ramc_b8t0_so, width: 9
  wire :flush_w_inst_vld_m
  wire :lsu_inst_vld_w
  wire :lsu_stbrwctl_flush_pipe_w
  wire :ifu_tlu_inst_vld_m_bf0
  wire :other_flush_pipe_w
  wire :tlu_early_flush_pipe_w
  wire :lsu_flush_pipe_w
  wire :real_st_m
  wire :flsh_inst_g
  wire :sta_internal_g
  wire :early_flush_cond_g
  wire :partial_flush_st_g
  wire :b2b_st_detect
  wire :thrid_w2, width: 2
  wire :stb_cam_hit_ptr_w2, width: 3
  wire :stb_cam_hit_w2
  wire :stb_cam_hit_w
  wire :stb_rdptr, width: 3
  wire :stb_rdptr_l, width: 3
  wire :cam_wr_ptr_l, width: 3
  wire :stb_rd_thrid_l, width: 2
  wire :st_thrid_m_l, width: 2
  wire :blkst_m_tmp
  wire :snap_blk_st_local_m
  wire :bst_sz_m, width: 2
  wire :bst_va_m, width: 10
  wire :st_rmo_m
  wire :st_rmo_g
  wire :bst_in_pipe_g
  wire :bst_any_helper
  wire :io_ld
  wire :io_ld_w2
  wire :wptr_prev, width: 3
  wire :wptr_dcd, width: 8
  wire :iold_st_ced_g
  wire :iold_st_ced_w2
  wire :pipe_thread_g, width: 4
  wire :ld_rawp_st_ackid_g, width: 3
  wire :scmscan_ff_q, width: 9
  wire :scmscan_ff_si, width: 9
  wire :stgw_ivld_si
  wire :stgm_vld_din, width: 13
  wire :stgm_vld_q, width: 13
  wire :stgm_vld_si, width: 13
  wire :stgw_vld_din, width: 7
  wire :stgw_vld_q, width: 7
  wire :stgw_vld_si, width: 7
  wire :wptr_g_si
  wire :stgg_thrd_din, width: 4
  wire :stgg_thrd_q, width: 4
  wire :stgg_thrd_si, width: 4
  wire :wptr_d1_q, width: 3
  wire :wptr_d1_si, width: 3
  wire :stb_cam_hit_stg_w2_din, width: 6
  wire :stb_cam_hit_stg_w2_q, width: 6
  wire :stb_cam_hit_stg_w2_si, width: 6
  wire :stid_stgg_q, width: 2
  wire :stid_stgg_si, width: 2
  wire :UZsize_stb_cam_rw_ptr_b0_mux_z
  wire :UZsize_stb_cam_rw_ptr_b0_mux_d0
  wire :UZsize_stb_cam_rw_ptr_b0_mux_d1
  wire :UZsize_stb_cam_rw_ptr_b1_mux_z
  wire :UZsize_stb_cam_rw_ptr_b1_mux_d0
  wire :UZsize_stb_cam_rw_ptr_b1_mux_d1
  wire :UZsize_stb_cam_rw_ptr_b2_mux_z
  wire :UZsize_stb_cam_rw_ptr_b2_mux_d0
  wire :UZsize_stb_cam_rw_ptr_b2_mux_d1
  wire :UZsize_stb_cam_rw_ptr_b3_mux_z
  wire :UZsize_stb_cam_rw_ptr_b3_mux_d0
  wire :UZsize_stb_cam_rw_ptr_b3_mux_d1
  wire :UZsize_stb_cam_rw_ptr_b4_mux_z
  wire :UZsize_stb_cam_rw_ptr_b4_mux_d0
  wire :UZsize_stb_cam_rw_ptr_b4_mux_d1
  wire :UZfix_stb_ldst_byte_msk_min_b0_z
  wire :UZfix_stb_ldst_byte_msk_min_b0_a
  wire :UZfix_stb_ldst_byte_msk_min_b1_z
  wire :UZfix_stb_ldst_byte_msk_min_b1_a
  wire :UZfix_stb_ldst_byte_msk_min_b2_z
  wire :UZfix_stb_ldst_byte_msk_min_b2_a
  wire :UZfix_stb_ldst_byte_msk_min_b3_z
  wire :UZfix_stb_ldst_byte_msk_min_b3_a
  wire :UZfix_stb_ldst_byte_msk_min_b4_z
  wire :UZfix_stb_ldst_byte_msk_min_b4_a
  wire :UZfix_stb_ldst_byte_msk_min_b5_z
  wire :UZfix_stb_ldst_byte_msk_min_b5_a
  wire :UZfix_stb_ldst_byte_msk_min_b6_z
  wire :UZfix_stb_ldst_byte_msk_min_b6_a
  wire :UZfix_stb_ldst_byte_msk_min_b7_z
  wire :UZfix_stb_ldst_byte_msk_min_b7_a
  wire :stgm_bst_si
  wire :stgg_bst_si
  wire :bst_state_m_din, width: 9
  wire :bst_state_m_q, width: 9
  wire :bst_state_m_si, width: 9
  wire :bsva_stgm_q, width: 3
  wire :bsva_stgm_si, width: 3
  wire :stgg_etc_din, width: 9
  wire :stgg_etc_q, width: 9
  wire :stgg_etc_si, width: 9
  wire :altsp_stgm_si
  wire :stgw2_rvld_din, width: 16
  wire :stgw2_rvld_q, width: 16
  wire :stgw2_rvld_si, width: 16
  wire :ioldced_stgw2_din, width: 2
  wire :ioldced_stgw2_q, width: 2
  wire :ioldced_stgw2_si, width: 2
  wire :rawpackid_w2_q, width: 3
  wire :rawpackid_w2_si, width: 3
  wire :lsu_stb_data_early_sel_e_0_0
  wire :lsu_stb_data_early_sel_e_1_1
  wire :lsu_stb_data_early_sel_e_2_2
  wire :lsu_stb_data_early_sel_e_3_3
  wire :stb_cam_wvld_m_0_0
  wire :stb_cam_wvld_m_1_1
  wire :stb_cam_wvld_m_2_2
  wire :stb_cam_wvld_m_3_3
  wire :stb_rd_thrid_0_0
  wire :stb_rd_thrid_1_1
  wire :ldst_byte_mask_0_0
  wire :ldst_byte_mask_1_1
  wire :ldst_byte_mask_2_2
  wire :ldst_byte_mask_3_3
  wire :ldst_byte_mask_4_4
  wire :ldst_byte_mask_5_5
  wire :ldst_byte_mask_6_6
  wire :ldst_byte_mask_7_7
  wire :wptr_dcd_0_0
  wire :wptr_dcd_1_1
  wire :wptr_dcd_2_2
  wire :wptr_dcd_3_3
  wire :wptr_dcd_4_4
  wire :wptr_dcd_5_5
  wire :wptr_dcd_6_6
  wire :wptr_dcd_7_7
  wire :ld_rawp_stb_id_0_0
  wire :ld_rawp_stb_id_1_1
  wire :ld_rawp_stb_id_2_2
  wire :pipe_thread_g_0_0
  wire :pipe_thread_g_1_1
  wire :pipe_thread_g_2_2
  wire :pipe_thread_g_3_3
  wire :bst_va_m_2_0, width: 3
  wire :bst_va_m_9_6, width: 4

  instance :scmscan_ff, DffS82, SIZE: 9
  port :stb_rdata_ramc_b8t0 => [:scmscan_ff, :din]
  port :clk => [:scmscan_ff, :clk]
  port [:scmscan_ff, :q] => :scmscan_ff_q
  port :se => [:scmscan_ff, :se]
  port :scmscan_ff_si => [:scmscan_ff, :si]

  instance :UZfix_ifu_tlu_inst_vld_m_bf0, BwU1Buf10x
  port [:UZfix_ifu_tlu_inst_vld_m_bf0, :z] => :ifu_tlu_inst_vld_m_bf0
  port :ifu_tlu_inst_vld_m => [:UZfix_ifu_tlu_inst_vld_m_bf0, :a]

  instance :UZfix_ifu_tlu_inst_vld_m_bf1, BwU1Buf30x
  port [:UZfix_ifu_tlu_inst_vld_m_bf1, :z] => :ifu_tlu_inst_vld_m_bf1
  port :ifu_tlu_inst_vld_m_bf0 => [:UZfix_ifu_tlu_inst_vld_m_bf1, :a]

  instance :UZfix_ifu_tlu_inst_vld_m_bf2, BwU1Buf20x
  port [:UZfix_ifu_tlu_inst_vld_m_bf2, :z] => :ifu_tlu_inst_vld_m_bf2
  port :ifu_tlu_inst_vld_m_bf0 => [:UZfix_ifu_tlu_inst_vld_m_bf2, :a]

  instance :stgw_ivld, DffS0, SIZE: 1
  port :flush_w_inst_vld_m => [:stgw_ivld, :din]
  port :clk => [:stgw_ivld, :clk]
  port [:stgw_ivld, :q] => :lsu_inst_vld_w
  port :se => [:stgw_ivld, :se]
  port :stgw_ivld_si => [:stgw_ivld, :si]

  instance :stgm_vld, DffS7, SIZE: 13
  port :stgm_vld_din => [:stgm_vld, :din]
  port :clk => [:stgm_vld, :clk]
  port [:stgm_vld, :q] => :stgm_vld_q
  port :se => [:stgm_vld, :se]
  port :stgm_vld_si => [:stgm_vld, :si]

  instance :stgw_vld, DffS120, SIZE: 7
  port :stgw_vld_din => [:stgw_vld, :din]
  port :clk => [:stgw_vld, :clk]
  port [:stgw_vld, :q] => :stgw_vld_q
  port :se => [:stgw_vld, :se]
  port :stgw_vld_si => [:stgw_vld, :si]

  instance :wptr_g, DffS0, SIZE: 1
  port :stb_cam_wptr_vld => [:wptr_g, :din]
  port :clk => [:wptr_g, :clk]
  port [:wptr_g, :q] => :cam_wptr_vld_g
  port :se => [:wptr_g, :se]
  port :wptr_g_si => [:wptr_g, :si]

  instance :stgg_thrd, DffS73, SIZE: 4
  port :stgg_thrd_din => [:stgg_thrd, :din]
  port :clk => [:stgg_thrd, :clk]
  port [:stgg_thrd, :q] => :stgg_thrd_q
  port :se => [:stgg_thrd, :se]
  port :stgg_thrd_si => [:stgg_thrd, :si]

  instance :wptr_d1, DffS67, SIZE: 3
  port :cam_wr_ptr => [:wptr_d1, :din]
  port :clk => [:wptr_d1, :clk]
  port [:wptr_d1, :q] => :wptr_d1_q
  port :se => [:wptr_d1, :se]
  port :wptr_d1_si => [:wptr_d1, :si]

  instance :stb_cam_hit_stg_w2, DffS98, SIZE: 6
  port :stb_cam_hit_stg_w2_din => [:stb_cam_hit_stg_w2, :din]
  port :clk => [:stb_cam_hit_stg_w2, :clk]
  port [:stb_cam_hit_stg_w2, :q] => :stb_cam_hit_stg_w2_q
  port :se => [:stb_cam_hit_stg_w2, :se]
  port :stb_cam_hit_stg_w2_si => [:stb_cam_hit_stg_w2, :si]

  instance :stid_stgg, DffS76, SIZE: 2
  port :st_thrid_m => [:stid_stgg, :din]
  port :clk => [:stid_stgg, :clk]
  port [:stid_stgg, :q] => :stid_stgg_q
  port :se => [:stid_stgg, :se]
  port :stid_stgg_si => [:stid_stgg, :si]

  instance :UZsize_stb_cam_rw_ptr_b0_mux, BwU1Muxi212x
  port [:UZsize_stb_cam_rw_ptr_b0_mux, :z] => :UZsize_stb_cam_rw_ptr_b0_mux_z
  port :UZsize_stb_cam_rw_ptr_b0_mux_d0 => [:UZsize_stb_cam_rw_ptr_b0_mux, :d0]
  port :UZsize_stb_cam_rw_ptr_b0_mux_d1 => [:UZsize_stb_cam_rw_ptr_b0_mux, :d1]
  port :stb_cam_wptr_vld => [:UZsize_stb_cam_rw_ptr_b0_mux, :s]

  instance :UZsize_stb_cam_rw_ptr_b1_mux, BwU1Muxi212x
  port [:UZsize_stb_cam_rw_ptr_b1_mux, :z] => :UZsize_stb_cam_rw_ptr_b1_mux_z
  port :UZsize_stb_cam_rw_ptr_b1_mux_d0 => [:UZsize_stb_cam_rw_ptr_b1_mux, :d0]
  port :UZsize_stb_cam_rw_ptr_b1_mux_d1 => [:UZsize_stb_cam_rw_ptr_b1_mux, :d1]
  port :stb_cam_wptr_vld => [:UZsize_stb_cam_rw_ptr_b1_mux, :s]

  instance :UZsize_stb_cam_rw_ptr_b2_mux, BwU1Muxi212x
  port [:UZsize_stb_cam_rw_ptr_b2_mux, :z] => :UZsize_stb_cam_rw_ptr_b2_mux_z
  port :UZsize_stb_cam_rw_ptr_b2_mux_d0 => [:UZsize_stb_cam_rw_ptr_b2_mux, :d0]
  port :UZsize_stb_cam_rw_ptr_b2_mux_d1 => [:UZsize_stb_cam_rw_ptr_b2_mux, :d1]
  port :stb_cam_wptr_vld => [:UZsize_stb_cam_rw_ptr_b2_mux, :s]

  instance :UZsize_stb_cam_rw_ptr_b3_mux, BwU1Muxi212x
  port [:UZsize_stb_cam_rw_ptr_b3_mux, :z] => :UZsize_stb_cam_rw_ptr_b3_mux_z
  port :UZsize_stb_cam_rw_ptr_b3_mux_d0 => [:UZsize_stb_cam_rw_ptr_b3_mux, :d0]
  port :UZsize_stb_cam_rw_ptr_b3_mux_d1 => [:UZsize_stb_cam_rw_ptr_b3_mux, :d1]
  port :stb_cam_wptr_vld => [:UZsize_stb_cam_rw_ptr_b3_mux, :s]

  instance :UZsize_stb_cam_rw_ptr_b4_mux, BwU1Muxi212x
  port [:UZsize_stb_cam_rw_ptr_b4_mux, :z] => :UZsize_stb_cam_rw_ptr_b4_mux_z
  port :UZsize_stb_cam_rw_ptr_b4_mux_d0 => [:UZsize_stb_cam_rw_ptr_b4_mux, :d0]
  port :UZsize_stb_cam_rw_ptr_b4_mux_d1 => [:UZsize_stb_cam_rw_ptr_b4_mux, :d1]
  port :stb_cam_wptr_vld => [:UZsize_stb_cam_rw_ptr_b4_mux, :s]

  instance :UZfix_stb_ldst_byte_msk_min_b0, BwU1Minbuf5x
  port [:UZfix_stb_ldst_byte_msk_min_b0, :z] => :UZfix_stb_ldst_byte_msk_min_b0_z
  port :UZfix_stb_ldst_byte_msk_min_b0_a => [:UZfix_stb_ldst_byte_msk_min_b0, :a]

  instance :UZfix_stb_ldst_byte_msk_min_b1, BwU1Minbuf5x
  port [:UZfix_stb_ldst_byte_msk_min_b1, :z] => :UZfix_stb_ldst_byte_msk_min_b1_z
  port :UZfix_stb_ldst_byte_msk_min_b1_a => [:UZfix_stb_ldst_byte_msk_min_b1, :a]

  instance :UZfix_stb_ldst_byte_msk_min_b2, BwU1Minbuf5x
  port [:UZfix_stb_ldst_byte_msk_min_b2, :z] => :UZfix_stb_ldst_byte_msk_min_b2_z
  port :UZfix_stb_ldst_byte_msk_min_b2_a => [:UZfix_stb_ldst_byte_msk_min_b2, :a]

  instance :UZfix_stb_ldst_byte_msk_min_b3, BwU1Minbuf5x
  port [:UZfix_stb_ldst_byte_msk_min_b3, :z] => :UZfix_stb_ldst_byte_msk_min_b3_z
  port :UZfix_stb_ldst_byte_msk_min_b3_a => [:UZfix_stb_ldst_byte_msk_min_b3, :a]

  instance :UZfix_stb_ldst_byte_msk_min_b4, BwU1Minbuf5x
  port [:UZfix_stb_ldst_byte_msk_min_b4, :z] => :UZfix_stb_ldst_byte_msk_min_b4_z
  port :UZfix_stb_ldst_byte_msk_min_b4_a => [:UZfix_stb_ldst_byte_msk_min_b4, :a]

  instance :UZfix_stb_ldst_byte_msk_min_b5, BwU1Minbuf5x
  port [:UZfix_stb_ldst_byte_msk_min_b5, :z] => :UZfix_stb_ldst_byte_msk_min_b5_z
  port :UZfix_stb_ldst_byte_msk_min_b5_a => [:UZfix_stb_ldst_byte_msk_min_b5, :a]

  instance :UZfix_stb_ldst_byte_msk_min_b6, BwU1Minbuf5x
  port [:UZfix_stb_ldst_byte_msk_min_b6, :z] => :UZfix_stb_ldst_byte_msk_min_b6_z
  port :UZfix_stb_ldst_byte_msk_min_b6_a => [:UZfix_stb_ldst_byte_msk_min_b6, :a]

  instance :UZfix_stb_ldst_byte_msk_min_b7, BwU1Minbuf5x
  port [:UZfix_stb_ldst_byte_msk_min_b7, :z] => :UZfix_stb_ldst_byte_msk_min_b7_z
  port :UZfix_stb_ldst_byte_msk_min_b7_a => [:UZfix_stb_ldst_byte_msk_min_b7, :a]

  instance :stgm_bst, DffS0, SIZE: 1
  port :ffu_lsu_blk_st_e => [:stgm_bst, :din]
  port :clk => [:stgm_bst, :clk]
  port [:stgm_bst, :q] => :blkst_m_tmp
  port :se => [:stgm_bst, :se]
  port :stgm_bst_si => [:stgm_bst, :si]

  instance :stgg_bst, DffS0, SIZE: 1
  port :blkst_m => [:stgg_bst, :din]
  port :clk => [:stgg_bst, :clk]
  port [:stgg_bst, :q] => :blkst_g
  port :se => [:stgg_bst, :se]
  port :stgg_bst_si => [:stgg_bst, :si]

  instance :bst_state_m, DffeS308, SIZE: 9
  port :bst_state_m_din => [:bst_state_m, :din]
  port :snap_blk_st_local_m => [:bst_state_m, :en]
  port :clk => [:bst_state_m, :clk]
  port [:bst_state_m, :q] => :bst_state_m_q
  port :se => [:bst_state_m, :se]
  port :bst_state_m_si => [:bst_state_m, :si]

  instance :bsva_stgm, DffS67, SIZE: 3
  port :ffu_lsu_blk_st_va_e => [:bsva_stgm, :din]
  port :clk => [:bsva_stgm, :clk]
  port [:bsva_stgm, :q] => :bsva_stgm_q
  port :se => [:bsva_stgm, :se]
  port :bsva_stgm_si => [:bsva_stgm, :si]

  instance :stgg_etc, DffS82, SIZE: 9
  port :stgg_etc_din => [:stgg_etc, :din]
  port :clk => [:stgg_etc, :clk]
  port [:stgg_etc, :q] => :stgg_etc_q
  port :se => [:stgg_etc, :se]
  port :stgg_etc_si => [:stgg_etc, :si]

  instance :altsp_stgm, DffS0, SIZE: 1
  port :alt_space_e => [:altsp_stgm, :din]
  port :clk => [:altsp_stgm, :clk]
  port [:altsp_stgm, :q] => :alt_space_m
  port :se => [:altsp_stgm, :se]
  port :altsp_stgm_si => [:altsp_stgm, :si]

  instance :stgw2_rvld, DffS66, SIZE: 16
  port :stgw2_rvld_din => [:stgw2_rvld, :din]
  port :clk => [:stgw2_rvld, :clk]
  port [:stgw2_rvld, :q] => :stgw2_rvld_q
  port :se => [:stgw2_rvld, :se]
  port :stgw2_rvld_si => [:stgw2_rvld, :si]

  instance :ioldced_stgw2, DffS76, SIZE: 2
  port :ioldced_stgw2_din => [:ioldced_stgw2, :din]
  port :clk => [:ioldced_stgw2, :clk]
  port [:ioldced_stgw2, :q] => :ioldced_stgw2_q
  port :se => [:ioldced_stgw2, :se]
  port :ioldced_stgw2_si => [:ioldced_stgw2, :si]

  instance :rawpackid_w2, DffS67, SIZE: 3
  port :ld_rawp_st_ackid_g => [:rawpackid_w2, :din]
  port :clk => [:rawpackid_w2, :clk]
  port [:rawpackid_w2, :q] => :rawpackid_w2_q
  port :se => [:rawpackid_w2, :se]
  port :rawpackid_w2_si => [:rawpackid_w2, :si]

  behavior do
    clk <= rclk
    flush_w_inst_vld_m <= (ifu_tlu_inst_vld_m_bf0 & (~(lsu_stbrwctl_flush_pipe_w & (thrid_m == thrid_g))))
    tlu_early_flush_pipe_w <= tlu_exu_early_flush_pipe_w
    other_flush_pipe_w <= ((tlu_early_flush_pipe_w | (lsu_ttype_vld_m2 & lsu_inst_vld_w)) | lsu_defr_trp_taken_g)
    lsu_flush_pipe_w <= (other_flush_pipe_w | ifu_lsu_flush_w)
    lsu_stbctl_flush_pipe_w <= lsu_flush_pipe_w
    lsu_stbrwctl_flush_pipe_w <= lsu_flush_pipe_w
    ldstub_e <= ifu_lsu_ldstub_e
    casa_e <= ifu_lsu_casa_e
    ldst_dbl_e <= ifu_lsu_ldst_dbl_e
    alt_space_e <= ifu_lsu_alt_space_e
    stdbl_e <= ldst_dbl_e
    lsu_stb_data_final_sel_m <= (~(ldst_fp_m | blkst_m))
    st_inst_vld_m <= (real_st_m | flsh_inst_m)
    early_flush_cond_g <= ((sta_internal_g | (~(lsu_inst_vld_w | blkst_g))) | ffu_lsu_kill_fst_w)
    flush_st_g <= ((early_flush_cond_g | lsu_stbrwctl_flush_pipe_w) & cam_wptr_vld_g)
    partial_flush_st_g <= early_flush_cond_g
    atomic_m <= (((casa_m | ldstub_m) | swap_m) & st_inst_vld_m)
    stb_cam_wr_no_ivld_m <= ((((st_inst_vld_m | casa_m) | ldstub_m) | swap_m) | blkst_m)
    stb_cam_wptr_vld <= ((((st_inst_vld_m | atomic_m) & ifu_tlu_inst_vld_m_bf0) | blkst_m) & (~(flush_st_g & b2b_st_detect)))
    stb_data_wptr_vld <= cam_wptr_vld_g
    thread0_m <= ((~st_thrid_m[1]) & (~st_thrid_m[0]))
    thread1_m <= ((~st_thrid_m[1]) & st_thrid_m[0])
    thread2_m <= (st_thrid_m[1] & (~st_thrid_m[0]))
    thread3_m <= (st_thrid_m[1] & st_thrid_m[0])
    _stb_wptr_1 = ((mux(thread0_m, stb_wrptr0, lit(0, width: 3)) | mux(thread1_m, stb_wrptr1, lit(0, width: 3))) | mux(thread2_m, stb_wrptr2, lit(0, width: 3)))
    stb_wptr <= (_stb_wptr_1 | mux(thread3_m, stb_wrptr3, lit(0, width: 3)))
    b2b_st_detect <= ((((thread0_m & thread0_g) | (thread1_m & thread1_g)) | (thread2_m & thread2_g)) | (thread3_m & thread3_g))
    cam_wr_ptr <= mux((flush_st_g & b2b_st_detect), cam_wptr_d1, stb_wptr)
    stb_data_wr_ptr <= cat(st_thrid_g, cam_wptr_d1)
    stb_cam_hit_w <= ((stb_cam_hit & lsu_inst_vld_w) & (~lsu_stbrwctl_flush_pipe_w))
    stb_select_rptr <= lsu_st_pcx_rq_pick
    stb_rdptr0 <= stb_pcx_rptr0
    stb_rdptr1 <= stb_pcx_rptr1
    stb_rdptr2 <= stb_pcx_rptr2
    stb_rdptr3 <= stb_pcx_rptr3
    _stb_rdptr_2 = (mux(stb_select_rptr[3], stb_rdptr3, lit(0, width: 3)) | mux(stb_select_rptr[2], stb_rdptr2, lit(0, width: 3)))
    stb_rdptr <= ((_stb_rdptr_2 | mux(stb_select_rptr[1], stb_rdptr1, lit(0, width: 3))) | mux(stb_select_rptr[0], stb_rdptr0, lit(0, width: 3)))
    stb_rdptr_l <= (~stb_rdptr)
    stb_data_rd_ptr <= mux(stb_cam_hit_w2, cat(thrid_w2, stb_cam_hit_ptr_w2), cat(stb_rd_thrid, (~stb_rdptr_l)))
    st_thrid_m <= mux(blkst_m, ffu_lsu_blk_st_tid_m, thrid_m)
    cam_wr_ptr_l <= (~cam_wr_ptr)
    stb_rd_thrid_l <= (~stb_rd_thrid)
    st_thrid_m_l <= (~st_thrid_m)
    stb_data_rptr_vld <= ((lsu_st_pcx_rq_vld & (~stb_cam_wr_no_ivld_m)) | stb_cam_hit_w2)
    stb_cam_rptr_vld <= ((lsu_st_pcx_rq_vld & (~stb_cam_hit_w2)) & (~stb_cam_wptr_vld))
    stb_cam_cm_tid <= thrid_m
    pipe_ldst_va_m <= lsu_ldst_va_m
    ldst_byte <= ((~ldst_sz_m[1]) & (~ldst_sz_m[0]))
    ldst_hwrd <= ((~ldst_sz_m[1]) & ldst_sz_m[0])
    ldst_word <= (ldst_sz_m[1] & (~ldst_sz_m[0]))
    ldst_dwrd <= (ldst_sz_m[1] & ldst_sz_m[0])
    stb_ldst_byte_msk <= ldst_byte_mask
    lsu_st_sz_bhww_m <= ((ldst_byte | ldst_hwrd) | ldst_word)
    lsu_st_sz_dw_m <= ldst_dwrd
    lsu_st_sz_bhw_m <= (ldst_byte | ldst_hwrd)
    lsu_st_sz_wdw_m <= (ldst_word | ldst_dwrd)
    lsu_st_sz_b_m <= ldst_byte
    lsu_st_sz_w_m <= ldst_word
    lsu_st_sz_hw_m <= ldst_hwrd
    lsu_st_sz_hww_m <= (ldst_hwrd | ldst_word)
    blkst_m <= (blkst_m_tmp & (~((real_st_m | flsh_inst_m) | ld_inst_vld_m)))
    snap_blk_st_local_m <= (lsu_snap_blk_st_m & ifu_tlu_inst_vld_m_bf0)
    ldst_va_m <= mux(blkst_m, bst_va_m, pipe_ldst_va_m)
    lsu_stb_va_m <= ldst_va_m[9..3]
    ldst_sz_m <= mux(blkst_m, bst_sz_m, pipe_ldst_sz_m)
    st_rq_type_m <= mux(casa_m, lit(2, width: 3), mux((ldstub_m | swap_m), lit(6, width: 3), lit(1, width: 3)))
    lsu_st_rq_type_m <= st_rq_type_m[2..1]
    st_rmo_m <= (lsu_st_rmo_m | blkst_m)
    bst_any_helper <= (blkst_g | bst_in_pipe_g)
    stb_wdata_ramd_b75_b64 <= cat(st_rmo_g, st_rq_type_g, flsh_inst_g, bst_any_helper, ldst_sz_g, ldst_va_g)
    io_ld <= tlb_pgnum_b39_g
    lsu_ldquad_inst_m <= (((ldst_dbl_m & ld_inst_vld_m) & quad_asi_m) & alt_space_m)
    ld_any_raw_vld <= (stb_ld_full_raw | stb_ld_partial_raw)
    wptr_prev <= stb_wptr_prev
    iold_st_ced_g <= reduce_or((wptr_dcd & stb_state_ced))
    ld_rawp_st_ced_w2 <= mux(io_ld_w2, iold_st_ced_w2, (~reduce_or((ld_any_raw_vld_d1 & (~stb_state_ced_d1)))))
    _stb_state_ced_3 = (mux(pipe_thread_g_0_0, stb_state_ced0, lit(0, width: 8)) | mux(pipe_thread_g_1_1, stb_state_ced1, lit(0, width: 8)))
    stb_state_ced <= ((_stb_state_ced_3 | mux(pipe_thread_g_2_2, stb_state_ced2, lit(0, width: 8))) | mux(pipe_thread_g_3_3, stb_state_ced3, lit(0, width: 8)))
    _stb_wptr_prev_4 = (mux(pipe_thread_g_0_0, stb_wrptr0_prev, lit(0, width: 3)) | mux(pipe_thread_g_1_1, stb_wrptr1_prev, lit(0, width: 3)))
    stb_wptr_prev <= ((_stb_wptr_prev_4 | mux(pipe_thread_g_2_2, stb_wrptr2_prev, lit(0, width: 3))) | mux(pipe_thread_g_3_3, stb_wrptr3_prev, lit(0, width: 3)))
    _stb_not_empty_5 = (((pipe_thread_g_0_0 & (~lsu_stb_empty[0])) | (pipe_thread_g_1_1 & (~lsu_stb_empty[1]))) | (pipe_thread_g_2_2 & (~lsu_stb_empty[2])))
    stb_not_empty <= (_stb_not_empty_5 | (pipe_thread_g_3_3 & (~lsu_stb_empty[3])))
    lsu_stb_empty_buf <= lsu_stb_empty
    lsu_spu_stb_empty <= lsu_stb_empty
    ld_rawp_st_ackid_g <= mux(((casa_g | stb_cam_mhit) | (io_ld & stb_not_empty)), stb_wptr_prev, ld_rawp_stb_id)
    lsu_ifu_stbcnt0 <= lsu_stbcnt0
    lsu_ifu_stbcnt1 <= lsu_stbcnt1
    lsu_ifu_stbcnt2 <= lsu_stbcnt2
    lsu_ifu_stbcnt3 <= lsu_stbcnt3
    lsu_ffu_stb_full0 <= lsu_stbcnt0[3]
    lsu_ffu_stb_full1 <= lsu_stbcnt1[3]
    lsu_ffu_stb_full2 <= lsu_stbcnt2[3]
    lsu_ffu_stb_full3 <= lsu_stbcnt3[3]
    stb_rdata_ramc_b8t0_so <= scmscan_ff_q
    scmscan_ff_si <= lit(0, width: 9)
    stgw_ivld_si <= lit(0, width: 1)
    stgm_vld_din <= cat(
      ld_inst_vld_e, st_inst_vld_e, ldst_sz_e, ifu_lsu_swap_e, ifu_lsu_ldstub_e, ifu_lsu_casa_e,
      ifu_lsu_ldst_dbl_e, ifu_tlu_thrid_e, ifu_lsu_ldst_fp_e, lsu_quad_asi_e, ifu_tlu_flsh_inst_e
    )
    flsh_inst_m <= stgm_vld_q[0]
    quad_asi_m <= stgm_vld_q[1]
    ldst_fp_m <= stgm_vld_q[2]
    thrid_m <= stgm_vld_q[4..3]
    ldst_dbl_m <= stgm_vld_q[5]
    casa_m <= stgm_vld_q[6]
    ldstub_m <= stgm_vld_q[7]
    swap_m <= stgm_vld_q[8]
    pipe_ldst_sz_m <= stgm_vld_q[10..9]
    real_st_m <= stgm_vld_q[11]
    ld_inst_vld_m <= stgm_vld_q[12]
    stgm_vld_si <= lit(0, width: 13)
    stgw_vld_din <= cat(sta_internal_m, casa_m, thrid_m, ldst_sz_m, flsh_inst_m)
    flsh_inst_g <= stgw_vld_q[0]
    ldst_sz_g <= stgw_vld_q[2..1]
    thrid_g <= stgw_vld_q[4..3]
    casa_g <= stgw_vld_q[5]
    sta_internal_g <= stgw_vld_q[6]
    stgw_vld_si <= lit(0, width: 7)
    wptr_g_si <= lit(0, width: 1)
    stgg_thrd_din <= cat(thread0_m, thread1_m, thread2_m, thread3_m)
    thread3_g <= stgg_thrd_q[0]
    thread2_g <= stgg_thrd_q[1]
    thread1_g <= stgg_thrd_q[2]
    thread0_g <= stgg_thrd_q[3]
    stgg_thrd_si <= lit(0, width: 4)
    cam_wptr_d1 <= wptr_d1_q
    wptr_d1_si <= lit(0, width: 3)
    stb_cam_hit_stg_w2_din <= cat(thrid_g, stb_cam_hit_ptr, stb_cam_hit_w)
    stb_cam_hit_w2 <= stb_cam_hit_stg_w2_q[0]
    stb_cam_hit_ptr_w2 <= stb_cam_hit_stg_w2_q[3..1]
    thrid_w2 <= stb_cam_hit_stg_w2_q[5..4]
    stb_cam_hit_stg_w2_si <= lit(0, width: 6)
    st_thrid_g <= stid_stgg_q
    stid_stgg_si <= lit(0, width: 2)
    self.UZsize_stb_cam_rw_ptr_b0_mux_d0 <= stb_rdptr_l[0]
    self.UZsize_stb_cam_rw_ptr_b0_mux_d1 <= cam_wr_ptr_l[0]
    self.UZsize_stb_cam_rw_ptr_b1_mux_d0 <= stb_rdptr_l[1]
    self.UZsize_stb_cam_rw_ptr_b1_mux_d1 <= cam_wr_ptr_l[1]
    self.UZsize_stb_cam_rw_ptr_b2_mux_d0 <= stb_rdptr_l[2]
    self.UZsize_stb_cam_rw_ptr_b2_mux_d1 <= cam_wr_ptr_l[2]
    self.UZsize_stb_cam_rw_ptr_b3_mux_d0 <= stb_rd_thrid_l[0]
    self.UZsize_stb_cam_rw_ptr_b3_mux_d1 <= st_thrid_m_l[0]
    self.UZsize_stb_cam_rw_ptr_b4_mux_d0 <= stb_rd_thrid_l[1]
    self.UZsize_stb_cam_rw_ptr_b4_mux_d1 <= st_thrid_m_l[1]
    self.UZfix_stb_ldst_byte_msk_min_b0_a <= ldst_byte_mask_0_0
    self.UZfix_stb_ldst_byte_msk_min_b1_a <= ldst_byte_mask_1_1
    self.UZfix_stb_ldst_byte_msk_min_b2_a <= ldst_byte_mask_2_2
    self.UZfix_stb_ldst_byte_msk_min_b3_a <= ldst_byte_mask_3_3
    self.UZfix_stb_ldst_byte_msk_min_b4_a <= ldst_byte_mask_4_4
    self.UZfix_stb_ldst_byte_msk_min_b5_a <= ldst_byte_mask_5_5
    self.UZfix_stb_ldst_byte_msk_min_b6_a <= ldst_byte_mask_6_6
    self.UZfix_stb_ldst_byte_msk_min_b7_a <= ldst_byte_mask_7_7
    stgm_bst_si <= lit(0, width: 1)
    stgg_bst_si <= lit(0, width: 1)
    bst_state_m_din <= cat(ldst_sz_m, ldst_va_m[9..6], ldst_va_m[2..0])
    bst_sz_m <= bst_state_m_q[8..7]
    bst_state_m_si <= lit(0, width: 9)
    bsva_stgm_si <= lit(0, width: 3)
    stgg_etc_din <= cat(ldst_va_m[3..0], st_rq_type_m, st_rmo_m, lsu_bst_in_pipe_m)
    bst_in_pipe_g <= stgg_etc_q[0]
    st_rmo_g <= stgg_etc_q[1]
    st_rq_type_g <= stgg_etc_q[4..2]
    ldst_va_g <= stgg_etc_q[8..5]
    stgg_etc_si <= lit(0, width: 9)
    altsp_stgm_si <= lit(0, width: 1)
    stgw2_rvld_din <= cat(ld_any_raw_vld, stb_state_ced)
    stb_state_ced_d1 <= stgw2_rvld_q[7..0]
    ld_any_raw_vld_d1 <= stgw2_rvld_q[15..8]
    stgw2_rvld_si <= lit(0, width: 16)
    ioldced_stgw2_din <= cat(iold_st_ced_g, io_ld)
    io_ld_w2 <= ioldced_stgw2_q[0]
    iold_st_ced_w2 <= ioldced_stgw2_q[1]
    ioldced_stgw2_si <= lit(0, width: 2)
    ld_rawp_st_ackid_w2 <= rawpackid_w2_q
    rawpackid_w2_si <= lit(0, width: 3)
    lsu_stb_data_early_sel_e_0_0 <= (ldstub_e & (~rst_tri_en))
    lsu_stb_data_early_sel_e_1_1 <= (casa_e & (~rst_tri_en))
    lsu_stb_data_early_sel_e_2_2 <= ((~((ldstub_e | casa_e) | stdbl_e)) | rst_tri_en)
    lsu_stb_data_early_sel_e_3_3 <= (stdbl_e & (~rst_tri_en))
    lsu_stb_data_early_sel_e <= cat(
      lsu_stb_data_early_sel_e_3_3, lsu_stb_data_early_sel_e_2_2, lsu_stb_data_early_sel_e_1_1,
      lsu_stb_data_early_sel_e_0_0
    )
    stb_thrd_en_g <= cat(thread3_g, thread2_g, thread1_g, thread0_g)
    stb_cam_wvld_m_0_0 <= (stb_cam_wptr_vld & thread0_m)
    stb_cam_wvld_m_1_1 <= (stb_cam_wptr_vld & thread1_m)
    stb_cam_wvld_m_2_2 <= (stb_cam_wptr_vld & thread2_m)
    stb_cam_wvld_m_3_3 <= (stb_cam_wptr_vld & thread3_m)
    stb_cam_wvld_m <= cat(stb_cam_wvld_m_3_3, stb_cam_wvld_m_2_2, stb_cam_wvld_m_1_1, stb_cam_wvld_m_0_0)
    stb_flush_st_g <= cat(partial_flush_st_g, partial_flush_st_g, partial_flush_st_g, partial_flush_st_g)
    stb_rd_thrid_0_0 <= (stb_select_rptr[1] | stb_select_rptr[3])
    stb_rd_thrid_1_1 <= (stb_select_rptr[2] | stb_select_rptr[3])
    stb_rd_thrid <= cat(stb_rd_thrid_1_1, stb_rd_thrid_0_0)
    _ldst_byte_mask_0_0_6 = (((ldst_va_m[2] & ldst_va_m[1]) & ldst_va_m[0]) | (((ldst_va_m[2] & ldst_va_m[1]) & (~ldst_va_m[0])) & ldst_hwrd))
    ldst_byte_mask_0_0 <= ((_ldst_byte_mask_0_0_6 | (((ldst_va_m[2] & (~ldst_va_m[1])) & (~ldst_va_m[0])) & ldst_word)) | ((((~ldst_va_m[2]) & (~ldst_va_m[1])) & (~ldst_va_m[0])) & ldst_dwrd))
    _ldst_byte_mask_1_1_7 = (((ldst_va_m[2] & ldst_va_m[1]) & (~ldst_va_m[0])) | (((ldst_va_m[2] & (~ldst_va_m[1])) & (~ldst_va_m[0])) & ldst_word))
    ldst_byte_mask_1_1 <= (_ldst_byte_mask_1_1_7 | ((((~ldst_va_m[2]) & (~ldst_va_m[1])) & (~ldst_va_m[0])) & ldst_dwrd))
    _ldst_byte_mask_2_2_8 = (((ldst_va_m[2] & (~ldst_va_m[1])) & ldst_va_m[0]) | (((ldst_va_m[2] & (~ldst_va_m[1])) & (~ldst_va_m[0])) & (ldst_hwrd | ldst_word)))
    ldst_byte_mask_2_2 <= (_ldst_byte_mask_2_2_8 | ((((~ldst_va_m[2]) & (~ldst_va_m[1])) & (~ldst_va_m[0])) & ldst_dwrd))
    ldst_byte_mask_3_3 <= (((ldst_va_m[2] & (~ldst_va_m[1])) & (~ldst_va_m[0])) | ((((~ldst_va_m[2]) & (~ldst_va_m[1])) & (~ldst_va_m[0])) & ldst_dwrd))
    _ldst_byte_mask_4_4_9 = ((((~ldst_va_m[2]) & ldst_va_m[1]) & ldst_va_m[0]) | ((((~ldst_va_m[2]) & ldst_va_m[1]) & (~ldst_va_m[0])) & ldst_hwrd))
    ldst_byte_mask_4_4 <= (_ldst_byte_mask_4_4_9 | ((((~ldst_va_m[2]) & (~ldst_va_m[1])) & (~ldst_va_m[0])) & (ldst_dwrd | ldst_word)))
    ldst_byte_mask_5_5 <= ((((~ldst_va_m[2]) & ldst_va_m[1]) & (~ldst_va_m[0])) | ((((~ldst_va_m[2]) & (~ldst_va_m[1])) & (~ldst_va_m[0])) & (ldst_dwrd | ldst_word)))
    _ldst_byte_mask_6_6_10 = ((((~ldst_va_m[2]) & (~ldst_va_m[1])) & (~ldst_va_m[0])) & ((ldst_dwrd | ldst_word) | ldst_hwrd))
    ldst_byte_mask_6_6 <= ((((~ldst_va_m[2]) & (~ldst_va_m[1])) & ldst_va_m[0]) | _ldst_byte_mask_6_6_10)
    ldst_byte_mask_7_7 <= (((~ldst_va_m[2]) & (~ldst_va_m[1])) & (~ldst_va_m[0]))
    ldst_byte_mask <= cat(
      ldst_byte_mask_7_7, ldst_byte_mask_6_6, ldst_byte_mask_5_5, ldst_byte_mask_4_4,
      ldst_byte_mask_3_3, ldst_byte_mask_2_2, ldst_byte_mask_1_1, ldst_byte_mask_0_0
    )
    wptr_dcd_0_0 <= (((~wptr_prev[2]) & (~wptr_prev[1])) & (~wptr_prev[0]))
    wptr_dcd_1_1 <= (((~wptr_prev[2]) & (~wptr_prev[1])) & wptr_prev[0])
    wptr_dcd_2_2 <= (((~wptr_prev[2]) & wptr_prev[1]) & (~wptr_prev[0]))
    wptr_dcd_3_3 <= (((~wptr_prev[2]) & wptr_prev[1]) & wptr_prev[0])
    wptr_dcd_4_4 <= ((wptr_prev[2] & (~wptr_prev[1])) & (~wptr_prev[0]))
    wptr_dcd_5_5 <= ((wptr_prev[2] & (~wptr_prev[1])) & wptr_prev[0])
    wptr_dcd_6_6 <= ((wptr_prev[2] & wptr_prev[1]) & (~wptr_prev[0]))
    wptr_dcd_7_7 <= ((wptr_prev[2] & wptr_prev[1]) & wptr_prev[0])
    wptr_dcd <= cat(
      wptr_dcd_7_7, wptr_dcd_6_6, wptr_dcd_5_5, wptr_dcd_4_4, wptr_dcd_3_3, wptr_dcd_2_2,
      wptr_dcd_1_1, wptr_dcd_0_0
    )
    ld_rawp_stb_id_0_0 <= stb_cam_hit_ptr[0]
    ld_rawp_stb_id_1_1 <= stb_cam_hit_ptr[1]
    ld_rawp_stb_id_2_2 <= stb_cam_hit_ptr[2]
    ld_rawp_stb_id <= cat(ld_rawp_stb_id_2_2, ld_rawp_stb_id_1_1, ld_rawp_stb_id_0_0)
    pipe_thread_g_0_0 <= ((~thrid_g[1]) & (~thrid_g[0]))
    pipe_thread_g_1_1 <= ((~thrid_g[1]) & thrid_g[0])
    pipe_thread_g_2_2 <= (thrid_g[1] & (~thrid_g[0]))
    pipe_thread_g_3_3 <= (thrid_g[1] & thrid_g[0])
    pipe_thread_g <= cat(pipe_thread_g_3_3, pipe_thread_g_2_2, pipe_thread_g_1_1, pipe_thread_g_0_0)
    stb_cam_rw_ptr <= cat(
      self.UZsize_stb_cam_rw_ptr_b4_mux_z, self.UZsize_stb_cam_rw_ptr_b3_mux_z,
      self.UZsize_stb_cam_rw_ptr_b2_mux_z, self.UZsize_stb_cam_rw_ptr_b1_mux_z,
      self.UZsize_stb_cam_rw_ptr_b0_mux_z
    )
    stb_ldst_byte_msk_min <= cat(
      self.UZfix_stb_ldst_byte_msk_min_b7_z, self.UZfix_stb_ldst_byte_msk_min_b6_z,
      self.UZfix_stb_ldst_byte_msk_min_b5_z, self.UZfix_stb_ldst_byte_msk_min_b4_z,
      self.UZfix_stb_ldst_byte_msk_min_b3_z, self.UZfix_stb_ldst_byte_msk_min_b2_z,
      self.UZfix_stb_ldst_byte_msk_min_b1_z, self.UZfix_stb_ldst_byte_msk_min_b0_z
    )
    bst_va_m_2_0 <= bst_state_m_q[2..0]
    bst_va_m_9_6 <= bst_state_m_q[6..3]
    bst_va_m <= cat(bst_va_m_9_6, bsva_stgm_q, bst_va_m_2_0)
    so <= lit(0, width: 1)
  end
end
