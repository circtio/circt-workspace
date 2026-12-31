# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_sbc_ctl.v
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

# design/sys/iop/spc/lsu/rtl/lsu_sbc_ctl.v:35 (fixed configuration)
class LsuSbcCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_sbc_ctl"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_scan_en
  input :spc_aclk
  input :spc_bclk
  output :scan_out
  input :dec_st_inst_e
  input :dec_fpldst_inst_e
  input :dec_flush_lm
  input :dec_flush_lb
  input :dec_frf_r2_addr_e, width: 2
  input :dcc_lendian_pre_m
  input :dcc_tte_vld_m
  input :dcc_ldst_sz_m, width: 2
  input :dcc_tid_e, width: 3
  input :dcc_blk_inst_m
  input :dcc_std_inst_m
  input :dcc_asi_load_m
  input :dcc_binit_st_b
  input :dcc_casa_inst_b
  input :dcc_exception_flush_b
  input :dcc_priv_b
  input :dcc_hpriv_b
  input :dcc_stb_diag_rd_m
  input :dcc_wr_error_inj_m
  input :dcc_sync_pipe_w
  input :lsu_va_b, width: 3
  input :lsu_asi_error_inject_b31
  input :lsu_asi_error_inject_b17
  input :lsu_asi_error_inject_b19
  input :lsu_asi_error_inject, width: 7
  input :lsu_lsu_pmen
  input :tlu_flush_lsu_b
  input :tlu_cerer_sbdpc
  input :tlu_cerer_sbdpu
  input :tlu_cerer_sbapp
  input :tlu_cerer_sbdiou
  input :sbs0_stb_wptr_m, width: 3
  input :sbs1_stb_wptr_m, width: 3
  input :sbs2_stb_wptr_m, width: 3
  input :sbs3_stb_wptr_m, width: 3
  input :sbs4_stb_wptr_m, width: 3
  input :sbs5_stb_wptr_m, width: 3
  input :sbs6_stb_wptr_m, width: 3
  input :sbs7_stb_wptr_m, width: 3
  input :sbs0_stb_rptr, width: 3
  input :sbs1_stb_rptr, width: 3
  input :sbs2_stb_rptr, width: 3
  input :sbs3_stb_rptr, width: 3
  input :sbs4_stb_rptr, width: 3
  input :sbs5_stb_rptr, width: 3
  input :sbs6_stb_rptr, width: 3
  input :sbs7_stb_rptr, width: 3
  input :sbs_pcx_rq_vld, width: 8
  input :sbs_atm_rq_vld, width: 8
  input :sbs_asi_rq_vld, width: 8
  input :sbs0_state_vld, width: 8
  input :sbs1_state_vld, width: 8
  input :sbs2_state_vld, width: 8
  input :sbs3_state_vld, width: 8
  input :sbs4_state_vld, width: 8
  input :sbs5_state_vld, width: 8
  input :sbs6_state_vld, width: 8
  input :sbs7_state_vld, width: 8
  input :sbs0_state_ced, width: 8
  input :sbs1_state_ced, width: 8
  input :sbs2_state_ced, width: 8
  input :sbs3_state_ced, width: 8
  input :sbs4_state_ced, width: 8
  input :sbs5_state_ced, width: 8
  input :sbs6_state_ced, width: 8
  input :sbs7_state_ced, width: 8
  input :sbs0_st_type, width: 2
  input :sbs1_st_type, width: 2
  input :sbs2_st_type, width: 2
  input :sbs3_st_type, width: 2
  input :sbs4_st_type, width: 2
  input :sbs5_st_type, width: 2
  input :sbs6_st_type, width: 2
  input :sbs7_st_type, width: 2
  input :sbs_state_asi_rngf, width: 8
  input :sbs_pcx_pst_ie_p4, width: 8
  input :sbs_bst_req, width: 8
  input :sbs_asi_indet_req, width: 8
  input :sbs_asi_indet_retire, width: 8
  input :sbs_rmo_st_p4, width: 8
  input :sbs_blk_st_p4, width: 8
  input :sbs_stb_empty, width: 8
  input :stb_cam_hit
  input :stb_cam_mhit
  input :stb_ld_part_raw
  input :stb_cam_hit_ptr, width: 3
  input :stb_cam_data, width: 8
  input :stb_cam_addr_b39
  input :stb_cecc_err
  input :stb_uecc_err
  input :stb_ram_ctl, width: 3
  input :stb_cam_perr
  input :lmd_asi_asi, width: 8
  input :lmd_asi_type, width: 2
  input :lmc_ld_inst_w
  input :lmc_asi_indet_retire
  input :pic_st_pcx_sel_p3
  input :pic_st_asi_sel_p3
  input :pic_asi_sel_p4
  input :tlb_pgnum_b39
  input :tlb_tte_ie_b
  input :tlb_cam_mhit
  input :fgu_fst_ecc_error_fx2
  input :sed_bist_cmp_0
  input :sed_bist_cmp_1
  input :sed_bist_cmp_2
  input :sed_bist_cmp_3
  input :lbist_run
  input :mbi_run
  input :mbi_addr, width: 6
  input :mbi_wdata, width: 3
  input :mbi_stb_cam_read_en
  input :mbi_stb_cam_write_en
  input :mbi_stb_ram_read_en
  input :mbi_stb_ram_write_en
  output :bist_srm_rd_1
  output :bist_scm_rd_1
  output :sbc_thread_b, width: 8
  output :sbc_st_int_sel_m
  output :sbc_std_le_m
  output :sbc_st_le_if_ie_m
  output :sbc_st_le_not_ie_m
  output :sbc_st_sz_m, width: 2
  output :sbc_inv_addr_prty
  output :sbc_inv_ecc, width: 7
  output :sbc_stb_ctl_data, width: 3
  output :sbc_twocycle_inst_w
  output :sbc_tte_vld_b
  output :sbc_cam_wvld_m, width: 8
  output :sbc_cam_wptr_vld_m
  output :sbc_cam_rptr_vld
  output :sbc_cam_rwptr, width: 6
  output :sbc_cam_line_en_m, width: 8
  output :sbc_ram_wptr_vld_b
  output :sbc_ram_rptr_vld
  output :sbc_ram_wptr, width: 6
  output :sbc_ram_rptr, width: 6
  output :sbc_cam_tid, width: 3
  output :sbc_diag_wptr_w3, width: 3
  output :sbc_st_rq_p2
  output :sbc_st_atomic_p2
  output :sbc_pcx_rq_p3
  output :sbc_asi_rq_p3
  output :sbc_st_sel_p3, width: 8
  output :sbc_bst_sel, width: 8
  output :sbc_st_sel_tid_p4, width: 3
  output :sbc_st_pcx_nc
  output :sbc_pcx_bmask, width: 8
  output :sbc_pcx_addr, width: 3
  output :sbc_pcx_rmo_st
  output :sbc_pcx_blk_st
  output :sbc_st_asi_fs
  output :sbc_st_addr_new, width: 8
  output :sbc_spd_clken
  output :sbc_ramout_clken
  output :sbc_tidb_eq_tidw
  output :sbc_tid_m, width: 3
  output :sbc_st_atom_p3, width: 8
  output :sbc_load_bst_addr
  output :sbc_bst_in_prog_m
  output :sbc_bst_in_prog_b
  output :sbc_bst_offset, width: 3
  output :sbc_rmo_st_b
  output :sbc_rawp_rst, width: 8
  output :sbc_fgu_ecc_b
  output :sbc_bst_rd_err
  output :sbc_pid_kill_store_p4_
  output :sbc_pic_kill_store_p4_
  output :sbc_sbs_kill_store_p4_
  output :sbc_force_inv
  output :sbc_st_type_p4, width: 3
  output :sbc_blk_inst_b
  output :sbc_indet_block_p3
  output :lsu_block_store_stall
  output :lsu_block_store_rd, width: 2
  output :lsu_block_store_tid, width: 3
  output :lsu_block_store_alloc, width: 8
  output :lsu_block_store_b, width: 8
  output :lsu_block_store_m
  output :lsu_sbdpc_err_g
  output :lsu_sbdpu_err_g
  output :lsu_sbapp_err_g
  output :lsu_sbdiou_err_g
  output :lsu_stberr_index_g, width: 3
  output :lsu_stberr_priv_g, width: 2
  output :lsu_stb_flush_g
  output :lsu_frf_read_pending
  output :sbc_mbi_run
  output :lsu_mbi_stb_cam_fail
  output :lsu_mbi_stb_ram_fail
  output :lsu_mbi_scm_hit
  output :lsu_mbi_scm_mhit
  output :lsu_mbi_scm_hit_ptr, width: 3
  output :lsu_mbi_scm_praw

  wire :se
  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :stb_clken
  wire :stb_cam_wptr_vld_m
  wire :stb_cam_wptr_vld_b
  wire :stb_cam_wptr_vld_w
  wire :st_rq_p1
  wire :st_rq_p2
  wire :st_rq_p3
  wire :st_rq_p4
  wire :l1clk_pm1
  wire :l1clk
  wire :dff_flush_b_scanin
  wire :dff_flush_b_scanout
  wire :local_flush_b
  wire :flush_b
  wire :pipe_flush_b
  wire :dff_flush_w_scanin
  wire :dff_flush_w_scanout
  wire :flush_w
  wire :dff_inst_m_scanin
  wire :dff_inst_m_scanout
  wire :bst_addr_m, width: 2
  wire :st_inst_vld_m
  wire :dff_ldst_fp_m_scanin
  wire :dff_ldst_fp_m_scanout
  wire :ldst_fp_m
  wire :bst_in_prog_m
  wire :st_sz_m, width: 2
  wire :std_inst_b
  wire :st_sz_b, width: 2
  wire :dff_ldst_sz_b_scanin
  wire :dff_ldst_sz_b_scanout
  wire :tidm_eq_tidb
  wire :tid_m, width: 3
  wire :tid_b, width: 3
  wire :dff_st_w_scanin
  wire :dff_st_w_scanout
  wire :casa_inst_w
  wire :st_lendian_b
  wire :lendian_pre_b
  wire :st_pre_le_m
  wire :block_store_lendian
  wire :std_le_m
  wire :st_le_if_ie_m
  wire :st_le_not_ie_m
  wire :dff_st_le_b_scanin
  wire :dff_st_le_b_scanout
  wire :stb_cam_hit_b
  wire :stb_cam_mhit_b
  wire :stb_ld_part_raw_b
  wire :stb_cam_hit_ptr_b, width: 3
  wire :dff_cam_hit_scanin
  wire :dff_cam_hit_scanout
  wire :tid_w, width: 3
  wire :stb_cam_hit_w
  wire :stb_cam_mhit_w
  wire :stb_ld_part_raw_w
  wire :stb_cam_hit_ptr_w, width: 3
  wire :full_raw_w
  wire :io_or_asi_load_w
  wire :thread_w, width: 8
  wire :thread_m, width: 8
  wire :mbi_run_local
  wire :dff_ram_wptr_vld_b_scanin
  wire :dff_ram_wptr_vld_b_scanout
  wire :stb_ram_wptr_vld_b
  wire :std_inst_w
  wire :dff_stb_wptr_vld_w_scanin
  wire :dff_stb_wptr_vld_w_scanout
  wire :unflushed_store_w
  wire :tid_e, width: 3
  wire :bst_in_prog_e
  wire :bst_tid, width: 3
  wire :dff_tid_m_scanin
  wire :dff_tid_m_scanout
  wire :dff_thread_b_scanin
  wire :dff_thread_b_scanout
  wire :thread_b, width: 8
  wire :stb_wptr, width: 3
  wire :cam_wptr_m, width: 3
  wire :st_pcx_rq_p2
  wire :st_asi_rq_p2
  wire :any_bst_req
  wire :stb_diag_rd_w
  wire :va_w, width: 3
  wire :st_rd_tid, width: 3
  wire :stb_rptr_pcx, width: 3
  wire :dff_cam_wptr_scanin
  wire :dff_cam_wptr_scanout
  wire :cam_wptr_b, width: 3
  wire :cam_wptr_w, width: 3
  wire :cam_wptr_w2, width: 3
  wire :cam_wptr_w3, width: 3
  wire :dff_ram_rptr_scanin
  wire :dff_ram_rptr_scanout
  wire :ram_rptr_d1, width: 3
  wire :stb_diag_rd_b_in
  wire :ram_rptr_vld_2
  wire :ram_rptr_d2, width: 3
  wire :stb_diag_rd_b
  wire :st_rd_thread, width: 8
  wire :asi_rq_vld, width: 8
  wire :asi_indet_block
  wire :asi_indet_sel_qual_p2
  wire :asi_indet_sel_p3
  wire :asi_rq_blocked_p1
  wire :pcx_rq_vld, width: 8
  wire :st_rq_vld_p1, width: 8
  wire :st_rq_sel_p2, width: 8
  wire :st_sel_p3, width: 8
  wire :st_rq_asi_p1, width: 8
  wire :dff_st_rq_p2_scanin
  wire :dff_st_rq_p2_scanout
  wire :st_rq_vld_p2, width: 8
  wire :st_rq_asi_p2, width: 8
  wire :asi_rq_blocked_p2
  wire :stb_hazard_p2
  wire :st_pcx_rq_p3
  wire :st_asi_rq_p3
  wire :st_lru8_scanin
  wire :st_lru8_scanout
  wire :st_lru_update_p3, width: 8
  wire :st_rq_sel_unqual_p2, width: 8
  wire :st_asi_unqual_p2
  wire :st_tid_p2, width: 3
  wire :asi_indet_sel_p2
  wire :dff_indet_temp_scanin
  wire :dff_indet_temp_scanout
  wire :asi_rq_blocked_p3
  wire :indet_block_req_p2
  wire :indet_block_req_p3
  wire :bst_sel, width: 8
  wire :dff_st_sel_p3_scanin
  wire :dff_st_sel_p3_scanout
  wire :st_rq_sel_p3, width: 8
  wire :st_atom_p3, width: 8
  wire :st_asi_fs_p3
  wire :asi_indet_in
  wire :dff_asi_indet_scanin
  wire :dff_asi_indet_scanout
  wire :dff_st_sel_p4_scanin
  wire :dff_st_sel_p4_scanout
  wire :st_sel_p4, width: 8
  wire :st_asi_sel_p4
  wire :st_pcx_sel_p4
  wire :st_sel_tid_p4, width: 3
  wire :bst_p2
  wire :pst_ie_p4
  wire :bmask_ie, width: 8
  wire :st_type_enc, width: 2
  wire :dff_cerer_scanin
  wire :dff_cerer_scanout
  wire :cerer_sbdpc
  wire :cerer_sbdpu
  wire :cerer_sbapp
  wire :cerer_sbdiou
  wire :sbdpc_err
  wire :st_err_flush
  wire :sbdpu_err
  wire :sbapp_err
  wire :sbdiou_err
  wire :kill_store_p4_
  wire :stb_priv, width: 2
  wire :dff_stb_err_scanin
  wire :dff_stb_err_scanout
  wire :fatal_err_cond_in, width: 8
  wire :fatal_err_cond, width: 8
  wire :dff_fatal_err_scanin
  wire :dff_fatal_err_scanout
  wire :dff_bst_addr_pipe_scanin
  wire :dff_bst_addr_pipe_scanout
  wire :bst_addr_b, width: 2
  wire :bst_addr0_in, width: 2
  wire :bst_addr0, width: 2
  wire :bst_addr1_in, width: 2
  wire :bst_addr1, width: 2
  wire :bst_addr2_in, width: 2
  wire :bst_addr2, width: 2
  wire :bst_addr3_in, width: 2
  wire :bst_addr3, width: 2
  wire :bst_addr4_in, width: 2
  wire :bst_addr4, width: 2
  wire :bst_addr5_in, width: 2
  wire :bst_addr5, width: 2
  wire :bst_addr6_in, width: 2
  wire :bst_addr6, width: 2
  wire :bst_addr7_in, width: 2
  wire :bst_addr7, width: 2
  wire :dff_bst_addr_scanin
  wire :dff_bst_addr_scanout
  wire :bst_lendian_in, width: 8
  wire :bst_lendian, width: 8
  wire :dff_bst_lendian_scanin
  wire :dff_bst_lendian_scanout
  wire :bst_busy_rst
  wire :bst_count, width: 3
  wire :bst_busy_in
  wire :bst_busy
  wire :dff_bst_busy_scanin
  wire :dff_bst_busy_scanout
  wire :bst_busy_out
  wire :bst_lru8_scanin
  wire :bst_lru8_scanout
  wire :bst_sel_unqual_p, width: 8
  wire :dff_bst_req_scanin
  wire :dff_bst_req_scanout
  wire :bst_sel_unqual, width: 8
  wire :frf_read_pending
  wire :block_store_thread, width: 8
  wire :bst_tid_in, width: 3
  wire :dff_bst_tid_scanin
  wire :dff_bst_tid_scanout
  wire :bst_in_prog_b
  wire :rmo_st_w
  wire :dff_rmo_st_w_scanin
  wire :dff_rmo_st_w_scanout
  wire :dff_bst_seq_scanin
  wire :dff_bst_seq_scanout
  wire :bst_p1
  wire :bst_p2_in
  wire :bst_p3
  wire :bst_count_in, width: 3
  wire :dff_bst_count_scanin
  wire :dff_bst_count_scanout
  wire :bst_err_p3
  wire :dff_bst_rd_err_scanin
  wire :dff_bst_rd_err_scanout
  wire :bst_err_p4
  wire :dff_std_seq_scanin
  wire :dff_std_seq_scanout
  wire :dff_praw_ctl_w_scanin
  wire :dff_praw_ctl_w_scanout
  wire :io_or_asi_load_b
  wire :asi_load_b
  wire :last_stb_wptr_w, width: 3
  wire :rawp_id_w, width: 3
  wire :rawp_id0, width: 3
  wire :rawp_id0_hold, width: 3
  wire :dff_rawp_id0_scanin
  wire :dff_rawp_id0_scanout
  wire :dec_rawp_id0, width: 8
  wire :rawp_id1, width: 3
  wire :rawp_id1_hold, width: 3
  wire :dff_rawp_id1_scanin
  wire :dff_rawp_id1_scanout
  wire :dec_rawp_id1, width: 8
  wire :rawp_id2, width: 3
  wire :rawp_id2_hold, width: 3
  wire :dff_rawp_id2_scanin
  wire :dff_rawp_id2_scanout
  wire :dec_rawp_id2, width: 8
  wire :rawp_id3, width: 3
  wire :rawp_id3_hold, width: 3
  wire :dff_rawp_id3_scanin
  wire :dff_rawp_id3_scanout
  wire :dec_rawp_id3, width: 8
  wire :rawp_id4, width: 3
  wire :rawp_id4_hold, width: 3
  wire :dff_rawp_id4_scanin
  wire :dff_rawp_id4_scanout
  wire :dec_rawp_id4, width: 8
  wire :rawp_id5, width: 3
  wire :rawp_id5_hold, width: 3
  wire :dff_rawp_id5_scanin
  wire :dff_rawp_id5_scanout
  wire :dec_rawp_id5, width: 8
  wire :rawp_id6, width: 3
  wire :rawp_id6_hold, width: 3
  wire :dff_rawp_id6_scanin
  wire :dff_rawp_id6_scanout
  wire :dec_rawp_id6, width: 8
  wire :rawp_id7, width: 3
  wire :rawp_id7_hold, width: 3
  wire :dff_rawp_id7_scanin
  wire :dff_rawp_id7_scanout
  wire :dec_rawp_id7, width: 8
  wire :priv_enc, width: 3
  wire :inv_addr_prty_m
  wire :inv_ecc_m
  wire :dff_error_inj_scanin
  wire :dff_error_inj_scanout
  wire :inv_addr_prty_b
  wire :inv_ecc_b
  wire :dff_bist_in_scanin
  wire :dff_bist_in_scanout
  wire :bist_scm_cmp_en
  wire :bist_srm_cmp_en
  wire :stb_cam_fail
  wire :stb_ram_fail
  wire :dff_bist_fail_scanin
  wire :dff_bist_fail_scanout
  wire :frf_read_out
  wire :frf_read_pending_in
  wire :dff_frf_read_scanin
  wire :dff_frf_read_scanout
  wire :spares_scanin
  wire :spares_scanout
  wire :unused, width: 3
  wire :indet_block_req_p4
  wire :vss
  wire :vdd
  wire :clkgen_l1en
  wire :dff_inst_m_din, width: 3
  wire :dff_inst_m_dout, width: 3
  wire :dff_ldst_sz_b_dout, width: 2
  wire :dff_st_w_din, width: 2
  wire :dff_st_w_dout, width: 2
  wire :dff_st_le_b_din, width: 2
  wire :dff_st_le_b_dout, width: 2
  wire :dff_cam_hit_din, width: 9
  wire :dff_cam_hit_dout, width: 9
  wire :dff_tid_m_din, width: 6
  wire :dff_tid_m_dout, width: 6
  wire :dff_thread_b_dout, width: 8
  wire :dff_cam_wptr_din, width: 12
  wire :dff_cam_wptr_dout, width: 12
  wire :dff_ram_rptr_din, width: 12
  wire :dff_ram_rptr_dout, width: 12
  wire :dff_st_rq_p2_din, width: 18
  wire :dff_st_rq_p2_dout, width: 18
  wire :st_lru8_select, width: 8
  wire :dff_indet_temp_din, width: 2
  wire :dff_indet_temp_dout, width: 2
  wire :dff_st_sel_p3_din, width: 11
  wire :dff_st_sel_p3_dout, width: 11
  wire :dff_st_sel_p4_din, width: 12
  wire :dff_st_sel_p4_dout, width: 12
  wire :dff_cerer_din, width: 4
  wire :dff_cerer_dout, width: 4
  wire :dff_stb_err_din, width: 10
  wire :dff_stb_err_dout, width: 10
  wire :dff_fatal_err_dout, width: 8
  wire :dff_bst_addr_pipe_din, width: 3
  wire :dff_bst_addr_pipe_dout, width: 3
  wire :dff_bst_addr_din, width: 16
  wire :dff_bst_addr_dout, width: 16
  wire :dff_bst_lendian_dout, width: 8
  wire :bst_lru8_select, width: 8
  wire :dff_bst_req_dout, width: 8
  wire :dff_bst_tid_dout, width: 3
  wire :dff_bst_seq_din, width: 3
  wire :dff_bst_seq_dout, width: 3
  wire :dff_bst_count_din, width: 6
  wire :dff_bst_count_dout, width: 6
  wire :dff_bst_rd_err_din, width: 2
  wire :dff_bst_rd_err_dout, width: 2
  wire :dff_std_seq_din, width: 2
  wire :dff_std_seq_dout, width: 2
  wire :dff_praw_ctl_w_din, width: 2
  wire :dff_praw_ctl_w_dout, width: 2
  wire :dff_rawp_id0_dout, width: 3
  wire :dff_rawp_id1_dout, width: 3
  wire :dff_rawp_id2_dout, width: 3
  wire :dff_rawp_id3_dout, width: 3
  wire :dff_rawp_id4_dout, width: 3
  wire :dff_rawp_id5_dout, width: 3
  wire :dff_rawp_id6_dout, width: 3
  wire :dff_rawp_id7_dout, width: 3
  wire :dff_error_inj_din, width: 2
  wire :dff_error_inj_dout, width: 2
  wire :dff_bist_in_din, width: 5
  wire :dff_bist_in_dout, width: 5
  wire :dff_bist_fail_din, width: 2
  wire :dff_bist_fail_dout, width: 2
  wire :dff_spares_din, width: 5
  wire :dff_spares_dout, width: 5
  wire :thread_w_0_0
  wire :thread_w_1_1
  wire :thread_w_2_2
  wire :thread_w_3_3
  wire :thread_w_4_4
  wire :thread_w_5_5
  wire :thread_w_6_6
  wire :thread_w_7_7
  wire :thread_m_0_0
  wire :thread_m_1_1
  wire :thread_m_2_2
  wire :thread_m_3_3
  wire :thread_m_4_4
  wire :thread_m_5_5
  wire :thread_m_6_6
  wire :thread_m_7_7
  wire :sbc_cam_wvld_m_0_0
  wire :sbc_cam_wvld_m_1_1
  wire :sbc_cam_wvld_m_2_2
  wire :sbc_cam_wvld_m_3_3
  wire :sbc_cam_wvld_m_4_4
  wire :sbc_cam_wvld_m_5_5
  wire :sbc_cam_wvld_m_6_6
  wire :sbc_cam_wvld_m_7_7
  wire :sbc_st_addr_new_0_0
  wire :sbc_st_addr_new_1_1
  wire :sbc_st_addr_new_2_2
  wire :sbc_st_addr_new_3_3
  wire :sbc_st_addr_new_4_4
  wire :sbc_st_addr_new_5_5
  wire :sbc_st_addr_new_6_6
  wire :sbc_st_addr_new_7_7
  wire :st_tid_p2_0_0
  wire :st_tid_p2_1_1
  wire :st_tid_p2_2_2
  wire :st_sel_tid_p4_0_0
  wire :st_sel_tid_p4_1_1
  wire :st_sel_tid_p4_2_2
  wire :sbc_pcx_addr_0_0
  wire :sbc_pcx_addr_1_1
  wire :sbc_pcx_addr_2_2
  wire :sbc_st_type_p4_0_0
  wire :sbc_st_type_p4_1_1
  wire :sbc_st_type_p4_2_2
  wire :stb_priv_0_0
  wire :stb_priv_1_1
  wire :bst_lendian_in_0_0
  wire :bst_lendian_in_1_1
  wire :bst_lendian_in_2_2
  wire :bst_lendian_in_3_3
  wire :bst_lendian_in_4_4
  wire :bst_lendian_in_5_5
  wire :bst_lendian_in_6_6
  wire :bst_lendian_in_7_7
  wire :block_store_thread_0_0
  wire :block_store_thread_1_1
  wire :block_store_thread_2_2
  wire :block_store_thread_3_3
  wire :block_store_thread_4_4
  wire :block_store_thread_5_5
  wire :block_store_thread_6_6
  wire :block_store_thread_7_7
  wire :lsu_block_store_tid_0_0
  wire :lsu_block_store_tid_1_1
  wire :lsu_block_store_tid_2_2
  wire :lsu_block_store_b_0_0
  wire :lsu_block_store_b_1_1
  wire :lsu_block_store_b_2_2
  wire :lsu_block_store_b_3_3
  wire :lsu_block_store_b_4_4
  wire :lsu_block_store_b_5_5
  wire :lsu_block_store_b_6_6
  wire :lsu_block_store_b_7_7
  wire :lsu_block_store_alloc_0_0
  wire :lsu_block_store_alloc_1_1
  wire :lsu_block_store_alloc_2_2
  wire :lsu_block_store_alloc_3_3
  wire :lsu_block_store_alloc_4_4
  wire :lsu_block_store_alloc_5_5
  wire :lsu_block_store_alloc_6_6
  wire :lsu_block_store_alloc_7_7
  wire :dec_rawp_id0_0_0
  wire :dec_rawp_id0_1_1
  wire :dec_rawp_id0_2_2
  wire :dec_rawp_id0_3_3
  wire :dec_rawp_id0_4_4
  wire :dec_rawp_id0_5_5
  wire :dec_rawp_id0_6_6
  wire :dec_rawp_id0_7_7
  wire :sbc_rawp_rst_0_0
  wire :sbc_rawp_rst_1_1
  wire :sbc_rawp_rst_2_2
  wire :sbc_rawp_rst_3_3
  wire :sbc_rawp_rst_4_4
  wire :sbc_rawp_rst_5_5
  wire :sbc_rawp_rst_6_6
  wire :sbc_rawp_rst_7_7
  wire :dec_rawp_id1_0_0
  wire :dec_rawp_id1_1_1
  wire :dec_rawp_id1_2_2
  wire :dec_rawp_id1_3_3
  wire :dec_rawp_id1_4_4
  wire :dec_rawp_id1_5_5
  wire :dec_rawp_id1_6_6
  wire :dec_rawp_id1_7_7
  wire :dec_rawp_id2_0_0
  wire :dec_rawp_id2_1_1
  wire :dec_rawp_id2_2_2
  wire :dec_rawp_id2_3_3
  wire :dec_rawp_id2_4_4
  wire :dec_rawp_id2_5_5
  wire :dec_rawp_id2_6_6
  wire :dec_rawp_id2_7_7
  wire :dec_rawp_id3_0_0
  wire :dec_rawp_id3_1_1
  wire :dec_rawp_id3_2_2
  wire :dec_rawp_id3_3_3
  wire :dec_rawp_id3_4_4
  wire :dec_rawp_id3_5_5
  wire :dec_rawp_id3_6_6
  wire :dec_rawp_id3_7_7
  wire :dec_rawp_id4_0_0
  wire :dec_rawp_id4_1_1
  wire :dec_rawp_id4_2_2
  wire :dec_rawp_id4_3_3
  wire :dec_rawp_id4_4_4
  wire :dec_rawp_id4_5_5
  wire :dec_rawp_id4_6_6
  wire :dec_rawp_id4_7_7
  wire :dec_rawp_id5_0_0
  wire :dec_rawp_id5_1_1
  wire :dec_rawp_id5_2_2
  wire :dec_rawp_id5_3_3
  wire :dec_rawp_id5_4_4
  wire :dec_rawp_id5_5_5
  wire :dec_rawp_id5_6_6
  wire :dec_rawp_id5_7_7
  wire :dec_rawp_id6_0_0
  wire :dec_rawp_id6_1_1
  wire :dec_rawp_id6_2_2
  wire :dec_rawp_id6_3_3
  wire :dec_rawp_id6_4_4
  wire :dec_rawp_id6_5_5
  wire :dec_rawp_id6_6_6
  wire :dec_rawp_id6_7_7
  wire :dec_rawp_id7_0_0
  wire :dec_rawp_id7_1_1
  wire :dec_rawp_id7_2_2
  wire :dec_rawp_id7_3_3
  wire :dec_rawp_id7_4_4
  wire :dec_rawp_id7_5_5
  wire :dec_rawp_id7_6_6
  wire :dec_rawp_id7_7_7
  wire :priv_enc_0_0
  wire :priv_enc_1_1

  instance :clkgen_stb, LsuSbcCtll1clkhdrCtlMacro
  port :l2clk => [:clkgen_stb, :l2clk]
  port :stb_clken => [:clkgen_stb, :l1en]
  port :pce_ov => [:clkgen_stb, :pce_ov]
  port :stop => [:clkgen_stb, :stop]
  port :se => [:clkgen_stb, :se]
  port [:clkgen_stb, :l1clk] => :l1clk_pm1

  instance :clkgen, LsuSbcCtll1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :dff_flush_b, LsuSbcCtlmsffCtlMacroWidth1
  port :dec_flush_lm => [:dff_flush_b, :din]
  port :l1clk => [:dff_flush_b, :l1clk]
  port :dff_flush_b_scanin => [:dff_flush_b, :scan_in]
  port :siclk => [:dff_flush_b, :siclk]
  port :soclk => [:dff_flush_b, :soclk]
  port [:dff_flush_b, :dout] => :local_flush_b
  port [:dff_flush_b, :scan_out] => :dff_flush_b_scanout

  instance :dff_flush_w, LsuSbcCtlmsffCtlMacroWidth1
  port :flush_b => [:dff_flush_w, :din]
  port :l1clk => [:dff_flush_w, :l1clk]
  port :dff_flush_w_scanin => [:dff_flush_w, :scan_in]
  port :siclk => [:dff_flush_w, :siclk]
  port :soclk => [:dff_flush_w, :soclk]
  port [:dff_flush_w, :dout] => :flush_w
  port [:dff_flush_w, :scan_out] => :dff_flush_w_scanout

  instance :dff_inst_m, LsuSbcCtlmsffCtlMacroWidth3
  port :dff_inst_m_din => [:dff_inst_m, :din]
  port :l1clk => [:dff_inst_m, :l1clk]
  port :dff_inst_m_scanin => [:dff_inst_m, :scan_in]
  port :siclk => [:dff_inst_m, :siclk]
  port :soclk => [:dff_inst_m, :soclk]
  port [:dff_inst_m, :dout] => :dff_inst_m_dout
  port [:dff_inst_m, :scan_out] => :dff_inst_m_scanout

  instance :dff_ldst_fp_m, LsuSbcCtlmsffCtlMacroWidth1
  port :dec_fpldst_inst_e => [:dff_ldst_fp_m, :din]
  port :l1clk => [:dff_ldst_fp_m, :l1clk]
  port :dff_ldst_fp_m_scanin => [:dff_ldst_fp_m, :scan_in]
  port :siclk => [:dff_ldst_fp_m, :siclk]
  port :soclk => [:dff_ldst_fp_m, :soclk]
  port [:dff_ldst_fp_m, :dout] => :ldst_fp_m
  port [:dff_ldst_fp_m, :scan_out] => :dff_ldst_fp_m_scanout

  instance :dff_ldst_sz_b, LsuSbcCtlmsffCtlMacroWidth2
  port :st_sz_m => [:dff_ldst_sz_b, :din]
  port :l1clk_pm1 => [:dff_ldst_sz_b, :l1clk]
  port :dff_ldst_sz_b_scanin => [:dff_ldst_sz_b, :scan_in]
  port :siclk => [:dff_ldst_sz_b, :siclk]
  port :soclk => [:dff_ldst_sz_b, :soclk]
  port [:dff_ldst_sz_b, :dout] => :dff_ldst_sz_b_dout
  port [:dff_ldst_sz_b, :scan_out] => :dff_ldst_sz_b_scanout

  instance :dff_st_w, LsuSbcCtlmsffCtlMacroWidth2
  port :dff_st_w_din => [:dff_st_w, :din]
  port :l1clk_pm1 => [:dff_st_w, :l1clk]
  port :dff_st_w_scanin => [:dff_st_w, :scan_in]
  port :siclk => [:dff_st_w, :siclk]
  port :soclk => [:dff_st_w, :soclk]
  port [:dff_st_w, :dout] => :dff_st_w_dout
  port [:dff_st_w, :scan_out] => :dff_st_w_scanout

  instance :dff_st_le_b, LsuSbcCtlmsffCtlMacroWidth2
  port :dff_st_le_b_din => [:dff_st_le_b, :din]
  port :l1clk_pm1 => [:dff_st_le_b, :l1clk]
  port :dff_st_le_b_scanin => [:dff_st_le_b, :scan_in]
  port :siclk => [:dff_st_le_b, :siclk]
  port :soclk => [:dff_st_le_b, :soclk]
  port [:dff_st_le_b, :dout] => :dff_st_le_b_dout
  port [:dff_st_le_b, :scan_out] => :dff_st_le_b_scanout

  instance :dff_cam_hit, LsuSbcCtlmsffCtlMacroWidth9
  port :dff_cam_hit_din => [:dff_cam_hit, :din]
  port :l1clk => [:dff_cam_hit, :l1clk]
  port :dff_cam_hit_scanin => [:dff_cam_hit, :scan_in]
  port :siclk => [:dff_cam_hit, :siclk]
  port :soclk => [:dff_cam_hit, :soclk]
  port [:dff_cam_hit, :dout] => :dff_cam_hit_dout
  port [:dff_cam_hit, :scan_out] => :dff_cam_hit_scanout

  instance :dff_ram_wptr_vld_b, LsuSbcCtlmsffCtlMacroWidth1
  port :stb_cam_wptr_vld_m => [:dff_ram_wptr_vld_b, :din]
  port :l1clk_pm1 => [:dff_ram_wptr_vld_b, :l1clk]
  port :dff_ram_wptr_vld_b_scanin => [:dff_ram_wptr_vld_b, :scan_in]
  port :siclk => [:dff_ram_wptr_vld_b, :siclk]
  port :soclk => [:dff_ram_wptr_vld_b, :soclk]
  port [:dff_ram_wptr_vld_b, :dout] => :stb_cam_wptr_vld_b
  port [:dff_ram_wptr_vld_b, :scan_out] => :dff_ram_wptr_vld_b_scanout

  instance :dff_stb_wptr_vld_w, LsuSbcCtlmsffCtlMacroWidth1
  port :stb_cam_wptr_vld_b => [:dff_stb_wptr_vld_w, :din]
  port :l1clk_pm1 => [:dff_stb_wptr_vld_w, :l1clk]
  port :dff_stb_wptr_vld_w_scanin => [:dff_stb_wptr_vld_w, :scan_in]
  port :siclk => [:dff_stb_wptr_vld_w, :siclk]
  port :soclk => [:dff_stb_wptr_vld_w, :soclk]
  port [:dff_stb_wptr_vld_w, :dout] => :stb_cam_wptr_vld_w
  port [:dff_stb_wptr_vld_w, :scan_out] => :dff_stb_wptr_vld_w_scanout

  instance :dff_tid_m, LsuSbcCtlmsffCtlMacroWidth6
  port :dff_tid_m_din => [:dff_tid_m, :din]
  port :l1clk => [:dff_tid_m, :l1clk]
  port :dff_tid_m_scanin => [:dff_tid_m, :scan_in]
  port :siclk => [:dff_tid_m, :siclk]
  port :soclk => [:dff_tid_m, :soclk]
  port [:dff_tid_m, :dout] => :dff_tid_m_dout
  port [:dff_tid_m, :scan_out] => :dff_tid_m_scanout

  instance :dff_thread_b, LsuSbcCtlmsffCtlMacroWidth8
  port :thread_m => [:dff_thread_b, :din]
  port :l1clk_pm1 => [:dff_thread_b, :l1clk]
  port :dff_thread_b_scanin => [:dff_thread_b, :scan_in]
  port :siclk => [:dff_thread_b, :siclk]
  port :soclk => [:dff_thread_b, :soclk]
  port [:dff_thread_b, :dout] => :dff_thread_b_dout
  port [:dff_thread_b, :scan_out] => :dff_thread_b_scanout

  instance :dff_cam_wptr, LsuSbcCtlmsffCtlMacroWidth12
  port :dff_cam_wptr_din => [:dff_cam_wptr, :din]
  port :l1clk => [:dff_cam_wptr, :l1clk]
  port :dff_cam_wptr_scanin => [:dff_cam_wptr, :scan_in]
  port :siclk => [:dff_cam_wptr, :siclk]
  port :soclk => [:dff_cam_wptr, :soclk]
  port [:dff_cam_wptr, :dout] => :dff_cam_wptr_dout
  port [:dff_cam_wptr, :scan_out] => :dff_cam_wptr_scanout

  instance :dff_ram_rptr, LsuSbcCtlmsffCtlMacroWidth12
  port :dff_ram_rptr_din => [:dff_ram_rptr, :din]
  port :l1clk => [:dff_ram_rptr, :l1clk]
  port :dff_ram_rptr_scanin => [:dff_ram_rptr, :scan_in]
  port :siclk => [:dff_ram_rptr, :siclk]
  port :soclk => [:dff_ram_rptr, :soclk]
  port [:dff_ram_rptr, :dout] => :dff_ram_rptr_dout
  port [:dff_ram_rptr, :scan_out] => :dff_ram_rptr_scanout

  instance :dff_st_rq_p2, LsuSbcCtlmsffCtlMacroWidth18
  port :dff_st_rq_p2_din => [:dff_st_rq_p2, :din]
  port :l1clk_pm1 => [:dff_st_rq_p2, :l1clk]
  port :dff_st_rq_p2_scanin => [:dff_st_rq_p2, :scan_in]
  port :siclk => [:dff_st_rq_p2, :siclk]
  port :soclk => [:dff_st_rq_p2, :soclk]
  port [:dff_st_rq_p2, :dout] => :dff_st_rq_p2_dout
  port [:dff_st_rq_p2, :scan_out] => :dff_st_rq_p2_scanout

  instance :st_lru8, LsuLru8Ctl
  port :l1clk_pm1 => [:st_lru8, :l1clk]
  port :st_lru8_scanin => [:st_lru8, :scan_in]
  port :spc_aclk => [:st_lru8, :spc_aclk]
  port :spc_bclk => [:st_lru8, :spc_bclk]
  port [:st_lru8, :scan_out] => :st_lru8_scanout
  port :st_rq_vld_p2 => [:st_lru8, :request]
  port :st_lru_update_p3 => [:st_lru8, :enable]
  port [:st_lru8, :select] => :st_lru8_select

  instance :dff_indet_temp, LsuSbcCtlmsffCtlMacroWidth2
  port :dff_indet_temp_din => [:dff_indet_temp, :din]
  port :l1clk_pm1 => [:dff_indet_temp, :l1clk]
  port :dff_indet_temp_scanin => [:dff_indet_temp, :scan_in]
  port :siclk => [:dff_indet_temp, :siclk]
  port :soclk => [:dff_indet_temp, :soclk]
  port [:dff_indet_temp, :dout] => :dff_indet_temp_dout
  port [:dff_indet_temp, :scan_out] => :dff_indet_temp_scanout

  instance :dff_st_sel_p3, LsuSbcCtlmsffCtlMacroWidth11
  port :dff_st_sel_p3_din => [:dff_st_sel_p3, :din]
  port :l1clk_pm1 => [:dff_st_sel_p3, :l1clk]
  port :dff_st_sel_p3_scanin => [:dff_st_sel_p3, :scan_in]
  port :siclk => [:dff_st_sel_p3, :siclk]
  port :soclk => [:dff_st_sel_p3, :soclk]
  port [:dff_st_sel_p3, :dout] => :dff_st_sel_p3_dout
  port [:dff_st_sel_p3, :scan_out] => :dff_st_sel_p3_scanout

  instance :dff_asi_indet, LsuSbcCtlmsffCtlMacroWidth1
  port :asi_indet_in => [:dff_asi_indet, :din]
  port :l1clk => [:dff_asi_indet, :l1clk]
  port :dff_asi_indet_scanin => [:dff_asi_indet, :scan_in]
  port :siclk => [:dff_asi_indet, :siclk]
  port :soclk => [:dff_asi_indet, :soclk]
  port [:dff_asi_indet, :dout] => :asi_indet_block
  port [:dff_asi_indet, :scan_out] => :dff_asi_indet_scanout

  instance :dff_st_sel_p4, LsuSbcCtlmsffCtlMacroWidth12
  port :dff_st_sel_p4_din => [:dff_st_sel_p4, :din]
  port :l1clk_pm1 => [:dff_st_sel_p4, :l1clk]
  port :dff_st_sel_p4_scanin => [:dff_st_sel_p4, :scan_in]
  port :siclk => [:dff_st_sel_p4, :siclk]
  port :soclk => [:dff_st_sel_p4, :soclk]
  port [:dff_st_sel_p4, :dout] => :dff_st_sel_p4_dout
  port [:dff_st_sel_p4, :scan_out] => :dff_st_sel_p4_scanout

  instance :dff_cerer, LsuSbcCtlmsffCtlMacroWidth4
  port :dff_cerer_din => [:dff_cerer, :din]
  port :l1clk_pm1 => [:dff_cerer, :l1clk]
  port :dff_cerer_scanin => [:dff_cerer, :scan_in]
  port :siclk => [:dff_cerer, :siclk]
  port :soclk => [:dff_cerer, :soclk]
  port [:dff_cerer, :dout] => :dff_cerer_dout
  port [:dff_cerer, :scan_out] => :dff_cerer_scanout

  instance :dff_stb_err, LsuSbcCtlmsffCtlMacroWidth10
  port :dff_stb_err_din => [:dff_stb_err, :din]
  port :l1clk => [:dff_stb_err, :l1clk]
  port :dff_stb_err_scanin => [:dff_stb_err, :scan_in]
  port :siclk => [:dff_stb_err, :siclk]
  port :soclk => [:dff_stb_err, :soclk]
  port [:dff_stb_err, :dout] => :dff_stb_err_dout
  port [:dff_stb_err, :scan_out] => :dff_stb_err_scanout

  instance :dff_fatal_err, LsuSbcCtlmsffCtlMacroWidth8
  port :fatal_err_cond_in => [:dff_fatal_err, :din]
  port :l1clk => [:dff_fatal_err, :l1clk]
  port :dff_fatal_err_scanin => [:dff_fatal_err, :scan_in]
  port :siclk => [:dff_fatal_err, :siclk]
  port :soclk => [:dff_fatal_err, :soclk]
  port [:dff_fatal_err, :dout] => :dff_fatal_err_dout
  port [:dff_fatal_err, :scan_out] => :dff_fatal_err_scanout

  instance :dff_bst_addr_pipe, LsuSbcCtlmsffCtlMacroWidth3
  port :dff_bst_addr_pipe_din => [:dff_bst_addr_pipe, :din]
  port :l1clk_pm1 => [:dff_bst_addr_pipe, :l1clk]
  port :dff_bst_addr_pipe_scanin => [:dff_bst_addr_pipe, :scan_in]
  port :siclk => [:dff_bst_addr_pipe, :siclk]
  port :soclk => [:dff_bst_addr_pipe, :soclk]
  port [:dff_bst_addr_pipe, :dout] => :dff_bst_addr_pipe_dout
  port [:dff_bst_addr_pipe, :scan_out] => :dff_bst_addr_pipe_scanout

  instance :dff_bst_addr, LsuSbcCtlmsffCtlMacroWidth16
  port :dff_bst_addr_din => [:dff_bst_addr, :din]
  port :l1clk_pm1 => [:dff_bst_addr, :l1clk]
  port :dff_bst_addr_scanin => [:dff_bst_addr, :scan_in]
  port :siclk => [:dff_bst_addr, :siclk]
  port :soclk => [:dff_bst_addr, :soclk]
  port [:dff_bst_addr, :dout] => :dff_bst_addr_dout
  port [:dff_bst_addr, :scan_out] => :dff_bst_addr_scanout

  instance :dff_bst_lendian, LsuSbcCtlmsffCtlMacroWidth8
  port :bst_lendian_in => [:dff_bst_lendian, :din]
  port :l1clk_pm1 => [:dff_bst_lendian, :l1clk]
  port :dff_bst_lendian_scanin => [:dff_bst_lendian, :scan_in]
  port :siclk => [:dff_bst_lendian, :siclk]
  port :soclk => [:dff_bst_lendian, :soclk]
  port [:dff_bst_lendian, :dout] => :dff_bst_lendian_dout
  port [:dff_bst_lendian, :scan_out] => :dff_bst_lendian_scanout

  instance :dff_bst_busy, LsuSbcCtlmsffCtlMacroWidth1
  port :bst_busy_in => [:dff_bst_busy, :din]
  port :l1clk => [:dff_bst_busy, :l1clk]
  port :dff_bst_busy_scanin => [:dff_bst_busy, :scan_in]
  port :siclk => [:dff_bst_busy, :siclk]
  port :soclk => [:dff_bst_busy, :soclk]
  port [:dff_bst_busy, :dout] => :bst_busy_out
  port [:dff_bst_busy, :scan_out] => :dff_bst_busy_scanout

  instance :bst_lru8, LsuLru8Ctl
  port :l1clk => [:bst_lru8, :l1clk]
  port :bst_lru8_scanin => [:bst_lru8, :scan_in]
  port :spc_aclk => [:bst_lru8, :spc_aclk]
  port :spc_bclk => [:bst_lru8, :spc_bclk]
  port [:bst_lru8, :scan_out] => :bst_lru8_scanout
  port :sbs_bst_req => [:bst_lru8, :request]
  port :bst_sel => [:bst_lru8, :enable]
  port [:bst_lru8, :select] => :bst_lru8_select

  instance :dff_bst_req, LsuSbcCtlmsffCtlMacroWidth8
  port :bst_sel_unqual_p => [:dff_bst_req, :din]
  port :l1clk => [:dff_bst_req, :l1clk]
  port :dff_bst_req_scanin => [:dff_bst_req, :scan_in]
  port :siclk => [:dff_bst_req, :siclk]
  port :soclk => [:dff_bst_req, :soclk]
  port [:dff_bst_req, :dout] => :dff_bst_req_dout
  port [:dff_bst_req, :scan_out] => :dff_bst_req_scanout

  instance :dff_bst_tid, LsuSbcCtlmsffCtlMacroWidth3
  port :bst_tid_in => [:dff_bst_tid, :din]
  port :l1clk => [:dff_bst_tid, :l1clk]
  port :dff_bst_tid_scanin => [:dff_bst_tid, :scan_in]
  port :siclk => [:dff_bst_tid, :siclk]
  port :soclk => [:dff_bst_tid, :soclk]
  port [:dff_bst_tid, :dout] => :dff_bst_tid_dout
  port [:dff_bst_tid, :scan_out] => :dff_bst_tid_scanout

  instance :dff_rmo_st_w, LsuSbcCtlmsffCtlMacroWidth1
  port :sbc_rmo_st_b => [:dff_rmo_st_w, :din]
  port :l1clk_pm1 => [:dff_rmo_st_w, :l1clk]
  port :dff_rmo_st_w_scanin => [:dff_rmo_st_w, :scan_in]
  port :siclk => [:dff_rmo_st_w, :siclk]
  port :soclk => [:dff_rmo_st_w, :soclk]
  port [:dff_rmo_st_w, :dout] => :rmo_st_w
  port [:dff_rmo_st_w, :scan_out] => :dff_rmo_st_w_scanout

  instance :dff_bst_seq, LsuSbcCtlmsffCtlMacroWidth3
  port :dff_bst_seq_din => [:dff_bst_seq, :din]
  port :l1clk => [:dff_bst_seq, :l1clk]
  port :dff_bst_seq_scanin => [:dff_bst_seq, :scan_in]
  port :siclk => [:dff_bst_seq, :siclk]
  port :soclk => [:dff_bst_seq, :soclk]
  port [:dff_bst_seq, :dout] => :dff_bst_seq_dout
  port [:dff_bst_seq, :scan_out] => :dff_bst_seq_scanout

  instance :dff_bst_count, LsuSbcCtlmsffCtlMacroWidth6
  port :dff_bst_count_din => [:dff_bst_count, :din]
  port :l1clk => [:dff_bst_count, :l1clk]
  port :dff_bst_count_scanin => [:dff_bst_count, :scan_in]
  port :siclk => [:dff_bst_count, :siclk]
  port :soclk => [:dff_bst_count, :soclk]
  port [:dff_bst_count, :dout] => :dff_bst_count_dout
  port [:dff_bst_count, :scan_out] => :dff_bst_count_scanout

  instance :dff_bst_rd_err, LsuSbcCtlmsffCtlMacroWidth2
  port :dff_bst_rd_err_din => [:dff_bst_rd_err, :din]
  port :l1clk => [:dff_bst_rd_err, :l1clk]
  port :dff_bst_rd_err_scanin => [:dff_bst_rd_err, :scan_in]
  port :siclk => [:dff_bst_rd_err, :siclk]
  port :soclk => [:dff_bst_rd_err, :soclk]
  port [:dff_bst_rd_err, :dout] => :dff_bst_rd_err_dout
  port [:dff_bst_rd_err, :scan_out] => :dff_bst_rd_err_scanout

  instance :dff_std_seq, LsuSbcCtlmsffCtlMacroWidth2
  port :dff_std_seq_din => [:dff_std_seq, :din]
  port :l1clk_pm1 => [:dff_std_seq, :l1clk]
  port :dff_std_seq_scanin => [:dff_std_seq, :scan_in]
  port :siclk => [:dff_std_seq, :siclk]
  port :soclk => [:dff_std_seq, :soclk]
  port [:dff_std_seq, :dout] => :dff_std_seq_dout
  port [:dff_std_seq, :scan_out] => :dff_std_seq_scanout

  instance :dff_praw_ctl_w, LsuSbcCtlmsffCtlMacroWidth2
  port :dff_praw_ctl_w_din => [:dff_praw_ctl_w, :din]
  port :l1clk => [:dff_praw_ctl_w, :l1clk]
  port :dff_praw_ctl_w_scanin => [:dff_praw_ctl_w, :scan_in]
  port :siclk => [:dff_praw_ctl_w, :siclk]
  port :soclk => [:dff_praw_ctl_w, :soclk]
  port [:dff_praw_ctl_w, :dout] => :dff_praw_ctl_w_dout
  port [:dff_praw_ctl_w, :scan_out] => :dff_praw_ctl_w_scanout

  instance :dff_rawp_id0, LsuSbcCtlmsffCtlMacroWidth3
  port :rawp_id0 => [:dff_rawp_id0, :din]
  port :l1clk => [:dff_rawp_id0, :l1clk]
  port :dff_rawp_id0_scanin => [:dff_rawp_id0, :scan_in]
  port :siclk => [:dff_rawp_id0, :siclk]
  port :soclk => [:dff_rawp_id0, :soclk]
  port [:dff_rawp_id0, :dout] => :dff_rawp_id0_dout
  port [:dff_rawp_id0, :scan_out] => :dff_rawp_id0_scanout

  instance :dff_rawp_id1, LsuSbcCtlmsffCtlMacroWidth3
  port :rawp_id1 => [:dff_rawp_id1, :din]
  port :l1clk => [:dff_rawp_id1, :l1clk]
  port :dff_rawp_id1_scanin => [:dff_rawp_id1, :scan_in]
  port :siclk => [:dff_rawp_id1, :siclk]
  port :soclk => [:dff_rawp_id1, :soclk]
  port [:dff_rawp_id1, :dout] => :dff_rawp_id1_dout
  port [:dff_rawp_id1, :scan_out] => :dff_rawp_id1_scanout

  instance :dff_rawp_id2, LsuSbcCtlmsffCtlMacroWidth3
  port :rawp_id2 => [:dff_rawp_id2, :din]
  port :l1clk => [:dff_rawp_id2, :l1clk]
  port :dff_rawp_id2_scanin => [:dff_rawp_id2, :scan_in]
  port :siclk => [:dff_rawp_id2, :siclk]
  port :soclk => [:dff_rawp_id2, :soclk]
  port [:dff_rawp_id2, :dout] => :dff_rawp_id2_dout
  port [:dff_rawp_id2, :scan_out] => :dff_rawp_id2_scanout

  instance :dff_rawp_id3, LsuSbcCtlmsffCtlMacroWidth3
  port :rawp_id3 => [:dff_rawp_id3, :din]
  port :l1clk => [:dff_rawp_id3, :l1clk]
  port :dff_rawp_id3_scanin => [:dff_rawp_id3, :scan_in]
  port :siclk => [:dff_rawp_id3, :siclk]
  port :soclk => [:dff_rawp_id3, :soclk]
  port [:dff_rawp_id3, :dout] => :dff_rawp_id3_dout
  port [:dff_rawp_id3, :scan_out] => :dff_rawp_id3_scanout

  instance :dff_rawp_id4, LsuSbcCtlmsffCtlMacroWidth3
  port :rawp_id4 => [:dff_rawp_id4, :din]
  port :l1clk => [:dff_rawp_id4, :l1clk]
  port :dff_rawp_id4_scanin => [:dff_rawp_id4, :scan_in]
  port :siclk => [:dff_rawp_id4, :siclk]
  port :soclk => [:dff_rawp_id4, :soclk]
  port [:dff_rawp_id4, :dout] => :dff_rawp_id4_dout
  port [:dff_rawp_id4, :scan_out] => :dff_rawp_id4_scanout

  instance :dff_rawp_id5, LsuSbcCtlmsffCtlMacroWidth3
  port :rawp_id5 => [:dff_rawp_id5, :din]
  port :l1clk => [:dff_rawp_id5, :l1clk]
  port :dff_rawp_id5_scanin => [:dff_rawp_id5, :scan_in]
  port :siclk => [:dff_rawp_id5, :siclk]
  port :soclk => [:dff_rawp_id5, :soclk]
  port [:dff_rawp_id5, :dout] => :dff_rawp_id5_dout
  port [:dff_rawp_id5, :scan_out] => :dff_rawp_id5_scanout

  instance :dff_rawp_id6, LsuSbcCtlmsffCtlMacroWidth3
  port :rawp_id6 => [:dff_rawp_id6, :din]
  port :l1clk => [:dff_rawp_id6, :l1clk]
  port :dff_rawp_id6_scanin => [:dff_rawp_id6, :scan_in]
  port :siclk => [:dff_rawp_id6, :siclk]
  port :soclk => [:dff_rawp_id6, :soclk]
  port [:dff_rawp_id6, :dout] => :dff_rawp_id6_dout
  port [:dff_rawp_id6, :scan_out] => :dff_rawp_id6_scanout

  instance :dff_rawp_id7, LsuSbcCtlmsffCtlMacroWidth3
  port :rawp_id7 => [:dff_rawp_id7, :din]
  port :l1clk => [:dff_rawp_id7, :l1clk]
  port :dff_rawp_id7_scanin => [:dff_rawp_id7, :scan_in]
  port :siclk => [:dff_rawp_id7, :siclk]
  port :soclk => [:dff_rawp_id7, :soclk]
  port [:dff_rawp_id7, :dout] => :dff_rawp_id7_dout
  port [:dff_rawp_id7, :scan_out] => :dff_rawp_id7_scanout

  instance :dff_error_inj, LsuSbcCtlmsffCtlMacroWidth2
  port :dff_error_inj_din => [:dff_error_inj, :din]
  port :l1clk_pm1 => [:dff_error_inj, :l1clk]
  port :dff_error_inj_scanin => [:dff_error_inj, :scan_in]
  port :siclk => [:dff_error_inj, :siclk]
  port :soclk => [:dff_error_inj, :soclk]
  port [:dff_error_inj, :dout] => :dff_error_inj_dout
  port [:dff_error_inj, :scan_out] => :dff_error_inj_scanout

  instance :dff_bist_in, LsuSbcCtlmsffCtlMacroWidth5
  port :dff_bist_in_din => [:dff_bist_in, :din]
  port :l1clk_pm1 => [:dff_bist_in, :l1clk]
  port :dff_bist_in_scanin => [:dff_bist_in, :scan_in]
  port :siclk => [:dff_bist_in, :siclk]
  port :soclk => [:dff_bist_in, :soclk]
  port [:dff_bist_in, :dout] => :dff_bist_in_dout
  port [:dff_bist_in, :scan_out] => :dff_bist_in_scanout

  instance :dff_bist_fail, LsuSbcCtlmsffCtlMacroWidth2
  port :dff_bist_fail_din => [:dff_bist_fail, :din]
  port :l1clk_pm1 => [:dff_bist_fail, :l1clk]
  port :dff_bist_fail_scanin => [:dff_bist_fail, :scan_in]
  port :siclk => [:dff_bist_fail, :siclk]
  port :soclk => [:dff_bist_fail, :soclk]
  port [:dff_bist_fail, :dout] => :dff_bist_fail_dout
  port [:dff_bist_fail, :scan_out] => :dff_bist_fail_scanout

  instance :dff_frf_read, LsuSbcCtlmsffCtlMacroWidth1
  port :frf_read_pending_in => [:dff_frf_read, :din]
  port :l1clk => [:dff_frf_read, :l1clk]
  port :dff_frf_read_scanin => [:dff_frf_read, :scan_in]
  port :siclk => [:dff_frf_read, :siclk]
  port :soclk => [:dff_frf_read, :soclk]
  port [:dff_frf_read, :dout] => :frf_read_pending
  port [:dff_frf_read, :scan_out] => :dff_frf_read_scanout

  instance :dff_spares, LsuSbcCtlmsffCtlMacroScanreverse1Width5
  port :dff_spares_din => [:dff_spares, :din]
  port :l1clk => [:dff_spares, :l1clk]
  port :spares_scanin => [:dff_spares, :scan_in]
  port :siclk => [:dff_spares, :siclk]
  port :soclk => [:dff_spares, :soclk]
  port [:dff_spares, :dout] => :dff_spares_dout
  port [:dff_spares, :scan_out] => :spares_scanout

  behavior do
    se <= tcu_scan_en
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    _stb_clken_1 = (((((stb_cam_wptr_vld_m | stb_cam_wptr_vld_b) | stb_cam_wptr_vld_w) | st_rq_p1) | st_rq_p2) | st_rq_p3)
    stb_clken <= (((_stb_clken_1 | st_rq_p4) | mbi_run) | (~lsu_lsu_pmen))
    flush_b <= (((tlu_flush_lsu_b | dec_flush_lb) | local_flush_b) | dcc_exception_flush_b)
    pipe_flush_b <= (dec_flush_lb | local_flush_b)
    sbc_st_int_sel_m <= (~(ldst_fp_m | bst_in_prog_m))
    st_sz_m <= (mux((dcc_casa_inst_b | std_inst_b), st_sz_b, dcc_ldst_sz_m) | bst_in_prog_m.replicate(2))
    sbc_st_sz_m <= st_sz_m
    tidm_eq_tidb <= ((tid_m == tid_b) & stb_cam_wptr_vld_b)
    st_lendian_b <= (lendian_pre_b ^ (sbc_tte_vld_b & tlb_tte_ie_b))
    st_pre_le_m <= (((dcc_casa_inst_b & st_lendian_b) | (bst_in_prog_m & block_store_lendian)) | (st_inst_vld_m & dcc_lendian_pre_m))
    std_le_m <= (std_inst_b & st_lendian_b)
    st_le_if_ie_m <= ((dcc_tte_vld_m & (~st_pre_le_m)) | ((~dcc_tte_vld_m) & st_pre_le_m))
    st_le_not_ie_m <= ((dcc_tte_vld_m & st_pre_le_m) | ((~dcc_tte_vld_m) & st_pre_le_m))
    sbc_std_le_m <= std_le_m
    sbc_st_le_if_ie_m <= st_le_if_ie_m
    sbc_st_le_not_ie_m <= st_le_not_ie_m
    stb_cam_hit_b <= (stb_cam_hit & (~lbist_run))
    stb_cam_mhit_b <= (stb_cam_mhit & (~lbist_run))
    stb_ld_part_raw_b <= (stb_ld_part_raw & (~lbist_run))
    stb_cam_hit_ptr_b <= (stb_cam_hit_ptr & (~lbist_run).replicate(3))
    lsu_mbi_scm_hit <= stb_cam_hit_w
    lsu_mbi_scm_mhit <= stb_cam_mhit_w
    lsu_mbi_scm_hit_ptr <= stb_cam_hit_ptr_w
    lsu_mbi_scm_praw <= stb_ld_part_raw_w
    full_raw_w <= (stb_cam_hit_w & (~(((stb_cam_mhit_w | stb_ld_part_raw_w) | io_or_asi_load_w) | flush_w)))
    _sbc_cam_line_en_m_2 = (((thread_m_0_0.replicate(8) & sbs0_state_vld) | (thread_m_1_1.replicate(8) & sbs1_state_vld)) | (thread_m_2_2.replicate(8) & sbs2_state_vld))
    _sbc_cam_line_en_m_3 = ((_sbc_cam_line_en_m_2 | (thread_m_3_3.replicate(8) & sbs3_state_vld)) | (thread_m_4_4.replicate(8) & sbs4_state_vld))
    _sbc_cam_line_en_m_4 = ((_sbc_cam_line_en_m_3 | (thread_m_5_5.replicate(8) & sbs5_state_vld)) | (thread_m_6_6.replicate(8) & sbs6_state_vld))
    sbc_cam_line_en_m <= ((_sbc_cam_line_en_m_4 | (thread_m_7_7.replicate(8) & sbs7_state_vld)) | mbi_run_local.replicate(8))
    stb_cam_wptr_vld_m <= ((st_inst_vld_m | bst_in_prog_m) & (~mbi_run_local))
    sbc_cam_wptr_vld_m <= mux(mbi_run_local, mbi_stb_cam_write_en, (stb_cam_wptr_vld_m & (~(dcc_sync_pipe_w & (tid_m == tid_w)))))
    stb_ram_wptr_vld_b <= (stb_cam_wptr_vld_b & (~(dcc_sync_pipe_w & (tid_b == tid_w))))
    sbc_ram_wptr_vld_b <= mux(mbi_run_local, mbi_stb_ram_write_en, ((stb_ram_wptr_vld_b | std_inst_w) | casa_inst_w))
    unflushed_store_w <= (stb_cam_wptr_vld_w & (~flush_w))
    tid_e <= mux(bst_in_prog_e, bst_tid, dcc_tid_e)
    sbc_tid_m <= tid_m
    sbc_thread_b <= thread_b
    _stb_wptr_5 = (((thread_m_0_0.replicate(3) & sbs0_stb_wptr_m) | (thread_m_1_1.replicate(3) & sbs1_stb_wptr_m)) | (thread_m_2_2.replicate(3) & sbs2_stb_wptr_m))
    _stb_wptr_6 = ((_stb_wptr_5 | (thread_m_3_3.replicate(3) & sbs3_stb_wptr_m)) | (thread_m_4_4.replicate(3) & sbs4_stb_wptr_m))
    _stb_wptr_7 = ((_stb_wptr_6 | (thread_m_5_5.replicate(3) & sbs5_stb_wptr_m)) | (thread_m_6_6.replicate(3) & sbs6_stb_wptr_m))
    stb_wptr <= (_stb_wptr_7 | (thread_m_7_7.replicate(3) & sbs7_stb_wptr_m))
    cam_wptr_m <= stb_wptr
    sbc_cam_rptr_vld <= mux(mbi_run_local, mbi_stb_cam_read_en, (((st_pcx_rq_p2 | st_asi_rq_p2) | any_bst_req) | stb_diag_rd_w))
    _sbc_cam_rwptr_8 = ((stb_cam_wptr_vld_m.replicate(6) & cat(tid_m, cam_wptr_m)) | (stb_diag_rd_w.replicate(6) & cat(tid_w, va_w)))
    _sbc_cam_rwptr_9 = (_sbc_cam_rwptr_8 | ((~(stb_cam_wptr_vld_m | stb_diag_rd_w)).replicate(6) & cat(st_rd_tid, stb_rptr_pcx)))
    sbc_cam_rwptr <= mux(mbi_run_local, mbi_addr, _sbc_cam_rwptr_9)
    sbc_cam_tid <= mux(mbi_run_local, mbi_addr[5..3], tid_m)
    sbc_diag_wptr_w3 <= cam_wptr_w3
    sbc_ram_wptr <= mux(mbi_run_local, mbi_addr, mux((std_inst_w | casa_inst_w), cat(tid_w, cam_wptr_w), cat(tid_b, cam_wptr_b)))
    sbc_ram_rptr_vld <= mux(mbi_run_local, mbi_stb_ram_read_en, ((((st_pcx_rq_p2 | st_asi_rq_p2) | full_raw_w) | any_bst_req) | stb_diag_rd_w))
    _sbc_ram_rptr_10 = mux(full_raw_w, cat(tid_w, stb_cam_hit_ptr_w), mux(stb_diag_rd_w, cat(tid_w, va_w), cat(st_rd_tid, stb_rptr_pcx)))
    sbc_ram_rptr <= mux(mbi_run_local, mbi_addr, _sbc_ram_rptr_10)
    stb_diag_rd_b_in <= (stb_diag_rd_b & (~mbi_run_local))
    sbc_ramout_clken <= (ram_rptr_vld_2 | (~lsu_lsu_pmen))
    _stb_rptr_pcx_11 = ((st_rd_thread[0].replicate(3) & sbs0_stb_rptr) | (st_rd_thread[1].replicate(3) & sbs1_stb_rptr))
    _stb_rptr_pcx_12 = ((_stb_rptr_pcx_11 | (st_rd_thread[2].replicate(3) & sbs2_stb_rptr)) | (st_rd_thread[3].replicate(3) & sbs3_stb_rptr))
    _stb_rptr_pcx_13 = ((_stb_rptr_pcx_12 | (st_rd_thread[4].replicate(3) & sbs4_stb_rptr)) | (st_rd_thread[5].replicate(3) & sbs5_stb_rptr))
    stb_rptr_pcx <= ((_stb_rptr_pcx_13 | (st_rd_thread[6].replicate(3) & sbs6_stb_rptr)) | (st_rd_thread[7].replicate(3) & sbs7_stb_rptr))
    sbc_spd_clken <= (((stb_cam_wptr_vld_m | stb_cam_wptr_vld_b) | mbi_run_local) | (~lsu_lsu_pmen))
    _asi_rq_vld_14 = ((asi_indet_block | asi_indet_sel_qual_p2) | (asi_indet_sel_p3 & pic_st_asi_sel_p3)).replicate(8)
    asi_rq_vld <= (sbs_asi_rq_vld & (~(sbs_asi_indet_req & _asi_rq_vld_14)))
    asi_rq_blocked_p1 <= (reduce_or((sbs_asi_rq_vld & sbs_asi_indet_req)) & ((asi_indet_block | asi_indet_sel_qual_p2) | (asi_indet_sel_p3 & pic_st_asi_sel_p3)))
    st_rq_p1 <= (reduce_or(sbs_pcx_rq_vld) | reduce_or(sbs_asi_rq_vld))
    pcx_rq_vld <= (sbs_pcx_rq_vld & (~lsu_block_store_b))
    st_rq_vld_p1 <= (((pcx_rq_vld | asi_rq_vld) & (~st_rq_sel_p2)) & (~st_sel_p3))
    st_rq_asi_p1 <= ((asi_rq_vld & (~st_rq_sel_p2)) & (~st_sel_p3))
    _stb_hazard_p2_15 = (((((full_raw_w | any_bst_req) | stb_cam_wptr_vld_m) | std_inst_w) | casa_inst_w) | stb_diag_rd_w)
    stb_hazard_p2 <= ((_stb_hazard_p2_15 | st_pcx_rq_p3) | st_asi_rq_p3)
    st_rq_sel_p2 <= (st_rq_sel_unqual_p2 & (~stb_hazard_p2).replicate(8))
    st_asi_unqual_p2 <= reduce_or((st_rq_sel_unqual_p2 & st_rq_asi_p2))
    st_pcx_rq_p2 <= (((~st_asi_unqual_p2) & reduce_or(st_rq_vld_p2)) & (~stb_hazard_p2))
    st_asi_rq_p2 <= ((st_asi_unqual_p2 & reduce_or(st_rq_vld_p2)) & (~stb_hazard_p2))
    sbc_st_atomic_p2 <= reduce_or((st_rq_sel_p2 & sbs_atm_rq_vld))
    asi_indet_sel_p2 <= reduce_or((sbs_asi_indet_req & st_rq_sel_unqual_p2))
    asi_indet_sel_qual_p2 <= (asi_indet_sel_p2 & (~stb_hazard_p2))
    indet_block_req_p2 <= (asi_indet_sel_p3 & (~pic_st_asi_sel_p3))
    sbc_indet_block_p3 <= indet_block_req_p3
    st_rd_tid <= (st_tid_p2 | (any_bst_req.replicate(3) & lsu_block_store_tid))
    st_rd_thread <= (st_rq_sel_p2 | bst_sel)
    sbc_st_rq_p2 <= (st_pcx_rq_p2 | st_asi_rq_p2)
    st_atom_p3 <= (st_rq_sel_p3 & sbs_atm_rq_vld)
    sbc_st_atom_p3 <= (st_atom_p3 & pic_st_pcx_sel_p3.replicate(8))
    sbc_asi_rq_p3 <= st_asi_rq_p3
    sbc_pcx_rq_p3 <= st_pcx_rq_p3
    st_sel_p3 <= (st_rq_sel_p3 & (pic_st_pcx_sel_p3 | pic_st_asi_sel_p3).replicate(8))
    sbc_st_sel_p3 <= st_rq_sel_p3
    st_lru_update_p3 <= (st_sel_p3 & (~asi_rq_blocked_p3).replicate(8))
    _st_asi_fs_p3_16 = (((st_sel_p3[0] & sbs_state_asi_rngf[0]) | (st_sel_p3[1] & sbs_state_asi_rngf[1])) | (st_sel_p3[2] & sbs_state_asi_rngf[2]))
    _st_asi_fs_p3_17 = ((_st_asi_fs_p3_16 | (st_sel_p3[3] & sbs_state_asi_rngf[3])) | (st_sel_p3[4] & sbs_state_asi_rngf[4]))
    _st_asi_fs_p3_18 = ((_st_asi_fs_p3_17 | (st_sel_p3[5] & sbs_state_asi_rngf[5])) | (st_sel_p3[6] & sbs_state_asi_rngf[6]))
    st_asi_fs_p3 <= (_st_asi_fs_p3_18 | (st_sel_p3[7] & sbs_state_asi_rngf[7]))
    asi_indet_in <= ((asi_indet_sel_p3 & pic_st_asi_sel_p3) | (asi_indet_block & (~reduce_or(sbs_asi_indet_retire))))
    sbc_st_sel_tid_p4 <= mux(bst_p2, bst_tid, st_sel_tid_p4)
    pst_ie_p4 <= reduce_or(sbs_pcx_pst_ie_p4)
    bmask_ie <= cat(
      stb_cam_data[0], stb_cam_data[1], stb_cam_data[2], stb_cam_data[3], stb_cam_data[4],
      stb_cam_data[5], stb_cam_data[6], stb_cam_data[7]
    )
    sbc_pcx_bmask <= mux(pst_ie_p4, bmask_ie, stb_cam_data)
    sbc_pcx_rmo_st <= reduce_or(sbs_rmo_st_p4)
    sbc_pcx_blk_st <= reduce_or(sbs_blk_st_p4)
    _st_type_enc_19 = (((st_sel_p4[0].replicate(2) & sbs0_st_type) | (st_sel_p4[1].replicate(2) & sbs1_st_type)) | (st_sel_p4[2].replicate(2) & sbs2_st_type))
    _st_type_enc_20 = ((_st_type_enc_19 | (st_sel_p4[3].replicate(2) & sbs3_st_type)) | (st_sel_p4[4].replicate(2) & sbs4_st_type))
    _st_type_enc_21 = ((_st_type_enc_20 | (st_sel_p4[5].replicate(2) & sbs5_st_type)) | (st_sel_p4[6].replicate(2) & sbs6_st_type))
    st_type_enc <= (_st_type_enc_21 | (st_sel_p4[7].replicate(2) & sbs7_st_type))
    sbdpc_err <= ((((cerer_sbdpc & stb_cecc_err) & (~stb_uecc_err)) & (st_pcx_sel_p4 | st_asi_sel_p4)) & (~st_err_flush))
    sbdpu_err <= ((((cerer_sbdpu & stb_uecc_err) & st_pcx_sel_p4) & (~stb_cam_addr_b39)) & (~st_err_flush))
    sbapp_err <= (((cerer_sbapp & stb_cam_perr) & ((st_pcx_sel_p4 | st_asi_sel_p4) | bst_p2)) & (~st_err_flush))
    sbdiou_err <= (((cerer_sbdiou & stb_uecc_err) & ((st_pcx_sel_p4 & stb_cam_addr_b39) | st_asi_sel_p4)) & (~st_err_flush))
    kill_store_p4_ <= (~(((sbapp_err | sbdiou_err) | (st_asi_sel_p4 & sbdpu_err)) | st_err_flush))
    sbc_pid_kill_store_p4_ <= kill_store_p4_
    sbc_pic_kill_store_p4_ <= kill_store_p4_
    sbc_sbs_kill_store_p4_ <= kill_store_p4_
    sbc_force_inv <= sbdpu_err
    fatal_err_cond_in <= ((((~kill_store_p4_).replicate(8) & st_sel_p4) | fatal_err_cond) & (~sbs_stb_empty))
    st_err_flush <= reduce_or((fatal_err_cond & (st_sel_p4 | bst_sel)))
    bst_addr0_in <= mux((((sbc_blk_inst_b & stb_cam_wptr_vld_b) & thread_b[0]) & (~pipe_flush_b)), bst_addr_b, bst_addr0)
    bst_addr1_in <= mux((((sbc_blk_inst_b & stb_cam_wptr_vld_b) & thread_b[1]) & (~pipe_flush_b)), bst_addr_b, bst_addr1)
    bst_addr2_in <= mux((((sbc_blk_inst_b & stb_cam_wptr_vld_b) & thread_b[2]) & (~pipe_flush_b)), bst_addr_b, bst_addr2)
    bst_addr3_in <= mux((((sbc_blk_inst_b & stb_cam_wptr_vld_b) & thread_b[3]) & (~pipe_flush_b)), bst_addr_b, bst_addr3)
    bst_addr4_in <= mux((((sbc_blk_inst_b & stb_cam_wptr_vld_b) & thread_b[4]) & (~pipe_flush_b)), bst_addr_b, bst_addr4)
    bst_addr5_in <= mux((((sbc_blk_inst_b & stb_cam_wptr_vld_b) & thread_b[5]) & (~pipe_flush_b)), bst_addr_b, bst_addr5)
    bst_addr6_in <= mux((((sbc_blk_inst_b & stb_cam_wptr_vld_b) & thread_b[6]) & (~pipe_flush_b)), bst_addr_b, bst_addr6)
    bst_addr7_in <= mux((((sbc_blk_inst_b & stb_cam_wptr_vld_b) & thread_b[7]) & (~pipe_flush_b)), bst_addr_b, bst_addr7)
    _block_store_lendian_22 = (((bst_tid == lit(0, width: 3)) & bst_lendian[0]) | ((bst_tid == lit(1, width: 3)) & bst_lendian[1]))
    _block_store_lendian_23 = ((_block_store_lendian_22 | ((bst_tid == lit(2, width: 3)) & bst_lendian[2])) | ((bst_tid == lit(3, width: 3)) & bst_lendian[3]))
    _block_store_lendian_24 = ((_block_store_lendian_23 | ((bst_tid == lit(4, width: 3)) & bst_lendian[4])) | ((bst_tid == lit(5, width: 3)) & bst_lendian[5]))
    block_store_lendian <= ((_block_store_lendian_24 | ((bst_tid == lit(6, width: 3)) & bst_lendian[6])) | ((bst_tid == lit(7, width: 3)) & bst_lendian[7]))
    bst_busy_rst <= reduce_and(bst_count)
    bst_busy_in <= (reduce_or(bst_sel) | (bst_busy & (~bst_busy_rst)))
    bst_busy <= (bst_busy_out & (~(bst_p2 & dcc_stb_diag_rd_m)))
    _bst_sel_25 = (~((((bst_busy | st_inst_vld_m) | stb_diag_rd_w) | full_raw_w) | frf_read_pending)).replicate(8)
    bst_sel <= ((bst_sel_unqual & (~fatal_err_cond)) & _bst_sel_25)
    sbc_bst_sel <= ((bst_p2 & (~dcc_stb_diag_rd_m)).replicate(8) & block_store_thread)
    any_bst_req <= reduce_or(bst_sel)
    bst_tid_in <= mux(lsu_block_store_stall, lsu_block_store_tid, bst_tid)
    sbc_rmo_st_b <= (((dcc_binit_st_b & (~(tlb_pgnum_b39 & (~tlb_cam_mhit)))) | bst_in_prog_b) | (rmo_st_w & std_inst_w))
    lsu_block_store_stall <= reduce_or(bst_sel)
    _lsu_block_store_rd_26 = (((bst_sel_unqual[0].replicate(2) & bst_addr0) | (bst_sel_unqual[1].replicate(2) & bst_addr1)) | (bst_sel_unqual[2].replicate(2) & bst_addr2))
    _lsu_block_store_rd_27 = ((_lsu_block_store_rd_26 | (bst_sel_unqual[3].replicate(2) & bst_addr3)) | (bst_sel_unqual[4].replicate(2) & bst_addr4))
    _lsu_block_store_rd_28 = ((_lsu_block_store_rd_27 | (bst_sel_unqual[5].replicate(2) & bst_addr5)) | (bst_sel_unqual[6].replicate(2) & bst_addr6))
    lsu_block_store_rd <= (_lsu_block_store_rd_28 | (bst_sel_unqual[7].replicate(2) & bst_addr7))
    bst_p2_in <= (bst_p2 & (~dcc_stb_diag_rd_m))
    sbc_load_bst_addr <= bst_p2
    bst_count_in <= (bst_count + cat(lit(0, width: 2), bst_in_prog_m)).resize(3)
    bst_in_prog_e <= (bst_p3 | reduce_or(bst_count_in))
    sbc_bst_in_prog_m <= bst_in_prog_m
    sbc_bst_in_prog_b <= bst_in_prog_b
    sbc_bst_offset <= bst_count
    sbc_fgu_ecc_b <= fgu_fst_ecc_error_fx2
    bst_err_p3 <= (lsu_sbapp_err_g & bst_p3)
    sbc_twocycle_inst_w <= (std_inst_w | casa_inst_w)
    io_or_asi_load_b <= (asi_load_b | (tlb_pgnum_b39 & (~tlb_cam_mhit)))
    last_stb_wptr_w <= (cam_wptr_w - lit(1, width: 3))
    rawp_id_w <= mux(((stb_cam_mhit_w | io_or_asi_load_w) | stb_diag_rd_w), last_stb_wptr_w, stb_cam_hit_ptr_w)
    rawp_id0 <= mux((lmc_ld_inst_w & thread_w_0_0), rawp_id_w, rawp_id0_hold)
    rawp_id1 <= mux((lmc_ld_inst_w & thread_w_1_1), rawp_id_w, rawp_id1_hold)
    rawp_id2 <= mux((lmc_ld_inst_w & thread_w_2_2), rawp_id_w, rawp_id2_hold)
    rawp_id3 <= mux((lmc_ld_inst_w & thread_w_3_3), rawp_id_w, rawp_id3_hold)
    rawp_id4 <= mux((lmc_ld_inst_w & thread_w_4_4), rawp_id_w, rawp_id4_hold)
    rawp_id5 <= mux((lmc_ld_inst_w & thread_w_5_5), rawp_id_w, rawp_id5_hold)
    rawp_id6 <= mux((lmc_ld_inst_w & thread_w_6_6), rawp_id_w, rawp_id6_hold)
    rawp_id7 <= mux((lmc_ld_inst_w & thread_w_7_7), rawp_id_w, rawp_id7_hold)
    sbc_st_pcx_nc <= sbc_st_type_p4_1_1
    sbc_stb_ctl_data <= mux(mbi_run_local, mbi_wdata, priv_enc)
    inv_addr_prty_m <= ((lsu_asi_error_inject_b31 & lsu_asi_error_inject_b19) & (~dcc_wr_error_inj_m))
    inv_ecc_m <= ((lsu_asi_error_inject_b31 & lsu_asi_error_inject_b17) & (~dcc_wr_error_inj_m))
    sbc_inv_addr_prty <= inv_addr_prty_b
    sbc_inv_ecc <= (inv_ecc_b.replicate(7) & lsu_asi_error_inject)
    sbc_mbi_run <= mbi_run_local
    stb_cam_fail <= (bist_scm_cmp_en & ((((~sed_bist_cmp_0) | (~sed_bist_cmp_1)) | (~sed_bist_cmp_2)) | (~sed_bist_cmp_3)))
    stb_ram_fail <= (bist_srm_cmp_en & ((((~sed_bist_cmp_0) | (~sed_bist_cmp_1)) | (~sed_bist_cmp_2)) | (~sed_bist_cmp_3)))
    frf_read_out <= (((pic_asi_sel_p4 & (~st_asi_sel_p4)) & (lmd_asi_type == lit(0, width: 2))) & (lmd_asi_asi == lit(73, width: 8)))
    frf_read_pending_in <= (frf_read_out | (frf_read_pending & (~lmc_asi_indet_retire)))
    lsu_frf_read_pending <= frf_read_pending
    dff_flush_b_scanin <= scan_in
    dff_flush_w_scanin <= dff_flush_b_scanout
    dff_inst_m_scanin <= dff_flush_w_scanout
    dff_ldst_fp_m_scanin <= dff_inst_m_scanout
    dff_ldst_sz_b_scanin <= dff_ldst_fp_m_scanout
    dff_st_w_scanin <= dff_ldst_sz_b_scanout
    dff_st_le_b_scanin <= dff_st_w_scanout
    dff_cam_hit_scanin <= dff_st_le_b_scanout
    dff_ram_wptr_vld_b_scanin <= dff_cam_hit_scanout
    dff_stb_wptr_vld_w_scanin <= dff_ram_wptr_vld_b_scanout
    dff_tid_m_scanin <= dff_stb_wptr_vld_w_scanout
    dff_thread_b_scanin <= dff_tid_m_scanout
    dff_cam_wptr_scanin <= dff_thread_b_scanout
    dff_ram_rptr_scanin <= dff_cam_wptr_scanout
    dff_st_rq_p2_scanin <= dff_ram_rptr_scanout
    st_lru8_scanin <= dff_st_rq_p2_scanout
    dff_indet_temp_scanin <= st_lru8_scanout
    dff_st_sel_p3_scanin <= dff_indet_temp_scanout
    dff_asi_indet_scanin <= dff_st_sel_p3_scanout
    dff_st_sel_p4_scanin <= dff_asi_indet_scanout
    dff_cerer_scanin <= dff_st_sel_p4_scanout
    dff_stb_err_scanin <= dff_cerer_scanout
    dff_fatal_err_scanin <= dff_stb_err_scanout
    dff_bst_addr_pipe_scanin <= dff_fatal_err_scanout
    dff_bst_addr_scanin <= dff_bst_addr_pipe_scanout
    dff_bst_lendian_scanin <= dff_bst_addr_scanout
    dff_bst_busy_scanin <= dff_bst_lendian_scanout
    bst_lru8_scanin <= dff_bst_busy_scanout
    dff_bst_req_scanin <= bst_lru8_scanout
    dff_bst_tid_scanin <= dff_bst_req_scanout
    dff_rmo_st_w_scanin <= dff_bst_tid_scanout
    dff_bst_seq_scanin <= dff_rmo_st_w_scanout
    dff_bst_count_scanin <= dff_bst_seq_scanout
    dff_bst_rd_err_scanin <= dff_bst_count_scanout
    dff_std_seq_scanin <= dff_bst_rd_err_scanout
    dff_praw_ctl_w_scanin <= dff_std_seq_scanout
    dff_rawp_id0_scanin <= dff_praw_ctl_w_scanout
    dff_rawp_id1_scanin <= dff_rawp_id0_scanout
    dff_rawp_id2_scanin <= dff_rawp_id1_scanout
    dff_rawp_id3_scanin <= dff_rawp_id2_scanout
    dff_rawp_id4_scanin <= dff_rawp_id3_scanout
    dff_rawp_id5_scanin <= dff_rawp_id4_scanout
    dff_rawp_id6_scanin <= dff_rawp_id5_scanout
    dff_rawp_id7_scanin <= dff_rawp_id6_scanout
    dff_error_inj_scanin <= dff_rawp_id7_scanout
    dff_bist_in_scanin <= dff_error_inj_scanout
    dff_bist_fail_scanin <= dff_bist_in_scanout
    dff_frf_read_scanin <= dff_bist_fail_scanout
    spares_scanin <= dff_frf_read_scanout
    scan_out <= spares_scanout
    clkgen_l1en <= lit(1, width: 1)
    dff_inst_m_din <= cat(dec_frf_r2_addr_e, dec_st_inst_e)
    st_inst_vld_m <= dff_inst_m_dout[0]
    bst_addr_m <= dff_inst_m_dout[2..1]
    st_sz_b <= dff_ldst_sz_b_dout
    dff_st_w_din <= cat(tidm_eq_tidb, dcc_casa_inst_b)
    casa_inst_w <= dff_st_w_dout[0]
    sbc_tidb_eq_tidw <= dff_st_w_dout[1]
    dff_st_le_b_din <= cat(dcc_tte_vld_m, dcc_lendian_pre_m)
    lendian_pre_b <= dff_st_le_b_dout[0]
    sbc_tte_vld_b <= dff_st_le_b_dout[1]
    dff_cam_hit_din <= cat(tid_b, stb_cam_hit_b, stb_cam_mhit_b, stb_ld_part_raw_b, stb_cam_hit_ptr_b)
    stb_cam_hit_ptr_w <= dff_cam_hit_dout[2..0]
    stb_ld_part_raw_w <= dff_cam_hit_dout[3]
    stb_cam_mhit_w <= dff_cam_hit_dout[4]
    stb_cam_hit_w <= dff_cam_hit_dout[5]
    tid_w <= dff_cam_hit_dout[8..6]
    dff_tid_m_din <= cat(tid_e, tid_m)
    tid_b <= dff_tid_m_dout[2..0]
    tid_m <= dff_tid_m_dout[5..3]
    thread_b <= dff_thread_b_dout
    dff_cam_wptr_din <= cat(cam_wptr_m, cam_wptr_b, cam_wptr_w, cam_wptr_w2)
    cam_wptr_w3 <= dff_cam_wptr_dout[2..0]
    cam_wptr_w2 <= dff_cam_wptr_dout[5..3]
    cam_wptr_w <= dff_cam_wptr_dout[8..6]
    cam_wptr_b <= dff_cam_wptr_dout[11..9]
    dff_ram_rptr_din <= cat(
      sbc_ram_rptr_vld, sbc_ram_rptr[2..0], ram_rptr_d1, lsu_va_b, dcc_stb_diag_rd_m,
      stb_diag_rd_b_in
    )
    stb_diag_rd_w <= dff_ram_rptr_dout[0]
    stb_diag_rd_b <= dff_ram_rptr_dout[1]
    va_w <= dff_ram_rptr_dout[4..2]
    ram_rptr_d2 <= dff_ram_rptr_dout[7..5]
    ram_rptr_d1 <= dff_ram_rptr_dout[10..8]
    ram_rptr_vld_2 <= dff_ram_rptr_dout[11]
    dff_st_rq_p2_din <= cat(st_rq_p1, st_rq_vld_p1, st_rq_asi_p1, asi_rq_blocked_p1)
    asi_rq_blocked_p2 <= dff_st_rq_p2_dout[0]
    st_rq_asi_p2 <= dff_st_rq_p2_dout[8..1]
    st_rq_vld_p2 <= dff_st_rq_p2_dout[16..9]
    st_rq_p2 <= dff_st_rq_p2_dout[17]
    st_rq_sel_unqual_p2 <= st_lru8_select
    dff_indet_temp_din <= cat(asi_indet_sel_qual_p2, asi_rq_blocked_p2)
    asi_rq_blocked_p3 <= dff_indet_temp_dout[0]
    asi_indet_sel_p3 <= dff_indet_temp_dout[1]
    dff_st_sel_p3_din <= cat(st_rq_p2, st_rq_sel_p2, st_pcx_rq_p2, st_asi_rq_p2)
    st_asi_rq_p3 <= dff_st_sel_p3_dout[0]
    st_pcx_rq_p3 <= dff_st_sel_p3_dout[1]
    st_rq_sel_p3 <= dff_st_sel_p3_dout[9..2]
    st_rq_p3 <= dff_st_sel_p3_dout[10]
    dff_st_sel_p4_din <= cat(st_rq_p3, st_asi_fs_p3, st_sel_p3, pic_st_asi_sel_p3, pic_st_pcx_sel_p3)
    st_pcx_sel_p4 <= dff_st_sel_p4_dout[0]
    st_asi_sel_p4 <= dff_st_sel_p4_dout[1]
    st_sel_p4 <= dff_st_sel_p4_dout[9..2]
    sbc_st_asi_fs <= dff_st_sel_p4_dout[10]
    st_rq_p4 <= dff_st_sel_p4_dout[11]
    dff_cerer_din <= cat(tlu_cerer_sbdpc, tlu_cerer_sbdpu, tlu_cerer_sbapp, tlu_cerer_sbdiou)
    cerer_sbdiou <= dff_cerer_dout[0]
    cerer_sbapp <= dff_cerer_dout[1]
    cerer_sbdpu <= dff_cerer_dout[2]
    cerer_sbdpc <= dff_cerer_dout[3]
    dff_stb_err_din <= cat(sbdpc_err, sbdpu_err, sbapp_err, sbdiou_err, ram_rptr_d2, stb_priv, st_err_flush)
    lsu_stb_flush_g <= dff_stb_err_dout[0]
    lsu_stberr_priv_g <= dff_stb_err_dout[2..1]
    lsu_stberr_index_g <= dff_stb_err_dout[5..3]
    lsu_sbdiou_err_g <= dff_stb_err_dout[6]
    lsu_sbapp_err_g <= dff_stb_err_dout[7]
    lsu_sbdpu_err_g <= dff_stb_err_dout[8]
    lsu_sbdpc_err_g <= dff_stb_err_dout[9]
    fatal_err_cond <= dff_fatal_err_dout
    dff_bst_addr_pipe_din <= cat(bst_addr_m, dcc_blk_inst_m)
    sbc_blk_inst_b <= dff_bst_addr_pipe_dout[0]
    bst_addr_b <= dff_bst_addr_pipe_dout[2..1]
    dff_bst_addr_din <= cat(
      bst_addr7_in, bst_addr6_in, bst_addr5_in, bst_addr4_in, bst_addr3_in, bst_addr2_in,
      bst_addr1_in, bst_addr0_in
    )
    bst_addr0 <= dff_bst_addr_dout[1..0]
    bst_addr1 <= dff_bst_addr_dout[3..2]
    bst_addr2 <= dff_bst_addr_dout[5..4]
    bst_addr3 <= dff_bst_addr_dout[7..6]
    bst_addr4 <= dff_bst_addr_dout[9..8]
    bst_addr5 <= dff_bst_addr_dout[11..10]
    bst_addr6 <= dff_bst_addr_dout[13..12]
    bst_addr7 <= dff_bst_addr_dout[15..14]
    bst_lendian <= dff_bst_lendian_dout
    bst_sel_unqual_p <= bst_lru8_select
    bst_sel_unqual <= dff_bst_req_dout
    bst_tid <= dff_bst_tid_dout
    dff_bst_seq_din <= cat(any_bst_req, bst_p1, bst_p2_in)
    bst_p3 <= dff_bst_seq_dout[0]
    bst_p2 <= dff_bst_seq_dout[1]
    bst_p1 <= dff_bst_seq_dout[2]
    dff_bst_count_din <= cat(bst_count_in, bst_in_prog_e, bst_in_prog_e, bst_in_prog_m)
    bst_in_prog_b <= dff_bst_count_dout[0]
    lsu_block_store_m <= dff_bst_count_dout[1]
    bst_in_prog_m <= dff_bst_count_dout[2]
    bst_count <= dff_bst_count_dout[5..3]
    dff_bst_rd_err_din <= cat(bst_err_p3, bst_err_p4)
    sbc_bst_rd_err <= dff_bst_rd_err_dout[0]
    bst_err_p4 <= dff_bst_rd_err_dout[1]
    dff_std_seq_din <= cat(dcc_std_inst_m, std_inst_b)
    std_inst_w <= dff_std_seq_dout[0]
    std_inst_b <= dff_std_seq_dout[1]
    dff_praw_ctl_w_din <= cat(dcc_asi_load_m, io_or_asi_load_b)
    io_or_asi_load_w <= dff_praw_ctl_w_dout[0]
    asi_load_b <= dff_praw_ctl_w_dout[1]
    rawp_id0_hold <= dff_rawp_id0_dout
    rawp_id1_hold <= dff_rawp_id1_dout
    rawp_id2_hold <= dff_rawp_id2_dout
    rawp_id3_hold <= dff_rawp_id3_dout
    rawp_id4_hold <= dff_rawp_id4_dout
    rawp_id5_hold <= dff_rawp_id5_dout
    rawp_id6_hold <= dff_rawp_id6_dout
    rawp_id7_hold <= dff_rawp_id7_dout
    dff_error_inj_din <= cat(inv_addr_prty_m, inv_ecc_m)
    inv_ecc_b <= dff_error_inj_dout[0]
    inv_addr_prty_b <= dff_error_inj_dout[1]
    dff_bist_in_din <= cat(mbi_stb_cam_read_en, bist_scm_rd_1, mbi_stb_ram_read_en, bist_srm_rd_1, mbi_run)
    mbi_run_local <= dff_bist_in_dout[0]
    bist_srm_cmp_en <= dff_bist_in_dout[1]
    bist_srm_rd_1 <= dff_bist_in_dout[2]
    bist_scm_cmp_en <= dff_bist_in_dout[3]
    bist_scm_rd_1 <= dff_bist_in_dout[4]
    dff_bist_fail_din <= cat(stb_cam_fail, stb_ram_fail)
    lsu_mbi_stb_ram_fail <= dff_bist_fail_dout[0]
    lsu_mbi_stb_cam_fail <= dff_bist_fail_dout[1]
    dff_spares_din <= cat(lit(0, width: 3), indet_block_req_p2, indet_block_req_p3)
    indet_block_req_p4 <= dff_spares_dout[0]
    indet_block_req_p3 <= dff_spares_dout[1]
    unused <= dff_spares_dout[4..2]
    thread_w_0_0 <= (((~tid_w[2]) & (~tid_w[1])) & (~tid_w[0]))
    thread_w_1_1 <= (((~tid_w[2]) & (~tid_w[1])) & tid_w[0])
    thread_w_2_2 <= (((~tid_w[2]) & tid_w[1]) & (~tid_w[0]))
    thread_w_3_3 <= (((~tid_w[2]) & tid_w[1]) & tid_w[0])
    thread_w_4_4 <= ((tid_w[2] & (~tid_w[1])) & (~tid_w[0]))
    thread_w_5_5 <= ((tid_w[2] & (~tid_w[1])) & tid_w[0])
    thread_w_6_6 <= ((tid_w[2] & tid_w[1]) & (~tid_w[0]))
    thread_w_7_7 <= ((tid_w[2] & tid_w[1]) & tid_w[0])
    thread_w <= cat(
      thread_w_7_7, thread_w_6_6, thread_w_5_5, thread_w_4_4, thread_w_3_3, thread_w_2_2,
      thread_w_1_1, thread_w_0_0
    )
    thread_m_0_0 <= (((~tid_m[2]) & (~tid_m[1])) & (~tid_m[0]))
    thread_m_1_1 <= (((~tid_m[2]) & (~tid_m[1])) & tid_m[0])
    thread_m_2_2 <= (((~tid_m[2]) & tid_m[1]) & (~tid_m[0]))
    thread_m_3_3 <= (((~tid_m[2]) & tid_m[1]) & tid_m[0])
    thread_m_4_4 <= ((tid_m[2] & (~tid_m[1])) & (~tid_m[0]))
    thread_m_5_5 <= ((tid_m[2] & (~tid_m[1])) & tid_m[0])
    thread_m_6_6 <= ((tid_m[2] & tid_m[1]) & (~tid_m[0]))
    thread_m_7_7 <= ((tid_m[2] & tid_m[1]) & tid_m[0])
    thread_m <= cat(
      thread_m_7_7, thread_m_6_6, thread_m_5_5, thread_m_4_4, thread_m_3_3, thread_m_2_2,
      thread_m_1_1, thread_m_0_0
    )
    sbc_cam_wvld_m_0_0 <= (stb_cam_wptr_vld_m & thread_m_0_0)
    sbc_cam_wvld_m_1_1 <= (stb_cam_wptr_vld_m & thread_m_1_1)
    sbc_cam_wvld_m_2_2 <= (stb_cam_wptr_vld_m & thread_m_2_2)
    sbc_cam_wvld_m_3_3 <= (stb_cam_wptr_vld_m & thread_m_3_3)
    sbc_cam_wvld_m_4_4 <= (stb_cam_wptr_vld_m & thread_m_4_4)
    sbc_cam_wvld_m_5_5 <= (stb_cam_wptr_vld_m & thread_m_5_5)
    sbc_cam_wvld_m_6_6 <= (stb_cam_wptr_vld_m & thread_m_6_6)
    sbc_cam_wvld_m_7_7 <= (stb_cam_wptr_vld_m & thread_m_7_7)
    sbc_cam_wvld_m <= cat(
      sbc_cam_wvld_m_7_7, sbc_cam_wvld_m_6_6, sbc_cam_wvld_m_5_5, sbc_cam_wvld_m_4_4,
      sbc_cam_wvld_m_3_3, sbc_cam_wvld_m_2_2, sbc_cam_wvld_m_1_1, sbc_cam_wvld_m_0_0
    )
    sbc_st_addr_new_0_0 <= (unflushed_store_w & thread_w_0_0)
    sbc_st_addr_new_1_1 <= (unflushed_store_w & thread_w_1_1)
    sbc_st_addr_new_2_2 <= (unflushed_store_w & thread_w_2_2)
    sbc_st_addr_new_3_3 <= (unflushed_store_w & thread_w_3_3)
    sbc_st_addr_new_4_4 <= (unflushed_store_w & thread_w_4_4)
    sbc_st_addr_new_5_5 <= (unflushed_store_w & thread_w_5_5)
    sbc_st_addr_new_6_6 <= (unflushed_store_w & thread_w_6_6)
    sbc_st_addr_new_7_7 <= (unflushed_store_w & thread_w_7_7)
    sbc_st_addr_new <= cat(
      sbc_st_addr_new_7_7, sbc_st_addr_new_6_6, sbc_st_addr_new_5_5, sbc_st_addr_new_4_4,
      sbc_st_addr_new_3_3, sbc_st_addr_new_2_2, sbc_st_addr_new_1_1, sbc_st_addr_new_0_0
    )
    st_tid_p2_0_0 <= (((st_rq_sel_p2[1] | st_rq_sel_p2[3]) | st_rq_sel_p2[5]) | st_rq_sel_p2[7])
    st_tid_p2_1_1 <= (((st_rq_sel_p2[2] | st_rq_sel_p2[3]) | st_rq_sel_p2[6]) | st_rq_sel_p2[7])
    st_tid_p2_2_2 <= (((st_rq_sel_p2[4] | st_rq_sel_p2[5]) | st_rq_sel_p2[6]) | st_rq_sel_p2[7])
    st_tid_p2 <= cat(st_tid_p2_2_2, st_tid_p2_1_1, st_tid_p2_0_0)
    st_sel_tid_p4_0_0 <= (((st_sel_p4[1] | st_sel_p4[3]) | st_sel_p4[5]) | st_sel_p4[7])
    st_sel_tid_p4_1_1 <= (((st_sel_p4[2] | st_sel_p4[3]) | st_sel_p4[6]) | st_sel_p4[7])
    st_sel_tid_p4_2_2 <= (((st_sel_p4[4] | st_sel_p4[5]) | st_sel_p4[6]) | st_sel_p4[7])
    st_sel_tid_p4 <= cat(st_sel_tid_p4_2_2, st_sel_tid_p4_1_1, st_sel_tid_p4_0_0)
    _sbc_pcx_addr_0_0_29 = ((((~stb_cam_data[7]) & stb_cam_data[6]) | ((~stb_cam_data[5]) & stb_cam_data[4])) | ((~stb_cam_data[3]) & stb_cam_data[2]))
    sbc_pcx_addr_0_0 <= (_sbc_pcx_addr_0_0_29 | ((~stb_cam_data[1]) & stb_cam_data[0]))
    _sbc_pcx_addr_1_1_30 = ((((~stb_cam_data[5]) & stb_cam_data[4]) | ((~stb_cam_data[1]) & stb_cam_data[0])) | ((~stb_cam_data[6]) & stb_cam_data[5]))
    sbc_pcx_addr_1_1 <= (_sbc_pcx_addr_1_1_30 | ((~stb_cam_data[2]) & stb_cam_data[1]))
    _sbc_pcx_addr_2_2_31 = ((((~stb_cam_data[0]) & stb_cam_data[2]) | ((~stb_cam_data[1]) & stb_cam_data[0])) | ((~stb_cam_data[2]) & stb_cam_data[1]))
    sbc_pcx_addr_2_2 <= (_sbc_pcx_addr_2_2_31 | ((~stb_cam_data[4]) & stb_cam_data[3]))
    sbc_pcx_addr <= cat(sbc_pcx_addr_2_2, sbc_pcx_addr_1_1, sbc_pcx_addr_0_0)
    sbc_st_type_p4_0_0 <= mux(st_pcx_sel_p4, ((~st_type_enc[0]) | st_type_enc[1]), st_type_enc[0])
    sbc_st_type_p4_1_1 <= mux(st_pcx_sel_p4, st_type_enc[0], st_type_enc[1])
    sbc_st_type_p4_2_2 <= (st_pcx_sel_p4 & st_type_enc[1])
    sbc_st_type_p4 <= cat(sbc_st_type_p4_2_2, sbc_st_type_p4_1_1, sbc_st_type_p4_0_0)
    stb_priv_0_0 <= (((stb_ram_ctl[2] & (~stb_ram_ctl[0])) | ((~stb_ram_ctl[2]) & stb_ram_ctl[0])) | stb_ram_ctl[1])
    stb_priv_1_1 <= (((stb_ram_ctl[1] & (~stb_ram_ctl[0])) | ((~stb_ram_ctl[1]) & stb_ram_ctl[0])) | stb_ram_ctl[2])
    stb_priv <= cat(stb_priv_1_1, stb_priv_0_0)
    bst_lendian_in_0_0 <= mux((((sbc_blk_inst_b & stb_cam_wptr_vld_b) & thread_b[0]) & (~pipe_flush_b)), st_lendian_b, bst_lendian[0])
    bst_lendian_in_1_1 <= mux((((sbc_blk_inst_b & stb_cam_wptr_vld_b) & thread_b[1]) & (~pipe_flush_b)), st_lendian_b, bst_lendian[1])
    bst_lendian_in_2_2 <= mux((((sbc_blk_inst_b & stb_cam_wptr_vld_b) & thread_b[2]) & (~pipe_flush_b)), st_lendian_b, bst_lendian[2])
    bst_lendian_in_3_3 <= mux((((sbc_blk_inst_b & stb_cam_wptr_vld_b) & thread_b[3]) & (~pipe_flush_b)), st_lendian_b, bst_lendian[3])
    bst_lendian_in_4_4 <= mux((((sbc_blk_inst_b & stb_cam_wptr_vld_b) & thread_b[4]) & (~pipe_flush_b)), st_lendian_b, bst_lendian[4])
    bst_lendian_in_5_5 <= mux((((sbc_blk_inst_b & stb_cam_wptr_vld_b) & thread_b[5]) & (~pipe_flush_b)), st_lendian_b, bst_lendian[5])
    bst_lendian_in_6_6 <= mux((((sbc_blk_inst_b & stb_cam_wptr_vld_b) & thread_b[6]) & (~pipe_flush_b)), st_lendian_b, bst_lendian[6])
    bst_lendian_in_7_7 <= mux((((sbc_blk_inst_b & stb_cam_wptr_vld_b) & thread_b[7]) & (~pipe_flush_b)), st_lendian_b, bst_lendian[7])
    bst_lendian_in <= cat(
      bst_lendian_in_7_7, bst_lendian_in_6_6, bst_lendian_in_5_5, bst_lendian_in_4_4,
      bst_lendian_in_3_3, bst_lendian_in_2_2, bst_lendian_in_1_1, bst_lendian_in_0_0
    )
    block_store_thread_0_0 <= (bst_tid == lit(0, width: 3))
    block_store_thread_1_1 <= (bst_tid == lit(1, width: 3))
    block_store_thread_2_2 <= (bst_tid == lit(2, width: 3))
    block_store_thread_3_3 <= (bst_tid == lit(3, width: 3))
    block_store_thread_4_4 <= (bst_tid == lit(4, width: 3))
    block_store_thread_5_5 <= (bst_tid == lit(5, width: 3))
    block_store_thread_6_6 <= (bst_tid == lit(6, width: 3))
    block_store_thread_7_7 <= (bst_tid == lit(7, width: 3))
    block_store_thread <= cat(
      block_store_thread_7_7, block_store_thread_6_6, block_store_thread_5_5, block_store_thread_4_4,
      block_store_thread_3_3, block_store_thread_2_2, block_store_thread_1_1, block_store_thread_0_0
    )
    lsu_block_store_tid_0_0 <= (((bst_sel_unqual[1] | bst_sel_unqual[3]) | bst_sel_unqual[5]) | bst_sel_unqual[7])
    lsu_block_store_tid_1_1 <= (((bst_sel_unqual[2] | bst_sel_unqual[3]) | bst_sel_unqual[6]) | bst_sel_unqual[7])
    lsu_block_store_tid_2_2 <= (((bst_sel_unqual[4] | bst_sel_unqual[5]) | bst_sel_unqual[6]) | bst_sel_unqual[7])
    lsu_block_store_tid <= cat(lsu_block_store_tid_2_2, lsu_block_store_tid_1_1, lsu_block_store_tid_0_0)
    lsu_block_store_b_0_0 <= (bst_in_prog_b & (bst_tid == lit(0, width: 3)))
    lsu_block_store_b_1_1 <= (bst_in_prog_b & (bst_tid == lit(1, width: 3)))
    lsu_block_store_b_2_2 <= (bst_in_prog_b & (bst_tid == lit(2, width: 3)))
    lsu_block_store_b_3_3 <= (bst_in_prog_b & (bst_tid == lit(3, width: 3)))
    lsu_block_store_b_4_4 <= (bst_in_prog_b & (bst_tid == lit(4, width: 3)))
    lsu_block_store_b_5_5 <= (bst_in_prog_b & (bst_tid == lit(5, width: 3)))
    lsu_block_store_b_6_6 <= (bst_in_prog_b & (bst_tid == lit(6, width: 3)))
    lsu_block_store_b_7_7 <= (bst_in_prog_b & (bst_tid == lit(7, width: 3)))
    lsu_block_store_b <= cat(
      lsu_block_store_b_7_7, lsu_block_store_b_6_6, lsu_block_store_b_5_5, lsu_block_store_b_4_4,
      lsu_block_store_b_3_3, lsu_block_store_b_2_2, lsu_block_store_b_1_1, lsu_block_store_b_0_0
    )
    lsu_block_store_alloc_0_0 <= ((bst_count == lit(1, width: 3)) & (bst_tid == lit(0, width: 3)))
    lsu_block_store_alloc_1_1 <= ((bst_count == lit(1, width: 3)) & (bst_tid == lit(1, width: 3)))
    lsu_block_store_alloc_2_2 <= ((bst_count == lit(1, width: 3)) & (bst_tid == lit(2, width: 3)))
    lsu_block_store_alloc_3_3 <= ((bst_count == lit(1, width: 3)) & (bst_tid == lit(3, width: 3)))
    lsu_block_store_alloc_4_4 <= ((bst_count == lit(1, width: 3)) & (bst_tid == lit(4, width: 3)))
    lsu_block_store_alloc_5_5 <= ((bst_count == lit(1, width: 3)) & (bst_tid == lit(5, width: 3)))
    lsu_block_store_alloc_6_6 <= ((bst_count == lit(1, width: 3)) & (bst_tid == lit(6, width: 3)))
    lsu_block_store_alloc_7_7 <= ((bst_count == lit(1, width: 3)) & (bst_tid == lit(7, width: 3)))
    lsu_block_store_alloc <= cat(
      lsu_block_store_alloc_7_7, lsu_block_store_alloc_6_6, lsu_block_store_alloc_5_5,
      lsu_block_store_alloc_4_4, lsu_block_store_alloc_3_3, lsu_block_store_alloc_2_2,
      lsu_block_store_alloc_1_1, lsu_block_store_alloc_0_0
    )
    dec_rawp_id0_0_0 <= (((~rawp_id0[2]) & (~rawp_id0[1])) & (~rawp_id0[0]))
    dec_rawp_id0_1_1 <= (((~rawp_id0[2]) & (~rawp_id0[1])) & rawp_id0[0])
    dec_rawp_id0_2_2 <= (((~rawp_id0[2]) & rawp_id0[1]) & (~rawp_id0[0]))
    dec_rawp_id0_3_3 <= (((~rawp_id0[2]) & rawp_id0[1]) & rawp_id0[0])
    dec_rawp_id0_4_4 <= ((rawp_id0[2] & (~rawp_id0[1])) & (~rawp_id0[0]))
    dec_rawp_id0_5_5 <= ((rawp_id0[2] & (~rawp_id0[1])) & rawp_id0[0])
    dec_rawp_id0_6_6 <= ((rawp_id0[2] & rawp_id0[1]) & (~rawp_id0[0]))
    dec_rawp_id0_7_7 <= ((rawp_id0[2] & rawp_id0[1]) & rawp_id0[0])
    dec_rawp_id0 <= cat(
      dec_rawp_id0_7_7, dec_rawp_id0_6_6, dec_rawp_id0_5_5, dec_rawp_id0_4_4, dec_rawp_id0_3_3,
      dec_rawp_id0_2_2, dec_rawp_id0_1_1, dec_rawp_id0_0_0
    )
    sbc_rawp_rst_0_0 <= reduce_or((dec_rawp_id0 & sbs0_state_ced))
    sbc_rawp_rst_1_1 <= reduce_or((dec_rawp_id1 & sbs1_state_ced))
    sbc_rawp_rst_2_2 <= reduce_or((dec_rawp_id2 & sbs2_state_ced))
    sbc_rawp_rst_3_3 <= reduce_or((dec_rawp_id3 & sbs3_state_ced))
    sbc_rawp_rst_4_4 <= reduce_or((dec_rawp_id4 & sbs4_state_ced))
    sbc_rawp_rst_5_5 <= reduce_or((dec_rawp_id5 & sbs5_state_ced))
    sbc_rawp_rst_6_6 <= reduce_or((dec_rawp_id6 & sbs6_state_ced))
    sbc_rawp_rst_7_7 <= reduce_or((dec_rawp_id7 & sbs7_state_ced))
    sbc_rawp_rst <= cat(
      sbc_rawp_rst_7_7, sbc_rawp_rst_6_6, sbc_rawp_rst_5_5, sbc_rawp_rst_4_4, sbc_rawp_rst_3_3,
      sbc_rawp_rst_2_2, sbc_rawp_rst_1_1, sbc_rawp_rst_0_0
    )
    dec_rawp_id1_0_0 <= (((~rawp_id1[2]) & (~rawp_id1[1])) & (~rawp_id1[0]))
    dec_rawp_id1_1_1 <= (((~rawp_id1[2]) & (~rawp_id1[1])) & rawp_id1[0])
    dec_rawp_id1_2_2 <= (((~rawp_id1[2]) & rawp_id1[1]) & (~rawp_id1[0]))
    dec_rawp_id1_3_3 <= (((~rawp_id1[2]) & rawp_id1[1]) & rawp_id1[0])
    dec_rawp_id1_4_4 <= ((rawp_id1[2] & (~rawp_id1[1])) & (~rawp_id1[0]))
    dec_rawp_id1_5_5 <= ((rawp_id1[2] & (~rawp_id1[1])) & rawp_id1[0])
    dec_rawp_id1_6_6 <= ((rawp_id1[2] & rawp_id1[1]) & (~rawp_id1[0]))
    dec_rawp_id1_7_7 <= ((rawp_id1[2] & rawp_id1[1]) & rawp_id1[0])
    dec_rawp_id1 <= cat(
      dec_rawp_id1_7_7, dec_rawp_id1_6_6, dec_rawp_id1_5_5, dec_rawp_id1_4_4, dec_rawp_id1_3_3,
      dec_rawp_id1_2_2, dec_rawp_id1_1_1, dec_rawp_id1_0_0
    )
    dec_rawp_id2_0_0 <= (((~rawp_id2[2]) & (~rawp_id2[1])) & (~rawp_id2[0]))
    dec_rawp_id2_1_1 <= (((~rawp_id2[2]) & (~rawp_id2[1])) & rawp_id2[0])
    dec_rawp_id2_2_2 <= (((~rawp_id2[2]) & rawp_id2[1]) & (~rawp_id2[0]))
    dec_rawp_id2_3_3 <= (((~rawp_id2[2]) & rawp_id2[1]) & rawp_id2[0])
    dec_rawp_id2_4_4 <= ((rawp_id2[2] & (~rawp_id2[1])) & (~rawp_id2[0]))
    dec_rawp_id2_5_5 <= ((rawp_id2[2] & (~rawp_id2[1])) & rawp_id2[0])
    dec_rawp_id2_6_6 <= ((rawp_id2[2] & rawp_id2[1]) & (~rawp_id2[0]))
    dec_rawp_id2_7_7 <= ((rawp_id2[2] & rawp_id2[1]) & rawp_id2[0])
    dec_rawp_id2 <= cat(
      dec_rawp_id2_7_7, dec_rawp_id2_6_6, dec_rawp_id2_5_5, dec_rawp_id2_4_4, dec_rawp_id2_3_3,
      dec_rawp_id2_2_2, dec_rawp_id2_1_1, dec_rawp_id2_0_0
    )
    dec_rawp_id3_0_0 <= (((~rawp_id3[2]) & (~rawp_id3[1])) & (~rawp_id3[0]))
    dec_rawp_id3_1_1 <= (((~rawp_id3[2]) & (~rawp_id3[1])) & rawp_id3[0])
    dec_rawp_id3_2_2 <= (((~rawp_id3[2]) & rawp_id3[1]) & (~rawp_id3[0]))
    dec_rawp_id3_3_3 <= (((~rawp_id3[2]) & rawp_id3[1]) & rawp_id3[0])
    dec_rawp_id3_4_4 <= ((rawp_id3[2] & (~rawp_id3[1])) & (~rawp_id3[0]))
    dec_rawp_id3_5_5 <= ((rawp_id3[2] & (~rawp_id3[1])) & rawp_id3[0])
    dec_rawp_id3_6_6 <= ((rawp_id3[2] & rawp_id3[1]) & (~rawp_id3[0]))
    dec_rawp_id3_7_7 <= ((rawp_id3[2] & rawp_id3[1]) & rawp_id3[0])
    dec_rawp_id3 <= cat(
      dec_rawp_id3_7_7, dec_rawp_id3_6_6, dec_rawp_id3_5_5, dec_rawp_id3_4_4, dec_rawp_id3_3_3,
      dec_rawp_id3_2_2, dec_rawp_id3_1_1, dec_rawp_id3_0_0
    )
    dec_rawp_id4_0_0 <= (((~rawp_id4[2]) & (~rawp_id4[1])) & (~rawp_id4[0]))
    dec_rawp_id4_1_1 <= (((~rawp_id4[2]) & (~rawp_id4[1])) & rawp_id4[0])
    dec_rawp_id4_2_2 <= (((~rawp_id4[2]) & rawp_id4[1]) & (~rawp_id4[0]))
    dec_rawp_id4_3_3 <= (((~rawp_id4[2]) & rawp_id4[1]) & rawp_id4[0])
    dec_rawp_id4_4_4 <= ((rawp_id4[2] & (~rawp_id4[1])) & (~rawp_id4[0]))
    dec_rawp_id4_5_5 <= ((rawp_id4[2] & (~rawp_id4[1])) & rawp_id4[0])
    dec_rawp_id4_6_6 <= ((rawp_id4[2] & rawp_id4[1]) & (~rawp_id4[0]))
    dec_rawp_id4_7_7 <= ((rawp_id4[2] & rawp_id4[1]) & rawp_id4[0])
    dec_rawp_id4 <= cat(
      dec_rawp_id4_7_7, dec_rawp_id4_6_6, dec_rawp_id4_5_5, dec_rawp_id4_4_4, dec_rawp_id4_3_3,
      dec_rawp_id4_2_2, dec_rawp_id4_1_1, dec_rawp_id4_0_0
    )
    dec_rawp_id5_0_0 <= (((~rawp_id5[2]) & (~rawp_id5[1])) & (~rawp_id5[0]))
    dec_rawp_id5_1_1 <= (((~rawp_id5[2]) & (~rawp_id5[1])) & rawp_id5[0])
    dec_rawp_id5_2_2 <= (((~rawp_id5[2]) & rawp_id5[1]) & (~rawp_id5[0]))
    dec_rawp_id5_3_3 <= (((~rawp_id5[2]) & rawp_id5[1]) & rawp_id5[0])
    dec_rawp_id5_4_4 <= ((rawp_id5[2] & (~rawp_id5[1])) & (~rawp_id5[0]))
    dec_rawp_id5_5_5 <= ((rawp_id5[2] & (~rawp_id5[1])) & rawp_id5[0])
    dec_rawp_id5_6_6 <= ((rawp_id5[2] & rawp_id5[1]) & (~rawp_id5[0]))
    dec_rawp_id5_7_7 <= ((rawp_id5[2] & rawp_id5[1]) & rawp_id5[0])
    dec_rawp_id5 <= cat(
      dec_rawp_id5_7_7, dec_rawp_id5_6_6, dec_rawp_id5_5_5, dec_rawp_id5_4_4, dec_rawp_id5_3_3,
      dec_rawp_id5_2_2, dec_rawp_id5_1_1, dec_rawp_id5_0_0
    )
    dec_rawp_id6_0_0 <= (((~rawp_id6[2]) & (~rawp_id6[1])) & (~rawp_id6[0]))
    dec_rawp_id6_1_1 <= (((~rawp_id6[2]) & (~rawp_id6[1])) & rawp_id6[0])
    dec_rawp_id6_2_2 <= (((~rawp_id6[2]) & rawp_id6[1]) & (~rawp_id6[0]))
    dec_rawp_id6_3_3 <= (((~rawp_id6[2]) & rawp_id6[1]) & rawp_id6[0])
    dec_rawp_id6_4_4 <= ((rawp_id6[2] & (~rawp_id6[1])) & (~rawp_id6[0]))
    dec_rawp_id6_5_5 <= ((rawp_id6[2] & (~rawp_id6[1])) & rawp_id6[0])
    dec_rawp_id6_6_6 <= ((rawp_id6[2] & rawp_id6[1]) & (~rawp_id6[0]))
    dec_rawp_id6_7_7 <= ((rawp_id6[2] & rawp_id6[1]) & rawp_id6[0])
    dec_rawp_id6 <= cat(
      dec_rawp_id6_7_7, dec_rawp_id6_6_6, dec_rawp_id6_5_5, dec_rawp_id6_4_4, dec_rawp_id6_3_3,
      dec_rawp_id6_2_2, dec_rawp_id6_1_1, dec_rawp_id6_0_0
    )
    dec_rawp_id7_0_0 <= (((~rawp_id7[2]) & (~rawp_id7[1])) & (~rawp_id7[0]))
    dec_rawp_id7_1_1 <= (((~rawp_id7[2]) & (~rawp_id7[1])) & rawp_id7[0])
    dec_rawp_id7_2_2 <= (((~rawp_id7[2]) & rawp_id7[1]) & (~rawp_id7[0]))
    dec_rawp_id7_3_3 <= (((~rawp_id7[2]) & rawp_id7[1]) & rawp_id7[0])
    dec_rawp_id7_4_4 <= ((rawp_id7[2] & (~rawp_id7[1])) & (~rawp_id7[0]))
    dec_rawp_id7_5_5 <= ((rawp_id7[2] & (~rawp_id7[1])) & rawp_id7[0])
    dec_rawp_id7_6_6 <= ((rawp_id7[2] & rawp_id7[1]) & (~rawp_id7[0]))
    dec_rawp_id7_7_7 <= ((rawp_id7[2] & rawp_id7[1]) & rawp_id7[0])
    dec_rawp_id7 <= cat(
      dec_rawp_id7_7_7, dec_rawp_id7_6_6, dec_rawp_id7_5_5, dec_rawp_id7_4_4, dec_rawp_id7_3_3,
      dec_rawp_id7_2_2, dec_rawp_id7_1_1, dec_rawp_id7_0_0
    )
    priv_enc_0_0 <= (dcc_hpriv_b | dcc_priv_b)
    priv_enc_1_1 <= (dcc_priv_b & (~dcc_hpriv_b))
    priv_enc <= cat(dcc_hpriv_b, priv_enc_1_1, priv_enc_0_0)
  end
end
