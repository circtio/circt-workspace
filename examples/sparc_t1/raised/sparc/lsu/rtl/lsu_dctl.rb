# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: lsu_dctl.v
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

# design/sys/iop/sparc/lsu/rtl/lsu_dctl.v:37 (fixed configuration)
class LsuDctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_dctl"
  end

  output :lsu_tlu_nucleus_ctxt_m
  output :lsu_quad_word_access_g
  output :so
  output :dctl_rst_l
  output :lsu_tlu_wsr_inst_e
  output :lsu_l2fill_fpld_e
  output :dva_vld_m_bf, width: 4
  output :lsu_no_spc_pref, width: 4
  output :ifu_tlu_flush_fd_w
  output :ifu_tlu_flush_fd2_w
  output :ifu_tlu_flush_fd3_w
  output :ifu_lsu_flush_w
  output :lsu_tlu_thrid_d, width: 2
  output :lsu_diagnstc_data_sel, width: 4
  output :lsu_diagnstc_va_sel, width: 4
  output :lsu_err_addr_sel, width: 3
  output :dva_bit_wr_en_e, width: 16
  output :dva_wr_adr_e, width: 5
  output :lsu_exu_ldst_miss_w2
  output :lsu_exu_dfill_vld_w2
  output :lsu_ffu_ld_vld
  output :lsu_ld_miss_wb
  output :lsu_dtlb_bypass_e
  output :ld_pcx_pkt_g, width: 25
  output :tlb_ldst_cam_vld
  output :ldxa_internal
  output :lsu_ifu_ldsta_internal_e
  output :lsu_ifu_ldst_cmplt, width: 4
  output :lsu_ifu_itlb_en, width: 4
  output :lsu_ifu_icache_en, width: 4
  output :lmq_byp_data_en_w2, width: 4
  output :lmq_byp_data_fmx_sel, width: 4
  output :lmq_byp_data_mxsel0, width: 4
  output :lmq_byp_data_mxsel1, width: 4
  output :lmq_byp_data_mxsel2, width: 4
  output :lmq_byp_data_mxsel3, width: 4
  output :lmq_byp_ldxa_mxsel0, width: 3
  output :lmq_byp_ldxa_mxsel1, width: 3
  output :lmq_byp_ldxa_mxsel2, width: 3
  output :lmq_byp_ldxa_mxsel3, width: 3
  output :lsu_ld_thrd_byp_sel_e, width: 3
  output :dcache_byte_wr_en_e, width: 16
  output :lsu_dcache_wr_vld_e
  output :lsu_ldstub_g
  output :lsu_swap_g
  output :lsu_tlu_dtlb_done
  output :lsu_exu_thr_m, width: 2
  output :merge7_sel_byte0_m
  output :merge7_sel_byte7_m
  output :merge6_sel_byte1_m
  output :merge6_sel_byte6_m
  output :merge5_sel_byte2_m
  output :merge5_sel_byte5_m
  output :merge4_sel_byte3_m
  output :merge4_sel_byte4_m
  output :merge3_sel_byte0_m
  output :merge3_sel_byte3_m
  output :merge3_sel_byte4_m
  output :merge3_sel_byte7_default_m
  output :merge3_sel_byte_m
  output :merge2_sel_byte1_m
  output :merge2_sel_byte2_m
  output :merge2_sel_byte5_m
  output :merge2_sel_byte6_default_m
  output :merge2_sel_byte_m
  output :merge0_sel_byte0_m
  output :merge0_sel_byte1_m
  output :merge0_sel_byte2_m
  output :merge0_sel_byte3_default_m
  output :merge0_sel_byte4_m
  output :merge0_sel_byte5_m
  output :merge0_sel_byte6_m
  output :merge0_sel_byte7_default_m
  output :merge1_sel_byte0_m
  output :merge1_sel_byte1_m
  output :merge1_sel_byte2_m
  output :merge1_sel_byte3_default_m
  output :merge1_sel_byte4_m
  output :merge1_sel_byte5_m
  output :merge1_sel_byte6_m
  output :merge1_sel_byte7_default_m
  output :merge0_sel_byte_1h_m
  output :merge1_sel_byte_1h_m
  output :merge1_sel_byte_2h_m
  output :lsu_dtlb_cam_real_e
  output :lsu_dtagv_wr_vld_e
  output :lsu_dtag_wrreq_x_e
  output :lsu_dtag_index_sel_x_e
  output :lsu_dtlb_wr_vld_e
  output :lsu_dtlb_tag_rd_e
  output :lsu_dtlb_data_rd_e
  output :lsu_dtlb_dmp_vld_e
  output :lsu_dtlb_dmp_all_e
  output :lsu_dtlb_rwindex_vld_e
  output :lsu_dtlb_invalid_all_l_m
  output :lsu_tlu_tlb_ld_inst_m
  output :lsu_tlu_tlb_st_inst_m
  output :lsu_tlu_tlb_access_tid_m, width: 2
  output :lsu_tlb_data_rd_vld_g
  output :lsu_tlb_st_sel_m, width: 4
  output :lsu_va_wtchpt0_wr_en_l
  output :lsu_va_wtchpt1_wr_en_l
  output :lsu_va_wtchpt2_wr_en_l
  output :lsu_va_wtchpt3_wr_en_l
  output :thread0_m
  output :thread1_m
  output :thread2_m
  output :thread3_m
  output :lsu_dctldp_thread0_m
  output :lsu_dctldp_thread1_m
  output :lsu_dctldp_thread2_m
  output :lsu_dctldp_thread3_m
  output :thread0_g
  output :thread1_g
  output :thread2_g
  output :thread3_g
  output :lsu_tlu_nonalt_ldst_m
  output :lsu_tlu_xslating_ldst_m
  output :lsu_tlu_ctxt_sel_m, width: 3
  output :lsu_tlu_write_op_m
  output :lsu_dtlb_addr_mask_l_e
  output :dva_din_e
  output :lsu_diagnstc_dtagv_prty_invrt_e
  output :lsu_ifu_asi_load
  output :lsu_ifu_asi_thrid, width: 2
  output :lsu_ifu_asi_vld
  output :lsu_quad_asi_e
  output :lsu_local_ldxa_sel_g
  output :lsu_dtag_rsel_m, width: 4
  output :lsu_tlbop_force_swo
  output :lsu_atomic_pkt2_bsel_g, width: 3
  output :lsu_dcache_tag_perror_g
  output :lsu_dcache_data_perror_g
  output :lsu_ifu_l2_unc_error
  output :lsu_ifu_l2_corr_error
  output :lsu_ifu_dcache_data_perror
  output :lsu_ifu_dcache_tag_perror
  output :lsu_ifu_error_tid, width: 2
  output :lsu_ifu_io_error
  output :lsu_tlu_squash_va_oor_m
  output :lsu_squash_va_oor_m
  output :tlb_cam_hit_g
  output :lsu_st_hw_le_g
  output :lsu_st_w_or_dbl_le_g
  output :lsu_st_x_le_g
  output :lsu_swap_sel_default_g
  output :lsu_swap_sel_default_byte_7_2_g
  output :lsu_st_rmo_m
  output :lsu_bst_in_pipe_m
  output :lsu_snap_blk_st_m
  output :lsu_blk_st_m
  output :lsu_blkst_pgnum_m, width: 30
  output :lsu_ffu_blk_asi_e
  output :lsu_blk_asi_m
  output :lsu_nonalt_nucl_access_m
  output :dcache_alt_mx_sel_e
  output :dcache_alt_mx_sel_e_bf
  output :dcache_rvld_e
  output :lsu_dc_iob_access_e
  output :lsu_ifu_ldst_miss_w
  output :lsu_ifu_dc_parity_error_w2
  output :lsu_ldst_inst_vld_e
  output :lsu_local_ldxa_tlbrd_sel_g
  output :lsu_local_diagnstc_tagrd_sel_g
  output :lsu_va_wtchpt_sel_g
  output :asi_state_wr_thrd, width: 4
  output :thread0_d
  output :thread1_d
  output :thread2_d
  output :thread3_d
  output :tlu_lsu_asi_update_g
  output :pctxt_state_wr_thrd, width: 4
  output :sctxt_state_wr_thrd, width: 4
  output :thread_pctxt
  output :thread_sctxt
  output :thread_actxt
  output :thread_default
  output :thread0_ctxt
  output :thread1_ctxt
  output :thread2_ctxt
  output :thread3_ctxt
  output :pid_state_wr_en, width: 4
  output :thread0_e
  output :thread1_e
  output :thread2_e
  output :thread3_e
  output :dfture_tap_wr_mx_sel
  output :lctl_rst, width: 4
  output :lsu_ctl_state_wr_en, width: 4
  output :lsuctl_ctlbits_wr_en, width: 4
  output :dfture_tap_rd_en, width: 4
  output :bist_tap_wr_en
  output :bistctl_wr_en
  output :bist_ctl_reg_wr_en
  output :mrgn_tap_wr_en
  output :ldiagctl_wr_en
  output :misc_ctl_sel_din, width: 4
  output :lsu_asi_sel_fmx1, width: 3
  output :lsu_asi_sel_fmx2, width: 3
  output :tlb_access_en0_g
  output :tlb_access_en1_g
  output :tlb_access_en2_g
  output :tlb_access_en3_g
  output :tlb_access_sel_thrd0
  output :tlb_access_sel_thrd1
  output :tlb_access_sel_thrd2
  output :tlb_access_sel_default
  output :mrgnctl_wr_en
  output :hpv_priv_m
  output :hpstate_en_m
  output :dcache_arry_data_sel_m
  output :dtlb_bypass_m
  output :lsu_alt_space_m
  output :atomic_m
  output :ldst_dbl_m
  output :fp_ldst_m
  output :lda_internal_m
  output :sta_internal_m
  output :cam_real_m
  output :data_rd_vld_g
  output :tag_rd_vld_g
  output :ldst_sz_m, width: 2
  output :asi_internal_m
  output :rd_only_ltlb_asi_e
  output :wr_only_ltlb_asi_e
  output :dfill_tlb_asi_e
  output :ifill_tlb_asi_e
  output :nofault_asi_m
  output :as_if_user_asi_m
  output :atomic_asi_m
  output :phy_use_ec_asi_m
  output :phy_byp_ec_asi_m
  output :quad_asi_m
  output :binit_quad_asi_m
  output :blk_asi_m
  output :recognized_asi_m
  output :strm_asi_m
  output :mmu_rd_only_asi_m
  output :rd_only_asi_m
  output :wr_only_asi_m
  output :unimp_asi_m
  output :va_wtchpt_cmp_en_m
  output :lsu_tlu_async_ttype_vld_w2
  output :lsu_tlu_async_ttype_w2, width: 7
  output :lsu_tlu_async_tid_w2, width: 2
  output :async_tlb_index, width: 6
  output :l2fill_vld_m
  output :ld_thrd_byp_mxsel_m, width: 4
  output :morphed_addr_m, width: 8
  output :signed_ldst_byte_m
  output :signed_ldst_hw_m
  output :signed_ldst_w_m
  output :lsu_tlb_asi_data_perr_g
  output :lsu_tlb_asi_tag_perr_g
  output :lsu_sscan_data, width: 2
  output :lsu_ld_inst_vld_g, width: 4
  output :lsu_dcache_rand, width: 2
  output :lsu_encd_way_hit, width: 2
  output :lsu_way_hit_or
  output :lsu_memref_m
  output :lsu_flsh_inst_m
  output :lsu_ifu_asi_data_en_l
  output :lsu_dcache_fill_addr_e, width: 8
  output :lsu_dcache_fill_addr_e_err, width: 7
  output :lsu_thread_g, width: 4
  output :lmq_ldd_vld
  output :lsu_bist_rsel_way_e, width: 4
  output :lsu_dcache_fill_way_e, width: 4
  output :lmq_ld_addr_b3
  output :lsu_outstanding_rmo_st_max, width: 4
  output :lsu_dcfill_data_mx_sel_e
  input :si
  input :se
  input :sehold
  input :rst_tri_en
  input :rclk
  input :grst_l
  input :arst_l
  input :lsu_diag_va_prty_invrt
  input :dva_svld_e
  input :dva_snp_bit_wr_en_e, width: 16
  input :dva_snp_addr_e, width: 5
  input :lsu_tte_data_cp_g
  input :lsu_l2fill_vld
  input :ld_inst_vld_e
  input :st_inst_vld_e
  input :ifu_lsu_ldst_fp_e
  input :ldst_sz_e, width: 2
  input :lsu_ldst_va_b12_b11_m, width: 2
  input :lsu_ldst_va_b7_b0_m, width: 8
  input :ifu_lsu_rd_e, width: 5
  input :tlb_cam_hit
  input :ifu_tlu_sraddr_d, width: 7
  input :ifu_tlu_wsr_inst_d
  input :ifu_lsu_alt_space_d
  input :tlu_lsu_int_ldxa_vld_w2
  input :tlu_lsu_int_ld_ill_va_w2
  input :tlu_lsu_ldxa_tid_w2, width: 2
  input :ifu_lsu_ldxa_data_vld_w2
  input :ifu_lsu_ldxa_illgl_va_w2
  input :ifu_lsu_ldxa_tid_w2, width: 2
  input :ifu_lsu_asi_rd_unc
  input :tlu_lsu_tl_zero, width: 4
  input :ifu_lsu_thrid_s, width: 2
  input :ifu_lsu_ldst_dbl_e
  input :ld_stb_full_raw_w2
  input :ld_sec_active
  input :ifu_tlu_inst_vld_m
  input :lsu_l2fill_bendian_m
  input :lmq0_l2fill_fpld
  input :lmq1_l2fill_fpld
  input :lmq2_l2fill_fpld
  input :lmq3_l2fill_fpld
  input :cache_way_hit_buf1, width: 4
  input :cache_hit
  input :lmq0_byp_misc_sz, width: 2
  input :lmq1_byp_misc_sz, width: 2
  input :lmq2_byp_misc_sz, width: 2
  input :lmq3_byp_misc_sz, width: 2
  input :lsu_l2fill_sign_extend_m
  input :lsu_l1hit_sign_extend_e
  input :tlu_lsu_pstate_cle, width: 4
  input :tlu_lsu_pstate_am, width: 4
  input :tlb_pgnum, width: 30
  input :tlb_demap_nctxt
  input :tlb_demap_pctxt
  input :tlb_demap_sctxt
  input :tlb_demap_actxt
  input :tlb_demap_thrid, width: 2
  input :ifu_lsu_casa_e
  input :ifu_lsu_ldstub_e
  input :ifu_lsu_swap_e
  input :lsu_atm_st_cmplt_e
  input :lsu_cpx_pkt_atm_st_cmplt
  input :spu_lsu_ldxa_data_vld_w2
  input :spu_lsu_ldxa_illgl_va_w2
  input :spu_lsu_ldxa_tid_w2, width: 2
  input :spu_lsu_stxa_ack_tid, width: 2
  input :spu_lsu_stxa_ack
  input :spu_lsu_unc_error_w2
  input :spu_lsu_int_w2
  input :tlu_lsu_stxa_ack
  input :tlu_lsu_stxa_ack_tid, width: 2
  input :lsu_tlb_invert_endian_g
  input :lmq0_ncache_ld
  input :lmq1_ncache_ld
  input :lmq2_ncache_ld
  input :lmq3_ncache_ld
  input :ifu_tlu_mb_inst_e
  input :ifu_tlu_flsh_inst_e
  input :lsu_stb_empty, width: 4
  input :tlu_dtlb_tag_rd_g
  input :tlu_dtlb_data_rd_g
  input :tlu_dtlb_dmp_vld_g
  input :tlu_dtlb_dmp_all_g
  input :tlu_dtlb_rw_index_vld_g
  input :tlu_dtlb_invalidate_all_g
  input :lsu_st_wr_dcache
  input :tlu_lsu_asi_update_m
  input :tlu_lsu_tid_m, width: 2
  input :lsu_rd_dtag_parity_g, width: 4
  input :dcache_rparity_err_wb
  input :lsu_diagnstc_wr_data_b0
  input :lsu_byp_ldd_oddrd_m
  input :tlu_lsu_redmode, width: 4
  input :tlu_lsu_redmode_rst_d1, width: 4
  input :dva_vld_m, width: 4
  input :lsu_dfill_tid_e, width: 2
  input :ifu_lsu_asi_ack
  input :lsu_intrpt_cmplt, width: 4
  input :lsu_iobrdge_tap_rq_type_b8
  input :lsu_iobrdge_tap_rq_type_b6_b3, width: 4
  input :lsu_iobrdge_tap_rq_type_b1_b0, width: 2
  input :lsu_iobrdge_fwd_pkt_vld
  input :lsu_cpx_ld_dtag_perror_e
  input :lsu_cpx_ld_dcache_perror_e
  input :lsu_cpx_pkt_ld_err, width: 2
  input :ifu_lsu_nceen, width: 4
  input :tlu_lsu_ldxa_async_data_vld
  input :tlu_lsu_hpv_priv, width: 4
  input :tlu_lsu_hpstate_en, width: 4
  input :ifu_lsu_memref_d
  input :ifu_lsu_pref_inst_e
  input :lsu_pref_pcx_req
  input :lsu_cpx_pkt_prefetch2
  input :lsu_ld_pcx_rq_sel_d2, width: 4
  input :lsu_pcx_req_squash_d1
  input :lsu_bld_helper_cmplt_m
  input :lsu_bld_cnt_m, width: 3
  input :lsu_bld_reset
  input :ffu_lsu_blk_st_e
  input :lsu_stb_rmo_st_issue, width: 4
  input :lsu_cpx_rmo_st_ack, width: 4
  input :lsu_dfq_flsh_cmplt, width: 4
  input :stb_cam_hit
  input :ifu_tlu_flush_m
  input :ctu_sscan_tid, width: 4
  input :tte_data_perror_unc
  input :asi_tte_data_perror
  input :asi_tte_tag_perror
  input :tlu_dtlb_rw_index_g, width: 6
  input :lsu_local_early_flush_g
  input :lsu_dfq_vld
  input :gdbginit_l
  input :dc_direct_map
  input :asi_d, width: 8
  input :lsu_dctl_asi_state_m, width: 8
  input :lsu_ldst_va_g, width: 8
  input :lsu_ifu_err_addr_b39
  input :lsu_dp_ctl_reg0, width: 6
  input :lsu_dp_ctl_reg1, width: 6
  input :lsu_dp_ctl_reg2, width: 6
  input :lsu_dp_ctl_reg3, width: 6
  input :ldd_in_dfq_out
  input :dcache_iob_addr_e, width: 8
  input :mbist_dcache_index, width: 7
  input :mbist_dcache_word
  input :lsu_diagnstc_wr_addr_e, width: 11
  input :st_dcfill_addr, width: 11
  input :lsu_dfq_ld_vld
  input :lsu_dfq_st_vld
  input :lmq0_ldd_vld
  input :lmq1_ldd_vld
  input :lmq2_ldd_vld
  input :lmq3_ldd_vld
  input :lsu_dfq_byp_tid, width: 2
  input :dfq_byp_ff_en
  input :lsu_dcache_iob_way_e, width: 2
  input :mbist_dcache_way, width: 2
  input :lsu_diagnstc_wr_way_e, width: 2
  input :lsu_st_way_e, width: 2
  input :lmq0_pcx_pkt_way, width: 2
  input :lmq1_pcx_pkt_way, width: 2
  input :lmq2_pcx_pkt_way, width: 2
  input :lmq3_pcx_pkt_way, width: 2
  input :lmq0_ld_rq_type, width: 3
  input :lmq1_ld_rq_type, width: 3
  input :lmq2_ld_rq_type, width: 3
  input :lmq3_ld_rq_type, width: 3
  input :lmq0_pcx_pkt_addr, width: 11
  input :lmq1_pcx_pkt_addr, width: 11
  input :lmq2_pcx_pkt_addr, width: 11
  input :lmq3_pcx_pkt_addr, width: 11
  input :lsu_ttype_vld_m2
  input :tlu_early_flush_pipe2_w
  input :lsu_st_dcfill_size_e, width: 2
  input :mbist_dcache_write
  input :mbist_dcache_read

  wire :ld_thrd_byp_sel_e, width: 4
  wire :ifu_asi_vld
  wire :ifu_asi_vld_d1
  wire :dcache_wr_size_e, width: 2
  wire :lsu_ncache_ld_e
  wire :lsu_diagnstc_wr_src_sel_e
  wire :dctl_flush_pipe_w
  wire :dctl_early_flush_w
  wire :lmq_pcx_pkt_addr, width: 11
  wire :lmq_ld_rq_type_e, width: 3
  wire :dcache_fill_addr_e, width: 11
  wire :dcache_wr_addr_e, width: 3
  wire :lsuctl_dtlb_byp_e
  wire :cam_perr_unc0
  wire :asi_data_perr0
  wire :asi_tag_perr0
  wire :ifu_unc_err0
  wire :cam_perr_unc1
  wire :asi_data_perr1
  wire :asi_tag_perr1
  wire :ifu_unc_err1
  wire :cam_perr_unc2
  wire :asi_data_perr2
  wire :asi_tag_perr2
  wire :ifu_unc_err2
  wire :cam_perr_unc3
  wire :asi_data_perr3
  wire :asi_tag_perr3
  wire :ifu_unc_err3
  wire :cam_perr_unc_e
  wire :asi_data_perr_e
  wire :asi_tag_perr_e
  wire :ifu_unc_err_e
  wire :cam_perr_unc_m
  wire :asi_data_perr_m
  wire :asi_tag_perr_m
  wire :ifu_unc_err_m
  wire :cam_perr_unc_g
  wire :asi_data_perr_g
  wire :asi_tag_perr_g
  wire :ifu_unc_err_g
  wire :squash_byp_cmplt, width: 4
  wire :squash_byp_cmplt_m, width: 4
  wire :squash_byp_cmplt_g, width: 4
  wire :ld_inst_vld_m
  wire :ld_inst_vld_g
  wire :st_inst_vld_m
  wire :st_inst_vld_g
  wire :fp_ldst_g
  wire :fp_ldst_w2
  wire :lsu_ld_hit_wb
  wire :lsu_way_hit, width: 4
  wire :ldst_sz_g, width: 2
  wire :ld_rd_m, width: 5
  wire :ld_rd_g, width: 5
  wire :lsu_dtlb_bypass_g
  wire :dtlb_bypass_e
  wire :lsu_sraddr_e, width: 7
  wire :lsu_wsr_inst_e
  wire :pctxt_state_en
  wire :sctxt_state_en
  wire :asi_state_wr_en
  wire :lsu_alt_space_g
  wire :stxa_internal
  wire :lsu_ctl_state_en
  wire :ldsta_internal_e
  wire :sta_internal_e
  wire :lda_internal_e
  wire :thrid_d, width: 2
  wire :thrid_e, width: 2
  wire :thrid_m, width: 2
  wire :thrid_g, width: 2
  wire :thrid_w2, width: 2
  wire :thrid_w3, width: 2
  wire :ldxa_thrid_w2, width: 2
  wire :stxa_internal_d1
  wire :stxa_internal_d2
  wire :ld_pcx_pkt_vld_e
  wire :ld_pcx_pkt_vld_m
  wire :ld_pcx_pkt_vld_g
  wire :ldst_dbl_g
  wire :ldd_force_l2access_w2
  wire :ldd_force_l2access_w3
  wire :ld_stb_full_raw_w3
  wire :ldbyp0_vld_rst
  wire :ldbyp0_vld_en
  wire :ldbyp0_fpld
  wire :ldbyp1_vld_rst
  wire :ldbyp1_vld_en
  wire :ldbyp1_fpld
  wire :ldbyp2_vld_rst
  wire :ldbyp2_vld_en
  wire :ldbyp2_fpld
  wire :ldbyp3_vld_rst
  wire :ldbyp3_vld_en
  wire :ldbyp3_fpld
  wire :thread0_w2
  wire :thread1_w2
  wire :thread2_w2
  wire :thread3_w2
  wire :thread0_w3
  wire :thread1_w3
  wire :thread2_w3
  wire :thread3_w3
  wire :tlu_stxa_thread0_w2
  wire :tlu_stxa_thread1_w2
  wire :tlu_stxa_thread2_w2
  wire :tlu_stxa_thread3_w2
  wire :tlu_ldxa_thread0_w2
  wire :tlu_ldxa_thread1_w2
  wire :tlu_ldxa_thread2_w2
  wire :tlu_ldxa_thread3_w2
  wire :spu_ldxa_thread0_w2
  wire :spu_ldxa_thread1_w2
  wire :spu_ldxa_thread2_w2
  wire :spu_ldxa_thread3_w2
  wire :spu_stxa_thread0
  wire :spu_stxa_thread1
  wire :spu_stxa_thread2
  wire :spu_stxa_thread3
  wire :ifu_ldxa_thread0_w2
  wire :ifu_ldxa_thread1_w2
  wire :ifu_ldxa_thread2_w2
  wire :ifu_ldxa_thread3_w2
  wire :ifu_stxa_thread0_w2
  wire :ifu_stxa_thread1_w2
  wire :ifu_stxa_thread2_w2
  wire :ifu_stxa_thread3_w2
  wire :ldbyp0_vld
  wire :ldbyp1_vld
  wire :ldbyp2_vld
  wire :ldbyp3_vld
  wire :ld_inst_vld_unflushed
  wire :st_inst_vld_unflushed
  wire :baddr_m, width: 8
  wire :byte_wr_enable, width: 16
  wire :ldst_byte
  wire :ldst_hword
  wire :ldst_word
  wire :ldst_dword
  wire :byte_m
  wire :hword_m
  wire :word_m
  wire :dword_m
  wire :tlb_invert_endian_g
  wire :signed_ldst_m
  wire :l2fill_vld_g
  wire :l2fill_fpld_e
  wire :l2fill_fpld_m
  wire :l2fill_fpld_g
  wire :pstate_cle_e
  wire :pstate_cle_m
  wire :pstate_cle_g
  wire :l1hit_lendian_g
  wire :l1hit_sign_extend_m
  wire :l1hit_sign_extend_g
  wire :demap_thread0
  wire :demap_thread1
  wire :demap_thread2
  wire :demap_thread3
  wire :misc_byte_m
  wire :misc_hword_m
  wire :misc_word_m
  wire :misc_dword_m
  wire :byp_word_g
  wire :atomic_ld_squash_e
  wire :atomic_g
  wire :atomic_w2
  wire :atomic_w3
  wire :ld_rq_type, width: 3
  wire :ncache_pcx_rq_g
  wire :lmq_pkt_vld_g
  wire :tlb_lng_ltncy_asi_d
  wire :tlb_lng_ltncy_asi_e
  wire :tlb_lng_ltncy_asi_m
  wire :tlb_lng_ltncy_asi_g
  wire :recognized_asi_d
  wire :recognized_asi_e
  wire :recognized_asi_g
  wire :recognized_asi_tmp
  wire :asi_internal_d
  wire :asi_internal_e
  wire :asi_internal_g
  wire :dcache_byp_asi_d
  wire :dcache_byp_asi_e
  wire :dcache_byp_asi_m
  wire :dcache_byp_asi_g
  wire :phy_use_ec_asi_d
  wire :phy_use_ec_asi_e
  wire :phy_byp_ec_asi_d
  wire :phy_byp_ec_asi_e
  wire :lendian_asi_d
  wire :lendian_asi_e
  wire :lendian_asi_m
  wire :lendian_asi_g
  wire :intrpt_disp_asi_d
  wire :intrpt_disp_asi_e
  wire :intrpt_disp_asi_m
  wire :intrpt_disp_asi_g
  wire :nofault_asi_d
  wire :nofault_asi_e
  wire :nucleus_asi_d
  wire :nucleus_asi_e
  wire :primary_asi_d
  wire :primary_asi_e
  wire :quad_asi_d
  wire :quad_asi_e
  wire :quad_asi_g
  wire :binit_quad_asi_d
  wire :binit_quad_asi_e
  wire :binit_quad_asi_g
  wire :secondary_asi_d
  wire :secondary_asi_e
  wire :tlb_byp_asi_d
  wire :tlb_byp_asi_e
  wire :altspace_ldst_e
  wire :non_altspace_ldst_e
  wire :altspace_ldst_m
  wire :altspace_ldst_g
  wire :non_altspace_ldst_m
  wire :non_altspace_ldst_g
  wire :thread_nctxt
  wire :ncache_asild_rq_g
  wire :mbar_inst_m
  wire :flsh_inst_m
  wire :mbar_inst_g
  wire :flsh_inst_g
  wire :bsync0_reset
  wire :bsync1_reset
  wire :bsync2_reset
  wire :bsync3_reset
  wire :bsync0_en
  wire :bsync1_en
  wire :bsync2_en
  wire :bsync3_en
  wire :flush_inst0_g
  wire :mbar_inst0_g
  wire :flush_inst1_g
  wire :mbar_inst1_g
  wire :flush_inst2_g
  wire :mbar_inst2_g
  wire :flush_inst3_g
  wire :mbar_inst3_g
  wire :dfill_thread0
  wire :dfill_thread1
  wire :dfill_thread2
  wire :dfill_thread3
  wire :mbar_vld0
  wire :flsh_vld0
  wire :mbar_vld1
  wire :flsh_vld1
  wire :mbar_vld2
  wire :flsh_vld2
  wire :mbar_vld3
  wire :flsh_vld3
  wire :dfq_tid_m, width: 2
  wire :dfq_tid_g, width: 2
  wire :ldbyp_tid_m, width: 2
  wire :stxa_stall_asi_g
  wire :stxa_stall_wr_cmplt0
  wire :stxa_stall_wr_cmplt1
  wire :stxa_stall_wr_cmplt2
  wire :stxa_stall_wr_cmplt3
  wire :stxa_stall_wr_cmplt0_d1
  wire :stxa_stall_wr_cmplt1_d1
  wire :stxa_stall_wr_cmplt2_d1
  wire :stxa_stall_wr_cmplt3_d1
  wire :dtlb_done
  wire :tag_rd_vld_m
  wire :data_rd_vld_m
  wire :tlb_demap_vld
  wire :dtlb_done_d1
  wire :dtlb_done_d2
  wire :tlu_lsu_tid_g, width: 2
  wire :tsa_update_asi0
  wire :tsa_update_asi1
  wire :tsa_update_asi2
  wire :tsa_update_asi3
  wire :tlb_ld_inst0
  wire :tlb_ld_inst1
  wire :tlb_ld_inst2
  wire :tlb_ld_inst3
  wire :tlb_st_inst0
  wire :tlb_st_inst1
  wire :tlb_st_inst2
  wire :tlb_st_inst3
  wire :tlb_access_en0_e
  wire :tlb_access_en1_e
  wire :tlb_access_en2_e
  wire :tlb_access_en3_e
  wire :tlb_access_en0_m
  wire :tlb_access_en1_m
  wire :tlb_access_en2_m
  wire :tlb_access_en3_m
  wire :tlb_access_en0_tmp
  wire :tlb_access_en1_tmp
  wire :tlb_access_en2_tmp
  wire :tlb_access_en3_tmp
  wire :tlb_access_en0_unflushed
  wire :tlb_access_en1_unflushed
  wire :tlb_access_en2_unflushed
  wire :tlb_access_en3_unflushed
  wire :tlb_access_rst0
  wire :tlb_access_rst1
  wire :tlb_access_rst2
  wire :tlb_access_rst3
  wire :tlb_access_sel_thrd3
  wire :tlb_access_blocked
  wire :tlb_access_pending
  wire :tlb_access_initiated
  wire :vw_wtchpt_cmp_en_m
  wire :vr_wtchpt_cmp_en_m
  wire :as_if_user_asi_d
  wire :as_if_user_asi_e
  wire :atomic_asi_d
  wire :atomic_asi_e
  wire :blk_asi_d
  wire :blk_asi_e
  wire :blk_asi_g
  wire :fpld_byp_data_vld
  wire :dcache_rd_parity_error
  wire :dtag_parity_error, width: 4
  wire :ctxt_sel_e, width: 3
  wire :dc_diagnstc_asi_d
  wire :dc_diagnstc_asi_e
  wire :dc_diagnstc_asi_m
  wire :dc_diagnstc_asi_g
  wire :dtagv_diagnstc_asi_d
  wire :dtagv_diagnstc_asi_e
  wire :dtagv_diagnstc_asi_m
  wire :dtagv_diagnstc_asi_g
  wire :dc_diagnstc_wr_en
  wire :dtagv_diagnstc_wr_en
  wire :dtagv_diagnstc_rd_g
  wire :dc0_diagnstc_asi
  wire :dtagv0_diagnstc_asi
  wire :dc1_diagnstc_asi
  wire :dtagv1_diagnstc_asi
  wire :dc2_diagnstc_asi
  wire :dtagv2_diagnstc_asi
  wire :dc3_diagnstc_asi
  wire :dtagv3_diagnstc_asi
  wire :tlb_st_data_sel_m, width: 4
  wire :dc0_diagnstc_wr_en
  wire :dc1_diagnstc_wr_en
  wire :dc2_diagnstc_wr_en
  wire :dc3_diagnstc_wr_en
  wire :dtagv0_diagnstc_wr_en
  wire :dtagv1_diagnstc_wr_en
  wire :dtagv2_diagnstc_wr_en
  wire :dtagv3_diagnstc_wr_en
  wire :hw_size
  wire :wd_size
  wire :dw_size
  wire :wr_only_asi_d
  wire :wr_only_asi_e
  wire :rd_only_asi_d
  wire :rd_only_asi_e
  wire :mmu_rd_only_asi_d
  wire :mmu_rd_only_asi_e
  wire :unimp_asi_d
  wire :unimp_asi_e
  wire :dmmu_asi58_d
  wire :dmmu_asi58_e
  wire :dmmu_asi58_m
  wire :immu_asi50_d
  wire :immu_asi50_e
  wire :immu_asi50_m
  wire :ifu_asi_store
  wire :nontlb_asi0
  wire :nontlb_asi1
  wire :nontlb_asi2
  wire :nontlb_asi3
  wire :ifu_nontlb0_asi
  wire :ifu_nontlb1_asi
  wire :ifu_nontlb2_asi
  wire :ifu_nontlb3_asi
  wire :ifu_nontlb_asi_d
  wire :ifu_nontlb_asi_e
  wire :ifu_nontlb_asi_m
  wire :ifu_nontlb_asi_g
  wire :lsu_asi_rd_en
  wire :lsu_asi_rd_en_w2
  wire :dtlb_inv_all_e
  wire :dtlb_inv_all_m
  wire :dtlb_wr_vld_d1
  wire :dtlb_tag_rd_d1
  wire :dtlb_data_rd_d1
  wire :dtlb_dmp_vld_d1
  wire :dtlb_inv_all_d1
  wire :ldst_in_pipe
  wire :tlbop_init
  wire :tlbop_init_d1
  wire :tlbop_init_d2
  wire :tlbop_init_d3
  wire :tlbop_init_d4
  wire :tlbop_init_d5
  wire :ldxa_illgl_va_cmplt, width: 4
  wire :ldxa_illgl_va_cmplt_d1, width: 4
  wire :lsuctl_va_vld
  wire :lsuctl_illgl_va
  wire :sctxt_va_vld
  wire :pctxt_va_vld
  wire :pscxt_ldxa_illgl_va
  wire :lsu_asi_illgl_va
  wire :lsu_asi_illgl_va_cmplt, width: 4
  wire :lsu_asi_illgl_va_cmplt_w2, width: 4
  wire :bistctl_va_vld
  wire :mrgnctl_va_vld
  wire :ldiagctl_va_vld
  wire :bistctl_state_en
  wire :mrgnctl_state_en
  wire :ldiagctl_state_en
  wire :mrgnctl_illgl_va
  wire :asi42_illgl_va
  wire :tap_thread, width: 4
  wire :dfture_tap_rd_d1, width: 4
  wire :dfture_tap_wr_en, width: 4
  wire :misc_asi_rd_en
  wire :casa_m
  wire :casa_g
  wire :dfill_tid_m, width: 2
  wire :dfill_tid_g, width: 2
  wire :dtag_error_m
  wire :dcache_error_m
  wire :dtag_error_g
  wire :dcache_error_g
  wire :dtag_error_w2
  wire :dcache_error_w2
  wire :l2_unc_error_e
  wire :l2_corr_error_e
  wire :l2_unc_error_m
  wire :l2_corr_error_m
  wire :l2_unc_error_g
  wire :l2_corr_error_g
  wire :l2_unc_error_w2
  wire :l2_corr_error_w2
  wire :unc_err_trap_e
  wire :unc_err_trap_m
  wire :unc_err_trap_g
  wire :dtag_perror_g
  wire :ifill_tlb_asi_d
  wire :dfill_tlb_asi_d
  wire :rd_only_ltlb_asi_d
  wire :wr_only_ltlb_asi_d
  wire :thread_tl_zero
  wire :pid_va_vld
  wire :pid_state_en
  wire :intld_byp_cmplt, width: 4
  wire :hpv_priv_e
  wire :hpstate_en_e
  wire :blkst_m
  wire :blkst_g
  wire :spubyp_trap_active_e
  wire :spubyp_trap_active_m
  wire :spubyp_trap_active_g
  wire :spubyp_ttype, width: 7
  wire :spu_trap
  wire :spu_trap0
  wire :spu_trap1
  wire :spu_trap2
  wire :spu_trap3
  wire :spu_ttype, width: 7
  wire :spubyp0_trap
  wire :spubyp1_trap
  wire :spubyp2_trap
  wire :spubyp3_trap
  wire :spubyp0_ttype, width: 7
  wire :spubyp1_ttype, width: 7
  wire :spubyp2_ttype, width: 7
  wire :spubyp3_ttype, width: 7
  wire :bendian_g
  wire :lsu_tlb_tag_rd_vld_g
  wire :lsu_dtlb_invalid_all_m
  wire :dva_vld_g, width: 4
  wire :lsu_diagnstc_asi_rd_en
  wire :ld_thrd_byp_sel_g, width: 4
  wire :lmq_byp_data_sel0, width: 4
  wire :lmq_byp_data_sel1, width: 4
  wire :lmq_byp_data_sel2, width: 4
  wire :lmq_byp_data_sel3, width: 4
  wire :lmq_byp_ldxa_sel0, width: 3
  wire :lmq_byp_ldxa_sel1, width: 3
  wire :lmq_byp_ldxa_sel2, width: 3
  wire :lmq_byp_ldxa_sel3, width: 3
  wire :endian_mispred_g
  wire :ld_inst_vld_w2
  wire :ld_inst_vld_w3
  wire :lmq_byp_data_raw_sel_d1, width: 4
  wire :lmq_byp_data_raw_sel_d2, width: 4
  wire :asi_st_vld_g
  wire :ignore_fill
  wire :pend_atm_ld_ue, width: 4
  wire :lsu_byp_misc_addr_m, width: 3
  wire :lsu_byp_misc_sz_m, width: 2
  wire :reset
  wire :dbb_reset_l
  wire :clk
  wire :lsu_bist_wvld_e
  wire :lsu_bist_rvld_e
  wire :memref_e
  wire :sscan_data_13
  wire :sscan_data_14
  wire :flush_w_inst_vld_m
  wire :lsu_inst_vld_w
  wire :ld_vld
  wire :ifu_tlu_flush_fd_w_q
  wire :ifu_tlu_flush_fd2_w_q
  wire :ifu_tlu_flush_fd3_w_q
  wire :ld_vld_w_flush
  wire :alt_space_e
  wire :tl_zero_d1, width: 4
  wire :thread_tl_zero_m
  wire :pstate_am, width: 4
  wire :admp_write
  wire :admp_rst
  wire :local_dtlb_wr_vld_g
  wire :dtlb_wr_init_d1
  wire :dtlb_wr_init_d2
  wire :dtlb_wr_init_d3
  wire :lsu_dtlb_dmp_all_e_tmp
  wire :dtlb_inv_all_din
  wire :asi_state_wr_en_e
  wire :asi_state_wr_en_m
  wire :stxa_internal_m
  wire :ldst_va_g, width: 8
  wire :lsu_asi_state, width: 8
  wire :redmode_rst, width: 4
  wire :lsu_ctl_reg0, width: 6
  wire :lsu_ctl_reg1, width: 6
  wire :lsu_ctl_reg2, width: 6
  wire :lsu_ctl_reg3, width: 6
  wire :lsu_dcache_enable
  wire :dcache_enable_m
  wire :dcache_enable_g
  wire :lsu_ctl_reg0_bf_b0
  wire :lsu_ctl_reg1_bf_b0
  wire :lsu_ctl_reg2_bf_b0
  wire :lsu_ctl_reg3_bf_b0
  wire :lsu_ctl_reg0_bf_b2
  wire :lsu_ctl_reg1_bf_b2
  wire :lsu_ctl_reg2_bf_b2
  wire :lsu_ctl_reg3_bf_b2
  wire :iob_fwdpkt_vld
  wire :dcache_iob_wr_e
  wire :dcache_iob_rd_e
  wire :dcache_iob_wr
  wire :dcache_iob_rd
  wire :bist_tap_rd
  wire :bist_tap_wr
  wire :mrgn_tap_rd
  wire :mrgn_tap_wr
  wire :dfture_access_vld
  wire :dfture_tap_rd, width: 4
  wire :dfture_tap_wr, width: 4
  wire :dfture_tap_rd_default
  wire :bistctl_va_vld_m
  wire :bistctl_state_en_m
  wire :mrgnctl_va_vld_m
  wire :mrgnctl_state_en_m
  wire :ldiagctl_va_vld_m
  wire :ldiagctl_state_en_m
  wire :asi42_g
  wire :ifu_asi42_flush_g
  wire :instmsk_va_vld
  wire :misc_tap_rd_sel
  wire :dfture_tap_rd_or
  wire :va_wtchpt_en
  wire :lsu_asi_rd_sel
  wire :ldxa_tlbrd0_w2
  wire :ldxa_tlbrd1_w2
  wire :ldxa_tlbrd2_w2
  wire :ldxa_tlbrd3_w2
  wire :ldxa_tlbrd0_w3
  wire :ldxa_tlbrd1_w3
  wire :ldxa_tlbrd2_w3
  wire :ldxa_tlbrd3_w3
  wire :dtag_rsel_dcd, width: 4
  wire :dtag_rsel_hold, width: 4
  wire :va_vld
  wire :va_wtchpt0_wr_en
  wire :va_wtchpt1_wr_en
  wire :va_wtchpt2_wr_en
  wire :va_wtchpt3_wr_en
  wire :dcache_arry_data_sel_e
  wire :tlb_cam_hit_mod
  wire :nceen_pipe_m
  wire :nceen_pipe_g
  wire :lsu_nceen_d1, width: 4
  wire :tte_data_perror_unc_en
  wire :dtlb_perror_en_w
  wire :dtlb_perror_en_w2
  wire :dtlb_perror_en_w3
  wire :ldd_force_l2access_g
  wire :int_ldd_g
  wire :fp_ldd_g
  wire :pref_inst_m
  wire :pref_inst_g
  wire :lsu_exu_dfill_vld_m
  wire :intld_byp_data_vld_e
  wire :intld_byp_data_vld_m
  wire :intld_byp_data_vld
  wire :ldxa_swo_annul
  wire :bld_cnt_max_m
  wire :bld_cnt_max_g
  wire :cpx_ld_err_m, width: 2
  wire :bld_err, width: 2
  wire :bld_err_din, width: 2
  wire :bld_rst
  wire :bld_helper_cmplt_g
  wire :bld_unc_err_pend_g
  wire :bld_unc_err_pend_w2
  wire :bld_corr_err_pend_g
  wire :bld_corr_err_pend_w2
  wire :bld_squash_err_g
  wire :bld_squash_err_w2
  wire :stb_cam_hit_w2
  wire :fld_vld_sync_no_camhit
  wire :fld_vld_sync_no_camhit_w2
  wire :fld_vld_async
  wire :fld_vld_async_w2
  wire :ld_thrd_byp_sel_m, width: 4
  wire :l2fill_vld_e
  wire :dcache_alt_src_wr_e
  wire :dv_diagnstic_wr
  wire :ld_fill_e
  wire :lsu_dc_alt_rd_vld_e
  wire :dcache_rvld_e_tmp
  wire :dcache_rvld_e_minbf
  wire :lsu_dtag_wr_vld_e_tmp
  wire :dva_fill_bit_wr_en_e, width: 16
  wire :dva_snp_addr_e_bf, width: 5
  wire :pref_tlbmiss_g
  wire :pref_tlbmiss_cmplt, width: 4
  wire :pref_tlbmiss_cmplt_d1, width: 4
  wire :pref_tlbmiss_cmplt_d2, width: 4
  wire :lsu_pcx_pref_issue, width: 4
  wire :diag_wr_cmplt0
  wire :diag_wr_cmplt1
  wire :diag_wr_cmplt2
  wire :diag_wr_cmplt3
  wire :ldst_cmplt_late_0
  wire :ldst_cmplt_late_1
  wire :ldst_cmplt_late_2
  wire :ldst_cmplt_late_3
  wire :ldst_cmplt_late_0_d1
  wire :ldst_cmplt_late_1_d1
  wire :ldst_cmplt_late_2_d1
  wire :ldst_cmplt_late_3_d1
  wire :atm_st_cmplt0
  wire :atm_st_cmplt1
  wire :atm_st_cmplt2
  wire :atm_st_cmplt3
  wire :ldxa_internal_swo_m
  wire :ldxa_internal_swo_g
  wire :asi_internal_ld_m
  wire :asi_internal_ld_g
  wire :common_ldst_miss_w
  wire :lsu_ifu_dc_parity_error_w
  wire :lsu_ifu_dc_parity_error_w2_q
  wire :exu_ldst_miss_g_no_stb_cam_hit
  wire :ld_inst_vld_no_flush_w
  wire :ld_inst_vld_no_flush_w2
  wire :lsu_exu_ldst_miss_w2_tmp
  wire :lsu_ldst_miss_w2
  wire :strm_asi
  wire :dtlb_wr_cmplt0
  wire :dtlb_wr_cmplt1
  wire :dtlb_wr_cmplt2
  wire :dtlb_wr_cmplt3
  wire :dtlb_wr_init_d4
  wire :tlb_access_sel_thrd3_d1
  wire :tlb_access_sel_thrd2_d1
  wire :tlb_access_sel_thrd1_d1
  wire :tlb_access_sel_thrd0_d1
  wire :ifu_asi_store_cmplt_en
  wire :ifu_asi_store_cmplt_en_d1
  wire :wr_dc_diag_asi_e
  wire :wr_dtagv_diag_asi_e
  wire :ldst_vld_m
  wire :ifu_tlb_rd_cmplt0
  wire :ifu_tlb_rd_cmplt1
  wire :ifu_tlb_rd_cmplt2
  wire :ifu_tlb_rd_cmplt3
  wire :st_sqsh_m
  wire :ifu_asi_ack_d1
  wire :fifo_top, width: 4
  wire :asi_fifo0_vld
  wire :asi_fifo1_vld
  wire :asi_fifo2_vld
  wire :asi_fifo3_vld
  wire :fifo_wr
  wire :fifo_shift
  wire :fifo_top_wr, width: 4
  wire :asi_fifo0_sel
  wire :asi_fifo1_sel
  wire :asi_fifo2_sel
  wire :asi_fifo3_din, width: 2
  wire :asi_fifo2_din, width: 2
  wire :asi_fifo1_din, width: 2
  wire :asi_fifo0_din, width: 2
  wire :asi_fifo3_q, width: 2
  wire :asi_fifo2_q, width: 2
  wire :asi_fifo1_q, width: 2
  wire :asi_fifo0_q, width: 2
  wire :wr_not_sh
  wire :sh_not_wr
  wire :wr_and_sh
  wire :asi_fifo0_vin
  wire :asi_fifo1_vin
  wire :asi_fifo2_vin
  wire :asi_fifo3_vin
  wire :asi_fifo0_en
  wire :asi_fifo1_en
  wire :asi_fifo2_en
  wire :asi_fifo3_en
  wire :asi_fifo3_rst
  wire :asi_fifo2_rst
  wire :asi_fifo1_rst
  wire :asi_fifo0_rst
  wire :asi_sel_thrd3
  wire :asi_sel_thrd2
  wire :asi_sel_thrd1
  wire :asi_sel_thrd0
  wire :tlb_blocking_rst
  wire :diag_wr_src
  wire :diag_wr_src_d1
  wire :diag_wr_src_d2
  wire :diag_wr_src_with_rst
  wire :diag_wr_src_d1_with_rst
  wire :diag_wr_src_sel_d1
  wire :diag_wr_src_sel_din
  wire :no_spc_rmo_st, width: 4
  wire :mbar_inst_unflushed
  wire :flsh_inst_unflushed
  wire :flsh_cmplt_d1, width: 4
  wire :ackcnt0, width: 4
  wire :ackcnt1, width: 4
  wire :ackcnt2, width: 4
  wire :ackcnt3, width: 4
  wire :ackcnt0_din, width: 4
  wire :ackcnt1_din, width: 4
  wire :ackcnt2_din, width: 4
  wire :ackcnt3_din, width: 4
  wire :ackcnt_incr, width: 4
  wire :ackcnt_decr, width: 4
  wire :ackcnt_mx_incr, width: 4
  wire :ackcnt_mx_decr, width: 4
  wire :acknt_mx_incr_sel, width: 4
  wire :acknt_mx_decr_sel, width: 4
  wire :ackcnt_en, width: 4
  wire :ifu_nontlb_asi_tid, width: 2
  wire :hpv_priv_d1, width: 4
  wire :hpstate_en_d1, width: 4
  wire :dcache_perr_en
  wire :dtag_perr_en
  wire :fill_err_trap_e
  wire :fp_ldst_thrd0_w2
  wire :fp_ldst_thrd1_w2
  wire :fp_ldst_thrd2_w2
  wire :fp_ldst_thrd3_w2
  wire :fp_ldst_thrd0_w3
  wire :fp_ldst_thrd1_w3
  wire :fp_ldst_thrd2_w3
  wire :fp_ldst_thrd3_w3
  wire :fp_ldst_thrd0_w4
  wire :fp_ldst_thrd1_w4
  wire :fp_ldst_thrd2_w4
  wire :fp_ldst_thrd3_w4
  wire :fp_ldst_thrd0_w5
  wire :fp_ldst_thrd1_w5
  wire :fp_ldst_thrd2_w5
  wire :fp_ldst_thrd3_w5
  wire :tte_data_perror_unc_w2
  wire :asi_tte_data_perror_w2
  wire :asi_tte_tag_perror_w2
  wire :tlb_err_en_w2, width: 4
  wire :atm_ld_w_uerr
  wire :ldbyp0_vld_tmp
  wire :misc_data_in, width: 7
  wire :misc_data0, width: 7
  wire :misc_data1, width: 7
  wire :misc_data2, width: 7
  wire :misc_data3, width: 7
  wire :misc_sel
  wire :rw_index_d1, width: 6
  wire :ldbyp1_vld_tmp
  wire :ldbyp2_vld_tmp
  wire :ldbyp3_vld_tmp
  wire :int_ldxa_vld
  wire :ifu_ldxa_vld
  wire :spu_ldxa_vld
  wire :int_ldxa_ivld
  wire :fraw_annul0
  wire :fraw_annul1
  wire :fraw_annul2
  wire :fraw_annul3
  wire :ldst_miss0
  wire :ldst_miss1
  wire :ldst_miss2
  wire :ldst_miss3
  wire :fraw_annul0_d1
  wire :fraw_annul1_d1
  wire :fraw_annul2_d1
  wire :fraw_annul3_d1
  wire :ldst_miss0_d1
  wire :ldst_miss1_d1
  wire :ldst_miss2_d1
  wire :ldst_miss3_d1
  wire :lsu_irf_raw_byp_e
  wire :bypass_sel, width: 4
  wire :atm_st_unc_err_e
  wire :atm_st_unc_err_m
  wire :atm_st_unc_err_g
  wire :nceen_m
  wire :nceen_g
  wire :nceen_dfq_m
  wire :nceen_dfq_g
  wire :atm_ld_w_uerr_m
  wire :pmem_unc_error_m
  wire :pmem_unc_error_g
  wire :pmem_unc_error_tmp
  wire :async_ttype_vld_g
  wire :async_ttype_g, width: 7
  wire :async_tid_g, width: 2
  wire :async_ttype_m, width: 7
  wire :async_err_tid_e, width: 2
  wire :async_err_tid_m, width: 2
  wire :async_err_tid_g, width: 2
  wire :sel_dfq_tid
  wire :sync_error_sel
  wire :memref_m
  wire :memref_g
  wire :async_error_sel
  wire :err_tid_g, width: 2
  wire :stxa_internal_cmplt
  wire :lfsr_incr
  wire :lfsr_incr_d1
  wire :lfsr_rst
  wire :ldstub_m
  wire :swap_m
  wire :ldstub_g
  wire :swap_g
  wire :qword_access_g
  wire :fp_ld_inst_g
  wire :ldst_sz_b0_g
  wire :asi_real_iomem_m
  wire :asi_real_iomem_g
  wire :dbl_data_return
  wire :dc_waddr_m, width: 3
  wire :rwaddr_enc, width: 3
  wire :wr_size, width: 2
  wire :wr_hword
  wire :wr_word
  wire :wr_dword
  wire :l1hit_lendian_predict_m
  wire :bendian_pred_m
  wire :bendian_pred_g
  wire :rwaddr_dcd_part, width: 8
  wire :waddr_enc, width: 4
  wire :waddr_dcd_part, width: 8
  wire :waddr_dcd, width: 16
  wire :write_16byte_e
  wire :byp_byte_m
  wire :byp_hword_m
  wire :byp_word_m
  wire :byp_dword_m
  wire :misc_waddr_m, width: 3
  wire :misc_baddr_m, width: 8
  wire :byp_baddr_m, width: 8
  wire :l2fill_sign_extend_m
  wire :merged_addr_m, width: 8
  wire :swap0_sel_byte0
  wire :swap0_sel_byte1
  wire :swap0_sel_byte3
  wire :swap1_sel_byte0
  wire :swap1_sel_byte1
  wire :swap1_sel_byte2
  wire :swap1_sel_byte6
  wire :swap2_sel_byte1
  wire :swap2_sel_byte2
  wire :swap2_sel_byte3
  wire :swap2_sel_byte5
  wire :swap3_sel_byte0
  wire :swap3_sel_byte2
  wire :swap3_sel_byte3
  wire :swap3_sel_byte4
  wire :swap4_sel_byte3
  wire :swap4_sel_byte4
  wire :swap4_sel_byte5
  wire :swap5_sel_byte2
  wire :swap5_sel_byte4
  wire :swap5_sel_byte5
  wire :swap5_sel_byte6
  wire :swap6_sel_byte1
  wire :swap6_sel_byte5
  wire :swap6_sel_byte6
  wire :swap7_sel_byte0
  wire :swap7_sel_byte4
  wire :swap7_sel_byte6
  wire :swap7_sel_byte7
  wire :rjust0_sel_sbyte0
  wire :rjust0_sel_sbyte1
  wire :rjust0_sel_sbyte2
  wire :rjust0_sel_sbyte3
  wire :rjust0_sel_sbyte4
  wire :rjust0_sel_sbyte5
  wire :rjust0_sel_sbyte6
  wire :rjust0_sel_sbyte7
  wire :rjust1_sel_sbyte1
  wire :rjust1_sel_sbyte3
  wire :rjust1_sel_sbyte5
  wire :rjust1_sel_sbyte7
  wire :rjust2_sel_sbyte2
  wire :rjust2_sel_sbyte6
  wire :rjust3_sel_sbyte3
  wire :rjust3_sel_sbyte7
  wire :merge3_sel_byte7_m
  wire :merge2_sel_byte6_m
  wire :merge0_sel_byte3_m
  wire :merge1_sel_byte3_m
  wire :merge1_sel_byte7_m
  wire :casa_wd_g
  wire :casa_dwd_g
  wire :unimp_asi_tmp
  wire :pa_wtchpt_unimp_m
  wire :d_tsb_unimp_m
  wire :i_tsb_unimp_m
  wire :pctxt_unimp_m
  wire :sctxt_unimp_m
  wire :unimp_m
  wire :st_sz_hw_g
  wire :st_sz_w_g
  wire :st_sz_dw_g
  wire :stdbl_g
  wire :stdbl_m
  wire :swap_sel_default_g
  wire :swap_sel_default_byte_7_2_g
  wire :st_hw_le_g
  wire :st_w_or_dbl_le_g
  wire :st_x_le_g
  wire :blkst_m_tmp
  wire :bst_swap_sel_default_g
  wire :bst_swap_sel_default_byte_7_2_g
  wire :bst_st_hw_le_g
  wire :bst_st_w_or_dbl_le_g
  wire :bst_st_x_le_g
  wire :snap_blk_st_m
  wire :snap_blk_st_g
  wire :snap_blk_st_local_m
  wire :blkst_pgnum_m, width: 30
  wire :lsu_cpx_pref_ack, width: 4
  wire :no_spc_pref, width: 4
  wire :pref_ackcnt0, width: 4
  wire :pref_ackcnt1, width: 4
  wire :pref_ackcnt2, width: 4
  wire :pref_ackcnt3, width: 4
  wire :pref_ackcnt0_din, width: 4
  wire :pref_ackcnt1_din, width: 4
  wire :pref_ackcnt2_din, width: 4
  wire :pref_ackcnt3_din, width: 4
  wire :pref_ackcnt_incr, width: 4
  wire :pref_ackcnt_decr, width: 4
  wire :pref_ackcnt_mx_incr, width: 4
  wire :pref_ackcnt_mx_decr, width: 4
  wire :lsu_pref_pcx_req_d1
  wire :pref_acknt_mx_incr_sel, width: 4
  wire :dcfill_active_e
  wire :dfq_thread0
  wire :dfq_thread1
  wire :dfq_thread2
  wire :dfq_thread3
  wire :pref_acknt_mx_decr_sel, width: 4
  wire :pref_ackcnt_en, width: 4
  wire :lsu_bist_e
  wire :lmq_pcx_pkt_addr_din, width: 11
  wire :dfq_byp_thrd_sel, width: 4
  wire :lmq_pcx_pkt_addr_minbf, width: 7
  wire :dcache_fill_addr_e_tmp, width: 7
  wire :lmq_ldd_vld_din
  wire :bist_way_enc_e, width: 2
  wire :bist_way_e, width: 4
  wire :lmq_l2fill_fp_din
  wire :lmq_ncache_ld_din
  wire :lmq_ldfill_way_din, width: 2
  wire :lmq_ldfill_way, width: 2
  wire :dcache_fill_way_enc_e, width: 2
  wire :lmq_ld_rq_type_din, width: 3
  wire :other_flush_pipe_w
  wire :dcfill_size_mx_sel_e
  wire :dcfill_data_mx_sel_e_l
  wire :dfq_thread_e, width: 4
  wire :dfq_byp_sel_e, width: 4
  wire :lmq_byp_misc_sel_e, width: 4
  wire :byp_misc_addr_e, width: 3
  wire :byp_misc_sz_e, width: 2
  wire :rstff_si
  wire :mbist_stge_din, width: 2
  wire :mbist_stge_q, width: 2
  wire :mbist_stge_si, width: 2
  wire :stge_ad_e_si
  wire :stg_d1_din, width: 2
  wire :stg_d1_q, width: 2
  wire :stg_d1_si, width: 2
  wire :stgw_ivld_si
  wire :ifu_tlu_flush_stgw_din, width: 4
  wire :ifu_tlu_flush_stgw_q, width: 4
  wire :ifu_tlu_flush_stgw_si, width: 4
  wire :aspace_e_si
  wire :aspace_stgm_din, width: 2
  wire :aspace_stgm_q, width: 2
  wire :aspace_stgm_si, width: 2
  wire :aspace_stgg_din, width: 2
  wire :aspace_stgg_q, width: 2
  wire :aspace_stgg_si, width: 2
  wire :tlz_stgd1_q, width: 4
  wire :tlz_stgd1_si, width: 4
  wire :trap_level_zero_mux_in0
  wire :trap_level_zero_mux_in1
  wire :trap_level_zero_mux_in2
  wire :trap_level_zero_mux_in3
  wire :ttlz_stgm_si
  wire :psam_stgd1_q, width: 4
  wire :psam_stgd1_si, width: 4
  wire :pstate_am_mux_in0
  wire :pstate_am_mux_in1
  wire :pstate_am_mux_in2
  wire :pstate_am_mux_in3
  wire :twr_stgd1_si
  wire :tlbop_stgd1_din, width: 5
  wire :tlbop_stgd1_q, width: 5
  wire :tlbop_stgd1_si, width: 5
  wire :tlbinit_stgd1_si
  wire :tlbinit_stgd2_din
  wire :tlbinit_stgd2_si
  wire :tlbinit_stgd3_din
  wire :tlbinit_stgd3_si
  wire :tlbinit_stgd4_din
  wire :tlbinit_stgd4_si
  wire :tlbinit_stgd5_din
  wire :tlbinit_stgd5_si
  wire :dn_stgd1_din, width: 3
  wire :dn_stgd1_q, width: 3
  wire :dn_stgd1_si, width: 3
  wire :dinv_stgd1_si
  wire :dn_stgd2_din, width: 3
  wire :dn_stgd2_q, width: 3
  wire :dn_stgd2_si, width: 3
  wire :stctl_stg_e_din, width: 8
  wire :stctl_stg_e_q, width: 8
  wire :stctl_stg_e_si, width: 8
  wire :stctl_stg_m_din, width: 2
  wire :stctl_stg_m_q, width: 2
  wire :stctl_stg_m_si, width: 2
  wire :stctl_stg_w_din, width: 2
  wire :stctl_stg_w_q, width: 2
  wire :stctl_stg_w_si, width: 2
  wire :asi_stgw_din, width: 3
  wire :asi_stgw_q, width: 3
  wire :asi_stgw_si, width: 3
  wire :stai_stgm_din, width: 2
  wire :stai_stgm_q, width: 2
  wire :stai_stgm_si, width: 2
  wire :stai_stgg_din, width: 2
  wire :stai_stgg_q, width: 2
  wire :stai_stgg_si, width: 2
  wire :asistate_stgg_q, width: 8
  wire :asistate_stgg_si, width: 8
  wire :dbyp_stgm_din, width: 2
  wire :dbyp_stgm_q, width: 2
  wire :dbyp_stgm_si, width: 2
  wire :dbyp_stgg_din, width: 2
  wire :dbyp_stgg_q, width: 2
  wire :dbyp_stgg_si, width: 2
  wire :UZsize_ctl_reg0_b0_a
  wire :UZsize_ctl_reg0_b2_a
  wire :UZsize_ctl_reg1_b0_a
  wire :UZsize_ctl_reg1_b2_a
  wire :UZsize_ctl_reg2_b0_a
  wire :UZsize_ctl_reg2_b2_a
  wire :UZsize_ctl_reg3_b0_a
  wire :UZsize_ctl_reg3_b2_a
  wire :iobvld_stg_si
  wire :dcrw_stge_din, width: 2
  wire :dcrw_stge_q, width: 2
  wire :dcrw_stge_si, width: 2
  wire :bstrw_stge_q
  wire :bstrw_stge_si
  wire :mrgnrw_stge_q
  wire :mrgnrw_stge_si
  wire :dftrw_stge_din, width: 8
  wire :dftrw_stge_q, width: 8
  wire :dftrw_stge_si, width: 8
  wire :bistdcd_stw_din, width: 2
  wire :bistdcd_stw_q, width: 2
  wire :bistdcd_stw_si, width: 2
  wire :mrgndcd_stw_din, width: 2
  wire :mrgndcd_stw_q, width: 2
  wire :mrgndcd_stw_si, width: 2
  wire :ldiagdcd_stw_din, width: 2
  wire :ldiagdcd_stw_q, width: 2
  wire :ldiagdcd_stw_si, width: 2
  wire :lldxa_stw2_si
  wire :tlbrd_stw3_din, width: 4
  wire :tlbrd_stw3_q, width: 4
  wire :tlbrd_stw3_si, width: 4
  wire :lsuillgl_stgw2_q, width: 4
  wire :lsuillgl_stgw2_si, width: 4
  wire :dtag_hold_q, width: 4
  wire :dtag_hold_si, width: 4
  wire :stg_m_din, width: 10
  wire :stg_m_q, width: 10
  wire :stg_m_si, width: 10
  wire :dcache_arry_data_sel_stgm_si
  wire :stg_g_din, width: 10
  wire :stg_g_q, width: 10
  wire :stg_g_si, width: 10
  wire :stgcmiss_g_si
  wire :nceen_stg_q, width: 4
  wire :nceen_stg_si, width: 4
  wire :stgg_een_si
  wire :stgw2_perr_si
  wire :stgw3_perr_si
  wire :stgm_prf_si
  wire :stgg_prf_si
  wire :dfill_vld_stgg_si
  wire :lderr_stgm_din, width: 3
  wire :lderr_stgm_q, width: 3
  wire :lderr_stgm_si, width: 3
  wire :blderr_ff_q, width: 2
  wire :blderr_ff_si, width: 2
  wire :bldh_stgg_si
  wire :bldsq_stgw2_din, width: 3
  wire :bldsq_stgw2_q, width: 3
  wire :bldsq_stgw2_si, width: 3
  wire :stbchit_stg_din, width: 3
  wire :stbchit_stg_q, width: 3
  wire :stbchit_stg_si, width: 3
  wire :dtid_stgm_q, width: 2
  wire :dtid_stgm_si, width: 2
  wire :dtid_stgg_q, width: 2
  wire :dtid_stgg_si, width: 2
  wire :UZsize_dva_snp_addr_e_bf_b4_z
  wire :UZsize_dva_snp_addr_e_bf_b4_a
  wire :UZsize_dva_snp_addr_e_bf_b3_z
  wire :UZsize_dva_snp_addr_e_bf_b3_a
  wire :UZsize_dva_snp_addr_e_bf_b2_z
  wire :UZsize_dva_snp_addr_e_bf_b2_a
  wire :UZsize_dva_snp_addr_e_bf_b1_z
  wire :UZsize_dva_snp_addr_e_bf_b1_a
  wire :UZsize_dva_snp_addr_e_bf_b0_z
  wire :UZsize_dva_snp_addr_e_bf_b0_a
  wire :pfcmpl_stgd1_q, width: 4
  wire :pfcmpl_stgd1_si, width: 4
  wire :pfcmpl_stgd2_q, width: 4
  wire :pfcmpl_stgd2_si, width: 4
  wire :ldstcmplt_d1_din, width: 4
  wire :ldstcmplt_d1_q, width: 4
  wire :ldstcmplt_d1_si, width: 4
  wire :ldaswo_stgg_din, width: 2
  wire :ldaswo_stgg_q, width: 2
  wire :ldaswo_stgg_si, width: 2
  wire :lsu_ifu_dc_parity_error_stgw2_si
  wire :ld_inst_vld_no_flush_stgw2_si
  wire :exuldstmiss_stgw2_si
  wire :strm_stgg_si
  wire :dtlbw_stgd1_si
  wire :dtlbw_stgd2_si
  wire :dtlbw_stgd3_si
  wire :dtlbw_stgd4_si
  wire :stxastall_stgd1_din, width: 4
  wire :stxastall_stgd1_q, width: 4
  wire :stxastall_stgd1_si, width: 4
  wire :tlbac_stgm_din, width: 4
  wire :tlbac_stgm_q, width: 4
  wire :tlbac_stgm_si, width: 4
  wire :tlbac_stgw_din, width: 4
  wire :tlbac_stgw_q, width: 4
  wire :tlbac_stgw_si, width: 4
  wire :asiv_thrd0_din, width: 2
  wire :asiv_thrd0_q, width: 2
  wire :asiv_thrd0_si, width: 2
  wire :asiv_thrd0_sec_din, width: 3
  wire :asiv_thrd0_sec_q, width: 3
  wire :asiv_thrd0_sec_si, width: 3
  wire :asiv_thrd1_din, width: 2
  wire :asiv_thrd1_q, width: 2
  wire :asiv_thrd1_si, width: 2
  wire :asiv_thrd1_sec_din, width: 3
  wire :asiv_thrd1_sec_q, width: 3
  wire :asiv_thrd1_sec_si, width: 3
  wire :asiv_thrd2_din, width: 2
  wire :asiv_thrd2_q, width: 2
  wire :asiv_thrd2_si, width: 2
  wire :asiv_thrd2_sec_din, width: 3
  wire :asiv_thrd2_sec_q, width: 3
  wire :asiv_thrd2_sec_si, width: 3
  wire :asiv_thrd3_din, width: 2
  wire :asiv_thrd3_q, width: 2
  wire :asiv_thrd3_si, width: 2
  wire :asiv_thrd3_sec_din, width: 3
  wire :asiv_thrd3_sec_q, width: 3
  wire :asiv_thrd3_sec_si, width: 3
  wire :asiq_fifo_0_q, width: 2
  wire :asiq_fifo_0_si, width: 2
  wire :asiqv_fifo_0_si
  wire :asiq_fifo_1_q, width: 2
  wire :asiq_fifo_1_si, width: 2
  wire :asiqv_fifo_1_si
  wire :asiq_fifo_2_q, width: 2
  wire :asiq_fifo_2_si, width: 2
  wire :asiqv_fifo_2_si
  wire :asiq_fifo_3_q, width: 2
  wire :asiq_fifo_3_si, width: 2
  wire :asiqv_fifo_3_si
  wire :tlbpnd_si
  wire :selt_stgd1_din, width: 4
  wire :selt_stgd1_q, width: 4
  wire :selt_stgd1_si, width: 4
  wire :lsu_diagnstc_data_sel_ff_din, width: 4
  wire :lsu_diagnstc_data_sel_ff_q, width: 4
  wire :lsu_diagnstc_data_sel_ff_si, width: 4
  wire :lsu_diagnstc_va_sel_ff_din, width: 4
  wire :lsu_diagnstc_va_sel_ff_q, width: 4
  wire :lsu_diagnstc_va_sel_ff_si, width: 4
  wire :diagwr_d1_si
  wire :diagwr_d2_si
  wire :diagwrsel_d1_si
  wire :iasiv_d1_din, width: 2
  wire :iasiv_d1_q, width: 2
  wire :iasiv_d1_si, width: 2
  wire :iasist_d1_si
  wire :bsync_stgm_din, width: 2
  wire :bsync_stgm_q, width: 2
  wire :bsync_stgm_si, width: 2
  wire :bsync_stgg_din, width: 2
  wire :bsync_stgg_q, width: 2
  wire :bsync_stgg_si, width: 2
  wire :bsync_vld0_din, width: 2
  wire :bsync_vld0_q, width: 2
  wire :bsync_vld0_si, width: 2
  wire :bsync_vld1_din, width: 2
  wire :bsync_vld1_q, width: 2
  wire :bsync_vld1_si, width: 2
  wire :bsync_vld2_din, width: 2
  wire :bsync_vld2_q, width: 2
  wire :bsync_vld2_si, width: 2
  wire :bsync_vld3_din, width: 2
  wire :bsync_vld3_q, width: 2
  wire :bsync_vld3_si, width: 2
  wire :ackcnt0_ff_en
  wire :ackcnt0_ff_q, width: 4
  wire :ackcnt0_ff_si, width: 4
  wire :ackcnt1_ff_en
  wire :ackcnt1_ff_q, width: 4
  wire :ackcnt1_ff_si, width: 4
  wire :ackcnt2_ff_en
  wire :ackcnt2_ff_q, width: 4
  wire :ackcnt2_ff_si, width: 4
  wire :ackcnt3_ff_en
  wire :ackcnt3_ff_q, width: 4
  wire :ackcnt3_ff_si, width: 4
  wire :thrid_stgd_q, width: 2
  wire :thrid_stgd_si, width: 2
  wire :lsu_tlu_thrid_stgd_q, width: 2
  wire :lsu_tlu_thrid_stgd_si, width: 2
  wire :thrid_stge_q, width: 2
  wire :thrid_stge_si, width: 2
  wire :thrid_stgm_q, width: 2
  wire :thrid_stgm_si, width: 2
  wire :thrid_stgg_q, width: 2
  wire :thrid_stgg_si, width: 2
  wire :thrid_stgw2_q, width: 2
  wire :thrid_stgw2_si, width: 2
  wire :thrid_stgw3_q, width: 2
  wire :thrid_stgw3_si, width: 2
  wire :iasi_tid_q, width: 2
  wire :iasi_tid_si, width: 2
  wire :hpv_stgd1_din, width: 8
  wire :hpv_stgd1_q, width: 8
  wire :hpv_stgd1_si, width: 8
  wire :hpv_priv_e_mux_in0
  wire :hpv_priv_e_mux_in1
  wire :hpv_priv_e_mux_in2
  wire :hpv_priv_e_mux_in3
  wire :hpstate_en_e_mux_in0
  wire :hpstate_en_e_mux_in1
  wire :hpstate_en_e_mux_in2
  wire :hpstate_en_e_mux_in3
  wire :hpv_stgm_din, width: 2
  wire :hpv_stgm_q, width: 2
  wire :hpv_stgm_si, width: 2
  wire :real_stgm_si
  wire :ctxsel_q, width: 3
  wire :ctxsel_si, width: 3
  wire :dva_vld_g_ff_q, width: 4
  wire :dva_vld_g_ff_si, width: 4
  wire :derrtrp_stgm_din, width: 2
  wire :derrtrp_stgm_q, width: 2
  wire :derrtrp_stgm_si, width: 2
  wire :derrtrp_stgg_din, width: 2
  wire :derrtrp_stgg_q, width: 2
  wire :derrtrp_stgg_si, width: 2
  wire :derrtrp_stgw2_din, width: 2
  wire :derrtrp_stgw2_q, width: 2
  wire :derrtrp_stgw2_si, width: 2
  wire :lerrtrp_stgm_din, width: 2
  wire :lerrtrp_stgm_q, width: 2
  wire :lerrtrp_stgm_si, width: 2
  wire :lerrtrp_stgg_din, width: 2
  wire :lerrtrp_stgg_q, width: 2
  wire :lerrtrp_stgg_si, width: 2
  wire :lerrtrp_stgw2_din, width: 2
  wire :lerrtrp_stgw2_q, width: 2
  wire :lerrtrp_stgw2_si, width: 2
  wire :errtrp_stgm_q
  wire :errtrp_stgm_si
  wire :errtrp_stgg_q
  wire :errtrp_stgg_si
  wire :filla_stgm_q, width: 2
  wire :filla_stgm_si, width: 2
  wire :filla_stgg_q, width: 2
  wire :filla_stgg_si, width: 2
  wire :lfraw_stgw2_din, width: 2
  wire :lfraw_stgw2_q, width: 2
  wire :lfraw_stgw2_si, width: 2
  wire :lfraw_stgw3_din, width: 2
  wire :lfraw_stgw3_q, width: 2
  wire :lfraw_stgw3_si, width: 2
  wire :fp_ldst_stg_w3_din, width: 4
  wire :fp_ldst_stg_w3_q, width: 4
  wire :fp_ldst_stg_w3_si, width: 4
  wire :fp_ldst_stg_w4_din, width: 4
  wire :fp_ldst_stg_w4_q, width: 4
  wire :fp_ldst_stg_w4_si, width: 4
  wire :fp_ldst_stg_w5_din, width: 4
  wire :fp_ldst_stg_w5_q, width: 4
  wire :fp_ldst_stg_w5_si, width: 4
  wire :ltlbrd_w2_din, width: 3
  wire :ltlbrd_w2_q, width: 3
  wire :ltlbrd_w2_si, width: 3
  wire :ldbyp0_vld_ff_si
  wire :rwind_d1_q, width: 6
  wire :rwind_d1_si, width: 6
  wire :ldbyp0_other_ff_din, width: 9
  wire :ldbyp0_other_ff_q, width: 9
  wire :ldbyp0_other_ff_si, width: 9
  wire :ldbyp0_err_ff_din, width: 5
  wire :ldbyp0_err_ff_en
  wire :ldbyp0_err_ff_q, width: 5
  wire :ldbyp0_err_ff_si, width: 5
  wire :ldbyp1_vld_ff_si
  wire :ldbyp1_other_ff_din, width: 9
  wire :ldbyp1_other_ff_q, width: 9
  wire :ldbyp1_other_ff_si, width: 9
  wire :ldbyp1_err_ff_din, width: 5
  wire :ldbyp1_err_ff_en
  wire :ldbyp1_err_ff_q, width: 5
  wire :ldbyp1_err_ff_si, width: 5
  wire :ldbyp2_vld_ff_si
  wire :ldbyp2_other_ff_din, width: 9
  wire :ldbyp2_other_ff_q, width: 9
  wire :ldbyp2_other_ff_si, width: 9
  wire :ldbyp2_err_ff_din, width: 5
  wire :ldbyp2_err_ff_en
  wire :ldbyp2_err_ff_q, width: 5
  wire :ldbyp2_err_ff_si, width: 5
  wire :ldbyp3_vld_ff_si
  wire :ldbyp3_other_ff_din, width: 9
  wire :ldbyp3_other_ff_q, width: 9
  wire :ldbyp3_other_ff_si, width: 9
  wire :ldbyp3_err_ff_din, width: 5
  wire :ldbyp3_err_ff_en
  wire :ldbyp3_err_ff_q, width: 5
  wire :ldbyp3_err_ff_si, width: 5
  wire :stgm_sqshcmplt_q, width: 4
  wire :stgm_sqshcmplt_si, width: 4
  wire :stgg_sqshcmplt_q, width: 4
  wire :stgg_sqshcmplt_si, width: 4
  wire :stgm_ibvld_si
  wire :stgm_strmtrp_si
  wire :stgg_strmtrp_si
  wire :mux_spubyp_ttype_dout, width: 7
  wire :mux_spubyp_ttype_sel0
  wire :mux_spubyp_ttype_sel1
  wire :mux_spubyp_ttype_sel2
  wire :mux_spubyp_ttype_sel3
  wire :stgm_l2fv_din, width: 2
  wire :stgm_l2fv_q, width: 2
  wire :stgm_l2fv_si, width: 2
  wire :stgg_l2fv_din, width: 2
  wire :stgg_l2fv_q, width: 2
  wire :stgg_l2fv_si, width: 2
  wire :illglva_cmplt_d1_q, width: 4
  wire :illglva_cmplt_d1_si, width: 4
  wire :fraw_d1_din, width: 4
  wire :fraw_d1_q, width: 4
  wire :fraw_d1_si, width: 4
  wire :ldstm_d1_din, width: 4
  wire :ldstm_d1_q, width: 4
  wire :ldstm_d1_si, width: 4
  wire :ff_lmq_byp_data_raw_sel_d1_din, width: 4
  wire :ff_lmq_byp_data_raw_sel_d1_q, width: 4
  wire :ff_lmq_byp_data_raw_sel_d1_si, width: 4
  wire :ff_lmq_byp_data_raw_sel_d2_q, width: 4
  wire :ff_lmq_byp_data_raw_sel_d2_si, width: 4
  wire :UZsize_lsu_ld_thrd_byp_sel_e_b2_z
  wire :UZsize_lsu_ld_thrd_byp_sel_e_b2_a
  wire :UZsize_lsu_ld_thrd_byp_sel_e_b1_z
  wire :UZsize_lsu_ld_thrd_byp_sel_e_b1_a
  wire :UZsize_lsu_ld_thrd_byp_sel_e_b0_z
  wire :UZsize_lsu_ld_thrd_byp_sel_e_b0_a
  wire :tbyp_stgd1_q, width: 4
  wire :tbyp_stgd1_si, width: 4
  wire :tbyp_stgd2_q, width: 4
  wire :tbyp_stgd2_si, width: 4
  wire :stgm_tlberr_din, width: 5
  wire :stgm_tlberr_q, width: 5
  wire :stgm_tlberr_si, width: 5
  wire :stgg_tlberr_din, width: 5
  wire :stgg_tlberr_q, width: 5
  wire :stgg_tlberr_si, width: 5
  wire :trpen_stg_din, width: 2
  wire :trpen_stg_q, width: 2
  wire :trpen_stg_si, width: 2
  wire :atmldu_stm_si
  wire :pmem_stg_si
  wire :attype_stg_q, width: 7
  wire :attype_stg_si, width: 7
  wire :ldbyperr_stgm_q, width: 2
  wire :ldbyperr_stgm_si, width: 2
  wire :ldbyperr_stgg_q, width: 2
  wire :ldbyperr_stgg_si, width: 2
  wire :asynctrp_stgw2_din, width: 10
  wire :asynctrp_stgw2_q, width: 10
  wire :asynctrp_stgw2_si, width: 10
  wire :memref_stgg_si
  wire :err_tid_mx_dout, width: 2
  wire :err_tid_mx_sel0
  wire :err_tid_mx_sel1
  wire :err_tid_mx_sel2
  wire :errad_stgg_q, width: 2
  wire :errad_stgg_si, width: 2
  wire :stxa_int_d1_si
  wire :stxa_int_d2_si
  wire :lfsrd1_ff_si
  wire :lfsr_out, width: 2
  wire :lfsr_si
  wire :lfsr_so
  wire :pktctl_stgm_din, width: 5
  wire :pktctl_stgm_q, width: 5
  wire :pktctl_stgm_si, width: 5
  wire :pktctl_stgg_din, width: 6
  wire :pktctl_stgg_q, width: 6
  wire :pktctl_stgg_si, width: 6
  wire :pktctl_stgw2_din, width: 2
  wire :pktctl_stgw2_q, width: 2
  wire :pktctl_stgw2_si, width: 2
  wire :pktctl_stgw3_din, width: 2
  wire :pktctl_stgw3_q, width: 2
  wire :pktctl_stgw3_si, width: 2
  wire :stgg_asir_si
  wire :stgm_addr_din, width: 4
  wire :stgm_addr_q, width: 4
  wire :stgm_addr_si, width: 4
  wire :pstate_cle_e_mux_in0
  wire :pstate_cle_e_mux_in1
  wire :pstate_cle_e_mux_in2
  wire :pstate_cle_e_mux_in3
  wire :stgm_pstatecle_si
  wire :stgg_pstatecle_si
  wire :stgg_bendpr_si
  wire :stgm_sz_din, width: 4
  wire :stgm_sz_q, width: 4
  wire :stgm_sz_si, width: 4
  wire :stgm_msb_q
  wire :stgm_msb_si
  wire :stgg_msb_q
  wire :stgg_msb_si
  wire :bypsz_stgg_q
  wire :bypsz_stgg_si
  wire :asidcd_stge_din, width: 31
  wire :asidcd_stge_q, width: 31
  wire :asidcd_stge_si, width: 31
  wire :asidcd_stgm_din, width: 23
  wire :asidcd_stgm_q, width: 23
  wire :asidcd_stgm_si, width: 23
  wire :asidcd_stgg_din, width: 12
  wire :asidcd_stgg_q, width: 12
  wire :asidcd_stgg_si, width: 12
  wire :ff_st_sz_m_din, width: 4
  wire :ff_st_sz_m_q, width: 4
  wire :ff_st_sz_m_si, width: 4
  wire :stgm_bst_si
  wire :stgg_bst_si
  wire :stgg_snap_si
  wire :bst_state_g_din, width: 5
  wire :bst_state_g_q, width: 5
  wire :bst_state_g_si, width: 5
  wire :bst_pg_g_q, width: 30
  wire :bst_pg_g_si, width: 30
  wire :UZfix_lsu_blkst_pgnum_m_b10_z
  wire :UZfix_lsu_blkst_pgnum_m_b10_a
  wire :UZfix_lsu_blkst_pgnum_m_b11_z
  wire :UZfix_lsu_blkst_pgnum_m_b11_a
  wire :UZfix_lsu_blkst_pgnum_m_b12_z
  wire :UZfix_lsu_blkst_pgnum_m_b12_a
  wire :UZfix_lsu_blkst_pgnum_m_b13_z
  wire :UZfix_lsu_blkst_pgnum_m_b13_a
  wire :UZfix_lsu_blkst_pgnum_m_b14_z
  wire :UZfix_lsu_blkst_pgnum_m_b14_a
  wire :UZfix_lsu_blkst_pgnum_m_b15_z
  wire :UZfix_lsu_blkst_pgnum_m_b15_a
  wire :UZfix_lsu_blkst_pgnum_m_b16_z
  wire :UZfix_lsu_blkst_pgnum_m_b16_a
  wire :UZfix_lsu_blkst_pgnum_m_b17_z
  wire :UZfix_lsu_blkst_pgnum_m_b17_a
  wire :UZfix_lsu_blkst_pgnum_m_b18_z
  wire :UZfix_lsu_blkst_pgnum_m_b18_a
  wire :UZfix_lsu_blkst_pgnum_m_b19_z
  wire :UZfix_lsu_blkst_pgnum_m_b19_a
  wire :UZfix_lsu_blkst_pgnum_m_b20_z
  wire :UZfix_lsu_blkst_pgnum_m_b20_a
  wire :UZfix_lsu_blkst_pgnum_m_b21_z
  wire :UZfix_lsu_blkst_pgnum_m_b21_a
  wire :UZfix_lsu_blkst_pgnum_m_b22_z
  wire :UZfix_lsu_blkst_pgnum_m_b22_a
  wire :UZfix_lsu_blkst_pgnum_m_b23_z
  wire :UZfix_lsu_blkst_pgnum_m_b23_a
  wire :UZfix_lsu_blkst_pgnum_m_b24_z
  wire :UZfix_lsu_blkst_pgnum_m_b24_a
  wire :UZfix_lsu_blkst_pgnum_m_b25_z
  wire :UZfix_lsu_blkst_pgnum_m_b25_a
  wire :UZfix_lsu_blkst_pgnum_m_b26_z
  wire :UZfix_lsu_blkst_pgnum_m_b26_a
  wire :UZfix_lsu_blkst_pgnum_m_b27_z
  wire :UZfix_lsu_blkst_pgnum_m_b27_a
  wire :UZfix_lsu_blkst_pgnum_m_b28_z
  wire :UZfix_lsu_blkst_pgnum_m_b28_a
  wire :UZfix_lsu_blkst_pgnum_m_b29_z
  wire :UZfix_lsu_blkst_pgnum_m_b29_a
  wire :UZfix_lsu_blkst_pgnum_m_b30_z
  wire :UZfix_lsu_blkst_pgnum_m_b30_a
  wire :UZfix_lsu_blkst_pgnum_m_b31_z
  wire :UZfix_lsu_blkst_pgnum_m_b31_a
  wire :UZfix_lsu_blkst_pgnum_m_b32_z
  wire :UZfix_lsu_blkst_pgnum_m_b32_a
  wire :UZfix_lsu_blkst_pgnum_m_b33_z
  wire :UZfix_lsu_blkst_pgnum_m_b33_a
  wire :UZfix_lsu_blkst_pgnum_m_b34_z
  wire :UZfix_lsu_blkst_pgnum_m_b34_a
  wire :UZfix_lsu_blkst_pgnum_m_b35_z
  wire :UZfix_lsu_blkst_pgnum_m_b35_a
  wire :UZfix_lsu_blkst_pgnum_m_b36_z
  wire :UZfix_lsu_blkst_pgnum_m_b36_a
  wire :UZfix_lsu_blkst_pgnum_m_b37_z
  wire :UZfix_lsu_blkst_pgnum_m_b37_a
  wire :UZfix_lsu_blkst_pgnum_m_b38_z
  wire :UZfix_lsu_blkst_pgnum_m_b38_a
  wire :UZfix_lsu_blkst_pgnum_m_b39_z
  wire :UZfix_lsu_blkst_pgnum_m_b39_a
  wire :pref_pcx_req_stg_si
  wire :pref_ackcnt0_ff_en
  wire :pref_ackcnt0_ff_q, width: 4
  wire :pref_ackcnt0_ff_si, width: 4
  wire :pref_ackcnt1_ff_en
  wire :pref_ackcnt1_ff_q, width: 4
  wire :pref_ackcnt1_ff_si, width: 4
  wire :pref_ackcnt2_ff_en
  wire :pref_ackcnt2_ff_q, width: 4
  wire :pref_ackcnt2_ff_si, width: 4
  wire :pref_ackcnt3_ff_en
  wire :pref_ackcnt3_ff_q, width: 4
  wire :pref_ackcnt3_ff_si, width: 4
  wire :lmq_pcx_pkt_addr_mux_dout, width: 11
  wire :lmq_pcx_pkt_addr_mux_sel0
  wire :lmq_pcx_pkt_addr_mux_sel1
  wire :lmq_pcx_pkt_addr_mux_sel2
  wire :lmq_pcx_pkt_addr_mux_sel3
  wire :lmq_pcx_pkt_addr_ff_q, width: 11
  wire :lmq_pcx_pkt_addr_ff_si, width: 11
  wire :UZfix_lmq_pcx_pkt_addr_minbf_b10_z
  wire :UZfix_lmq_pcx_pkt_addr_minbf_b10_a
  wire :UZfix_lmq_pcx_pkt_addr_minbf_b9_z
  wire :UZfix_lmq_pcx_pkt_addr_minbf_b9_a
  wire :UZfix_lmq_pcx_pkt_addr_minbf_b8_z
  wire :UZfix_lmq_pcx_pkt_addr_minbf_b8_a
  wire :UZfix_lmq_pcx_pkt_addr_minbf_b7_z
  wire :UZfix_lmq_pcx_pkt_addr_minbf_b7_a
  wire :UZfix_lmq_pcx_pkt_addr_minbf_b6_z
  wire :UZfix_lmq_pcx_pkt_addr_minbf_b6_a
  wire :UZfix_lmq_pcx_pkt_addr_minbf_b5_z
  wire :UZfix_lmq_pcx_pkt_addr_minbf_b5_a
  wire :UZfix_lmq_pcx_pkt_addr_minbf_b4_z
  wire :UZfix_lmq_pcx_pkt_addr_minbf_b4_a
  wire :UZfix_lsu_dcache_fill_addr_e_err_b10_z
  wire :UZfix_lsu_dcache_fill_addr_e_err_b10_a
  wire :UZfix_lsu_dcache_fill_addr_e_err_b9_z
  wire :UZfix_lsu_dcache_fill_addr_e_err_b9_a
  wire :UZfix_lsu_dcache_fill_addr_e_err_b8_z
  wire :UZfix_lsu_dcache_fill_addr_e_err_b8_a
  wire :UZfix_lsu_dcache_fill_addr_e_err_b7_z
  wire :UZfix_lsu_dcache_fill_addr_e_err_b7_a
  wire :UZfix_lsu_dcache_fill_addr_e_err_b6_z
  wire :UZfix_lsu_dcache_fill_addr_e_err_b6_a
  wire :UZfix_lsu_dcache_fill_addr_e_err_b5_z
  wire :UZfix_lsu_dcache_fill_addr_e_err_b5_a
  wire :UZfix_lsu_dcache_fill_addr_e_err_b4_z
  wire :UZfix_lsu_dcache_fill_addr_e_err_b4_a
  wire :lmq_ldd_vld_mux_dout
  wire :lmq_ldd_vld_mux_sel0
  wire :lmq_ldd_vld_mux_sel1
  wire :lmq_ldd_vld_mux_sel2
  wire :lmq_ldd_vld_mux_sel3
  wire :lmq_ldd_vld_ff_q
  wire :lmq_ldd_vld_ff_si
  wire :lmq_l2fill_fp_ff_si
  wire :lmq_ncache_ld_ff_si
  wire :lmq_ldfill_way_mux_dout, width: 2
  wire :lmq_ldfill_way_mux_sel0
  wire :lmq_ldfill_way_mux_sel1
  wire :lmq_ldfill_way_mux_sel2
  wire :lmq_ldfill_way_mux_sel3
  wire :lmq_ldfill_way_ff_q, width: 2
  wire :lmq_ldfill_way_ff_si, width: 2
  wire :lmq_ld_rq_type_mux_dout, width: 3
  wire :lmq_ld_rq_type_mux_sel0
  wire :lmq_ld_rq_type_mux_sel1
  wire :lmq_ld_rq_type_mux_sel2
  wire :lmq_ld_rq_type_mux_sel3
  wire :lmq_ld_rq_type_e_ff_q, width: 3
  wire :lmq_ld_rq_type_e_ff_si, width: 3
  wire :dcache_wr_size_e_mux_dout, width: 2
  wire :dcache_wr_size_e_mux_in0, width: 2
  wire :dcache_wr_size_e_mux_sel1
  wire :lmq_byp_misc_stgm_din, width: 5
  wire :lmq_byp_misc_stgm_q, width: 5
  wire :lmq_byp_misc_stgm_si, width: 5
  wire :lsu_ld_inst_vld_g_0_0
  wire :lsu_ld_inst_vld_g_1_1
  wire :lsu_ld_inst_vld_g_2_2
  wire :lsu_ld_inst_vld_g_3_3
  wire :asi_state_wr_thrd_0_0
  wire :asi_state_wr_thrd_1_1
  wire :asi_state_wr_thrd_2_2
  wire :asi_state_wr_thrd_3_3
  wire :pctxt_state_wr_thrd_0_0
  wire :pctxt_state_wr_thrd_1_1
  wire :pctxt_state_wr_thrd_2_2
  wire :pctxt_state_wr_thrd_3_3
  wire :sctxt_state_wr_thrd_0_0
  wire :sctxt_state_wr_thrd_1_1
  wire :sctxt_state_wr_thrd_2_2
  wire :sctxt_state_wr_thrd_3_3
  wire :lsu_ctl_state_wr_en_0_0
  wire :lsu_ctl_state_wr_en_1_1
  wire :lsu_ctl_state_wr_en_2_2
  wire :lsu_ctl_state_wr_en_3_3
  wire :lctl_rst_0_0
  wire :lctl_rst_1_1
  wire :lctl_rst_2_2
  wire :lctl_rst_3_3
  wire :lsuctl_ctlbits_wr_en_0_0
  wire :lsuctl_ctlbits_wr_en_1_1
  wire :lsuctl_ctlbits_wr_en_2_2
  wire :lsuctl_ctlbits_wr_en_3_3
  wire :tap_thread_0_0
  wire :tap_thread_1_1
  wire :tap_thread_2_2
  wire :tap_thread_3_3
  wire :dfture_tap_rd_0_0
  wire :dfture_tap_rd_1_1
  wire :dfture_tap_rd_2_2
  wire :dfture_tap_rd_3_3
  wire :dfture_tap_wr_0_0
  wire :dfture_tap_wr_1_1
  wire :dfture_tap_wr_2_2
  wire :dfture_tap_wr_3_3
  wire :dfture_tap_rd_en_0_0
  wire :dfture_tap_rd_en_1_1
  wire :dfture_tap_rd_en_2_2
  wire :dfture_tap_rd_en_3_3
  wire :pid_state_wr_en_0_0
  wire :pid_state_wr_en_1_1
  wire :pid_state_wr_en_2_2
  wire :pid_state_wr_en_3_3
  wire :misc_ctl_sel_din_0_0
  wire :misc_ctl_sel_din_1_1
  wire :misc_ctl_sel_din_2_2
  wire :misc_ctl_sel_din_3_3
  wire :lsu_asi_sel_fmx1_0_0
  wire :lsu_asi_sel_fmx1_1_1
  wire :lsu_asi_sel_fmx1_2_2
  wire :lsu_asi_sel_fmx2_0_0
  wire :lsu_asi_sel_fmx2_1_1
  wire :lsu_asi_sel_fmx2_2_2
  wire :lsu_asi_illgl_va_cmplt_0_0
  wire :lsu_asi_illgl_va_cmplt_1_1
  wire :lsu_asi_illgl_va_cmplt_2_2
  wire :lsu_asi_illgl_va_cmplt_3_3
  wire :lsu_way_hit_0_0
  wire :lsu_way_hit_1_1
  wire :lsu_way_hit_2_2
  wire :lsu_way_hit_3_3
  wire :ldbyp_tid_m_0_0
  wire :ldbyp_tid_m_1_1
  wire :dva_fill_bit_wr_en_e_0_0
  wire :dva_fill_bit_wr_en_e_1_1
  wire :dva_fill_bit_wr_en_e_2_2
  wire :dva_fill_bit_wr_en_e_3_3
  wire :dva_fill_bit_wr_en_e_4_4
  wire :dva_fill_bit_wr_en_e_5_5
  wire :dva_fill_bit_wr_en_e_6_6
  wire :dva_fill_bit_wr_en_e_7_7
  wire :dva_fill_bit_wr_en_e_8_8
  wire :dva_fill_bit_wr_en_e_9_9
  wire :dva_fill_bit_wr_en_e_10_10
  wire :dva_fill_bit_wr_en_e_11_11
  wire :dva_fill_bit_wr_en_e_12_12
  wire :dva_fill_bit_wr_en_e_13_13
  wire :dva_fill_bit_wr_en_e_14_14
  wire :dva_fill_bit_wr_en_e_15_15
  wire :pref_tlbmiss_cmplt_0_0
  wire :pref_tlbmiss_cmplt_1_1
  wire :pref_tlbmiss_cmplt_2_2
  wire :pref_tlbmiss_cmplt_3_3
  wire :lsu_ifu_ldst_cmplt_0_0
  wire :lsu_ifu_ldst_cmplt_1_1
  wire :lsu_ifu_ldst_cmplt_2_2
  wire :lsu_ifu_ldst_cmplt_3_3
  wire :fifo_top_0_0
  wire :fifo_top_1_1
  wire :fifo_top_2_2
  wire :fifo_top_3_3
  wire :fifo_top_wr_0_0
  wire :fifo_top_wr_1_1
  wire :fifo_top_wr_2_2
  wire :fifo_top_wr_3_3
  wire :tlb_st_data_sel_m_0_0
  wire :tlb_st_data_sel_m_1_1
  wire :tlb_st_data_sel_m_2_2
  wire :tlb_st_data_sel_m_3_3
  wire :lsu_tlb_st_sel_m_0_0
  wire :lsu_tlb_st_sel_m_1_1
  wire :lsu_tlb_st_sel_m_2_2
  wire :lsu_tlb_st_sel_m_3_3
  wire :lsu_tlu_tlb_access_tid_m_0_0
  wire :lsu_tlu_tlb_access_tid_m_1_1
  wire :ackcnt_en_0_0
  wire :ackcnt_en_1_1
  wire :ackcnt_en_2_2
  wire :ackcnt_en_3_3
  wire :no_spc_rmo_st_0_0
  wire :no_spc_rmo_st_1_1
  wire :no_spc_rmo_st_2_2
  wire :no_spc_rmo_st_3_3
  wire :lsu_outstanding_rmo_st_max_0_0
  wire :lsu_outstanding_rmo_st_max_1_1
  wire :lsu_outstanding_rmo_st_max_2_2
  wire :lsu_outstanding_rmo_st_max_3_3
  wire :ctxt_sel_e_2_2
  wire :dtag_parity_error_0_0
  wire :dtag_parity_error_1_1
  wire :dtag_parity_error_2_2
  wire :dtag_parity_error_3_3
  wire :tlb_err_en_w2_0_0
  wire :tlb_err_en_w2_1_1
  wire :tlb_err_en_w2_2_2
  wire :tlb_err_en_w2_3_3
  wire :intld_byp_cmplt_0_0
  wire :intld_byp_cmplt_1_1
  wire :intld_byp_cmplt_2_2
  wire :intld_byp_cmplt_3_3
  wire :lmq_byp_data_fmx_sel_0_0
  wire :lmq_byp_data_fmx_sel_1_1
  wire :lmq_byp_data_fmx_sel_2_2
  wire :lmq_byp_data_fmx_sel_3_3
  wire :lmq_byp_data_en_w2_0_0
  wire :lmq_byp_data_en_w2_1_1
  wire :lmq_byp_data_en_w2_2_2
  wire :lmq_byp_data_en_w2_3_3
  wire :ldxa_illgl_va_cmplt_0_0
  wire :ldxa_illgl_va_cmplt_1_1
  wire :ldxa_illgl_va_cmplt_2_2
  wire :ldxa_illgl_va_cmplt_3_3
  wire :lmq_byp_ldxa_sel0_0_0
  wire :lmq_byp_ldxa_sel0_1_1
  wire :lmq_byp_ldxa_sel0_2_2
  wire :lmq_byp_data_sel0_0_0
  wire :lmq_byp_data_sel0_1_1
  wire :lmq_byp_data_sel0_2_2
  wire :lmq_byp_data_sel0_3_3
  wire :lmq_byp_ldxa_sel1_0_0
  wire :lmq_byp_ldxa_sel1_1_1
  wire :lmq_byp_ldxa_sel1_2_2
  wire :lmq_byp_data_sel1_0_0
  wire :lmq_byp_data_sel1_1_1
  wire :lmq_byp_data_sel1_2_2
  wire :lmq_byp_data_sel1_3_3
  wire :lmq_byp_ldxa_sel2_0_0
  wire :lmq_byp_ldxa_sel2_1_1
  wire :lmq_byp_ldxa_sel2_2_2
  wire :lmq_byp_data_sel2_0_0
  wire :lmq_byp_data_sel2_1_1
  wire :lmq_byp_data_sel2_2_2
  wire :lmq_byp_data_sel2_3_3
  wire :lmq_byp_ldxa_sel3_0_0
  wire :lmq_byp_ldxa_sel3_1_1
  wire :lmq_byp_ldxa_sel3_2_2
  wire :lmq_byp_data_sel3_0_0
  wire :lmq_byp_data_sel3_1_1
  wire :lmq_byp_data_sel3_2_2
  wire :lmq_byp_data_sel3_3_3
  wire :bypass_sel_0_0
  wire :bypass_sel_1_1
  wire :bypass_sel_2_2
  wire :bypass_sel_3_3
  wire :ld_thrd_byp_sel_e_0_0
  wire :ld_thrd_byp_sel_e_1_1
  wire :ld_thrd_byp_sel_e_2_2
  wire :ld_thrd_byp_sel_e_3_3
  wire :ld_thrd_byp_mxsel_m_0_0
  wire :ld_thrd_byp_mxsel_m_1_1
  wire :ld_thrd_byp_mxsel_m_2_2
  wire :ld_thrd_byp_mxsel_m_3_3
  wire :lmq_byp_ldxa_mxsel0_1_0, width: 2
  wire :lmq_byp_ldxa_mxsel0_2_2
  wire :lmq_byp_ldxa_mxsel1_1_0, width: 2
  wire :lmq_byp_ldxa_mxsel1_2_2
  wire :lmq_byp_ldxa_mxsel2_1_0, width: 2
  wire :lmq_byp_ldxa_mxsel2_2_2
  wire :lmq_byp_ldxa_mxsel3_1_0, width: 2
  wire :lmq_byp_ldxa_mxsel3_2_2
  wire :lmq_byp_data_mxsel0_0_0
  wire :lmq_byp_data_mxsel0_1_1
  wire :lmq_byp_data_mxsel0_2_2
  wire :lmq_byp_data_mxsel0_3_3
  wire :lmq_byp_data_mxsel1_0_0
  wire :lmq_byp_data_mxsel1_1_1
  wire :lmq_byp_data_mxsel1_2_2
  wire :lmq_byp_data_mxsel1_3_3
  wire :lmq_byp_data_mxsel2_0_0
  wire :lmq_byp_data_mxsel2_1_1
  wire :lmq_byp_data_mxsel2_2_2
  wire :lmq_byp_data_mxsel2_3_3
  wire :lmq_byp_data_mxsel3_0_0
  wire :lmq_byp_data_mxsel3_1_1
  wire :lmq_byp_data_mxsel3_2_2
  wire :lmq_byp_data_mxsel3_3_3
  wire :squash_byp_cmplt_0_0
  wire :squash_byp_cmplt_1_1
  wire :squash_byp_cmplt_2_2
  wire :squash_byp_cmplt_3_3
  wire :async_err_tid_e_0_0
  wire :async_err_tid_e_1_1
  wire :lsu_err_addr_sel_0_0
  wire :lsu_err_addr_sel_1_1
  wire :lsu_err_addr_sel_2_2
  wire :lsu_encd_way_hit_0_0
  wire :lsu_encd_way_hit_1_1
  wire :rwaddr_dcd_part_0_0
  wire :rwaddr_dcd_part_1_1
  wire :rwaddr_dcd_part_2_2
  wire :rwaddr_dcd_part_3_3
  wire :rwaddr_dcd_part_4_4
  wire :rwaddr_dcd_part_5_5
  wire :rwaddr_dcd_part_6_6
  wire :rwaddr_dcd_part_7_7
  wire :waddr_dcd_part_0_0
  wire :waddr_dcd_part_1_1
  wire :waddr_dcd_part_2_2
  wire :waddr_dcd_part_3_3
  wire :waddr_dcd_part_4_4
  wire :waddr_dcd_part_5_5
  wire :waddr_dcd_part_6_6
  wire :waddr_dcd_part_7_7
  wire :waddr_dcd_0_0
  wire :waddr_dcd_1_1
  wire :waddr_dcd_2_2
  wire :waddr_dcd_3_3
  wire :waddr_dcd_4_4
  wire :waddr_dcd_5_5
  wire :waddr_dcd_6_6
  wire :waddr_dcd_7_7
  wire :waddr_dcd_8_8
  wire :waddr_dcd_9_9
  wire :waddr_dcd_10_10
  wire :waddr_dcd_11_11
  wire :waddr_dcd_12_12
  wire :waddr_dcd_13_13
  wire :waddr_dcd_14_14
  wire :waddr_dcd_15_15
  wire :byte_wr_enable_0_0
  wire :byte_wr_enable_1_1
  wire :byte_wr_enable_2_2
  wire :byte_wr_enable_3_3
  wire :byte_wr_enable_4_4
  wire :byte_wr_enable_5_5
  wire :byte_wr_enable_6_6
  wire :byte_wr_enable_7_7
  wire :byte_wr_enable_8_8
  wire :byte_wr_enable_9_9
  wire :byte_wr_enable_10_10
  wire :byte_wr_enable_11_11
  wire :byte_wr_enable_12_12
  wire :byte_wr_enable_13_13
  wire :byte_wr_enable_14_14
  wire :byte_wr_enable_15_15
  wire :misc_baddr_m_0_0
  wire :misc_baddr_m_1_1
  wire :misc_baddr_m_2_2
  wire :misc_baddr_m_3_3
  wire :misc_baddr_m_4_4
  wire :misc_baddr_m_5_5
  wire :misc_baddr_m_6_6
  wire :misc_baddr_m_7_7
  wire :morphed_addr_m_0_0
  wire :morphed_addr_m_1_1
  wire :morphed_addr_m_2_2
  wire :morphed_addr_m_3_3
  wire :morphed_addr_m_4_4
  wire :morphed_addr_m_5_5
  wire :morphed_addr_m_6_6
  wire :morphed_addr_m_7_7
  wire :lsu_atomic_pkt2_bsel_g_0_0
  wire :lsu_atomic_pkt2_bsel_g_1_1
  wire :lsu_atomic_pkt2_bsel_g_2_2
  wire :lsu_pcx_pref_issue_0_0
  wire :lsu_pcx_pref_issue_1_1
  wire :lsu_pcx_pref_issue_2_2
  wire :lsu_pcx_pref_issue_3_3
  wire :lsu_cpx_pref_ack_0_0
  wire :lsu_cpx_pref_ack_1_1
  wire :lsu_cpx_pref_ack_2_2
  wire :lsu_cpx_pref_ack_3_3
  wire :pref_ackcnt_en_0_0
  wire :pref_ackcnt_en_1_1
  wire :pref_ackcnt_en_2_2
  wire :pref_ackcnt_en_3_3
  wire :no_spc_pref_0_0
  wire :no_spc_pref_1_1
  wire :no_spc_pref_2_2
  wire :no_spc_pref_3_3
  wire :dfq_byp_thrd_sel_0_0
  wire :dfq_byp_thrd_sel_1_1
  wire :dfq_byp_thrd_sel_2_2
  wire :dfq_byp_thrd_sel_3_3
  wire :bist_way_e_0_0
  wire :bist_way_e_1_1
  wire :bist_way_e_2_2
  wire :bist_way_e_3_3
  wire :lsu_dcache_fill_way_e_0_0
  wire :lsu_dcache_fill_way_e_1_1
  wire :lsu_dcache_fill_way_e_2_2
  wire :lsu_dcache_fill_way_e_3_3
  wire :dfq_thread_e_0_0
  wire :dfq_thread_e_1_1
  wire :dfq_thread_e_2_2
  wire :dfq_thread_e_3_3
  wire :dfq_byp_sel_e_0_0
  wire :dfq_byp_sel_e_1_1
  wire :dfq_byp_sel_e_2_2
  wire :dfq_byp_sel_e_3_3
  wire :lmq_byp_misc_sel_e_0_0
  wire :lmq_byp_misc_sel_e_1_1
  wire :lmq_byp_misc_sel_e_2_2
  wire :lmq_byp_misc_sel_e_3_3
  wire :pend_atm_ld_ue_0_0
  wire :pend_atm_ld_ue_1_1
  wire :pend_atm_ld_ue_2_2
  wire :pend_atm_ld_ue_3_3

  instance :rstff, DffrlAsync, SIZE: 1
  port :grst_l => [:rstff, :din]
  port :clk => [:rstff, :clk]
  port :arst_l => [:rstff, :rst_l]
  port [:rstff, :q] => :dbb_reset_l
  port :se => [:rstff, :se]
  port :rstff_si => [:rstff, :si]

  instance :mbist_stge, DffS76, SIZE: 2
  port :mbist_stge_din => [:mbist_stge, :din]
  port :clk => [:mbist_stge, :clk]
  port [:mbist_stge, :q] => :mbist_stge_q
  port :se => [:mbist_stge, :se]
  port :mbist_stge_si => [:mbist_stge, :si]

  instance :stge_ad_e, DffS0, SIZE: 1
  port :ifu_lsu_memref_d => [:stge_ad_e, :din]
  port :clk => [:stge_ad_e, :clk]
  port [:stge_ad_e, :q] => :memref_e
  port :se => [:stge_ad_e, :se]
  port :stge_ad_e_si => [:stge_ad_e, :si]

  instance :stg_d1, DffS76, SIZE: 2
  port :stg_d1_din => [:stg_d1, :din]
  port :clk => [:stg_d1, :clk]
  port [:stg_d1, :q] => :stg_d1_q
  port :se => [:stg_d1, :se]
  port :stg_d1_si => [:stg_d1, :si]

  instance :stgw_ivld, DffS0, SIZE: 1
  port :flush_w_inst_vld_m => [:stgw_ivld, :din]
  port :clk => [:stgw_ivld, :clk]
  port [:stgw_ivld, :q] => :lsu_inst_vld_w
  port :se => [:stgw_ivld, :se]
  port :stgw_ivld_si => [:stgw_ivld, :si]

  instance :ifu_tlu_flush_stgw, DffS73, SIZE: 4
  port :ifu_tlu_flush_stgw_din => [:ifu_tlu_flush_stgw, :din]
  port :clk => [:ifu_tlu_flush_stgw, :clk]
  port [:ifu_tlu_flush_stgw, :q] => :ifu_tlu_flush_stgw_q
  port :se => [:ifu_tlu_flush_stgw, :se]
  port :ifu_tlu_flush_stgw_si => [:ifu_tlu_flush_stgw, :si]

  instance :UZfix_ifu_tlu_flush_fd_w, BwU1Buf30x
  port [:UZfix_ifu_tlu_flush_fd_w, :z] => :ifu_tlu_flush_fd_w
  port :ifu_tlu_flush_fd_w_q => [:UZfix_ifu_tlu_flush_fd_w, :a]

  instance :UZfix_ifu_tlu_flush_fd2_w, BwU1Buf30x
  port [:UZfix_ifu_tlu_flush_fd2_w, :z] => :ifu_tlu_flush_fd2_w
  port :ifu_tlu_flush_fd2_w_q => [:UZfix_ifu_tlu_flush_fd2_w, :a]

  instance :UZfix_ifu_tlu_flush_fd3_w, BwU1Buf30x
  port [:UZfix_ifu_tlu_flush_fd3_w, :z] => :ifu_tlu_flush_fd3_w
  port :ifu_tlu_flush_fd3_w_q => [:UZfix_ifu_tlu_flush_fd3_w, :a]

  instance :aspace_e, DffS0, SIZE: 1
  port :ifu_lsu_alt_space_d => [:aspace_e, :din]
  port :clk => [:aspace_e, :clk]
  port [:aspace_e, :q] => :alt_space_e
  port :se => [:aspace_e, :se]
  port :aspace_e_si => [:aspace_e, :si]

  instance :aspace_stgm, DffS76, SIZE: 2
  port :aspace_stgm_din => [:aspace_stgm, :din]
  port :clk => [:aspace_stgm, :clk]
  port [:aspace_stgm, :q] => :aspace_stgm_q
  port :se => [:aspace_stgm, :se]
  port :aspace_stgm_si => [:aspace_stgm, :si]

  instance :aspace_stgg, DffS76, SIZE: 2
  port :aspace_stgg_din => [:aspace_stgg, :din]
  port :clk => [:aspace_stgg, :clk]
  port [:aspace_stgg, :q] => :aspace_stgg_q
  port :se => [:aspace_stgg, :se]
  port :aspace_stgg_si => [:aspace_stgg, :si]

  instance :tlz_stgd1, DffS73, SIZE: 4
  port :tlu_lsu_tl_zero => [:tlz_stgd1, :din]
  port :clk => [:tlz_stgd1, :clk]
  port [:tlz_stgd1, :q] => :tlz_stgd1_q
  port :se => [:tlz_stgd1, :se]
  port :tlz_stgd1_si => [:tlz_stgd1, :si]

  instance :trap_level_zero_mux, Mux4ds272, SIZE: 1
  port [:trap_level_zero_mux, :dout] => :thread_tl_zero
  port :trap_level_zero_mux_in0 => [:trap_level_zero_mux, :in0]
  port :trap_level_zero_mux_in1 => [:trap_level_zero_mux, :in1]
  port :trap_level_zero_mux_in2 => [:trap_level_zero_mux, :in2]
  port :trap_level_zero_mux_in3 => [:trap_level_zero_mux, :in3]
  port :thread0_e => [:trap_level_zero_mux, :sel0]
  port :thread1_e => [:trap_level_zero_mux, :sel1]
  port :thread2_e => [:trap_level_zero_mux, :sel2]
  port :thread3_e => [:trap_level_zero_mux, :sel3]

  instance :ttlz_stgm, DffS0, SIZE: 1
  port :thread_tl_zero => [:ttlz_stgm, :din]
  port :clk => [:ttlz_stgm, :clk]
  port [:ttlz_stgm, :q] => :thread_tl_zero_m
  port :se => [:ttlz_stgm, :se]
  port :ttlz_stgm_si => [:ttlz_stgm, :si]

  instance :psam_stgd1, DffS73, SIZE: 4
  port :tlu_lsu_pstate_am => [:psam_stgd1, :din]
  port :clk => [:psam_stgd1, :clk]
  port [:psam_stgd1, :q] => :psam_stgd1_q
  port :se => [:psam_stgd1, :se]
  port :psam_stgd1_si => [:psam_stgd1, :si]

  instance :pstate_am_mux, Mux4ds272, SIZE: 1
  port [:pstate_am_mux, :dout] => :lsu_dtlb_addr_mask_l_e
  port :pstate_am_mux_in0 => [:pstate_am_mux, :in0]
  port :pstate_am_mux_in1 => [:pstate_am_mux, :in1]
  port :pstate_am_mux_in2 => [:pstate_am_mux, :in2]
  port :pstate_am_mux_in3 => [:pstate_am_mux, :in3]
  port :thread0_e => [:pstate_am_mux, :sel0]
  port :thread1_e => [:pstate_am_mux, :sel1]
  port :thread2_e => [:pstate_am_mux, :sel2]
  port :thread3_e => [:pstate_am_mux, :sel3]

  instance :twr_stgd1, DffreS107, SIZE: 1
  port :admp_write => [:twr_stgd1, :din]
  port :admp_rst => [:twr_stgd1, :rst]
  port :admp_write => [:twr_stgd1, :en]
  port :clk => [:twr_stgd1, :clk]
  port [:twr_stgd1, :q] => :local_dtlb_wr_vld_g
  port :se => [:twr_stgd1, :se]
  port :twr_stgd1_si => [:twr_stgd1, :si]

  instance :UZsize_lsu_dtlb_dmp_all_e, BwU1Buf5x
  port [:UZsize_lsu_dtlb_dmp_all_e, :z] => :lsu_dtlb_dmp_all_e
  port :lsu_dtlb_dmp_all_e_tmp => [:UZsize_lsu_dtlb_dmp_all_e, :a]

  instance :tlbop_stgd1, DffS101, SIZE: 5
  port :tlbop_stgd1_din => [:tlbop_stgd1, :din]
  port :clk => [:tlbop_stgd1, :clk]
  port [:tlbop_stgd1, :q] => :tlbop_stgd1_q
  port :se => [:tlbop_stgd1, :se]
  port :tlbop_stgd1_si => [:tlbop_stgd1, :si]

  instance :tlbinit_stgd1, DffS0, SIZE: 1
  port :tlbop_init => [:tlbinit_stgd1, :din]
  port :clk => [:tlbinit_stgd1, :clk]
  port [:tlbinit_stgd1, :q] => :tlbop_init_d1
  port :se => [:tlbinit_stgd1, :se]
  port :tlbinit_stgd1_si => [:tlbinit_stgd1, :si]

  instance :tlbinit_stgd2, DffS0, SIZE: 1
  port :tlbinit_stgd2_din => [:tlbinit_stgd2, :din]
  port :clk => [:tlbinit_stgd2, :clk]
  port [:tlbinit_stgd2, :q] => :tlbop_init_d2
  port :se => [:tlbinit_stgd2, :se]
  port :tlbinit_stgd2_si => [:tlbinit_stgd2, :si]

  instance :tlbinit_stgd3, DffS0, SIZE: 1
  port :tlbinit_stgd3_din => [:tlbinit_stgd3, :din]
  port :clk => [:tlbinit_stgd3, :clk]
  port [:tlbinit_stgd3, :q] => :tlbop_init_d3
  port :se => [:tlbinit_stgd3, :se]
  port :tlbinit_stgd3_si => [:tlbinit_stgd3, :si]

  instance :tlbinit_stgd4, DffS0, SIZE: 1
  port :tlbinit_stgd4_din => [:tlbinit_stgd4, :din]
  port :clk => [:tlbinit_stgd4, :clk]
  port [:tlbinit_stgd4, :q] => :tlbop_init_d4
  port :se => [:tlbinit_stgd4, :se]
  port :tlbinit_stgd4_si => [:tlbinit_stgd4, :si]

  instance :tlbinit_stgd5, DffS0, SIZE: 1
  port :tlbinit_stgd5_din => [:tlbinit_stgd5, :din]
  port :clk => [:tlbinit_stgd5, :clk]
  port [:tlbinit_stgd5, :q] => :tlbop_init_d5
  port :se => [:tlbinit_stgd5, :se]
  port :tlbinit_stgd5_si => [:tlbinit_stgd5, :si]

  instance :dn_stgd1, DffS67, SIZE: 3
  port :dn_stgd1_din => [:dn_stgd1, :din]
  port :clk => [:dn_stgd1, :clk]
  port [:dn_stgd1, :q] => :dn_stgd1_q
  port :se => [:dn_stgd1, :se]
  port :dn_stgd1_si => [:dn_stgd1, :si]

  instance :dinv_stgd1, DffS0, SIZE: 1
  port :dtlb_inv_all_din => [:dinv_stgd1, :din]
  port :clk => [:dinv_stgd1, :clk]
  port [:dinv_stgd1, :q] => :dtlb_inv_all_m
  port :se => [:dinv_stgd1, :se]
  port :dinv_stgd1_si => [:dinv_stgd1, :si]

  instance :dn_stgd2, DffS67, SIZE: 3
  port :dn_stgd2_din => [:dn_stgd2, :din]
  port :clk => [:dn_stgd2, :clk]
  port [:dn_stgd2, :q] => :dn_stgd2_q
  port :se => [:dn_stgd2, :se]
  port :dn_stgd2_si => [:dn_stgd2, :si]

  instance :stctl_stg_e, DffS99, SIZE: 8
  port :stctl_stg_e_din => [:stctl_stg_e, :din]
  port :clk => [:stctl_stg_e, :clk]
  port [:stctl_stg_e, :q] => :stctl_stg_e_q
  port :se => [:stctl_stg_e, :se]
  port :stctl_stg_e_si => [:stctl_stg_e, :si]

  instance :stctl_stg_m, DffS76, SIZE: 2
  port :stctl_stg_m_din => [:stctl_stg_m, :din]
  port :clk => [:stctl_stg_m, :clk]
  port [:stctl_stg_m, :q] => :stctl_stg_m_q
  port :se => [:stctl_stg_m, :se]
  port :stctl_stg_m_si => [:stctl_stg_m, :si]

  instance :stctl_stg_w, DffS76, SIZE: 2
  port :stctl_stg_w_din => [:stctl_stg_w, :din]
  port :clk => [:stctl_stg_w, :clk]
  port [:stctl_stg_w, :q] => :stctl_stg_w_q
  port :se => [:stctl_stg_w, :se]
  port :stctl_stg_w_si => [:stctl_stg_w, :si]

  instance :asi_stgw, DffS67, SIZE: 3
  port :asi_stgw_din => [:asi_stgw, :din]
  port :clk => [:asi_stgw, :clk]
  port [:asi_stgw, :q] => :asi_stgw_q
  port :se => [:asi_stgw, :se]
  port :asi_stgw_si => [:asi_stgw, :si]

  instance :stai_stgm, DffS76, SIZE: 2
  port :stai_stgm_din => [:stai_stgm, :din]
  port :clk => [:stai_stgm, :clk]
  port [:stai_stgm, :q] => :stai_stgm_q
  port :se => [:stai_stgm, :se]
  port :stai_stgm_si => [:stai_stgm, :si]

  instance :stai_stgg, DffS76, SIZE: 2
  port :stai_stgg_din => [:stai_stgg, :din]
  port :clk => [:stai_stgg, :clk]
  port [:stai_stgg, :q] => :stai_stgg_q
  port :se => [:stai_stgg, :se]
  port :stai_stgg_si => [:stai_stgg, :si]

  instance :asistate_stgg, DffS99, SIZE: 8
  port :lsu_dctl_asi_state_m => [:asistate_stgg, :din]
  port :clk => [:asistate_stgg, :clk]
  port [:asistate_stgg, :q] => :asistate_stgg_q
  port :se => [:asistate_stgg, :se]
  port :asistate_stgg_si => [:asistate_stgg, :si]

  instance :dbyp_stgm, DffS76, SIZE: 2
  port :dbyp_stgm_din => [:dbyp_stgm, :din]
  port :clk => [:dbyp_stgm, :clk]
  port [:dbyp_stgm, :q] => :dbyp_stgm_q
  port :se => [:dbyp_stgm, :se]
  port :dbyp_stgm_si => [:dbyp_stgm, :si]

  instance :dbyp_stgg, DffS76, SIZE: 2
  port :dbyp_stgg_din => [:dbyp_stgg, :din]
  port :clk => [:dbyp_stgg, :clk]
  port [:dbyp_stgg, :q] => :dbyp_stgg_q
  port :se => [:dbyp_stgg, :se]
  port :dbyp_stgg_si => [:dbyp_stgg, :si]

  instance :UZsize_ctl_reg0_b0, BwU1Buf1x
  port [:UZsize_ctl_reg0_b0, :z] => :lsu_ctl_reg0_bf_b0
  port :UZsize_ctl_reg0_b0_a => [:UZsize_ctl_reg0_b0, :a]

  instance :UZsize_ctl_reg0_b2, BwU1Buf1x
  port [:UZsize_ctl_reg0_b2, :z] => :lsu_ctl_reg0_bf_b2
  port :UZsize_ctl_reg0_b2_a => [:UZsize_ctl_reg0_b2, :a]

  instance :UZsize_ctl_reg1_b0, BwU1Buf1x
  port [:UZsize_ctl_reg1_b0, :z] => :lsu_ctl_reg1_bf_b0
  port :UZsize_ctl_reg1_b0_a => [:UZsize_ctl_reg1_b0, :a]

  instance :UZsize_ctl_reg1_b2, BwU1Buf1x
  port [:UZsize_ctl_reg1_b2, :z] => :lsu_ctl_reg1_bf_b2
  port :UZsize_ctl_reg1_b2_a => [:UZsize_ctl_reg1_b2, :a]

  instance :UZsize_ctl_reg2_b0, BwU1Buf1x
  port [:UZsize_ctl_reg2_b0, :z] => :lsu_ctl_reg2_bf_b0
  port :UZsize_ctl_reg2_b0_a => [:UZsize_ctl_reg2_b0, :a]

  instance :UZsize_ctl_reg2_b2, BwU1Buf1x
  port [:UZsize_ctl_reg2_b2, :z] => :lsu_ctl_reg2_bf_b2
  port :UZsize_ctl_reg2_b2_a => [:UZsize_ctl_reg2_b2, :a]

  instance :UZsize_ctl_reg3_b0, BwU1Buf1x
  port [:UZsize_ctl_reg3_b0, :z] => :lsu_ctl_reg3_bf_b0
  port :UZsize_ctl_reg3_b0_a => [:UZsize_ctl_reg3_b0, :a]

  instance :UZsize_ctl_reg3_b2, BwU1Buf1x
  port [:UZsize_ctl_reg3_b2, :z] => :lsu_ctl_reg3_bf_b2
  port :UZsize_ctl_reg3_b2_a => [:UZsize_ctl_reg3_b2, :a]

  instance :iobvld_stg, DffS0, SIZE: 1
  port :lsu_iobrdge_fwd_pkt_vld => [:iobvld_stg, :din]
  port :clk => [:iobvld_stg, :clk]
  port [:iobvld_stg, :q] => :iob_fwdpkt_vld
  port :se => [:iobvld_stg, :se]
  port :iobvld_stg_si => [:iobvld_stg, :si]

  instance :dcrw_stge, DffS76, SIZE: 2
  port :dcrw_stge_din => [:dcrw_stge, :din]
  port :clk => [:dcrw_stge, :clk]
  port [:dcrw_stge, :q] => :dcrw_stge_q
  port :se => [:dcrw_stge, :se]
  port :dcrw_stge_si => [:dcrw_stge, :si]

  instance :bstrw_stge, DffS0, SIZE: 1
  port :bist_tap_wr => [:bstrw_stge, :din]
  port :clk => [:bstrw_stge, :clk]
  port [:bstrw_stge, :q] => :bstrw_stge_q
  port :se => [:bstrw_stge, :se]
  port :bstrw_stge_si => [:bstrw_stge, :si]

  instance :mrgnrw_stge, DffS0, SIZE: 1
  port :mrgn_tap_wr => [:mrgnrw_stge, :din]
  port :clk => [:mrgnrw_stge, :clk]
  port [:mrgnrw_stge, :q] => :mrgnrw_stge_q
  port :se => [:mrgnrw_stge, :se]
  port :mrgnrw_stge_si => [:mrgnrw_stge, :si]

  instance :dftrw_stge, DffS99, SIZE: 8
  port :dftrw_stge_din => [:dftrw_stge, :din]
  port :clk => [:dftrw_stge, :clk]
  port [:dftrw_stge, :q] => :dftrw_stge_q
  port :se => [:dftrw_stge, :se]
  port :dftrw_stge_si => [:dftrw_stge, :si]

  instance :bistdcd_stw, DffS76, SIZE: 2
  port :bistdcd_stw_din => [:bistdcd_stw, :din]
  port :clk => [:bistdcd_stw, :clk]
  port [:bistdcd_stw, :q] => :bistdcd_stw_q
  port :se => [:bistdcd_stw, :se]
  port :bistdcd_stw_si => [:bistdcd_stw, :si]

  instance :mrgndcd_stw, DffS76, SIZE: 2
  port :mrgndcd_stw_din => [:mrgndcd_stw, :din]
  port :clk => [:mrgndcd_stw, :clk]
  port [:mrgndcd_stw, :q] => :mrgndcd_stw_q
  port :se => [:mrgndcd_stw, :se]
  port :mrgndcd_stw_si => [:mrgndcd_stw, :si]

  instance :ldiagdcd_stw, DffS76, SIZE: 2
  port :ldiagdcd_stw_din => [:ldiagdcd_stw, :din]
  port :clk => [:ldiagdcd_stw, :clk]
  port [:ldiagdcd_stw, :q] => :ldiagdcd_stw_q
  port :se => [:ldiagdcd_stw, :se]
  port :ldiagdcd_stw_si => [:ldiagdcd_stw, :si]

  instance :lldxa_stw2, DffS0, SIZE: 1
  port :lsu_diagnstc_asi_rd_en => [:lldxa_stw2, :din]
  port :clk => [:lldxa_stw2, :clk]
  port [:lldxa_stw2, :q] => :lsu_asi_rd_en_w2
  port :se => [:lldxa_stw2, :se]
  port :lldxa_stw2_si => [:lldxa_stw2, :si]

  instance :tlbrd_stw3, DffS73, SIZE: 4
  port :tlbrd_stw3_din => [:tlbrd_stw3, :din]
  port :clk => [:tlbrd_stw3, :clk]
  port [:tlbrd_stw3, :q] => :tlbrd_stw3_q
  port :se => [:tlbrd_stw3, :se]
  port :tlbrd_stw3_si => [:tlbrd_stw3, :si]

  instance :lsuillgl_stgw2, DffS73, SIZE: 4
  port :lsu_asi_illgl_va_cmplt => [:lsuillgl_stgw2, :din]
  port :clk => [:lsuillgl_stgw2, :clk]
  port [:lsuillgl_stgw2, :q] => :lsuillgl_stgw2_q
  port :se => [:lsuillgl_stgw2, :se]
  port :lsuillgl_stgw2_si => [:lsuillgl_stgw2, :si]

  instance :dtag_hold, DffeS, SIZE: 4
  port :dtag_rsel_dcd => [:dtag_hold, :din]
  port :sehold => [:dtag_hold, :en]
  port :clk => [:dtag_hold, :clk]
  port [:dtag_hold, :q] => :dtag_hold_q
  port :se => [:dtag_hold, :se]
  port :dtag_hold_si => [:dtag_hold, :si]

  instance :stg_m, DffS80, SIZE: 10
  port :stg_m_din => [:stg_m, :din]
  port :clk => [:stg_m, :clk]
  port [:stg_m, :q] => :stg_m_q
  port :se => [:stg_m, :se]
  port :stg_m_si => [:stg_m, :si]

  instance :dcache_arry_data_sel_stgm, DffS0, SIZE: 1
  port :dcache_arry_data_sel_e => [:dcache_arry_data_sel_stgm, :din]
  port :clk => [:dcache_arry_data_sel_stgm, :clk]
  port [:dcache_arry_data_sel_stgm, :q] => :dcache_arry_data_sel_m
  port :se => [:dcache_arry_data_sel_stgm, :se]
  port :dcache_arry_data_sel_stgm_si => [:dcache_arry_data_sel_stgm, :si]

  instance :stg_g, DffS80, SIZE: 10
  port :stg_g_din => [:stg_g, :din]
  port :clk => [:stg_g, :clk]
  port [:stg_g, :q] => :stg_g_q
  port :se => [:stg_g, :se]
  port :stg_g_si => [:stg_g, :si]

  instance :stgcmiss_g, DffS0, SIZE: 1
  port :tlb_cam_hit => [:stgcmiss_g, :din]
  port :clk => [:stgcmiss_g, :clk]
  port [:stgcmiss_g, :q] => :tlb_cam_hit_mod
  port :se => [:stgcmiss_g, :se]
  port :stgcmiss_g_si => [:stgcmiss_g, :si]

  instance :nceen_stg, DffS73, SIZE: 4
  port :ifu_lsu_nceen => [:nceen_stg, :din]
  port :clk => [:nceen_stg, :clk]
  port [:nceen_stg, :q] => :nceen_stg_q
  port :se => [:nceen_stg, :se]
  port :nceen_stg_si => [:nceen_stg, :si]

  instance :stgg_een, DffS0, SIZE: 1
  port :nceen_pipe_m => [:stgg_een, :din]
  port :clk => [:stgg_een, :clk]
  port [:stgg_een, :q] => :nceen_pipe_g
  port :se => [:stgg_een, :se]
  port :stgg_een_si => [:stgg_een, :si]

  instance :stgw2_perr, DffS0, SIZE: 1
  port :dtlb_perror_en_w => [:stgw2_perr, :din]
  port :clk => [:stgw2_perr, :clk]
  port [:stgw2_perr, :q] => :dtlb_perror_en_w2
  port :se => [:stgw2_perr, :se]
  port :stgw2_perr_si => [:stgw2_perr, :si]

  instance :stgw3_perr, DffS0, SIZE: 1
  port :dtlb_perror_en_w2 => [:stgw3_perr, :din]
  port :clk => [:stgw3_perr, :clk]
  port [:stgw3_perr, :q] => :dtlb_perror_en_w3
  port :se => [:stgw3_perr, :se]
  port :stgw3_perr_si => [:stgw3_perr, :si]

  instance :stgm_prf, DffS0, SIZE: 1
  port :ifu_lsu_pref_inst_e => [:stgm_prf, :din]
  port :clk => [:stgm_prf, :clk]
  port [:stgm_prf, :q] => :pref_inst_m
  port :se => [:stgm_prf, :se]
  port :stgm_prf_si => [:stgm_prf, :si]

  instance :stgg_prf, DffS0, SIZE: 1
  port :pref_inst_m => [:stgg_prf, :din]
  port :clk => [:stgg_prf, :clk]
  port [:stgg_prf, :q] => :pref_inst_g
  port :se => [:stgg_prf, :se]
  port :stgg_prf_si => [:stgg_prf, :si]

  instance :dfill_vld_stgg, DffS0, SIZE: 1
  port :lsu_exu_dfill_vld_m => [:dfill_vld_stgg, :din]
  port :clk => [:dfill_vld_stgg, :clk]
  port [:dfill_vld_stgg, :q] => :lsu_exu_dfill_vld_w2
  port :se => [:dfill_vld_stgg, :se]
  port :dfill_vld_stgg_si => [:dfill_vld_stgg, :si]

  instance :lderr_stgm, DffS67, SIZE: 3
  port :lderr_stgm_din => [:lderr_stgm, :din]
  port :clk => [:lderr_stgm, :clk]
  port [:lderr_stgm, :q] => :lderr_stgm_q
  port :se => [:lderr_stgm, :se]
  port :lderr_stgm_si => [:lderr_stgm, :si]

  instance :blderr_ff, DffreS117, SIZE: 2
  port :bld_err_din => [:blderr_ff, :din]
  port :bld_rst => [:blderr_ff, :rst]
  port :lsu_bld_helper_cmplt_m => [:blderr_ff, :en]
  port :clk => [:blderr_ff, :clk]
  port [:blderr_ff, :q] => :blderr_ff_q
  port :se => [:blderr_ff, :se]
  port :blderr_ff_si => [:blderr_ff, :si]

  instance :bldh_stgg, DffS0, SIZE: 1
  port :lsu_bld_helper_cmplt_m => [:bldh_stgg, :din]
  port :clk => [:bldh_stgg, :clk]
  port [:bldh_stgg, :q] => :bld_helper_cmplt_g
  port :se => [:bldh_stgg, :se]
  port :bldh_stgg_si => [:bldh_stgg, :si]

  instance :bldsq_stgw2, DffS67, SIZE: 3
  port :bldsq_stgw2_din => [:bldsq_stgw2, :din]
  port :clk => [:bldsq_stgw2, :clk]
  port [:bldsq_stgw2, :q] => :bldsq_stgw2_q
  port :se => [:bldsq_stgw2, :se]
  port :bldsq_stgw2_si => [:bldsq_stgw2, :si]

  instance :stbchit_stg, DffS67, SIZE: 3
  port :stbchit_stg_din => [:stbchit_stg, :din]
  port :clk => [:stbchit_stg, :clk]
  port [:stbchit_stg, :q] => :stbchit_stg_q
  port :se => [:stbchit_stg, :se]
  port :stbchit_stg_si => [:stbchit_stg, :si]

  instance :dtid_stgm, DffS76, SIZE: 2
  port :lsu_dfill_tid_e => [:dtid_stgm, :din]
  port :clk => [:dtid_stgm, :clk]
  port [:dtid_stgm, :q] => :dtid_stgm_q
  port :se => [:dtid_stgm, :se]
  port :dtid_stgm_si => [:dtid_stgm, :si]

  instance :dtid_stgg, DffS76, SIZE: 2
  port :dfq_tid_m => [:dtid_stgg, :din]
  port :clk => [:dtid_stgg, :clk]
  port [:dtid_stgg, :q] => :dtid_stgg_q
  port :se => [:dtid_stgg, :se]
  port :dtid_stgg_si => [:dtid_stgg, :si]

  instance :UZfix_dcache_rvld_e_minbf, BwU1Minbuf5x
  port [:UZfix_dcache_rvld_e_minbf, :z] => :dcache_rvld_e_minbf
  port :dcache_rvld_e_tmp => [:UZfix_dcache_rvld_e_minbf, :a]

  instance :UZsize_lsu_dtag_wrreq_x, BwU1Buf30x
  port [:UZsize_lsu_dtag_wrreq_x, :z] => :lsu_dtag_wrreq_x_e
  port :lsu_dtag_wr_vld_e_tmp => [:UZsize_lsu_dtag_wrreq_x, :a]

  instance :UZsize_lsu_dtag_index_sel_x, BwU1Buf30x
  port [:UZsize_lsu_dtag_index_sel_x, :z] => :lsu_dtag_index_sel_x_e
  port :lsu_dtag_wr_vld_e_tmp => [:UZsize_lsu_dtag_index_sel_x, :a]

  instance :UZsize_dva_snp_addr_e_bf_b4, BwU1Buf5x
  port [:UZsize_dva_snp_addr_e_bf_b4, :z] => :UZsize_dva_snp_addr_e_bf_b4_z
  port :UZsize_dva_snp_addr_e_bf_b4_a => [:UZsize_dva_snp_addr_e_bf_b4, :a]

  instance :UZsize_dva_snp_addr_e_bf_b3, BwU1Buf5x
  port [:UZsize_dva_snp_addr_e_bf_b3, :z] => :UZsize_dva_snp_addr_e_bf_b3_z
  port :UZsize_dva_snp_addr_e_bf_b3_a => [:UZsize_dva_snp_addr_e_bf_b3, :a]

  instance :UZsize_dva_snp_addr_e_bf_b2, BwU1Buf5x
  port [:UZsize_dva_snp_addr_e_bf_b2, :z] => :UZsize_dva_snp_addr_e_bf_b2_z
  port :UZsize_dva_snp_addr_e_bf_b2_a => [:UZsize_dva_snp_addr_e_bf_b2, :a]

  instance :UZsize_dva_snp_addr_e_bf_b1, BwU1Buf5x
  port [:UZsize_dva_snp_addr_e_bf_b1, :z] => :UZsize_dva_snp_addr_e_bf_b1_z
  port :UZsize_dva_snp_addr_e_bf_b1_a => [:UZsize_dva_snp_addr_e_bf_b1, :a]

  instance :UZsize_dva_snp_addr_e_bf_b0, BwU1Buf5x
  port [:UZsize_dva_snp_addr_e_bf_b0, :z] => :UZsize_dva_snp_addr_e_bf_b0_z
  port :UZsize_dva_snp_addr_e_bf_b0_a => [:UZsize_dva_snp_addr_e_bf_b0, :a]

  instance :pfcmpl_stgd1, DffS73, SIZE: 4
  port :pref_tlbmiss_cmplt => [:pfcmpl_stgd1, :din]
  port :clk => [:pfcmpl_stgd1, :clk]
  port [:pfcmpl_stgd1, :q] => :pfcmpl_stgd1_q
  port :se => [:pfcmpl_stgd1, :se]
  port :pfcmpl_stgd1_si => [:pfcmpl_stgd1, :si]

  instance :pfcmpl_stgd2, DffS73, SIZE: 4
  port :pref_tlbmiss_cmplt_d1 => [:pfcmpl_stgd2, :din]
  port :clk => [:pfcmpl_stgd2, :clk]
  port [:pfcmpl_stgd2, :q] => :pfcmpl_stgd2_q
  port :se => [:pfcmpl_stgd2, :se]
  port :pfcmpl_stgd2_si => [:pfcmpl_stgd2, :si]

  instance :ldstcmplt_d1, DffS73, SIZE: 4
  port :ldstcmplt_d1_din => [:ldstcmplt_d1, :din]
  port :clk => [:ldstcmplt_d1, :clk]
  port [:ldstcmplt_d1, :q] => :ldstcmplt_d1_q
  port :se => [:ldstcmplt_d1, :se]
  port :ldstcmplt_d1_si => [:ldstcmplt_d1, :si]

  instance :ldaswo_stgg, DffS76, SIZE: 2
  port :ldaswo_stgg_din => [:ldaswo_stgg, :din]
  port :clk => [:ldaswo_stgg, :clk]
  port [:ldaswo_stgg, :q] => :ldaswo_stgg_q
  port :se => [:ldaswo_stgg, :se]
  port :ldaswo_stgg_si => [:ldaswo_stgg, :si]

  instance :lsu_ifu_dc_parity_error_stgw2, DffS0, SIZE: 1
  port :lsu_ifu_dc_parity_error_w => [:lsu_ifu_dc_parity_error_stgw2, :din]
  port :clk => [:lsu_ifu_dc_parity_error_stgw2, :clk]
  port [:lsu_ifu_dc_parity_error_stgw2, :q] => :lsu_ifu_dc_parity_error_w2_q
  port :se => [:lsu_ifu_dc_parity_error_stgw2, :se]
  port :lsu_ifu_dc_parity_error_stgw2_si => [:lsu_ifu_dc_parity_error_stgw2, :si]

  instance :ld_inst_vld_no_flush_stgw2, DffS0, SIZE: 1
  port :ld_inst_vld_no_flush_w => [:ld_inst_vld_no_flush_stgw2, :din]
  port :clk => [:ld_inst_vld_no_flush_stgw2, :clk]
  port [:ld_inst_vld_no_flush_stgw2, :q] => :ld_inst_vld_no_flush_w2
  port :se => [:ld_inst_vld_no_flush_stgw2, :se]
  port :ld_inst_vld_no_flush_stgw2_si => [:ld_inst_vld_no_flush_stgw2, :si]

  instance :exuldstmiss_stgw2, DffS0, SIZE: 1
  port :exu_ldst_miss_g_no_stb_cam_hit => [:exuldstmiss_stgw2, :din]
  port :clk => [:exuldstmiss_stgw2, :clk]
  port [:exuldstmiss_stgw2, :q] => :lsu_exu_ldst_miss_w2_tmp
  port :se => [:exuldstmiss_stgw2, :se]
  port :exuldstmiss_stgw2_si => [:exuldstmiss_stgw2, :si]

  instance :strm_stgg, DffS0, SIZE: 1
  port :strm_asi_m => [:strm_stgg, :din]
  port :clk => [:strm_stgg, :clk]
  port [:strm_stgg, :q] => :strm_asi
  port :se => [:strm_stgg, :se]
  port :strm_stgg_si => [:strm_stgg, :si]

  instance :dtlbw_stgd1, DffS0, SIZE: 1
  port :lsu_dtlb_wr_vld_e => [:dtlbw_stgd1, :din]
  port :clk => [:dtlbw_stgd1, :clk]
  port [:dtlbw_stgd1, :q] => :dtlb_wr_init_d1
  port :se => [:dtlbw_stgd1, :se]
  port :dtlbw_stgd1_si => [:dtlbw_stgd1, :si]

  instance :dtlbw_stgd2, DffS0, SIZE: 1
  port :dtlb_wr_init_d1 => [:dtlbw_stgd2, :din]
  port :clk => [:dtlbw_stgd2, :clk]
  port [:dtlbw_stgd2, :q] => :dtlb_wr_init_d2
  port :se => [:dtlbw_stgd2, :se]
  port :dtlbw_stgd2_si => [:dtlbw_stgd2, :si]

  instance :dtlbw_stgd3, DffS0, SIZE: 1
  port :dtlb_wr_init_d2 => [:dtlbw_stgd3, :din]
  port :clk => [:dtlbw_stgd3, :clk]
  port [:dtlbw_stgd3, :q] => :dtlb_wr_init_d3
  port :se => [:dtlbw_stgd3, :se]
  port :dtlbw_stgd3_si => [:dtlbw_stgd3, :si]

  instance :dtlbw_stgd4, DffS0, SIZE: 1
  port :dtlb_wr_init_d3 => [:dtlbw_stgd4, :din]
  port :clk => [:dtlbw_stgd4, :clk]
  port [:dtlbw_stgd4, :q] => :dtlb_wr_init_d4
  port :se => [:dtlbw_stgd4, :se]
  port :dtlbw_stgd4_si => [:dtlbw_stgd4, :si]

  instance :stxastall_stgd1, DffS73, SIZE: 4
  port :stxastall_stgd1_din => [:stxastall_stgd1, :din]
  port :clk => [:stxastall_stgd1, :clk]
  port [:stxastall_stgd1, :q] => :stxastall_stgd1_q
  port :se => [:stxastall_stgd1, :se]
  port :stxastall_stgd1_si => [:stxastall_stgd1, :si]

  instance :tlbac_stgm, DffS73, SIZE: 4
  port :tlbac_stgm_din => [:tlbac_stgm, :din]
  port :clk => [:tlbac_stgm, :clk]
  port [:tlbac_stgm, :q] => :tlbac_stgm_q
  port :se => [:tlbac_stgm, :se]
  port :tlbac_stgm_si => [:tlbac_stgm, :si]

  instance :tlbac_stgw, DffS73, SIZE: 4
  port :tlbac_stgw_din => [:tlbac_stgw, :din]
  port :clk => [:tlbac_stgw, :clk]
  port [:tlbac_stgw, :q] => :tlbac_stgw_q
  port :se => [:tlbac_stgw, :se]
  port :tlbac_stgw_si => [:tlbac_stgw, :si]

  instance :asiv_thrd0, DffreS117, SIZE: 2
  port :asiv_thrd0_din => [:asiv_thrd0, :din]
  port :tlb_access_rst0 => [:asiv_thrd0, :rst]
  port :tlb_access_en0_g => [:asiv_thrd0, :en]
  port :clk => [:asiv_thrd0, :clk]
  port [:asiv_thrd0, :q] => :asiv_thrd0_q
  port :se => [:asiv_thrd0, :se]
  port :asiv_thrd0_si => [:asiv_thrd0, :si]

  instance :asiv_thrd0_sec, DffeS114, SIZE: 3
  port :asiv_thrd0_sec_din => [:asiv_thrd0_sec, :din]
  port :tlb_access_en0_g => [:asiv_thrd0_sec, :en]
  port :clk => [:asiv_thrd0_sec, :clk]
  port [:asiv_thrd0_sec, :q] => :asiv_thrd0_sec_q
  port :se => [:asiv_thrd0_sec, :se]
  port :asiv_thrd0_sec_si => [:asiv_thrd0_sec, :si]

  instance :asiv_thrd1, DffreS117, SIZE: 2
  port :asiv_thrd1_din => [:asiv_thrd1, :din]
  port :tlb_access_rst1 => [:asiv_thrd1, :rst]
  port :tlb_access_en1_g => [:asiv_thrd1, :en]
  port :clk => [:asiv_thrd1, :clk]
  port [:asiv_thrd1, :q] => :asiv_thrd1_q
  port :se => [:asiv_thrd1, :se]
  port :asiv_thrd1_si => [:asiv_thrd1, :si]

  instance :asiv_thrd1_sec, DffeS114, SIZE: 3
  port :asiv_thrd1_sec_din => [:asiv_thrd1_sec, :din]
  port :tlb_access_en1_g => [:asiv_thrd1_sec, :en]
  port :clk => [:asiv_thrd1_sec, :clk]
  port [:asiv_thrd1_sec, :q] => :asiv_thrd1_sec_q
  port :se => [:asiv_thrd1_sec, :se]
  port :asiv_thrd1_sec_si => [:asiv_thrd1_sec, :si]

  instance :asiv_thrd2, DffreS117, SIZE: 2
  port :asiv_thrd2_din => [:asiv_thrd2, :din]
  port :tlb_access_rst2 => [:asiv_thrd2, :rst]
  port :tlb_access_en2_g => [:asiv_thrd2, :en]
  port :clk => [:asiv_thrd2, :clk]
  port [:asiv_thrd2, :q] => :asiv_thrd2_q
  port :se => [:asiv_thrd2, :se]
  port :asiv_thrd2_si => [:asiv_thrd2, :si]

  instance :asiv_thrd2_sec, DffeS114, SIZE: 3
  port :asiv_thrd2_sec_din => [:asiv_thrd2_sec, :din]
  port :tlb_access_en2_g => [:asiv_thrd2_sec, :en]
  port :clk => [:asiv_thrd2_sec, :clk]
  port [:asiv_thrd2_sec, :q] => :asiv_thrd2_sec_q
  port :se => [:asiv_thrd2_sec, :se]
  port :asiv_thrd2_sec_si => [:asiv_thrd2_sec, :si]

  instance :asiv_thrd3, DffreS117, SIZE: 2
  port :asiv_thrd3_din => [:asiv_thrd3, :din]
  port :tlb_access_rst3 => [:asiv_thrd3, :rst]
  port :tlb_access_en3_g => [:asiv_thrd3, :en]
  port :clk => [:asiv_thrd3, :clk]
  port [:asiv_thrd3, :q] => :asiv_thrd3_q
  port :se => [:asiv_thrd3, :se]
  port :asiv_thrd3_si => [:asiv_thrd3, :si]

  instance :asiv_thrd3_sec, DffeS114, SIZE: 3
  port :asiv_thrd3_sec_din => [:asiv_thrd3_sec, :din]
  port :tlb_access_en3_g => [:asiv_thrd3_sec, :en]
  port :clk => [:asiv_thrd3_sec, :clk]
  port [:asiv_thrd3_sec, :q] => :asiv_thrd3_sec_q
  port :se => [:asiv_thrd3_sec, :se]
  port :asiv_thrd3_sec_si => [:asiv_thrd3_sec, :si]

  instance :asiq_fifo_0, DffeS166, SIZE: 2
  port :asi_fifo0_din => [:asiq_fifo_0, :din]
  port :asi_fifo0_en => [:asiq_fifo_0, :en]
  port :clk => [:asiq_fifo_0, :clk]
  port [:asiq_fifo_0, :q] => :asiq_fifo_0_q
  port :se => [:asiq_fifo_0, :se]
  port :asiq_fifo_0_si => [:asiq_fifo_0, :si]

  instance :asiqv_fifo_0, DffreS107, SIZE: 1
  port :asi_fifo0_vin => [:asiqv_fifo_0, :din]
  port :asi_fifo0_rst => [:asiqv_fifo_0, :rst]
  port :asi_fifo0_en => [:asiqv_fifo_0, :en]
  port :clk => [:asiqv_fifo_0, :clk]
  port [:asiqv_fifo_0, :q] => :asi_fifo0_vld
  port :se => [:asiqv_fifo_0, :se]
  port :asiqv_fifo_0_si => [:asiqv_fifo_0, :si]

  instance :asiq_fifo_1, DffeS166, SIZE: 2
  port :asi_fifo1_din => [:asiq_fifo_1, :din]
  port :asi_fifo1_en => [:asiq_fifo_1, :en]
  port :clk => [:asiq_fifo_1, :clk]
  port [:asiq_fifo_1, :q] => :asiq_fifo_1_q
  port :se => [:asiq_fifo_1, :se]
  port :asiq_fifo_1_si => [:asiq_fifo_1, :si]

  instance :asiqv_fifo_1, DffreS107, SIZE: 1
  port :asi_fifo1_vin => [:asiqv_fifo_1, :din]
  port :asi_fifo1_rst => [:asiqv_fifo_1, :rst]
  port :asi_fifo1_en => [:asiqv_fifo_1, :en]
  port :clk => [:asiqv_fifo_1, :clk]
  port [:asiqv_fifo_1, :q] => :asi_fifo1_vld
  port :se => [:asiqv_fifo_1, :se]
  port :asiqv_fifo_1_si => [:asiqv_fifo_1, :si]

  instance :asiq_fifo_2, DffeS166, SIZE: 2
  port :asi_fifo2_din => [:asiq_fifo_2, :din]
  port :asi_fifo2_en => [:asiq_fifo_2, :en]
  port :clk => [:asiq_fifo_2, :clk]
  port [:asiq_fifo_2, :q] => :asiq_fifo_2_q
  port :se => [:asiq_fifo_2, :se]
  port :asiq_fifo_2_si => [:asiq_fifo_2, :si]

  instance :asiqv_fifo_2, DffreS107, SIZE: 1
  port :asi_fifo2_vin => [:asiqv_fifo_2, :din]
  port :asi_fifo2_rst => [:asiqv_fifo_2, :rst]
  port :asi_fifo2_en => [:asiqv_fifo_2, :en]
  port :clk => [:asiqv_fifo_2, :clk]
  port [:asiqv_fifo_2, :q] => :asi_fifo2_vld
  port :se => [:asiqv_fifo_2, :se]
  port :asiqv_fifo_2_si => [:asiqv_fifo_2, :si]

  instance :asiq_fifo_3, DffeS166, SIZE: 2
  port :asi_fifo3_din => [:asiq_fifo_3, :din]
  port :asi_fifo3_en => [:asiq_fifo_3, :en]
  port :clk => [:asiq_fifo_3, :clk]
  port [:asiq_fifo_3, :q] => :asiq_fifo_3_q
  port :se => [:asiq_fifo_3, :se]
  port :asiq_fifo_3_si => [:asiq_fifo_3, :si]

  instance :asiqv_fifo_3, DffreS107, SIZE: 1
  port :asi_fifo3_vin => [:asiqv_fifo_3, :din]
  port :asi_fifo3_rst => [:asiqv_fifo_3, :rst]
  port :asi_fifo3_en => [:asiqv_fifo_3, :en]
  port :clk => [:asiqv_fifo_3, :clk]
  port [:asiqv_fifo_3, :q] => :asi_fifo3_vld
  port :se => [:asiqv_fifo_3, :se]
  port :asiqv_fifo_3_si => [:asiqv_fifo_3, :si]

  instance :tlbpnd, DffreS107, SIZE: 1
  port :tlb_access_initiated => [:tlbpnd, :din]
  port :tlb_blocking_rst => [:tlbpnd, :rst]
  port :tlb_access_initiated => [:tlbpnd, :en]
  port :clk => [:tlbpnd, :clk]
  port [:tlbpnd, :q] => :tlb_access_pending
  port :se => [:tlbpnd, :se]
  port :tlbpnd_si => [:tlbpnd, :si]

  instance :selt_stgd1, DffS73, SIZE: 4
  port :selt_stgd1_din => [:selt_stgd1, :din]
  port :clk => [:selt_stgd1, :clk]
  port [:selt_stgd1, :q] => :selt_stgd1_q
  port :se => [:selt_stgd1, :se]
  port :selt_stgd1_si => [:selt_stgd1, :si]

  instance :lsu_diagnstc_data_sel_ff, DffS73, SIZE: 4
  port :lsu_diagnstc_data_sel_ff_din => [:lsu_diagnstc_data_sel_ff, :din]
  port :clk => [:lsu_diagnstc_data_sel_ff, :clk]
  port [:lsu_diagnstc_data_sel_ff, :q] => :lsu_diagnstc_data_sel_ff_q
  port :se => [:lsu_diagnstc_data_sel_ff, :se]
  port :lsu_diagnstc_data_sel_ff_si => [:lsu_diagnstc_data_sel_ff, :si]

  instance :lsu_diagnstc_va_sel_ff, DffS73, SIZE: 4
  port :lsu_diagnstc_va_sel_ff_din => [:lsu_diagnstc_va_sel_ff, :din]
  port :clk => [:lsu_diagnstc_va_sel_ff, :clk]
  port [:lsu_diagnstc_va_sel_ff, :q] => :lsu_diagnstc_va_sel_ff_q
  port :se => [:lsu_diagnstc_va_sel_ff, :se]
  port :lsu_diagnstc_va_sel_ff_si => [:lsu_diagnstc_va_sel_ff, :si]

  instance :diagwr_d1, DffS0, SIZE: 1
  port :diag_wr_src_with_rst => [:diagwr_d1, :din]
  port :clk => [:diagwr_d1, :clk]
  port [:diagwr_d1, :q] => :diag_wr_src_d1
  port :se => [:diagwr_d1, :se]
  port :diagwr_d1_si => [:diagwr_d1, :si]

  instance :diagwr_d2, DffS0, SIZE: 1
  port :diag_wr_src_d1_with_rst => [:diagwr_d2, :din]
  port :clk => [:diagwr_d2, :clk]
  port [:diagwr_d2, :q] => :diag_wr_src_d2
  port :se => [:diagwr_d2, :se]
  port :diagwr_d2_si => [:diagwr_d2, :si]

  instance :diagwrsel_d1, DffS0, SIZE: 1
  port :diag_wr_src_sel_din => [:diagwrsel_d1, :din]
  port :clk => [:diagwrsel_d1, :clk]
  port [:diagwrsel_d1, :q] => :diag_wr_src_sel_d1
  port :se => [:diagwrsel_d1, :se]
  port :diagwrsel_d1_si => [:diagwrsel_d1, :si]

  instance :iasiv_d1, DffS76, SIZE: 2
  port :iasiv_d1_din => [:iasiv_d1, :din]
  port :clk => [:iasiv_d1, :clk]
  port [:iasiv_d1, :q] => :iasiv_d1_q
  port :se => [:iasiv_d1, :se]
  port :iasiv_d1_si => [:iasiv_d1, :si]

  instance :iasist_d1, DffS0, SIZE: 1
  port :ifu_asi_store_cmplt_en => [:iasist_d1, :din]
  port :clk => [:iasist_d1, :clk]
  port [:iasist_d1, :q] => :ifu_asi_store_cmplt_en_d1
  port :se => [:iasist_d1, :se]
  port :iasist_d1_si => [:iasist_d1, :si]

  instance :bsync_stgm, DffS76, SIZE: 2
  port :bsync_stgm_din => [:bsync_stgm, :din]
  port :clk => [:bsync_stgm, :clk]
  port [:bsync_stgm, :q] => :bsync_stgm_q
  port :se => [:bsync_stgm, :se]
  port :bsync_stgm_si => [:bsync_stgm, :si]

  instance :bsync_stgg, DffS76, SIZE: 2
  port :bsync_stgg_din => [:bsync_stgg, :din]
  port :clk => [:bsync_stgg, :clk]
  port [:bsync_stgg, :q] => :bsync_stgg_q
  port :se => [:bsync_stgg, :se]
  port :bsync_stgg_si => [:bsync_stgg, :si]

  instance :bsync_vld0, DffreS117, SIZE: 2
  port :bsync_vld0_din => [:bsync_vld0, :din]
  port :bsync0_reset => [:bsync_vld0, :rst]
  port :bsync0_en => [:bsync_vld0, :en]
  port :clk => [:bsync_vld0, :clk]
  port [:bsync_vld0, :q] => :bsync_vld0_q
  port :se => [:bsync_vld0, :se]
  port :bsync_vld0_si => [:bsync_vld0, :si]

  instance :bsync_vld1, DffreS117, SIZE: 2
  port :bsync_vld1_din => [:bsync_vld1, :din]
  port :bsync1_reset => [:bsync_vld1, :rst]
  port :bsync1_en => [:bsync_vld1, :en]
  port :clk => [:bsync_vld1, :clk]
  port [:bsync_vld1, :q] => :bsync_vld1_q
  port :se => [:bsync_vld1, :se]
  port :bsync_vld1_si => [:bsync_vld1, :si]

  instance :bsync_vld2, DffreS117, SIZE: 2
  port :bsync_vld2_din => [:bsync_vld2, :din]
  port :bsync2_reset => [:bsync_vld2, :rst]
  port :bsync2_en => [:bsync_vld2, :en]
  port :clk => [:bsync_vld2, :clk]
  port [:bsync_vld2, :q] => :bsync_vld2_q
  port :se => [:bsync_vld2, :se]
  port :bsync_vld2_si => [:bsync_vld2, :si]

  instance :bsync_vld3, DffreS117, SIZE: 2
  port :bsync_vld3_din => [:bsync_vld3, :din]
  port :bsync3_reset => [:bsync_vld3, :rst]
  port :bsync3_en => [:bsync_vld3, :en]
  port :clk => [:bsync_vld3, :clk]
  port [:bsync_vld3, :q] => :bsync_vld3_q
  port :se => [:bsync_vld3, :se]
  port :bsync_vld3_si => [:bsync_vld3, :si]

  instance :ackcnt0_ff, DffreS, SIZE: 4
  port :ackcnt0_din => [:ackcnt0_ff, :din]
  port :reset => [:ackcnt0_ff, :rst]
  port :ackcnt0_ff_en => [:ackcnt0_ff, :en]
  port :clk => [:ackcnt0_ff, :clk]
  port [:ackcnt0_ff, :q] => :ackcnt0_ff_q
  port :se => [:ackcnt0_ff, :se]
  port :ackcnt0_ff_si => [:ackcnt0_ff, :si]

  instance :ackcnt1_ff, DffreS, SIZE: 4
  port :ackcnt1_din => [:ackcnt1_ff, :din]
  port :reset => [:ackcnt1_ff, :rst]
  port :ackcnt1_ff_en => [:ackcnt1_ff, :en]
  port :clk => [:ackcnt1_ff, :clk]
  port [:ackcnt1_ff, :q] => :ackcnt1_ff_q
  port :se => [:ackcnt1_ff, :se]
  port :ackcnt1_ff_si => [:ackcnt1_ff, :si]

  instance :ackcnt2_ff, DffreS, SIZE: 4
  port :ackcnt2_din => [:ackcnt2_ff, :din]
  port :reset => [:ackcnt2_ff, :rst]
  port :ackcnt2_ff_en => [:ackcnt2_ff, :en]
  port :clk => [:ackcnt2_ff, :clk]
  port [:ackcnt2_ff, :q] => :ackcnt2_ff_q
  port :se => [:ackcnt2_ff, :se]
  port :ackcnt2_ff_si => [:ackcnt2_ff, :si]

  instance :ackcnt3_ff, DffreS, SIZE: 4
  port :ackcnt3_din => [:ackcnt3_ff, :din]
  port :reset => [:ackcnt3_ff, :rst]
  port :ackcnt3_ff_en => [:ackcnt3_ff, :en]
  port :clk => [:ackcnt3_ff, :clk]
  port [:ackcnt3_ff, :q] => :ackcnt3_ff_q
  port :se => [:ackcnt3_ff, :se]
  port :ackcnt3_ff_si => [:ackcnt3_ff, :si]

  instance :thrid_stgd, DffS76, SIZE: 2
  port :ifu_lsu_thrid_s => [:thrid_stgd, :din]
  port :clk => [:thrid_stgd, :clk]
  port [:thrid_stgd, :q] => :thrid_stgd_q
  port :se => [:thrid_stgd, :se]
  port :thrid_stgd_si => [:thrid_stgd, :si]

  instance :lsu_tlu_thrid_stgd, DffS76, SIZE: 2
  port :ifu_lsu_thrid_s => [:lsu_tlu_thrid_stgd, :din]
  port :clk => [:lsu_tlu_thrid_stgd, :clk]
  port [:lsu_tlu_thrid_stgd, :q] => :lsu_tlu_thrid_stgd_q
  port :se => [:lsu_tlu_thrid_stgd, :se]
  port :lsu_tlu_thrid_stgd_si => [:lsu_tlu_thrid_stgd, :si]

  instance :thrid_stge, DffS76, SIZE: 2
  port :thrid_d => [:thrid_stge, :din]
  port :clk => [:thrid_stge, :clk]
  port [:thrid_stge, :q] => :thrid_stge_q
  port :se => [:thrid_stge, :se]
  port :thrid_stge_si => [:thrid_stge, :si]

  instance :thrid_stgm, DffS76, SIZE: 2
  port :thrid_e => [:thrid_stgm, :din]
  port :clk => [:thrid_stgm, :clk]
  port [:thrid_stgm, :q] => :thrid_stgm_q
  port :se => [:thrid_stgm, :se]
  port :thrid_stgm_si => [:thrid_stgm, :si]

  instance :UZfix_thread0_m, BwU1Buf30x
  port [:UZfix_thread0_m, :z] => :lsu_dctldp_thread0_m
  port :thread0_m => [:UZfix_thread0_m, :a]

  instance :UZfix_thread1_m, BwU1Buf30x
  port [:UZfix_thread1_m, :z] => :lsu_dctldp_thread1_m
  port :thread1_m => [:UZfix_thread1_m, :a]

  instance :UZfix_thread2_m, BwU1Buf30x
  port [:UZfix_thread2_m, :z] => :lsu_dctldp_thread2_m
  port :thread2_m => [:UZfix_thread2_m, :a]

  instance :UZfix_thread3_m, BwU1Buf30x
  port [:UZfix_thread3_m, :z] => :lsu_dctldp_thread3_m
  port :thread3_m => [:UZfix_thread3_m, :a]

  instance :thrid_stgg, DffS76, SIZE: 2
  port :thrid_m => [:thrid_stgg, :din]
  port :clk => [:thrid_stgg, :clk]
  port [:thrid_stgg, :q] => :thrid_stgg_q
  port :se => [:thrid_stgg, :se]
  port :thrid_stgg_si => [:thrid_stgg, :si]

  instance :thrid_stgw2, DffS76, SIZE: 2
  port :thrid_g => [:thrid_stgw2, :din]
  port :clk => [:thrid_stgw2, :clk]
  port [:thrid_stgw2, :q] => :thrid_stgw2_q
  port :se => [:thrid_stgw2, :se]
  port :thrid_stgw2_si => [:thrid_stgw2, :si]

  instance :thrid_stgw3, DffS76, SIZE: 2
  port :thrid_w2 => [:thrid_stgw3, :din]
  port :clk => [:thrid_stgw3, :clk]
  port [:thrid_stgw3, :q] => :thrid_stgw3_q
  port :se => [:thrid_stgw3, :se]
  port :thrid_stgw3_si => [:thrid_stgw3, :si]

  instance :iasi_tid, DffS76, SIZE: 2
  port :lsu_ifu_asi_thrid => [:iasi_tid, :din]
  port :clk => [:iasi_tid, :clk]
  port [:iasi_tid, :q] => :iasi_tid_q
  port :se => [:iasi_tid, :se]
  port :iasi_tid_si => [:iasi_tid, :si]

  instance :hpv_stgd1, DffS99, SIZE: 8
  port :hpv_stgd1_din => [:hpv_stgd1, :din]
  port :clk => [:hpv_stgd1, :clk]
  port [:hpv_stgd1, :q] => :hpv_stgd1_q
  port :se => [:hpv_stgd1, :se]
  port :hpv_stgd1_si => [:hpv_stgd1, :si]

  instance :hpv_priv_e_mux, Mux4ds272, SIZE: 1
  port [:hpv_priv_e_mux, :dout] => :hpv_priv_e
  port :hpv_priv_e_mux_in0 => [:hpv_priv_e_mux, :in0]
  port :hpv_priv_e_mux_in1 => [:hpv_priv_e_mux, :in1]
  port :hpv_priv_e_mux_in2 => [:hpv_priv_e_mux, :in2]
  port :hpv_priv_e_mux_in3 => [:hpv_priv_e_mux, :in3]
  port :thread0_e => [:hpv_priv_e_mux, :sel0]
  port :thread1_e => [:hpv_priv_e_mux, :sel1]
  port :thread2_e => [:hpv_priv_e_mux, :sel2]
  port :thread3_e => [:hpv_priv_e_mux, :sel3]

  instance :hpstate_en_e_mux, Mux4ds272, SIZE: 1
  port [:hpstate_en_e_mux, :dout] => :hpstate_en_e
  port :hpstate_en_e_mux_in0 => [:hpstate_en_e_mux, :in0]
  port :hpstate_en_e_mux_in1 => [:hpstate_en_e_mux, :in1]
  port :hpstate_en_e_mux_in2 => [:hpstate_en_e_mux, :in2]
  port :hpstate_en_e_mux_in3 => [:hpstate_en_e_mux, :in3]
  port :thread0_e => [:hpstate_en_e_mux, :sel0]
  port :thread1_e => [:hpstate_en_e_mux, :sel1]
  port :thread2_e => [:hpstate_en_e_mux, :sel2]
  port :thread3_e => [:hpstate_en_e_mux, :sel3]

  instance :hpv_stgm, DffS76, SIZE: 2
  port :hpv_stgm_din => [:hpv_stgm, :din]
  port :clk => [:hpv_stgm, :clk]
  port [:hpv_stgm, :q] => :hpv_stgm_q
  port :se => [:hpv_stgm, :se]
  port :hpv_stgm_si => [:hpv_stgm, :si]

  instance :real_stgm, DffS0, SIZE: 1
  port :lsu_dtlb_cam_real_e => [:real_stgm, :din]
  port :clk => [:real_stgm, :clk]
  port [:real_stgm, :q] => :cam_real_m
  port :se => [:real_stgm, :se]
  port :real_stgm_si => [:real_stgm, :si]

  instance :ctxsel, DffS67, SIZE: 3
  port :ctxt_sel_e => [:ctxsel, :din]
  port :clk => [:ctxsel, :clk]
  port [:ctxsel, :q] => :ctxsel_q
  port :se => [:ctxsel, :se]
  port :ctxsel_si => [:ctxsel, :si]

  instance :dva_vld_g_ff, DffS73, SIZE: 4
  port :dva_vld_m => [:dva_vld_g_ff, :din]
  port :clk => [:dva_vld_g_ff, :clk]
  port [:dva_vld_g_ff, :q] => :dva_vld_g_ff_q
  port :se => [:dva_vld_g_ff, :se]
  port :dva_vld_g_ff_si => [:dva_vld_g_ff, :si]

  instance :derrtrp_stgm, DffS76, SIZE: 2
  port :derrtrp_stgm_din => [:derrtrp_stgm, :din]
  port :clk => [:derrtrp_stgm, :clk]
  port [:derrtrp_stgm, :q] => :derrtrp_stgm_q
  port :se => [:derrtrp_stgm, :se]
  port :derrtrp_stgm_si => [:derrtrp_stgm, :si]

  instance :derrtrp_stgg, DffS76, SIZE: 2
  port :derrtrp_stgg_din => [:derrtrp_stgg, :din]
  port :clk => [:derrtrp_stgg, :clk]
  port [:derrtrp_stgg, :q] => :derrtrp_stgg_q
  port :se => [:derrtrp_stgg, :se]
  port :derrtrp_stgg_si => [:derrtrp_stgg, :si]

  instance :derrtrp_stgw2, DffS76, SIZE: 2
  port :derrtrp_stgw2_din => [:derrtrp_stgw2, :din]
  port :clk => [:derrtrp_stgw2, :clk]
  port [:derrtrp_stgw2, :q] => :derrtrp_stgw2_q
  port :se => [:derrtrp_stgw2, :se]
  port :derrtrp_stgw2_si => [:derrtrp_stgw2, :si]

  instance :lerrtrp_stgm, DffS76, SIZE: 2
  port :lerrtrp_stgm_din => [:lerrtrp_stgm, :din]
  port :clk => [:lerrtrp_stgm, :clk]
  port [:lerrtrp_stgm, :q] => :lerrtrp_stgm_q
  port :se => [:lerrtrp_stgm, :se]
  port :lerrtrp_stgm_si => [:lerrtrp_stgm, :si]

  instance :lerrtrp_stgg, DffS76, SIZE: 2
  port :lerrtrp_stgg_din => [:lerrtrp_stgg, :din]
  port :clk => [:lerrtrp_stgg, :clk]
  port [:lerrtrp_stgg, :q] => :lerrtrp_stgg_q
  port :se => [:lerrtrp_stgg, :se]
  port :lerrtrp_stgg_si => [:lerrtrp_stgg, :si]

  instance :lerrtrp_stgw2, DffS76, SIZE: 2
  port :lerrtrp_stgw2_din => [:lerrtrp_stgw2, :din]
  port :clk => [:lerrtrp_stgw2, :clk]
  port [:lerrtrp_stgw2, :q] => :lerrtrp_stgw2_q
  port :se => [:lerrtrp_stgw2, :se]
  port :lerrtrp_stgw2_si => [:lerrtrp_stgw2, :si]

  instance :errtrp_stgm, DffS0, SIZE: 1
  port :unc_err_trap_e => [:errtrp_stgm, :din]
  port :clk => [:errtrp_stgm, :clk]
  port [:errtrp_stgm, :q] => :errtrp_stgm_q
  port :se => [:errtrp_stgm, :se]
  port :errtrp_stgm_si => [:errtrp_stgm, :si]

  instance :errtrp_stgg, DffS0, SIZE: 1
  port :unc_err_trap_m => [:errtrp_stgg, :din]
  port :clk => [:errtrp_stgg, :clk]
  port [:errtrp_stgg, :q] => :errtrp_stgg_q
  port :se => [:errtrp_stgg, :se]
  port :errtrp_stgg_si => [:errtrp_stgg, :si]

  instance :filla_stgm, DffS76, SIZE: 2
  port :lsu_dfill_tid_e => [:filla_stgm, :din]
  port :clk => [:filla_stgm, :clk]
  port [:filla_stgm, :q] => :filla_stgm_q
  port :se => [:filla_stgm, :se]
  port :filla_stgm_si => [:filla_stgm, :si]

  instance :filla_stgg, DffS76, SIZE: 2
  port :dfill_tid_m => [:filla_stgg, :din]
  port :clk => [:filla_stgg, :clk]
  port [:filla_stgg, :q] => :filla_stgg_q
  port :se => [:filla_stgg, :se]
  port :filla_stgg_si => [:filla_stgg, :si]

  instance :lfraw_stgw2, DffS76, SIZE: 2
  port :lfraw_stgw2_din => [:lfraw_stgw2, :din]
  port :clk => [:lfraw_stgw2, :clk]
  port [:lfraw_stgw2, :q] => :lfraw_stgw2_q
  port :se => [:lfraw_stgw2, :se]
  port :lfraw_stgw2_si => [:lfraw_stgw2, :si]

  instance :lfraw_stgw3, DffS76, SIZE: 2
  port :lfraw_stgw3_din => [:lfraw_stgw3, :din]
  port :clk => [:lfraw_stgw3, :clk]
  port [:lfraw_stgw3, :q] => :lfraw_stgw3_q
  port :se => [:lfraw_stgw3, :se]
  port :lfraw_stgw3_si => [:lfraw_stgw3, :si]

  instance :fp_ldst_stg_w3, DffS73, SIZE: 4
  port :fp_ldst_stg_w3_din => [:fp_ldst_stg_w3, :din]
  port :clk => [:fp_ldst_stg_w3, :clk]
  port [:fp_ldst_stg_w3, :q] => :fp_ldst_stg_w3_q
  port :se => [:fp_ldst_stg_w3, :se]
  port :fp_ldst_stg_w3_si => [:fp_ldst_stg_w3, :si]

  instance :fp_ldst_stg_w4, DffS73, SIZE: 4
  port :fp_ldst_stg_w4_din => [:fp_ldst_stg_w4, :din]
  port :clk => [:fp_ldst_stg_w4, :clk]
  port [:fp_ldst_stg_w4, :q] => :fp_ldst_stg_w4_q
  port :se => [:fp_ldst_stg_w4, :se]
  port :fp_ldst_stg_w4_si => [:fp_ldst_stg_w4, :si]

  instance :fp_ldst_stg_w5, DffS73, SIZE: 4
  port :fp_ldst_stg_w5_din => [:fp_ldst_stg_w5, :din]
  port :clk => [:fp_ldst_stg_w5, :clk]
  port [:fp_ldst_stg_w5, :q] => :fp_ldst_stg_w5_q
  port :se => [:fp_ldst_stg_w5, :se]
  port :fp_ldst_stg_w5_si => [:fp_ldst_stg_w5, :si]

  instance :ltlbrd_w2, DffS67, SIZE: 3
  port :ltlbrd_w2_din => [:ltlbrd_w2, :din]
  port :clk => [:ltlbrd_w2, :clk]
  port [:ltlbrd_w2, :q] => :ltlbrd_w2_q
  port :se => [:ltlbrd_w2, :se]
  port :ltlbrd_w2_si => [:ltlbrd_w2, :si]

  instance :ldbyp0_vld_ff, DffreS107, SIZE: 1
  port :ldbyp0_vld_en => [:ldbyp0_vld_ff, :din]
  port :ldbyp0_vld_rst => [:ldbyp0_vld_ff, :rst]
  port :ldbyp0_vld_en => [:ldbyp0_vld_ff, :en]
  port :clk => [:ldbyp0_vld_ff, :clk]
  port [:ldbyp0_vld_ff, :q] => :ldbyp0_vld_tmp
  port :se => [:ldbyp0_vld_ff, :se]
  port :ldbyp0_vld_ff_si => [:ldbyp0_vld_ff, :si]

  instance :rwind_d1, DffS98, SIZE: 6
  port :tlu_dtlb_rw_index_g => [:rwind_d1, :din]
  port :clk => [:rwind_d1, :clk]
  port [:rwind_d1, :q] => :rwind_d1_q
  port :se => [:rwind_d1, :se]
  port :rwind_d1_si => [:rwind_d1, :si]

  instance :ldbyp0_other_ff, DffeS308, SIZE: 9
  port :ldbyp0_other_ff_din => [:ldbyp0_other_ff, :din]
  port :ldbyp0_vld_en => [:ldbyp0_other_ff, :en]
  port :clk => [:ldbyp0_other_ff, :clk]
  port [:ldbyp0_other_ff, :q] => :ldbyp0_other_ff_q
  port :se => [:ldbyp0_other_ff, :se]
  port :ldbyp0_other_ff_si => [:ldbyp0_other_ff, :si]

  instance :ldbyp0_err_ff, DffreS110, SIZE: 5
  port :ldbyp0_err_ff_din => [:ldbyp0_err_ff, :din]
  port :ldbyp0_vld_rst => [:ldbyp0_err_ff, :rst]
  port :ldbyp0_err_ff_en => [:ldbyp0_err_ff, :en]
  port :clk => [:ldbyp0_err_ff, :clk]
  port [:ldbyp0_err_ff, :q] => :ldbyp0_err_ff_q
  port :se => [:ldbyp0_err_ff, :se]
  port :ldbyp0_err_ff_si => [:ldbyp0_err_ff, :si]

  instance :ldbyp1_vld_ff, DffreS107, SIZE: 1
  port :ldbyp1_vld_en => [:ldbyp1_vld_ff, :din]
  port :ldbyp1_vld_rst => [:ldbyp1_vld_ff, :rst]
  port :ldbyp1_vld_en => [:ldbyp1_vld_ff, :en]
  port :clk => [:ldbyp1_vld_ff, :clk]
  port [:ldbyp1_vld_ff, :q] => :ldbyp1_vld_tmp
  port :se => [:ldbyp1_vld_ff, :se]
  port :ldbyp1_vld_ff_si => [:ldbyp1_vld_ff, :si]

  instance :ldbyp1_other_ff, DffeS308, SIZE: 9
  port :ldbyp1_other_ff_din => [:ldbyp1_other_ff, :din]
  port :ldbyp1_vld_en => [:ldbyp1_other_ff, :en]
  port :clk => [:ldbyp1_other_ff, :clk]
  port [:ldbyp1_other_ff, :q] => :ldbyp1_other_ff_q
  port :se => [:ldbyp1_other_ff, :se]
  port :ldbyp1_other_ff_si => [:ldbyp1_other_ff, :si]

  instance :ldbyp1_err_ff, DffreS110, SIZE: 5
  port :ldbyp1_err_ff_din => [:ldbyp1_err_ff, :din]
  port :ldbyp1_vld_rst => [:ldbyp1_err_ff, :rst]
  port :ldbyp1_err_ff_en => [:ldbyp1_err_ff, :en]
  port :clk => [:ldbyp1_err_ff, :clk]
  port [:ldbyp1_err_ff, :q] => :ldbyp1_err_ff_q
  port :se => [:ldbyp1_err_ff, :se]
  port :ldbyp1_err_ff_si => [:ldbyp1_err_ff, :si]

  instance :ldbyp2_vld_ff, DffreS107, SIZE: 1
  port :ldbyp2_vld_en => [:ldbyp2_vld_ff, :din]
  port :ldbyp2_vld_rst => [:ldbyp2_vld_ff, :rst]
  port :ldbyp2_vld_en => [:ldbyp2_vld_ff, :en]
  port :clk => [:ldbyp2_vld_ff, :clk]
  port [:ldbyp2_vld_ff, :q] => :ldbyp2_vld_tmp
  port :se => [:ldbyp2_vld_ff, :se]
  port :ldbyp2_vld_ff_si => [:ldbyp2_vld_ff, :si]

  instance :ldbyp2_other_ff, DffeS308, SIZE: 9
  port :ldbyp2_other_ff_din => [:ldbyp2_other_ff, :din]
  port :ldbyp2_vld_en => [:ldbyp2_other_ff, :en]
  port :clk => [:ldbyp2_other_ff, :clk]
  port [:ldbyp2_other_ff, :q] => :ldbyp2_other_ff_q
  port :se => [:ldbyp2_other_ff, :se]
  port :ldbyp2_other_ff_si => [:ldbyp2_other_ff, :si]

  instance :ldbyp2_err_ff, DffreS110, SIZE: 5
  port :ldbyp2_err_ff_din => [:ldbyp2_err_ff, :din]
  port :ldbyp2_vld_rst => [:ldbyp2_err_ff, :rst]
  port :ldbyp2_err_ff_en => [:ldbyp2_err_ff, :en]
  port :clk => [:ldbyp2_err_ff, :clk]
  port [:ldbyp2_err_ff, :q] => :ldbyp2_err_ff_q
  port :se => [:ldbyp2_err_ff, :se]
  port :ldbyp2_err_ff_si => [:ldbyp2_err_ff, :si]

  instance :ldbyp3_vld_ff, DffreS107, SIZE: 1
  port :ldbyp3_vld_en => [:ldbyp3_vld_ff, :din]
  port :ldbyp3_vld_rst => [:ldbyp3_vld_ff, :rst]
  port :ldbyp3_vld_en => [:ldbyp3_vld_ff, :en]
  port :clk => [:ldbyp3_vld_ff, :clk]
  port [:ldbyp3_vld_ff, :q] => :ldbyp3_vld_tmp
  port :se => [:ldbyp3_vld_ff, :se]
  port :ldbyp3_vld_ff_si => [:ldbyp3_vld_ff, :si]

  instance :ldbyp3_other_ff, DffeS308, SIZE: 9
  port :ldbyp3_other_ff_din => [:ldbyp3_other_ff, :din]
  port :ldbyp3_vld_en => [:ldbyp3_other_ff, :en]
  port :clk => [:ldbyp3_other_ff, :clk]
  port [:ldbyp3_other_ff, :q] => :ldbyp3_other_ff_q
  port :se => [:ldbyp3_other_ff, :se]
  port :ldbyp3_other_ff_si => [:ldbyp3_other_ff, :si]

  instance :ldbyp3_err_ff, DffreS110, SIZE: 5
  port :ldbyp3_err_ff_din => [:ldbyp3_err_ff, :din]
  port :ldbyp3_vld_rst => [:ldbyp3_err_ff, :rst]
  port :ldbyp3_err_ff_en => [:ldbyp3_err_ff, :en]
  port :clk => [:ldbyp3_err_ff, :clk]
  port [:ldbyp3_err_ff, :q] => :ldbyp3_err_ff_q
  port :se => [:ldbyp3_err_ff, :se]
  port :ldbyp3_err_ff_si => [:ldbyp3_err_ff, :si]

  instance :stgm_sqshcmplt, DffS73, SIZE: 4
  port :squash_byp_cmplt => [:stgm_sqshcmplt, :din]
  port :clk => [:stgm_sqshcmplt, :clk]
  port [:stgm_sqshcmplt, :q] => :stgm_sqshcmplt_q
  port :se => [:stgm_sqshcmplt, :se]
  port :stgm_sqshcmplt_si => [:stgm_sqshcmplt, :si]

  instance :stgg_sqshcmplt, DffS73, SIZE: 4
  port :squash_byp_cmplt_m => [:stgg_sqshcmplt, :din]
  port :clk => [:stgg_sqshcmplt, :clk]
  port [:stgg_sqshcmplt, :q] => :stgg_sqshcmplt_q
  port :se => [:stgg_sqshcmplt, :se]
  port :stgg_sqshcmplt_si => [:stgg_sqshcmplt, :si]

  instance :stgm_ibvld, DffS0, SIZE: 1
  port :intld_byp_data_vld_e => [:stgm_ibvld, :din]
  port :clk => [:stgm_ibvld, :clk]
  port [:stgm_ibvld, :q] => :intld_byp_data_vld_m
  port :se => [:stgm_ibvld, :se]
  port :stgm_ibvld_si => [:stgm_ibvld, :si]

  instance :stgm_strmtrp, DffS0, SIZE: 1
  port :spubyp_trap_active_e => [:stgm_strmtrp, :din]
  port :clk => [:stgm_strmtrp, :clk]
  port [:stgm_strmtrp, :q] => :spubyp_trap_active_m
  port :se => [:stgm_strmtrp, :se]
  port :stgm_strmtrp_si => [:stgm_strmtrp, :si]

  instance :stgg_strmtrp, DffS0, SIZE: 1
  port :spubyp_trap_active_m => [:stgg_strmtrp, :din]
  port :clk => [:stgg_strmtrp, :clk]
  port [:stgg_strmtrp, :q] => :spubyp_trap_active_g
  port :se => [:stgg_strmtrp, :se]
  port :stgg_strmtrp_si => [:stgg_strmtrp, :si]

  instance :mux_spubyp_ttype, Mux4ds273, SIZE: 7
  port [:mux_spubyp_ttype, :dout] => :mux_spubyp_ttype_dout
  port :spubyp0_ttype => [:mux_spubyp_ttype, :in0]
  port :spubyp1_ttype => [:mux_spubyp_ttype, :in1]
  port :spubyp2_ttype => [:mux_spubyp_ttype, :in2]
  port :spubyp3_ttype => [:mux_spubyp_ttype, :in3]
  port :mux_spubyp_ttype_sel0 => [:mux_spubyp_ttype, :sel0]
  port :mux_spubyp_ttype_sel1 => [:mux_spubyp_ttype, :sel1]
  port :mux_spubyp_ttype_sel2 => [:mux_spubyp_ttype, :sel2]
  port :mux_spubyp_ttype_sel3 => [:mux_spubyp_ttype, :sel3]

  instance :stgm_l2fv, DffS76, SIZE: 2
  port :stgm_l2fv_din => [:stgm_l2fv, :din]
  port :clk => [:stgm_l2fv, :clk]
  port [:stgm_l2fv, :q] => :stgm_l2fv_q
  port :se => [:stgm_l2fv, :se]
  port :stgm_l2fv_si => [:stgm_l2fv, :si]

  instance :stgg_l2fv, DffS76, SIZE: 2
  port :stgg_l2fv_din => [:stgg_l2fv, :din]
  port :clk => [:stgg_l2fv, :clk]
  port [:stgg_l2fv, :q] => :stgg_l2fv_q
  port :se => [:stgg_l2fv, :se]
  port :stgg_l2fv_si => [:stgg_l2fv, :si]

  instance :illglva_cmplt_d1, DffS73, SIZE: 4
  port :ldxa_illgl_va_cmplt => [:illglva_cmplt_d1, :din]
  port :clk => [:illglva_cmplt_d1, :clk]
  port [:illglva_cmplt_d1, :q] => :illglva_cmplt_d1_q
  port :se => [:illglva_cmplt_d1, :se]
  port :illglva_cmplt_d1_si => [:illglva_cmplt_d1, :si]

  instance :fraw_d1, DffS73, SIZE: 4
  port :fraw_d1_din => [:fraw_d1, :din]
  port :clk => [:fraw_d1, :clk]
  port [:fraw_d1, :q] => :fraw_d1_q
  port :se => [:fraw_d1, :se]
  port :fraw_d1_si => [:fraw_d1, :si]

  instance :ldstm_d1, DffS73, SIZE: 4
  port :ldstm_d1_din => [:ldstm_d1, :din]
  port :clk => [:ldstm_d1, :clk]
  port [:ldstm_d1, :q] => :ldstm_d1_q
  port :se => [:ldstm_d1, :se]
  port :ldstm_d1_si => [:ldstm_d1, :si]

  instance :ff_lmq_byp_data_raw_sel_d1, DffS73, SIZE: 4
  port :ff_lmq_byp_data_raw_sel_d1_din => [:ff_lmq_byp_data_raw_sel_d1, :din]
  port :clk => [:ff_lmq_byp_data_raw_sel_d1, :clk]
  port [:ff_lmq_byp_data_raw_sel_d1, :q] => :ff_lmq_byp_data_raw_sel_d1_q
  port :se => [:ff_lmq_byp_data_raw_sel_d1, :se]
  port :ff_lmq_byp_data_raw_sel_d1_si => [:ff_lmq_byp_data_raw_sel_d1, :si]

  instance :ff_lmq_byp_data_raw_sel_d2, DffS73, SIZE: 4
  port :lmq_byp_data_raw_sel_d1 => [:ff_lmq_byp_data_raw_sel_d2, :din]
  port :clk => [:ff_lmq_byp_data_raw_sel_d2, :clk]
  port [:ff_lmq_byp_data_raw_sel_d2, :q] => :ff_lmq_byp_data_raw_sel_d2_q
  port :se => [:ff_lmq_byp_data_raw_sel_d2, :se]
  port :ff_lmq_byp_data_raw_sel_d2_si => [:ff_lmq_byp_data_raw_sel_d2, :si]

  instance :UZsize_lsu_ld_thrd_byp_sel_e_b2, BwU1Buf30x
  port [:UZsize_lsu_ld_thrd_byp_sel_e_b2, :z] => :UZsize_lsu_ld_thrd_byp_sel_e_b2_z
  port :UZsize_lsu_ld_thrd_byp_sel_e_b2_a => [:UZsize_lsu_ld_thrd_byp_sel_e_b2, :a]

  instance :UZsize_lsu_ld_thrd_byp_sel_e_b1, BwU1Buf30x
  port [:UZsize_lsu_ld_thrd_byp_sel_e_b1, :z] => :UZsize_lsu_ld_thrd_byp_sel_e_b1_z
  port :UZsize_lsu_ld_thrd_byp_sel_e_b1_a => [:UZsize_lsu_ld_thrd_byp_sel_e_b1, :a]

  instance :UZsize_lsu_ld_thrd_byp_sel_e_b0, BwU1Buf30x
  port [:UZsize_lsu_ld_thrd_byp_sel_e_b0, :z] => :UZsize_lsu_ld_thrd_byp_sel_e_b0_z
  port :UZsize_lsu_ld_thrd_byp_sel_e_b0_a => [:UZsize_lsu_ld_thrd_byp_sel_e_b0, :a]

  instance :tbyp_stgd1, DffS73, SIZE: 4
  port :ld_thrd_byp_sel_e => [:tbyp_stgd1, :din]
  port :clk => [:tbyp_stgd1, :clk]
  port [:tbyp_stgd1, :q] => :tbyp_stgd1_q
  port :se => [:tbyp_stgd1, :se]
  port :tbyp_stgd1_si => [:tbyp_stgd1, :si]

  instance :tbyp_stgd2, DffS73, SIZE: 4
  port :ld_thrd_byp_sel_m => [:tbyp_stgd2, :din]
  port :clk => [:tbyp_stgd2, :clk]
  port [:tbyp_stgd2, :q] => :tbyp_stgd2_q
  port :se => [:tbyp_stgd2, :se]
  port :tbyp_stgd2_si => [:tbyp_stgd2, :si]

  instance :stgm_tlberr, DffS101, SIZE: 5
  port :stgm_tlberr_din => [:stgm_tlberr, :din]
  port :clk => [:stgm_tlberr, :clk]
  port [:stgm_tlberr, :q] => :stgm_tlberr_q
  port :se => [:stgm_tlberr, :se]
  port :stgm_tlberr_si => [:stgm_tlberr, :si]

  instance :stgg_tlberr, DffS101, SIZE: 5
  port :stgg_tlberr_din => [:stgg_tlberr, :din]
  port :clk => [:stgg_tlberr, :clk]
  port [:stgg_tlberr, :q] => :stgg_tlberr_q
  port :se => [:stgg_tlberr, :se]
  port :stgg_tlberr_si => [:stgg_tlberr, :si]

  instance :trpen_stg, DffS76, SIZE: 2
  port :trpen_stg_din => [:trpen_stg, :din]
  port :clk => [:trpen_stg, :clk]
  port [:trpen_stg, :q] => :trpen_stg_q
  port :se => [:trpen_stg, :se]
  port :trpen_stg_si => [:trpen_stg, :si]

  instance :atmldu_stm, DffS0, SIZE: 1
  port :atm_ld_w_uerr => [:atmldu_stm, :din]
  port :clk => [:atmldu_stm, :clk]
  port [:atmldu_stm, :q] => :atm_ld_w_uerr_m
  port :se => [:atmldu_stm, :se]
  port :atmldu_stm_si => [:atmldu_stm, :si]

  instance :pmem_stg, DffS0, SIZE: 1
  port :pmem_unc_error_m => [:pmem_stg, :din]
  port :clk => [:pmem_stg, :clk]
  port [:pmem_stg, :q] => :pmem_unc_error_tmp
  port :se => [:pmem_stg, :se]
  port :pmem_stg_si => [:pmem_stg, :si]

  instance :attype_stg, DffS120, SIZE: 7
  port :async_ttype_m => [:attype_stg, :din]
  port :clk => [:attype_stg, :clk]
  port [:attype_stg, :q] => :attype_stg_q
  port :se => [:attype_stg, :se]
  port :attype_stg_si => [:attype_stg, :si]

  instance :ldbyperr_stgm, DffS76, SIZE: 2
  port :async_err_tid_e => [:ldbyperr_stgm, :din]
  port :clk => [:ldbyperr_stgm, :clk]
  port [:ldbyperr_stgm, :q] => :ldbyperr_stgm_q
  port :se => [:ldbyperr_stgm, :se]
  port :ldbyperr_stgm_si => [:ldbyperr_stgm, :si]

  instance :ldbyperr_stgg, DffS76, SIZE: 2
  port :async_err_tid_m => [:ldbyperr_stgg, :din]
  port :clk => [:ldbyperr_stgg, :clk]
  port [:ldbyperr_stgg, :q] => :ldbyperr_stgg_q
  port :se => [:ldbyperr_stgg, :se]
  port :ldbyperr_stgg_si => [:ldbyperr_stgg, :si]

  instance :asynctrp_stgw2, DffS80, SIZE: 10
  port :asynctrp_stgw2_din => [:asynctrp_stgw2, :din]
  port :clk => [:asynctrp_stgw2, :clk]
  port [:asynctrp_stgw2, :q] => :asynctrp_stgw2_q
  port :se => [:asynctrp_stgw2, :se]
  port :asynctrp_stgw2_si => [:asynctrp_stgw2, :si]

  instance :memref_stgg, DffS0, SIZE: 1
  port :memref_m => [:memref_stgg, :din]
  port :clk => [:memref_stgg, :clk]
  port [:memref_stgg, :q] => :memref_g
  port :se => [:memref_stgg, :se]
  port :memref_stgg_si => [:memref_stgg, :si]

  instance :err_tid_mx, Mux3ds309, SIZE: 2
  port [:err_tid_mx, :dout] => :err_tid_mx_dout
  port :thrid_g => [:err_tid_mx, :in0]
  port :async_err_tid_g => [:err_tid_mx, :in1]
  port :dfill_tid_g => [:err_tid_mx, :in2]
  port :err_tid_mx_sel0 => [:err_tid_mx, :sel0]
  port :err_tid_mx_sel1 => [:err_tid_mx, :sel1]
  port :err_tid_mx_sel2 => [:err_tid_mx, :sel2]

  instance :errad_stgg, DffS76, SIZE: 2
  port :err_tid_g => [:errad_stgg, :din]
  port :clk => [:errad_stgg, :clk]
  port [:errad_stgg, :q] => :errad_stgg_q
  port :se => [:errad_stgg, :se]
  port :errad_stgg_si => [:errad_stgg, :si]

  instance :stxa_int_d1, DffS0, SIZE: 1
  port :stxa_internal_cmplt => [:stxa_int_d1, :din]
  port :clk => [:stxa_int_d1, :clk]
  port [:stxa_int_d1, :q] => :stxa_internal_d1
  port :se => [:stxa_int_d1, :se]
  port :stxa_int_d1_si => [:stxa_int_d1, :si]

  instance :stxa_int_d2, DffS0, SIZE: 1
  port :stxa_internal_d1 => [:stxa_int_d2, :din]
  port :clk => [:stxa_int_d2, :clk]
  port [:stxa_int_d2, :q] => :stxa_internal_d2
  port :se => [:stxa_int_d2, :se]
  port :stxa_int_d2_si => [:stxa_int_d2, :si]

  instance :lfsrd1_ff, DffS0, SIZE: 1
  port :lfsr_incr => [:lfsrd1_ff, :din]
  port :clk => [:lfsrd1_ff, :clk]
  port [:lfsrd1_ff, :q] => :lfsr_incr_d1
  port :se => [:lfsrd1_ff, :se]
  port :lfsrd1_ff_si => [:lfsrd1_ff, :si]

  instance :lfsr, LsuDcacheLfsr
  port [:lfsr, :out] => :lfsr_out
  port :lfsr_incr_d1 => [:lfsr, :advance]
  port :clk => [:lfsr, :clk]
  port :se => [:lfsr, :se]
  port :lfsr_si => [:lfsr, :si]
  port :lfsr_so => [:lfsr, :so]
  port :lfsr_rst => [:lfsr, :reset]

  instance :pktctl_stgm, DffS101, SIZE: 5
  port :pktctl_stgm_din => [:pktctl_stgm, :din]
  port :clk => [:pktctl_stgm, :clk]
  port [:pktctl_stgm, :q] => :pktctl_stgm_q
  port :se => [:pktctl_stgm, :se]
  port :pktctl_stgm_si => [:pktctl_stgm, :si]

  instance :pktctl_stgg, DffS98, SIZE: 6
  port :pktctl_stgg_din => [:pktctl_stgg, :din]
  port :clk => [:pktctl_stgg, :clk]
  port [:pktctl_stgg, :q] => :pktctl_stgg_q
  port :se => [:pktctl_stgg, :se]
  port :pktctl_stgg_si => [:pktctl_stgg, :si]

  instance :pktctl_stgw2, DffS76, SIZE: 2
  port :pktctl_stgw2_din => [:pktctl_stgw2, :din]
  port :clk => [:pktctl_stgw2, :clk]
  port [:pktctl_stgw2, :q] => :pktctl_stgw2_q
  port :se => [:pktctl_stgw2, :se]
  port :pktctl_stgw2_si => [:pktctl_stgw2, :si]

  instance :pktctl_stgw3, DffS76, SIZE: 2
  port :pktctl_stgw3_din => [:pktctl_stgw3, :din]
  port :clk => [:pktctl_stgw3, :clk]
  port [:pktctl_stgw3, :q] => :pktctl_stgw3_q
  port :se => [:pktctl_stgw3, :se]
  port :pktctl_stgw3_si => [:pktctl_stgw3, :si]

  instance :stgg_asir, DffS0, SIZE: 1
  port :asi_real_iomem_m => [:stgg_asir, :din]
  port :clk => [:stgg_asir, :clk]
  port [:stgg_asir, :q] => :asi_real_iomem_g
  port :se => [:stgg_asir, :se]
  port :stgg_asir_si => [:stgg_asir, :si]

  instance :stgm_addr, DffS73, SIZE: 4
  port :stgm_addr_din => [:stgm_addr, :din]
  port :clk => [:stgm_addr, :clk]
  port [:stgm_addr, :q] => :stgm_addr_q
  port :se => [:stgm_addr, :se]
  port :stgm_addr_si => [:stgm_addr, :si]

  instance :pstate_cle_e_mux, Mux4ds272, SIZE: 1
  port [:pstate_cle_e_mux, :dout] => :pstate_cle_e
  port :pstate_cle_e_mux_in0 => [:pstate_cle_e_mux, :in0]
  port :pstate_cle_e_mux_in1 => [:pstate_cle_e_mux, :in1]
  port :pstate_cle_e_mux_in2 => [:pstate_cle_e_mux, :in2]
  port :pstate_cle_e_mux_in3 => [:pstate_cle_e_mux, :in3]
  port :thread0_e => [:pstate_cle_e_mux, :sel0]
  port :thread1_e => [:pstate_cle_e_mux, :sel1]
  port :thread2_e => [:pstate_cle_e_mux, :sel2]
  port :thread3_e => [:pstate_cle_e_mux, :sel3]

  instance :stgm_pstatecle, DffS0, SIZE: 1
  port :pstate_cle_e => [:stgm_pstatecle, :din]
  port :clk => [:stgm_pstatecle, :clk]
  port [:stgm_pstatecle, :q] => :pstate_cle_m
  port :se => [:stgm_pstatecle, :se]
  port :stgm_pstatecle_si => [:stgm_pstatecle, :si]

  instance :stgg_pstatecle, DffS0, SIZE: 1
  port :pstate_cle_m => [:stgg_pstatecle, :din]
  port :clk => [:stgg_pstatecle, :clk]
  port [:stgg_pstatecle, :q] => :pstate_cle_g
  port :se => [:stgg_pstatecle, :se]
  port :stgg_pstatecle_si => [:stgg_pstatecle, :si]

  instance :stgg_bendpr, DffS0, SIZE: 1
  port :bendian_pred_m => [:stgg_bendpr, :din]
  port :clk => [:stgg_bendpr, :clk]
  port [:stgg_bendpr, :q] => :bendian_pred_g
  port :se => [:stgg_bendpr, :se]
  port :stgg_bendpr_si => [:stgg_bendpr, :si]

  instance :stgm_sz, DffS73, SIZE: 4
  port :stgm_sz_din => [:stgm_sz, :din]
  port :clk => [:stgm_sz, :clk]
  port [:stgm_sz, :q] => :stgm_sz_q
  port :se => [:stgm_sz, :se]
  port :stgm_sz_si => [:stgm_sz, :si]

  instance :stgm_msb, DffS0, SIZE: 1
  port :lsu_l1hit_sign_extend_e => [:stgm_msb, :din]
  port :clk => [:stgm_msb, :clk]
  port [:stgm_msb, :q] => :stgm_msb_q
  port :se => [:stgm_msb, :se]
  port :stgm_msb_si => [:stgm_msb, :si]

  instance :stgg_msb, DffS0, SIZE: 1
  port :l1hit_sign_extend_m => [:stgg_msb, :din]
  port :clk => [:stgg_msb, :clk]
  port [:stgg_msb, :q] => :stgg_msb_q
  port :se => [:stgg_msb, :se]
  port :stgg_msb_si => [:stgg_msb, :si]

  instance :bypsz_stgg, DffS0, SIZE: 1
  port :byp_word_m => [:bypsz_stgg, :din]
  port :clk => [:bypsz_stgg, :clk]
  port [:bypsz_stgg, :q] => :bypsz_stgg_q
  port :se => [:bypsz_stgg, :se]
  port :bypsz_stgg_si => [:bypsz_stgg, :si]

  instance :asi_decode, LsuAsiDecode
  port [:asi_decode, :asi_internal_d] => :asi_internal_d
  port [:asi_decode, :nucleus_asi_d] => :nucleus_asi_d
  port [:asi_decode, :primary_asi_d] => :primary_asi_d
  port [:asi_decode, :secondary_asi_d] => :secondary_asi_d
  port [:asi_decode, :lendian_asi_d] => :lendian_asi_d
  port [:asi_decode, :nofault_asi_d] => :nofault_asi_d
  port [:asi_decode, :quad_asi_d] => :quad_asi_d
  port [:asi_decode, :binit_quad_asi_d] => :binit_quad_asi_d
  port [:asi_decode, :dcache_byp_asi_d] => :dcache_byp_asi_d
  port [:asi_decode, :tlb_lng_ltncy_asi_d] => :tlb_lng_ltncy_asi_d
  port [:asi_decode, :tlb_byp_asi_d] => :tlb_byp_asi_d
  port [:asi_decode, :as_if_user_asi_d] => :as_if_user_asi_d
  port [:asi_decode, :atomic_asi_d] => :atomic_asi_d
  port [:asi_decode, :blk_asi_d] => :blk_asi_d
  port [:asi_decode, :dc_diagnstc_asi_d] => :dc_diagnstc_asi_d
  port [:asi_decode, :dtagv_diagnstc_asi_d] => :dtagv_diagnstc_asi_d
  port [:asi_decode, :wr_only_asi_d] => :wr_only_asi_d
  port [:asi_decode, :rd_only_asi_d] => :rd_only_asi_d
  port [:asi_decode, :unimp_asi_d] => :unimp_asi_d
  port [:asi_decode, :ifu_nontlb_asi_d] => :ifu_nontlb_asi_d
  port [:asi_decode, :recognized_asi_d] => :recognized_asi_d
  port [:asi_decode, :ifill_tlb_asi_d] => :ifill_tlb_asi_d
  port [:asi_decode, :dfill_tlb_asi_d] => :dfill_tlb_asi_d
  port [:asi_decode, :rd_only_ltlb_asi_d] => :rd_only_ltlb_asi_d
  port [:asi_decode, :wr_only_ltlb_asi_d] => :wr_only_ltlb_asi_d
  port [:asi_decode, :phy_use_ec_asi_d] => :phy_use_ec_asi_d
  port [:asi_decode, :phy_byp_ec_asi_d] => :phy_byp_ec_asi_d
  port [:asi_decode, :mmu_rd_only_asi_d] => :mmu_rd_only_asi_d
  port [:asi_decode, :intrpt_disp_asi_d] => :intrpt_disp_asi_d
  port [:asi_decode, :dmmu_asi58_d] => :dmmu_asi58_d
  port [:asi_decode, :immu_asi50_d] => :immu_asi50_d
  port :asi_d => [:asi_decode, :asi_d]

  instance :asidcd_stge, DffS297, SIZE: 31
  port :asidcd_stge_din => [:asidcd_stge, :din]
  port :clk => [:asidcd_stge, :clk]
  port [:asidcd_stge, :q] => :asidcd_stge_q
  port :se => [:asidcd_stge, :se]
  port :asidcd_stge_si => [:asidcd_stge, :si]

  instance :asidcd_stgm, DffS130, SIZE: 23
  port :asidcd_stgm_din => [:asidcd_stgm, :din]
  port :clk => [:asidcd_stgm, :clk]
  port [:asidcd_stgm, :q] => :asidcd_stgm_q
  port :se => [:asidcd_stgm, :se]
  port :asidcd_stgm_si => [:asidcd_stgm, :si]

  instance :asidcd_stgg, DffS6, SIZE: 12
  port :asidcd_stgg_din => [:asidcd_stgg, :din]
  port :clk => [:asidcd_stgg, :clk]
  port [:asidcd_stgg, :q] => :asidcd_stgg_q
  port :se => [:asidcd_stgg, :se]
  port :asidcd_stgg_si => [:asidcd_stgg, :si]

  instance :ff_st_sz_m, DffS73, SIZE: 4
  port :ff_st_sz_m_din => [:ff_st_sz_m, :din]
  port :clk => [:ff_st_sz_m, :clk]
  port [:ff_st_sz_m, :q] => :ff_st_sz_m_q
  port :se => [:ff_st_sz_m, :se]
  port :ff_st_sz_m_si => [:ff_st_sz_m, :si]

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

  instance :stgg_snap, DffS0, SIZE: 1
  port :snap_blk_st_local_m => [:stgg_snap, :din]
  port :clk => [:stgg_snap, :clk]
  port [:stgg_snap, :q] => :snap_blk_st_g
  port :se => [:stgg_snap, :se]
  port :stgg_snap_si => [:stgg_snap, :si]

  instance :bst_state_g, DffeS155, SIZE: 5
  port :bst_state_g_din => [:bst_state_g, :din]
  port :snap_blk_st_g => [:bst_state_g, :en]
  port :clk => [:bst_state_g, :clk]
  port [:bst_state_g, :q] => :bst_state_g_q
  port :se => [:bst_state_g, :se]
  port :bst_state_g_si => [:bst_state_g, :si]

  instance :bst_pg_g, DffeS310, SIZE: 30
  port :tlb_pgnum => [:bst_pg_g, :din]
  port :snap_blk_st_g => [:bst_pg_g, :en]
  port :clk => [:bst_pg_g, :clk]
  port [:bst_pg_g, :q] => :bst_pg_g_q
  port :se => [:bst_pg_g, :se]
  port :bst_pg_g_si => [:bst_pg_g, :si]

  instance :UZfix_lsu_blkst_pgnum_m_b10, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b10, :z] => :UZfix_lsu_blkst_pgnum_m_b10_z
  port :UZfix_lsu_blkst_pgnum_m_b10_a => [:UZfix_lsu_blkst_pgnum_m_b10, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b11, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b11, :z] => :UZfix_lsu_blkst_pgnum_m_b11_z
  port :UZfix_lsu_blkst_pgnum_m_b11_a => [:UZfix_lsu_blkst_pgnum_m_b11, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b12, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b12, :z] => :UZfix_lsu_blkst_pgnum_m_b12_z
  port :UZfix_lsu_blkst_pgnum_m_b12_a => [:UZfix_lsu_blkst_pgnum_m_b12, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b13, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b13, :z] => :UZfix_lsu_blkst_pgnum_m_b13_z
  port :UZfix_lsu_blkst_pgnum_m_b13_a => [:UZfix_lsu_blkst_pgnum_m_b13, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b14, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b14, :z] => :UZfix_lsu_blkst_pgnum_m_b14_z
  port :UZfix_lsu_blkst_pgnum_m_b14_a => [:UZfix_lsu_blkst_pgnum_m_b14, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b15, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b15, :z] => :UZfix_lsu_blkst_pgnum_m_b15_z
  port :UZfix_lsu_blkst_pgnum_m_b15_a => [:UZfix_lsu_blkst_pgnum_m_b15, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b16, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b16, :z] => :UZfix_lsu_blkst_pgnum_m_b16_z
  port :UZfix_lsu_blkst_pgnum_m_b16_a => [:UZfix_lsu_blkst_pgnum_m_b16, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b17, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b17, :z] => :UZfix_lsu_blkst_pgnum_m_b17_z
  port :UZfix_lsu_blkst_pgnum_m_b17_a => [:UZfix_lsu_blkst_pgnum_m_b17, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b18, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b18, :z] => :UZfix_lsu_blkst_pgnum_m_b18_z
  port :UZfix_lsu_blkst_pgnum_m_b18_a => [:UZfix_lsu_blkst_pgnum_m_b18, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b19, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b19, :z] => :UZfix_lsu_blkst_pgnum_m_b19_z
  port :UZfix_lsu_blkst_pgnum_m_b19_a => [:UZfix_lsu_blkst_pgnum_m_b19, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b20, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b20, :z] => :UZfix_lsu_blkst_pgnum_m_b20_z
  port :UZfix_lsu_blkst_pgnum_m_b20_a => [:UZfix_lsu_blkst_pgnum_m_b20, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b21, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b21, :z] => :UZfix_lsu_blkst_pgnum_m_b21_z
  port :UZfix_lsu_blkst_pgnum_m_b21_a => [:UZfix_lsu_blkst_pgnum_m_b21, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b22, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b22, :z] => :UZfix_lsu_blkst_pgnum_m_b22_z
  port :UZfix_lsu_blkst_pgnum_m_b22_a => [:UZfix_lsu_blkst_pgnum_m_b22, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b23, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b23, :z] => :UZfix_lsu_blkst_pgnum_m_b23_z
  port :UZfix_lsu_blkst_pgnum_m_b23_a => [:UZfix_lsu_blkst_pgnum_m_b23, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b24, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b24, :z] => :UZfix_lsu_blkst_pgnum_m_b24_z
  port :UZfix_lsu_blkst_pgnum_m_b24_a => [:UZfix_lsu_blkst_pgnum_m_b24, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b25, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b25, :z] => :UZfix_lsu_blkst_pgnum_m_b25_z
  port :UZfix_lsu_blkst_pgnum_m_b25_a => [:UZfix_lsu_blkst_pgnum_m_b25, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b26, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b26, :z] => :UZfix_lsu_blkst_pgnum_m_b26_z
  port :UZfix_lsu_blkst_pgnum_m_b26_a => [:UZfix_lsu_blkst_pgnum_m_b26, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b27, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b27, :z] => :UZfix_lsu_blkst_pgnum_m_b27_z
  port :UZfix_lsu_blkst_pgnum_m_b27_a => [:UZfix_lsu_blkst_pgnum_m_b27, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b28, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b28, :z] => :UZfix_lsu_blkst_pgnum_m_b28_z
  port :UZfix_lsu_blkst_pgnum_m_b28_a => [:UZfix_lsu_blkst_pgnum_m_b28, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b29, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b29, :z] => :UZfix_lsu_blkst_pgnum_m_b29_z
  port :UZfix_lsu_blkst_pgnum_m_b29_a => [:UZfix_lsu_blkst_pgnum_m_b29, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b30, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b30, :z] => :UZfix_lsu_blkst_pgnum_m_b30_z
  port :UZfix_lsu_blkst_pgnum_m_b30_a => [:UZfix_lsu_blkst_pgnum_m_b30, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b31, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b31, :z] => :UZfix_lsu_blkst_pgnum_m_b31_z
  port :UZfix_lsu_blkst_pgnum_m_b31_a => [:UZfix_lsu_blkst_pgnum_m_b31, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b32, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b32, :z] => :UZfix_lsu_blkst_pgnum_m_b32_z
  port :UZfix_lsu_blkst_pgnum_m_b32_a => [:UZfix_lsu_blkst_pgnum_m_b32, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b33, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b33, :z] => :UZfix_lsu_blkst_pgnum_m_b33_z
  port :UZfix_lsu_blkst_pgnum_m_b33_a => [:UZfix_lsu_blkst_pgnum_m_b33, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b34, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b34, :z] => :UZfix_lsu_blkst_pgnum_m_b34_z
  port :UZfix_lsu_blkst_pgnum_m_b34_a => [:UZfix_lsu_blkst_pgnum_m_b34, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b35, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b35, :z] => :UZfix_lsu_blkst_pgnum_m_b35_z
  port :UZfix_lsu_blkst_pgnum_m_b35_a => [:UZfix_lsu_blkst_pgnum_m_b35, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b36, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b36, :z] => :UZfix_lsu_blkst_pgnum_m_b36_z
  port :UZfix_lsu_blkst_pgnum_m_b36_a => [:UZfix_lsu_blkst_pgnum_m_b36, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b37, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b37, :z] => :UZfix_lsu_blkst_pgnum_m_b37_z
  port :UZfix_lsu_blkst_pgnum_m_b37_a => [:UZfix_lsu_blkst_pgnum_m_b37, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b38, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b38, :z] => :UZfix_lsu_blkst_pgnum_m_b38_z
  port :UZfix_lsu_blkst_pgnum_m_b38_a => [:UZfix_lsu_blkst_pgnum_m_b38, :a]

  instance :UZfix_lsu_blkst_pgnum_m_b39, BwU1Minbuf5x
  port [:UZfix_lsu_blkst_pgnum_m_b39, :z] => :UZfix_lsu_blkst_pgnum_m_b39_z
  port :UZfix_lsu_blkst_pgnum_m_b39_a => [:UZfix_lsu_blkst_pgnum_m_b39, :a]

  instance :pref_pcx_req_stg, DffS0, SIZE: 1
  port :lsu_pref_pcx_req => [:pref_pcx_req_stg, :din]
  port :clk => [:pref_pcx_req_stg, :clk]
  port [:pref_pcx_req_stg, :q] => :lsu_pref_pcx_req_d1
  port :se => [:pref_pcx_req_stg, :se]
  port :pref_pcx_req_stg_si => [:pref_pcx_req_stg, :si]

  instance :pref_ackcnt0_ff, DffreS, SIZE: 4
  port :pref_ackcnt0_din => [:pref_ackcnt0_ff, :din]
  port :reset => [:pref_ackcnt0_ff, :rst]
  port :pref_ackcnt0_ff_en => [:pref_ackcnt0_ff, :en]
  port :clk => [:pref_ackcnt0_ff, :clk]
  port [:pref_ackcnt0_ff, :q] => :pref_ackcnt0_ff_q
  port :se => [:pref_ackcnt0_ff, :se]
  port :pref_ackcnt0_ff_si => [:pref_ackcnt0_ff, :si]

  instance :pref_ackcnt1_ff, DffreS, SIZE: 4
  port :pref_ackcnt1_din => [:pref_ackcnt1_ff, :din]
  port :reset => [:pref_ackcnt1_ff, :rst]
  port :pref_ackcnt1_ff_en => [:pref_ackcnt1_ff, :en]
  port :clk => [:pref_ackcnt1_ff, :clk]
  port [:pref_ackcnt1_ff, :q] => :pref_ackcnt1_ff_q
  port :se => [:pref_ackcnt1_ff, :se]
  port :pref_ackcnt1_ff_si => [:pref_ackcnt1_ff, :si]

  instance :pref_ackcnt2_ff, DffreS, SIZE: 4
  port :pref_ackcnt2_din => [:pref_ackcnt2_ff, :din]
  port :reset => [:pref_ackcnt2_ff, :rst]
  port :pref_ackcnt2_ff_en => [:pref_ackcnt2_ff, :en]
  port :clk => [:pref_ackcnt2_ff, :clk]
  port [:pref_ackcnt2_ff, :q] => :pref_ackcnt2_ff_q
  port :se => [:pref_ackcnt2_ff, :se]
  port :pref_ackcnt2_ff_si => [:pref_ackcnt2_ff, :si]

  instance :pref_ackcnt3_ff, DffreS, SIZE: 4
  port :pref_ackcnt3_din => [:pref_ackcnt3_ff, :din]
  port :reset => [:pref_ackcnt3_ff, :rst]
  port :pref_ackcnt3_ff_en => [:pref_ackcnt3_ff, :en]
  port :clk => [:pref_ackcnt3_ff, :clk]
  port [:pref_ackcnt3_ff, :q] => :pref_ackcnt3_ff_q
  port :se => [:pref_ackcnt3_ff, :se]
  port :pref_ackcnt3_ff_si => [:pref_ackcnt3_ff, :si]

  instance :lmq_pcx_pkt_addr_mux, Mux4ds245, SIZE: 11
  port [:lmq_pcx_pkt_addr_mux, :dout] => :lmq_pcx_pkt_addr_mux_dout
  port :lmq0_pcx_pkt_addr => [:lmq_pcx_pkt_addr_mux, :in0]
  port :lmq1_pcx_pkt_addr => [:lmq_pcx_pkt_addr_mux, :in1]
  port :lmq2_pcx_pkt_addr => [:lmq_pcx_pkt_addr_mux, :in2]
  port :lmq3_pcx_pkt_addr => [:lmq_pcx_pkt_addr_mux, :in3]
  port :lmq_pcx_pkt_addr_mux_sel0 => [:lmq_pcx_pkt_addr_mux, :sel0]
  port :lmq_pcx_pkt_addr_mux_sel1 => [:lmq_pcx_pkt_addr_mux, :sel1]
  port :lmq_pcx_pkt_addr_mux_sel2 => [:lmq_pcx_pkt_addr_mux, :sel2]
  port :lmq_pcx_pkt_addr_mux_sel3 => [:lmq_pcx_pkt_addr_mux, :sel3]

  instance :lmq_pcx_pkt_addr_ff, DffeS311, SIZE: 11
  port :lmq_pcx_pkt_addr_din => [:lmq_pcx_pkt_addr_ff, :din]
  port :dfq_byp_ff_en => [:lmq_pcx_pkt_addr_ff, :en]
  port :clk => [:lmq_pcx_pkt_addr_ff, :clk]
  port [:lmq_pcx_pkt_addr_ff, :q] => :lmq_pcx_pkt_addr_ff_q
  port :se => [:lmq_pcx_pkt_addr_ff, :se]
  port :lmq_pcx_pkt_addr_ff_si => [:lmq_pcx_pkt_addr_ff, :si]

  instance :UZfix_lmq_pcx_pkt_addr_minbf_b10, BwU1Minbuf5x
  port [:UZfix_lmq_pcx_pkt_addr_minbf_b10, :z] => :UZfix_lmq_pcx_pkt_addr_minbf_b10_z
  port :UZfix_lmq_pcx_pkt_addr_minbf_b10_a => [:UZfix_lmq_pcx_pkt_addr_minbf_b10, :a]

  instance :UZfix_lmq_pcx_pkt_addr_minbf_b9, BwU1Minbuf5x
  port [:UZfix_lmq_pcx_pkt_addr_minbf_b9, :z] => :UZfix_lmq_pcx_pkt_addr_minbf_b9_z
  port :UZfix_lmq_pcx_pkt_addr_minbf_b9_a => [:UZfix_lmq_pcx_pkt_addr_minbf_b9, :a]

  instance :UZfix_lmq_pcx_pkt_addr_minbf_b8, BwU1Minbuf5x
  port [:UZfix_lmq_pcx_pkt_addr_minbf_b8, :z] => :UZfix_lmq_pcx_pkt_addr_minbf_b8_z
  port :UZfix_lmq_pcx_pkt_addr_minbf_b8_a => [:UZfix_lmq_pcx_pkt_addr_minbf_b8, :a]

  instance :UZfix_lmq_pcx_pkt_addr_minbf_b7, BwU1Minbuf5x
  port [:UZfix_lmq_pcx_pkt_addr_minbf_b7, :z] => :UZfix_lmq_pcx_pkt_addr_minbf_b7_z
  port :UZfix_lmq_pcx_pkt_addr_minbf_b7_a => [:UZfix_lmq_pcx_pkt_addr_minbf_b7, :a]

  instance :UZfix_lmq_pcx_pkt_addr_minbf_b6, BwU1Minbuf5x
  port [:UZfix_lmq_pcx_pkt_addr_minbf_b6, :z] => :UZfix_lmq_pcx_pkt_addr_minbf_b6_z
  port :UZfix_lmq_pcx_pkt_addr_minbf_b6_a => [:UZfix_lmq_pcx_pkt_addr_minbf_b6, :a]

  instance :UZfix_lmq_pcx_pkt_addr_minbf_b5, BwU1Minbuf5x
  port [:UZfix_lmq_pcx_pkt_addr_minbf_b5, :z] => :UZfix_lmq_pcx_pkt_addr_minbf_b5_z
  port :UZfix_lmq_pcx_pkt_addr_minbf_b5_a => [:UZfix_lmq_pcx_pkt_addr_minbf_b5, :a]

  instance :UZfix_lmq_pcx_pkt_addr_minbf_b4, BwU1Minbuf5x
  port [:UZfix_lmq_pcx_pkt_addr_minbf_b4, :z] => :UZfix_lmq_pcx_pkt_addr_minbf_b4_z
  port :UZfix_lmq_pcx_pkt_addr_minbf_b4_a => [:UZfix_lmq_pcx_pkt_addr_minbf_b4, :a]

  instance :UZfix_lsu_dcache_fill_addr_e_err_b10, BwU1Buf30x
  port [:UZfix_lsu_dcache_fill_addr_e_err_b10, :z] => :UZfix_lsu_dcache_fill_addr_e_err_b10_z
  port :UZfix_lsu_dcache_fill_addr_e_err_b10_a => [:UZfix_lsu_dcache_fill_addr_e_err_b10, :a]

  instance :UZfix_lsu_dcache_fill_addr_e_err_b9, BwU1Buf30x
  port [:UZfix_lsu_dcache_fill_addr_e_err_b9, :z] => :UZfix_lsu_dcache_fill_addr_e_err_b9_z
  port :UZfix_lsu_dcache_fill_addr_e_err_b9_a => [:UZfix_lsu_dcache_fill_addr_e_err_b9, :a]

  instance :UZfix_lsu_dcache_fill_addr_e_err_b8, BwU1Buf30x
  port [:UZfix_lsu_dcache_fill_addr_e_err_b8, :z] => :UZfix_lsu_dcache_fill_addr_e_err_b8_z
  port :UZfix_lsu_dcache_fill_addr_e_err_b8_a => [:UZfix_lsu_dcache_fill_addr_e_err_b8, :a]

  instance :UZfix_lsu_dcache_fill_addr_e_err_b7, BwU1Buf30x
  port [:UZfix_lsu_dcache_fill_addr_e_err_b7, :z] => :UZfix_lsu_dcache_fill_addr_e_err_b7_z
  port :UZfix_lsu_dcache_fill_addr_e_err_b7_a => [:UZfix_lsu_dcache_fill_addr_e_err_b7, :a]

  instance :UZfix_lsu_dcache_fill_addr_e_err_b6, BwU1Buf30x
  port [:UZfix_lsu_dcache_fill_addr_e_err_b6, :z] => :UZfix_lsu_dcache_fill_addr_e_err_b6_z
  port :UZfix_lsu_dcache_fill_addr_e_err_b6_a => [:UZfix_lsu_dcache_fill_addr_e_err_b6, :a]

  instance :UZfix_lsu_dcache_fill_addr_e_err_b5, BwU1Buf30x
  port [:UZfix_lsu_dcache_fill_addr_e_err_b5, :z] => :UZfix_lsu_dcache_fill_addr_e_err_b5_z
  port :UZfix_lsu_dcache_fill_addr_e_err_b5_a => [:UZfix_lsu_dcache_fill_addr_e_err_b5, :a]

  instance :UZfix_lsu_dcache_fill_addr_e_err_b4, BwU1Buf30x
  port [:UZfix_lsu_dcache_fill_addr_e_err_b4, :z] => :UZfix_lsu_dcache_fill_addr_e_err_b4_z
  port :UZfix_lsu_dcache_fill_addr_e_err_b4_a => [:UZfix_lsu_dcache_fill_addr_e_err_b4, :a]

  instance :lmq_ldd_vld_mux, Mux4ds272, SIZE: 1
  port [:lmq_ldd_vld_mux, :dout] => :lmq_ldd_vld_mux_dout
  port :lmq0_ldd_vld => [:lmq_ldd_vld_mux, :in0]
  port :lmq1_ldd_vld => [:lmq_ldd_vld_mux, :in1]
  port :lmq2_ldd_vld => [:lmq_ldd_vld_mux, :in2]
  port :lmq3_ldd_vld => [:lmq_ldd_vld_mux, :in3]
  port :lmq_ldd_vld_mux_sel0 => [:lmq_ldd_vld_mux, :sel0]
  port :lmq_ldd_vld_mux_sel1 => [:lmq_ldd_vld_mux, :sel1]
  port :lmq_ldd_vld_mux_sel2 => [:lmq_ldd_vld_mux, :sel2]
  port :lmq_ldd_vld_mux_sel3 => [:lmq_ldd_vld_mux, :sel3]

  instance :lmq_ldd_vld_ff, DffeS113, SIZE: 1
  port :lmq_ldd_vld_din => [:lmq_ldd_vld_ff, :din]
  port :dfq_byp_ff_en => [:lmq_ldd_vld_ff, :en]
  port :clk => [:lmq_ldd_vld_ff, :clk]
  port [:lmq_ldd_vld_ff, :q] => :lmq_ldd_vld_ff_q
  port :se => [:lmq_ldd_vld_ff, :se]
  port :lmq_ldd_vld_ff_si => [:lmq_ldd_vld_ff, :si]

  instance :lmq_l2fill_fp_ff, DffeS113, SIZE: 1
  port :lmq_l2fill_fp_din => [:lmq_l2fill_fp_ff, :din]
  port :dfq_byp_ff_en => [:lmq_l2fill_fp_ff, :en]
  port :clk => [:lmq_l2fill_fp_ff, :clk]
  port [:lmq_l2fill_fp_ff, :q] => :lsu_l2fill_fpld_e
  port :se => [:lmq_l2fill_fp_ff, :se]
  port :lmq_l2fill_fp_ff_si => [:lmq_l2fill_fp_ff, :si]

  instance :lmq_ncache_ld_ff, DffeS113, SIZE: 1
  port :lmq_ncache_ld_din => [:lmq_ncache_ld_ff, :din]
  port :dfq_byp_ff_en => [:lmq_ncache_ld_ff, :en]
  port :clk => [:lmq_ncache_ld_ff, :clk]
  port [:lmq_ncache_ld_ff, :q] => :lsu_ncache_ld_e
  port :se => [:lmq_ncache_ld_ff, :se]
  port :lmq_ncache_ld_ff_si => [:lmq_ncache_ld_ff, :si]

  instance :lmq_ldfill_way_mux, Mux4ds90, SIZE: 2
  port [:lmq_ldfill_way_mux, :dout] => :lmq_ldfill_way_mux_dout
  port :lmq0_pcx_pkt_way => [:lmq_ldfill_way_mux, :in0]
  port :lmq1_pcx_pkt_way => [:lmq_ldfill_way_mux, :in1]
  port :lmq2_pcx_pkt_way => [:lmq_ldfill_way_mux, :in2]
  port :lmq3_pcx_pkt_way => [:lmq_ldfill_way_mux, :in3]
  port :lmq_ldfill_way_mux_sel0 => [:lmq_ldfill_way_mux, :sel0]
  port :lmq_ldfill_way_mux_sel1 => [:lmq_ldfill_way_mux, :sel1]
  port :lmq_ldfill_way_mux_sel2 => [:lmq_ldfill_way_mux, :sel2]
  port :lmq_ldfill_way_mux_sel3 => [:lmq_ldfill_way_mux, :sel3]

  instance :lmq_ldfill_way_ff, DffeS166, SIZE: 2
  port :lmq_ldfill_way_din => [:lmq_ldfill_way_ff, :din]
  port :dfq_byp_ff_en => [:lmq_ldfill_way_ff, :en]
  port :clk => [:lmq_ldfill_way_ff, :clk]
  port [:lmq_ldfill_way_ff, :q] => :lmq_ldfill_way_ff_q
  port :se => [:lmq_ldfill_way_ff, :se]
  port :lmq_ldfill_way_ff_si => [:lmq_ldfill_way_ff, :si]

  instance :lmq_ld_rq_type_mux, Mux4ds115, SIZE: 3
  port [:lmq_ld_rq_type_mux, :dout] => :lmq_ld_rq_type_mux_dout
  port :lmq0_ld_rq_type => [:lmq_ld_rq_type_mux, :in0]
  port :lmq1_ld_rq_type => [:lmq_ld_rq_type_mux, :in1]
  port :lmq2_ld_rq_type => [:lmq_ld_rq_type_mux, :in2]
  port :lmq3_ld_rq_type => [:lmq_ld_rq_type_mux, :in3]
  port :lmq_ld_rq_type_mux_sel0 => [:lmq_ld_rq_type_mux, :sel0]
  port :lmq_ld_rq_type_mux_sel1 => [:lmq_ld_rq_type_mux, :sel1]
  port :lmq_ld_rq_type_mux_sel2 => [:lmq_ld_rq_type_mux, :sel2]
  port :lmq_ld_rq_type_mux_sel3 => [:lmq_ld_rq_type_mux, :sel3]

  instance :lmq_ld_rq_type_e_ff, DffeS114, SIZE: 3
  port :lmq_ld_rq_type_din => [:lmq_ld_rq_type_e_ff, :din]
  port :dfq_byp_ff_en => [:lmq_ld_rq_type_e_ff, :en]
  port :clk => [:lmq_ld_rq_type_e_ff, :clk]
  port [:lmq_ld_rq_type_e_ff, :q] => :lmq_ld_rq_type_e_ff_q
  port :se => [:lmq_ld_rq_type_e_ff, :se]
  port :lmq_ld_rq_type_e_ff_si => [:lmq_ld_rq_type_e_ff, :si]

  instance :dcache_wr_size_e_mux, Mux2ds104, SIZE: 2
  port [:dcache_wr_size_e_mux, :dout] => :dcache_wr_size_e_mux_dout
  port :dcache_wr_size_e_mux_in0 => [:dcache_wr_size_e_mux, :in0]
  port :lsu_st_dcfill_size_e => [:dcache_wr_size_e_mux, :in1]
  port :dcfill_size_mx_sel_e => [:dcache_wr_size_e_mux, :sel0]
  port :dcache_wr_size_e_mux_sel1 => [:dcache_wr_size_e_mux, :sel1]

  instance :UZsize_dcfill_data_mx_sel_e_l, BwU1Nor38x
  port [:UZsize_dcfill_data_mx_sel_e_l, :z] => :dcfill_data_mx_sel_e_l
  port :dcache_iob_wr_e => [:UZsize_dcfill_data_mx_sel_e_l, :a]
  port :dcache_iob_rd_e => [:UZsize_dcfill_data_mx_sel_e_l, :b]
  port :lsu_bist_wvld_e => [:UZsize_dcfill_data_mx_sel_e_l, :c]

  instance :UZsize_dcfill_data_mx_sel_e, BwU1Inv30x
  port [:UZsize_dcfill_data_mx_sel_e, :z] => :lsu_dcfill_data_mx_sel_e
  port :dcfill_data_mx_sel_e_l => [:UZsize_dcfill_data_mx_sel_e, :a]

  instance :lmq_byp_misc_stgm, DffS101, SIZE: 5
  port :lmq_byp_misc_stgm_din => [:lmq_byp_misc_stgm, :din]
  port :clk => [:lmq_byp_misc_stgm, :clk]
  port [:lmq_byp_misc_stgm, :q] => :lmq_byp_misc_stgm_q
  port :se => [:lmq_byp_misc_stgm, :se]
  port :lmq_byp_misc_stgm_si => [:lmq_byp_misc_stgm, :si]

  behavior do
    reset <= (~dbb_reset_l)
    dctl_rst_l <= dbb_reset_l
    clk <= rclk
    lsu_ldst_inst_vld_e <= (ld_inst_vld_e | st_inst_vld_e)
    _sscan_data_13_1 = (((ctu_sscan_tid[0] & lsu_stb_empty[0]) | (ctu_sscan_tid[1] & lsu_stb_empty[1])) | (ctu_sscan_tid[2] & lsu_stb_empty[2]))
    sscan_data_13 <= (_sscan_data_13_1 | (ctu_sscan_tid[3] & lsu_stb_empty[3]))
    _sscan_data_14_2 = ((ctu_sscan_tid[0] & (tlb_ld_inst0 | tlb_st_inst0)) | (ctu_sscan_tid[1] & (tlb_ld_inst1 | tlb_st_inst1)))
    sscan_data_14 <= ((_sscan_data_14_2 | (ctu_sscan_tid[2] & (tlb_ld_inst2 | tlb_st_inst2))) | (ctu_sscan_tid[3] & (tlb_ld_inst3 | tlb_st_inst3)))
    flush_w_inst_vld_m <= (ifu_tlu_inst_vld_m & (~(dctl_flush_pipe_w & (thrid_m == thrid_g))))
    ld_vld <= ((ld_inst_vld_unflushed & lsu_inst_vld_w) & (~ifu_lsu_flush_w))
    ld_vld_w_flush <= (ld_vld & (~dctl_flush_pipe_w))
    tlb_ldst_cam_vld <= ((memref_e & (~dtlb_bypass_e)) & (~(asi_internal_e & alt_space_e)))
    lsu_dtlb_cam_real_e <= (((lsuctl_dtlb_byp_e & (~hpv_priv_e)) & hpstate_en_e) | ((tlb_byp_asi_e & hpstate_en_e) & altspace_ldst_e))
    demap_thread0 <= ((~tlb_demap_thrid[1]) & (~tlb_demap_thrid[0]))
    demap_thread1 <= ((~tlb_demap_thrid[1]) & tlb_demap_thrid[0])
    demap_thread2 <= (tlb_demap_thrid[1] & (~tlb_demap_thrid[0]))
    demap_thread3 <= (tlb_demap_thrid[1] & tlb_demap_thrid[0])
    thread0_ctxt <= ((demap_thread0 & tlb_demap_vld) | ((~tlb_demap_vld) & thread0_e))
    thread1_ctxt <= ((demap_thread1 & tlb_demap_vld) | ((~tlb_demap_vld) & thread1_e))
    thread2_ctxt <= ((demap_thread2 & tlb_demap_vld) | ((~tlb_demap_vld) & thread2_e))
    thread3_ctxt <= ((demap_thread3 & tlb_demap_vld) | ((~tlb_demap_vld) & thread3_e))
    altspace_ldst_e <= (memref_e & alt_space_e)
    non_altspace_ldst_e <= (memref_e & (~alt_space_e))
    lsu_nonalt_nucl_access_m <= (non_altspace_ldst_m & (~thread_tl_zero_m))
    _thread_pctxt_3 = (((tlb_demap_pctxt & tlb_demap_vld) | (non_altspace_ldst_e & thread_tl_zero)) | (altspace_ldst_e & primary_asi_e))
    thread_pctxt <= (_thread_pctxt_3 | (~(memref_e | tlb_demap_vld)))
    thread_sctxt <= ((tlb_demap_sctxt & tlb_demap_vld) | (altspace_ldst_e & secondary_asi_e))
    thread_nctxt <= (((tlb_demap_nctxt & tlb_demap_vld) | (non_altspace_ldst_e & (~thread_tl_zero))) | (altspace_ldst_e & nucleus_asi_e))
    thread_actxt <= (tlb_demap_actxt & tlb_demap_vld)
    thread_default <= (~((thread_pctxt | thread_sctxt) | thread_actxt))
    admp_write <= (lsu_dtlb_dmp_vld_e & tlb_demap_actxt)
    admp_rst <= (reset | lsu_dtlb_wr_vld_e)
    lsu_dtlb_wr_vld_e <= (local_dtlb_wr_vld_g & (~((memref_e | dtlb_wr_init_d1) | dtlb_wr_init_d2)))
    lsu_dtlb_tag_rd_e <= (tlu_dtlb_tag_rd_g & (~((memref_e | dtlb_done_d1) | dtlb_done_d2)))
    lsu_dtlb_data_rd_e <= (tlu_dtlb_data_rd_g & (~((memref_e | dtlb_done_d1) | dtlb_done_d2)))
    lsu_dtlb_dmp_vld_e <= (tlu_dtlb_dmp_vld_g & (~((memref_e | dtlb_done_d1) | dtlb_done_d2)))
    lsu_dtlb_dmp_all_e_tmp <= (tlu_dtlb_dmp_all_g & (~((memref_e | dtlb_done_d1) | dtlb_done_d2)))
    lsu_dtlb_rwindex_vld_e <= (tlu_dtlb_rw_index_vld_g & (~((memref_e | dtlb_wr_init_d1) | dtlb_wr_init_d2)))
    tlb_demap_vld <= lsu_dtlb_dmp_vld_e
    ldst_in_pipe <= memref_e
    _tlbop_init_4 = ((((~dtlb_wr_vld_d1) & local_dtlb_wr_vld_g) | ((~dtlb_tag_rd_d1) & tlu_dtlb_tag_rd_g)) | ((~dtlb_data_rd_d1) & tlu_dtlb_data_rd_g))
    _tlbop_init_5 = ((_tlbop_init_4 | ((~dtlb_inv_all_d1) & tlu_dtlb_invalidate_all_g)) | ((~dtlb_dmp_vld_d1) & tlu_dtlb_dmp_vld_g))
    tlbop_init <= (_tlbop_init_5 & ldst_in_pipe)
    lsu_tlbop_force_swo <= (tlbop_init_d5 & ldst_in_pipe)
    dtlb_done <= (((lsu_dtlb_tag_rd_e | lsu_dtlb_data_rd_e) | lsu_dtlb_dmp_vld_e) | dtlb_inv_all_e)
    dtlb_inv_all_e <= (tlu_dtlb_invalidate_all_g & (~((memref_e | dtlb_done_d1) | dtlb_done_d2)))
    dtlb_inv_all_din <= mux(sehold, dtlb_inv_all_m, dtlb_inv_all_e)
    lsu_dtlb_invalid_all_m <= dtlb_inv_all_m
    lsu_dtlb_invalid_all_l_m <= (~lsu_dtlb_invalid_all_m)
    lsu_tlb_data_rd_vld_g <= data_rd_vld_g
    lsu_tlb_tag_rd_vld_g <= tag_rd_vld_g
    lsu_tlu_dtlb_done <= (dtlb_done_d2 | dtlb_wr_init_d3)
    lsu_tlu_wsr_inst_e <= lsu_wsr_inst_e
    _asi_state_wr_en_e_6 = (((((~lsu_sraddr_e[6]) & (~lsu_sraddr_e[5])) & (~lsu_sraddr_e[4])) & (~lsu_sraddr_e[3])) & (~lsu_sraddr_e[2]))
    asi_state_wr_en_e <= (((_asi_state_wr_en_e_6 & lsu_sraddr_e[1]) & lsu_sraddr_e[0]) & lsu_wsr_inst_e)
    tsa_update_asi0 <= (((~tlu_lsu_tid_g[1]) & (~tlu_lsu_tid_g[0])) & tlu_lsu_asi_update_g)
    tsa_update_asi1 <= (((~tlu_lsu_tid_g[1]) & tlu_lsu_tid_g[0]) & tlu_lsu_asi_update_g)
    tsa_update_asi2 <= ((tlu_lsu_tid_g[1] & (~tlu_lsu_tid_g[0])) & tlu_lsu_asi_update_g)
    tsa_update_asi3 <= ((tlu_lsu_tid_g[1] & tlu_lsu_tid_g[0]) & tlu_lsu_asi_update_g)
    sta_internal_e <= ((asi_internal_e & st_inst_vld_e) & alt_space_e)
    lda_internal_e <= (((asi_internal_e & (~dc_diagnstc_asi_e)) & ld_inst_vld_e) & alt_space_e)
    ldsta_internal_e <= (sta_internal_e | lda_internal_e)
    lsu_ifu_ldsta_internal_e <= asi_internal_e
    stxa_internal_m <= (sta_internal_m & (~(dtagv_diagnstc_asi_m | dc_diagnstc_asi_m)))
    ldst_va_g <= lsu_ldst_va_g
    pctxt_va_vld <= (ldst_va_g == lit(8, width: 8))
    pctxt_state_en <= ((((lsu_asi_state == lit(33, width: 8)) & pctxt_va_vld) & lsu_alt_space_g) & lsu_inst_vld_w)
    sctxt_va_vld <= (ldst_va_g == lit(16, width: 8))
    sctxt_state_en <= ((((lsu_asi_state == lit(33, width: 8)) & sctxt_va_vld) & lsu_alt_space_g) & lsu_inst_vld_w)
    pscxt_ldxa_illgl_va <= ((((lsu_asi_state == lit(33, width: 8)) & (~(pctxt_va_vld | sctxt_va_vld))) & lsu_alt_space_g) & lsu_inst_vld_w)
    lsuctl_va_vld <= (ldst_va_g == lit(0, width: 8))
    lsu_ctl_state_en <= ((((lsu_asi_state == lit(69, width: 8)) & lsuctl_va_vld) & lsu_alt_space_g) & lsu_inst_vld_w)
    lsuctl_illgl_va <= ((((lsu_asi_state == lit(69, width: 8)) & (~lsuctl_va_vld)) & lsu_alt_space_g) & lsu_inst_vld_w)
    redmode_rst <= tlu_lsu_redmode_rst_d1
    dfture_tap_wr_mx_sel <= reduce_or(dfture_tap_wr_en)
    lsu_ctl_reg0 <= lsu_dp_ctl_reg0
    lsu_ctl_reg1 <= lsu_dp_ctl_reg1
    lsu_ctl_reg2 <= lsu_dp_ctl_reg2
    lsu_ctl_reg3 <= lsu_dp_ctl_reg3
    _lsu_dcache_enable_7 = (((lsu_ctl_reg0[1] & thread0_e) | (lsu_ctl_reg1[1] & thread1_e)) | (lsu_ctl_reg2[1] & thread2_e))
    lsu_dcache_enable <= (_lsu_dcache_enable_7 | (lsu_ctl_reg3[1] & thread3_e))
    _lsuctl_dtlb_byp_e_8 = ((((~lsu_ctl_reg0[3]) & thread0_e) | ((~lsu_ctl_reg1[3]) & thread1_e)) | ((~lsu_ctl_reg2[3]) & thread2_e))
    lsuctl_dtlb_byp_e <= (_lsuctl_dtlb_byp_e_8 | ((~lsu_ctl_reg3[3]) & thread3_e))
    dtlb_bypass_e <= (((lsuctl_dtlb_byp_e & (~hpstate_en_e)) | ((tlb_byp_asi_e & (~hpstate_en_e)) & altspace_ldst_e)) | ((hpv_priv_e & hpstate_en_e) & (~(alt_space_e & (as_if_user_asi_e | tlb_byp_asi_e)))))
    lsu_dtlb_bypass_e <= dtlb_bypass_e
    lsu_ifu_icache_en <= (cat(lsu_ctl_reg3_bf_b0, lsu_ctl_reg2_bf_b0, lsu_ctl_reg1_bf_b0, lsu_ctl_reg0_bf_b0) & (~tlu_lsu_redmode))
    lsu_ifu_itlb_en <= (cat(lsu_ctl_reg3_bf_b2, lsu_ctl_reg2_bf_b2, lsu_ctl_reg1_bf_b2, lsu_ctl_reg0_bf_b2) & (~tlu_lsu_redmode))
    dcache_iob_wr <= (((~lsu_iobrdge_tap_rq_type_b8) & lsu_iobrdge_tap_rq_type_b6_b3[3]) & lsu_iobrdge_fwd_pkt_vld)
    dcache_iob_rd <= ((lsu_iobrdge_tap_rq_type_b8 & lsu_iobrdge_tap_rq_type_b6_b3[3]) & lsu_iobrdge_fwd_pkt_vld)
    lsu_dc_iob_access_e <= (dcache_iob_wr_e | dcache_iob_rd_e)
    bist_tap_rd <= ((lsu_iobrdge_tap_rq_type_b8 & lsu_iobrdge_tap_rq_type_b6_b3[2]) & iob_fwdpkt_vld)
    bist_tap_wr <= (((~lsu_iobrdge_tap_rq_type_b8) & lsu_iobrdge_tap_rq_type_b6_b3[2]) & iob_fwdpkt_vld)
    mrgn_tap_rd <= ((lsu_iobrdge_tap_rq_type_b8 & lsu_iobrdge_tap_rq_type_b6_b3[1]) & iob_fwdpkt_vld)
    mrgn_tap_wr <= (((~lsu_iobrdge_tap_rq_type_b8) & lsu_iobrdge_tap_rq_type_b6_b3[1]) & iob_fwdpkt_vld)
    dfture_access_vld <= (lsu_iobrdge_tap_rq_type_b6_b3[0] & iob_fwdpkt_vld)
    dfture_tap_rd_default <= (~reduce_or(cat(dfture_tap_rd_2_2, dfture_tap_rd_1_1, dfture_tap_rd_0_0)))
    bistctl_va_vld_m <= (lsu_ldst_va_b7_b0_m == lit(0, width: 8))
    bistctl_state_en_m <= (((lsu_dctl_asi_state_m == lit(66, width: 8)) & bistctl_va_vld_m) & lsu_alt_space_m)
    bistctl_wr_en <= ((bistctl_state_en & asi_st_vld_g) | bist_tap_wr_en)
    bist_ctl_reg_wr_en <= bistctl_wr_en
    mrgnctl_va_vld_m <= (lsu_ldst_va_b7_b0_m == lit(0, width: 8))
    mrgnctl_state_en_m <= (((lsu_dctl_asi_state_m == lit(68, width: 8)) & mrgnctl_va_vld_m) & lsu_alt_space_m)
    mrgnctl_illgl_va <= (((lsu_asi_state == lit(68, width: 8)) & (~mrgnctl_va_vld)) & lsu_alt_space_g)
    mrgnctl_wr_en <= ((((mrgnctl_state_en & asi_st_vld_g) | mrgn_tap_wr_en) | (~dctl_rst_l)) & (~sehold))
    ldiagctl_va_vld_m <= (lsu_ldst_va_b7_b0_m == lit(16, width: 8))
    ldiagctl_state_en_m <= (((lsu_dctl_asi_state_m == lit(66, width: 8)) & ldiagctl_va_vld_m) & lsu_alt_space_m)
    ifu_asi42_flush_g <= ((bistctl_state_en | ldiagctl_state_en) | (asi42_g & asi42_illgl_va))
    ldiagctl_wr_en <= ((ldiagctl_state_en & asi_st_vld_g) | reset)
    instmsk_va_vld <= (ldst_va_g == lit(8, width: 8))
    asi42_g <= (lsu_asi_state == lit(66, width: 8))
    asi42_illgl_va <= ((asi42_g & (~((ldiagctl_va_vld | bistctl_va_vld) | instmsk_va_vld))) & lsu_alt_space_g)
    pid_va_vld <= (ldst_va_g == lit(128, width: 8))
    pid_state_en <= ((((lsu_asi_state == lit(88, width: 8)) & pid_va_vld) & lsu_alt_space_g) & lsu_inst_vld_w)
    dfture_tap_rd_or <= reduce_or(dfture_tap_rd)
    misc_tap_rd_sel <= ((mrgn_tap_rd | bist_tap_rd) | dfture_tap_rd_or)
    _lsu_asi_rd_sel_9 = (reduce_or(cat(lsu_asi_sel_fmx1_1_1, lsu_asi_sel_fmx1_0_0)) | (pid_state_en & ld_inst_vld_unflushed))
    _lsu_asi_rd_sel_10 = ((_lsu_asi_rd_sel_9 | reduce_or(cat(lsu_asi_sel_fmx2_1_1, lsu_asi_sel_fmx2_0_0))) | misc_asi_rd_en)
    lsu_asi_rd_sel <= (_lsu_asi_rd_sel_10 & lsu_inst_vld_w)
    lsu_asi_rd_en <= ((lsu_asi_rd_sel | lsu_va_wtchpt_sel_g) & (~dctl_early_flush_w))
    misc_asi_rd_en <= (((bistctl_state_en | mrgnctl_state_en) | ldiagctl_state_en) & ld_inst_vld_unflushed)
    lsu_local_ldxa_sel_g <= (lsu_asi_rd_sel & (~rst_tri_en))
    lsu_local_ldxa_tlbrd_sel_g <= ((lsu_tlb_tag_rd_vld_g | lsu_tlb_data_rd_vld_g) & (~rst_tri_en))
    lsu_va_wtchpt_sel_g <= ((va_wtchpt_en & ld_inst_vld_unflushed) & (~rst_tri_en))
    lsu_local_diagnstc_tagrd_sel_g <= ((~((lsu_local_ldxa_sel_g | lsu_local_ldxa_tlbrd_sel_g) | lsu_va_wtchpt_sel_g)) | rst_tri_en)
    lsu_diagnstc_asi_rd_en <= (lsu_asi_rd_en | dtagv_diagnstc_rd_g)
    ldxa_tlbrd3_w2 <= (tlu_stxa_thread3_w2 & lsu_local_ldxa_tlbrd_sel_g)
    ldxa_tlbrd2_w2 <= (tlu_stxa_thread2_w2 & lsu_local_ldxa_tlbrd_sel_g)
    ldxa_tlbrd1_w2 <= (tlu_stxa_thread1_w2 & lsu_local_ldxa_tlbrd_sel_g)
    ldxa_tlbrd0_w2 <= (tlu_stxa_thread0_w2 & lsu_local_ldxa_tlbrd_sel_g)
    lsu_asi_illgl_va <= (((lsuctl_illgl_va | pscxt_ldxa_illgl_va) | mrgnctl_illgl_va) | asi42_illgl_va)
    dtag_rsel_dcd <= cat(
      (lsu_ldst_va_b12_b11_m == lit(3, width: 2)), (lsu_ldst_va_b12_b11_m == lit(2, width: 2)),
      (lsu_ldst_va_b12_b11_m == lit(1, width: 2)), (lsu_ldst_va_b12_b11_m == lit(0, width: 2))
    )
    lsu_dtag_rsel_m <= mux(sehold, dtag_rsel_hold, dtag_rsel_dcd)
    va_vld <= (ldst_va_g == lit(56, width: 8))
    va_wtchpt_en <= ((((lsu_asi_state == lit(88, width: 8)) & va_vld) & lsu_alt_space_g) & lsu_inst_vld_w)
    va_wtchpt0_wr_en <= ((va_wtchpt_en & asi_st_vld_g) & thread0_g)
    va_wtchpt1_wr_en <= ((va_wtchpt_en & asi_st_vld_g) & thread1_g)
    va_wtchpt2_wr_en <= ((va_wtchpt_en & asi_st_vld_g) & thread2_g)
    va_wtchpt3_wr_en <= ((va_wtchpt_en & asi_st_vld_g) & thread3_g)
    lsu_va_wtchpt0_wr_en_l <= (~va_wtchpt0_wr_en)
    lsu_va_wtchpt1_wr_en_l <= (~va_wtchpt1_wr_en)
    lsu_va_wtchpt2_wr_en_l <= (~va_wtchpt2_wr_en)
    lsu_va_wtchpt3_wr_en_l <= (~va_wtchpt3_wr_en)
    _vw_wtchpt_cmp_en_m_11 = (((thread0_m & lsu_ctl_reg0[4]) | (thread1_m & lsu_ctl_reg1[4])) | (thread2_m & lsu_ctl_reg2[4]))
    vw_wtchpt_cmp_en_m <= (_vw_wtchpt_cmp_en_m_11 | (thread3_m & lsu_ctl_reg3[4]))
    _vr_wtchpt_cmp_en_m_12 = (((thread0_m & lsu_ctl_reg0[5]) | (thread1_m & lsu_ctl_reg1[5])) | (thread2_m & lsu_ctl_reg2[5]))
    vr_wtchpt_cmp_en_m <= (_vr_wtchpt_cmp_en_m_12 | (thread3_m & lsu_ctl_reg3[5]))
    va_wtchpt_cmp_en_m <= ((vw_wtchpt_cmp_en_m & st_inst_vld_m) | (vr_wtchpt_cmp_en_m & ld_inst_vld_m))
    dcache_arry_data_sel_e <= ((lsu_bist_rvld_e | ld_inst_vld_e) | dcache_iob_rd_e)
    asi_st_vld_g <= ((st_inst_vld_unflushed & lsu_inst_vld_w) & (~dctl_early_flush_w))
    ld_inst_vld_g <= ((ld_inst_vld_unflushed & lsu_inst_vld_w) & (~dctl_flush_pipe_w))
    st_inst_vld_g <= ((st_inst_vld_unflushed & lsu_inst_vld_w) & (~dctl_flush_pipe_w))
    tlb_cam_hit_g <= tlb_cam_hit_mod
    _nceen_pipe_m_13 = (((thread0_m & lsu_nceen_d1[0]) | (thread1_m & lsu_nceen_d1[1])) | (thread2_m & lsu_nceen_d1[2]))
    nceen_pipe_m <= (_nceen_pipe_m_13 | (thread3_m & lsu_nceen_d1[3]))
    tte_data_perror_unc_en <= ((ld_inst_vld_unflushed & tte_data_perror_unc) & nceen_pipe_g)
    dtlb_perror_en_w <= tte_data_perror_unc_en
    fp_ldd_g <= (fp_ldst_g & (~(blk_asi_g & lsu_alt_space_g)))
    int_ldd_g <= (ldst_dbl_g & (~fp_ldd_g))
    ldd_force_l2access_g <= int_ldd_g
    _lsu_ld_miss_wb_14 = ((((~reduce_or(lsu_way_hit)) | (~dcache_enable_g)) | (~(tlb_cam_hit_g | lsu_dtlb_bypass_g))) | ldxa_internal)
    _lsu_ld_miss_wb_15 = ((((_lsu_ld_miss_wb_14 | ldd_force_l2access_g) | atomic_g) | endian_mispred_g) | dcache_rd_parity_error)
    _lsu_ld_miss_wb_16 = (((_lsu_ld_miss_wb_15 | dtag_perror_g) & (~(dc_diagnstc_asi_g & lsu_alt_space_g))) & (ld_vld & ((~lsu_alt_space_g) | (lsu_alt_space_g & recognized_asi_g))))
    lsu_ld_miss_wb <= (_lsu_ld_miss_wb_16 | ncache_asild_rq_g)
    _lsu_ld_hit_wb_17 = (((reduce_or(lsu_way_hit) & dcache_enable_g) & (tlb_cam_hit_g | lsu_dtlb_bypass_g)) & (~ldxa_internal))
    _lsu_ld_hit_wb_18 = ((((_lsu_ld_hit_wb_17 & (~dcache_rd_parity_error)) & (~dtag_perror_g)) & (~endian_mispred_g)) & (~ldd_force_l2access_g))
    _lsu_ld_hit_wb_19 = (((_lsu_ld_hit_wb_18 & (~atomic_g)) & (~ncache_asild_rq_g)) & (~(dc_diagnstc_asi_g & lsu_alt_space_g)))
    lsu_ld_hit_wb <= ((_lsu_ld_hit_wb_19 & ld_vld) & ((~lsu_alt_space_g) | (lsu_alt_space_g & recognized_asi_g)))
    dtagv_diagnstc_rd_g <= ((dtagv_diagnstc_asi_g & ld_inst_vld_g) & lsu_alt_space_g)
    atomic_ld_squash_e <= (((~lmq_ld_rq_type_e[2]) & lmq_ld_rq_type_e[1]) & lmq_ld_rq_type_e[0])
    _lsu_exu_dfill_vld_m_20 = ((l2fill_vld_m & (~(unc_err_trap_m | l2fill_fpld_m))) | ((((~fp_ldst_m) & ld_inst_vld_m) & (~(ldxa_swo_annul & lsu_alt_space_m))) & flush_w_inst_vld_m))
    lsu_exu_dfill_vld_m <= (_lsu_exu_dfill_vld_m_20 | intld_byp_data_vld_m)
    bld_cnt_max_m <= ((lsu_bld_cnt_m[2] & lsu_bld_cnt_m[1]) & lsu_bld_cnt_m[0])
    bld_err_din <= (cpx_ld_err_m | bld_err)
    bld_rst <= (reset | lsu_bld_reset)
    bld_unc_err_pend_g <= (bld_err[1] & bld_helper_cmplt_g)
    bld_corr_err_pend_g <= ((bld_err[0] & (~bld_err[1])) & bld_helper_cmplt_g)
    bld_squash_err_g <= (bld_helper_cmplt_g & (~bld_cnt_max_g))
    fld_vld_sync_no_camhit <= (((lsu_ld_hit_wb & (~tte_data_perror_unc_en)) & fp_ldst_g) & (~dctl_flush_pipe_w))
    fld_vld_async <= (((l2fill_vld_g & l2fill_fpld_g) & (~(unc_err_trap_g | bld_unc_err_pend_g))) | fpld_byp_data_vld)
    lsu_ffu_ld_vld <= ((fld_vld_sync_no_camhit_w2 & (~stb_cam_hit_w2)) | fld_vld_async_w2)
    lsu_exu_thr_m <= mux(ld_inst_vld_m, thrid_m, mux(l2fill_vld_m, dfq_tid_m, ldbyp_tid_m))
    l2fill_vld_e <= (lsu_l2fill_vld & (~lsu_cpx_pkt_prefetch2))
    _lsu_dcache_wr_vld_e_21 = ((((l2fill_vld_e & (~ignore_fill)) & (~atomic_ld_squash_e)) & (~ld_sec_active)) & (~lsu_ncache_ld_e))
    lsu_dcache_wr_vld_e <= ((_lsu_dcache_wr_vld_e_21 | lsu_st_wr_dcache) | dcache_alt_src_wr_e)
    dcache_alt_src_wr_e <= (((lsu_diagnstc_wr_src_sel_e & dc_diagnstc_wr_en) | lsu_bist_wvld_e) | dcache_iob_wr_e)
    dv_diagnstic_wr <= ((lsu_diagnstc_wr_src_sel_e & dtagv_diagnstc_wr_en) & lsu_diagnstc_wr_data_b0)
    ld_fill_e <= (((l2fill_vld_e & (~atomic_ld_squash_e)) & (~ld_sec_active)) & (~lsu_ncache_ld_e))
    dva_din_e <= (ld_fill_e | dv_diagnstic_wr)
    lsu_dc_alt_rd_vld_e <= (dcache_iob_rd_e | lsu_bist_rvld_e)
    dcache_alt_mx_sel_e <= (((dcache_alt_src_wr_e | lsu_dcache_wr_vld_e) | lsu_dc_alt_rd_vld_e) | (~ld_inst_vld_e))
    dcache_alt_mx_sel_e_bf <= dcache_alt_mx_sel_e
    dcache_rvld_e_tmp <= (ld_inst_vld_e | lsu_dc_alt_rd_vld_e)
    dcache_rvld_e <= dcache_rvld_e_minbf
    lsu_dtag_wr_vld_e_tmp <= ((ld_fill_e & (~ignore_fill)) | (lsu_diagnstc_wr_src_sel_e & dtagv_diagnstc_wr_en))
    lsu_dtagv_wr_vld_e <= ((lsu_dtag_wr_vld_e_tmp | dva_svld_e) | lsu_bist_wvld_e)
    dva_bit_wr_en_e <= mux(dva_svld_e, dva_snp_bit_wr_en_e, dva_fill_bit_wr_en_e)
    dva_wr_adr_e <= mux(dva_svld_e, dva_snp_addr_e_bf, dcache_fill_addr_e[10..6])
    dfill_thread0 <= ((~lsu_dfill_tid_e[1]) & (~lsu_dfill_tid_e[0]))
    dfill_thread1 <= ((~lsu_dfill_tid_e[1]) & lsu_dfill_tid_e[0])
    dfill_thread2 <= (lsu_dfill_tid_e[1] & (~lsu_dfill_tid_e[0]))
    dfill_thread3 <= (lsu_dfill_tid_e[1] & lsu_dfill_tid_e[0])
    l2fill_fpld_e <= lsu_l2fill_fpld_e
    pref_tlbmiss_g <= (((pref_inst_g & ((~tlb_cam_hit_g) | (tlb_cam_hit_g & tlb_pgnum[29]))) & lsu_inst_vld_w) & (~dctl_flush_pipe_w))
    ignore_fill <= (lmq_ldd_vld & (~ldd_in_dfq_out))
    atm_st_cmplt0 <= (lsu_atm_st_cmplt_e & dfill_thread0)
    _ldst_cmplt_late_0_22 = ((((atm_st_cmplt0 & (~pend_atm_ld_ue_0_0)) | bsync0_reset) | lsu_intrpt_cmplt[0]) | diag_wr_cmplt0)
    ldst_cmplt_late_0 <= (((_ldst_cmplt_late_0_22 | ldxa_illgl_va_cmplt_d1[0]) | pref_tlbmiss_cmplt_d2[0]) | lsu_pcx_pref_issue_0_0)
    atm_st_cmplt1 <= (lsu_atm_st_cmplt_e & dfill_thread1)
    _ldst_cmplt_late_1_23 = ((((atm_st_cmplt1 & (~pend_atm_ld_ue_1_1)) | bsync1_reset) | lsu_intrpt_cmplt[1]) | diag_wr_cmplt1)
    ldst_cmplt_late_1 <= (((_ldst_cmplt_late_1_23 | ldxa_illgl_va_cmplt_d1[1]) | pref_tlbmiss_cmplt_d2[1]) | lsu_pcx_pref_issue_1_1)
    atm_st_cmplt2 <= (lsu_atm_st_cmplt_e & dfill_thread2)
    _ldst_cmplt_late_2_24 = ((((atm_st_cmplt2 & (~pend_atm_ld_ue_2_2)) | bsync2_reset) | lsu_intrpt_cmplt[2]) | diag_wr_cmplt2)
    ldst_cmplt_late_2 <= (((_ldst_cmplt_late_2_24 | ldxa_illgl_va_cmplt_d1[2]) | pref_tlbmiss_cmplt_d2[2]) | lsu_pcx_pref_issue_2_2)
    atm_st_cmplt3 <= (lsu_atm_st_cmplt_e & dfill_thread3)
    _ldst_cmplt_late_3_25 = ((((atm_st_cmplt3 & (~pend_atm_ld_ue_3_3)) | bsync3_reset) | lsu_intrpt_cmplt[3]) | diag_wr_cmplt3)
    ldst_cmplt_late_3 <= (((_ldst_cmplt_late_3_25 | ldxa_illgl_va_cmplt_d1[3]) | pref_tlbmiss_cmplt_d2[3]) | lsu_pcx_pref_issue_3_3)
    _ldxa_swo_annul_26 = ((lsu_dctl_asi_state_m == lit(88, width: 8)) & (~((lsu_ldst_va_b7_b0_m == lit(56, width: 8)) | (lsu_ldst_va_b7_b0_m == lit(128, width: 8)))))
    _ldxa_swo_annul_27 = ((lsu_dctl_asi_state_m[7..4] == lit(3, width: 4)) | (_ldxa_swo_annul_26 | (lsu_dctl_asi_state_m == lit(80, width: 8))))
    ldxa_swo_annul <= (_ldxa_swo_annul_27 | mmu_rd_only_asi_m)
    ldxa_internal_swo_m <= (lda_internal_m & (~ldxa_swo_annul))
    asi_internal_ld_m <= ((asi_internal_m & ld_inst_vld_m) & lsu_alt_space_m)
    _common_ldst_miss_w_28 = (((~(cache_hit & (tlb_cam_hit_g | lsu_dtlb_bypass_g))) | (~dcache_enable_g)) | ldd_force_l2access_g)
    common_ldst_miss_w <= ((_common_ldst_miss_w_28 | ncache_asild_rq_g) & (~asi_internal_ld_g))
    lsu_ifu_ldst_miss_w <= ((common_ldst_miss_w | ldxa_internal_swo_g) & (lsu_inst_vld_w & ld_inst_vld_unflushed))
    lsu_ifu_dc_parity_error_w <= (((lsu_dcache_data_perror_g | lsu_dcache_tag_perror_g) | endian_mispred_g) | tte_data_perror_unc_en)
    lsu_ifu_dc_parity_error_w2 <= ((lsu_ifu_dc_parity_error_w2_q | stb_cam_hit_w2) & ld_inst_vld_w2)
    _exu_ldst_miss_g_no_stb_cam_hit_29 = ((((common_ldst_miss_w | ldxa_internal_swo_g) | endian_mispred_g) | atomic_g) | lsu_dcache_data_perror_g)
    _exu_ldst_miss_g_no_stb_cam_hit_30 = (((_exu_ldst_miss_g_no_stb_cam_hit_29 | lsu_dcache_tag_perror_g) | tte_data_perror_unc_en) | pref_inst_g)
    exu_ldst_miss_g_no_stb_cam_hit <= ((_exu_ldst_miss_g_no_stb_cam_hit_30 & ld_inst_vld_unflushed) & lsu_inst_vld_w)
    ld_inst_vld_no_flush_w <= (ld_inst_vld_unflushed & lsu_inst_vld_w)
    lsu_exu_ldst_miss_w2 <= ((lsu_exu_ldst_miss_w2_tmp | stb_cam_hit_w2) & ld_inst_vld_no_flush_w2)
    lsu_ldst_miss_w2 <= lsu_exu_ldst_miss_w2
    lsu_st_rmo_m <= (((st_inst_vld_m & (binit_quad_asi_m | blk_asi_m)) & lsu_alt_space_m) | blkst_m)
    lsu_bst_in_pipe_m <= ((st_inst_vld_m & blk_asi_m) & lsu_alt_space_m)
    strm_asi_m <= (lsu_dctl_asi_state_m == lit(64, width: 8))
    stxa_stall_asi_g <= (strm_asi & (ldst_va_g == lit(128, width: 8)))
    dtlb_wr_cmplt0 <= (demap_thread0 & lsu_dtlb_wr_vld_e)
    dtlb_wr_cmplt1 <= (demap_thread1 & lsu_dtlb_wr_vld_e)
    dtlb_wr_cmplt2 <= (demap_thread2 & lsu_dtlb_wr_vld_e)
    dtlb_wr_cmplt3 <= (demap_thread3 & lsu_dtlb_wr_vld_e)
    _stxa_stall_wr_cmplt0_31 = ((spu_lsu_stxa_ack & spu_stxa_thread0) | ((tlu_stxa_thread0_w2 & tlu_lsu_stxa_ack) & (~dtlb_wr_init_d4)))
    stxa_stall_wr_cmplt0 <= ((_stxa_stall_wr_cmplt0_31 | (ifu_asi_store_cmplt_en_d1 & tlb_access_sel_thrd0_d1)) | dtlb_wr_cmplt0)
    _stxa_stall_wr_cmplt1_32 = ((spu_lsu_stxa_ack & spu_stxa_thread1) | ((tlu_stxa_thread1_w2 & tlu_lsu_stxa_ack) & (~dtlb_wr_init_d4)))
    stxa_stall_wr_cmplt1 <= ((_stxa_stall_wr_cmplt1_32 | (ifu_asi_store_cmplt_en_d1 & tlb_access_sel_thrd1_d1)) | dtlb_wr_cmplt1)
    _stxa_stall_wr_cmplt2_33 = ((spu_lsu_stxa_ack & spu_stxa_thread2) | ((tlu_stxa_thread2_w2 & tlu_lsu_stxa_ack) & (~dtlb_wr_init_d4)))
    stxa_stall_wr_cmplt2 <= ((_stxa_stall_wr_cmplt2_33 | (ifu_asi_store_cmplt_en_d1 & tlb_access_sel_thrd2_d1)) | dtlb_wr_cmplt2)
    _stxa_stall_wr_cmplt3_34 = ((spu_lsu_stxa_ack & spu_stxa_thread3) | ((tlu_stxa_thread3_w2 & tlu_lsu_stxa_ack) & (~dtlb_wr_init_d4)))
    stxa_stall_wr_cmplt3 <= ((_stxa_stall_wr_cmplt3_34 | (ifu_asi_store_cmplt_en_d1 & tlb_access_sel_thrd3_d1)) | dtlb_wr_cmplt3)
    wr_dc_diag_asi_e <= (dc_diagnstc_asi_e & st_inst_vld_e)
    wr_dtagv_diag_asi_e <= (dtagv_diagnstc_asi_e & st_inst_vld_e)
    _tlb_access_en0_e_35 = ((((tlb_lng_ltncy_asi_e | wr_dc_diag_asi_e) | wr_dtagv_diag_asi_e) | ifu_nontlb_asi_e) & thread0_e)
    tlb_access_en0_e <= (_tlb_access_en0_e_35 & alt_space_e)
    _tlb_access_en1_e_36 = ((((tlb_lng_ltncy_asi_e | wr_dc_diag_asi_e) | wr_dtagv_diag_asi_e) | ifu_nontlb_asi_e) & thread1_e)
    tlb_access_en1_e <= (_tlb_access_en1_e_36 & alt_space_e)
    _tlb_access_en2_e_37 = ((((tlb_lng_ltncy_asi_e | wr_dc_diag_asi_e) | wr_dtagv_diag_asi_e) | ifu_nontlb_asi_e) & thread2_e)
    tlb_access_en2_e <= (_tlb_access_en2_e_37 & alt_space_e)
    _tlb_access_en3_e_38 = ((((tlb_lng_ltncy_asi_e | wr_dc_diag_asi_e) | wr_dtagv_diag_asi_e) | ifu_nontlb_asi_e) & thread3_e)
    tlb_access_en3_e <= (_tlb_access_en3_e_38 & alt_space_e)
    ldst_vld_m <= (ld_inst_vld_m | st_inst_vld_m)
    tlb_access_en0_m <= (tlb_access_en0_tmp & ldst_vld_m)
    tlb_access_en1_m <= (tlb_access_en1_tmp & ldst_vld_m)
    tlb_access_en2_m <= (tlb_access_en2_tmp & ldst_vld_m)
    tlb_access_en3_m <= (tlb_access_en3_tmp & ldst_vld_m)
    tlb_access_en0_g <= ((tlb_access_en0_unflushed & lsu_inst_vld_w) & (~(dctl_early_flush_w | ifu_asi42_flush_g)))
    tlb_access_en1_g <= ((tlb_access_en1_unflushed & lsu_inst_vld_w) & (~(dctl_early_flush_w | ifu_asi42_flush_g)))
    tlb_access_en2_g <= ((tlb_access_en2_unflushed & lsu_inst_vld_w) & (~(dctl_early_flush_w | ifu_asi42_flush_g)))
    tlb_access_en3_g <= ((tlb_access_en3_unflushed & lsu_inst_vld_w) & (~(dctl_early_flush_w | ifu_asi42_flush_g)))
    diag_wr_cmplt0 <= (lsu_diagnstc_wr_src_sel_e & tlb_access_sel_thrd0_d1)
    diag_wr_cmplt1 <= (lsu_diagnstc_wr_src_sel_e & tlb_access_sel_thrd1_d1)
    diag_wr_cmplt2 <= (lsu_diagnstc_wr_src_sel_e & tlb_access_sel_thrd2_d1)
    diag_wr_cmplt3 <= (lsu_diagnstc_wr_src_sel_e & tlb_access_sel_thrd3_d1)
    ifu_tlb_rd_cmplt0 <= ((ifu_ldxa_thread0_w2 & ifu_lsu_ldxa_data_vld_w2) & (~ifu_nontlb0_asi))
    ifu_tlb_rd_cmplt1 <= ((ifu_ldxa_thread1_w2 & ifu_lsu_ldxa_data_vld_w2) & (~ifu_nontlb1_asi))
    ifu_tlb_rd_cmplt2 <= ((ifu_ldxa_thread2_w2 & ifu_lsu_ldxa_data_vld_w2) & (~ifu_nontlb2_asi))
    ifu_tlb_rd_cmplt3 <= ((ifu_ldxa_thread3_w2 & ifu_lsu_ldxa_data_vld_w2) & (~ifu_nontlb3_asi))
    _tlb_access_rst0_39 = ((reset | (tlu_ldxa_thread0_w2 & tlu_lsu_ldxa_async_data_vld)) | (tlu_stxa_thread0_w2 & tlu_lsu_stxa_ack))
    tlb_access_rst0 <= (((_tlb_access_rst0_39 | ifu_tlb_rd_cmplt0) | (ifu_stxa_thread0_w2 & ifu_lsu_asi_ack)) | diag_wr_cmplt0)
    _tlb_access_rst1_40 = ((reset | (tlu_ldxa_thread1_w2 & tlu_lsu_ldxa_async_data_vld)) | (tlu_stxa_thread1_w2 & tlu_lsu_stxa_ack))
    tlb_access_rst1 <= (((_tlb_access_rst1_40 | ifu_tlb_rd_cmplt1) | (ifu_stxa_thread1_w2 & ifu_lsu_asi_ack)) | diag_wr_cmplt1)
    _tlb_access_rst2_41 = ((reset | (tlu_ldxa_thread2_w2 & tlu_lsu_ldxa_async_data_vld)) | (tlu_stxa_thread2_w2 & tlu_lsu_stxa_ack))
    tlb_access_rst2 <= (((_tlb_access_rst2_41 | ifu_tlb_rd_cmplt2) | (ifu_stxa_thread2_w2 & ifu_lsu_asi_ack)) | diag_wr_cmplt2)
    _tlb_access_rst3_42 = ((reset | (tlu_ldxa_thread3_w2 & tlu_lsu_ldxa_async_data_vld)) | (tlu_stxa_thread3_w2 & tlu_lsu_stxa_ack))
    tlb_access_rst3 <= (((_tlb_access_rst3_42 | ifu_tlb_rd_cmplt3) | (ifu_stxa_thread3_w2 & ifu_lsu_asi_ack)) | diag_wr_cmplt3)
    nontlb_asi0 <= ((dc0_diagnstc_asi | dtagv0_diagnstc_asi) | ifu_nontlb0_asi)
    nontlb_asi1 <= ((dc1_diagnstc_asi | dtagv1_diagnstc_asi) | ifu_nontlb1_asi)
    nontlb_asi2 <= ((dc2_diagnstc_asi | dtagv2_diagnstc_asi) | ifu_nontlb2_asi)
    nontlb_asi3 <= ((dc3_diagnstc_asi | dtagv3_diagnstc_asi) | ifu_nontlb3_asi)
    fifo_wr <= (((tlb_access_en0_g | tlb_access_en1_g) | tlb_access_en2_g) | tlb_access_en3_g)
    fifo_shift <= (((tlb_access_rst0 | tlb_access_rst1) | tlb_access_rst2) | tlb_access_rst3)
    asi_fifo0_sel <= mux(fifo_shift, fifo_top_wr_1_1, fifo_top_wr_0_0)
    asi_fifo1_sel <= mux(fifo_shift, fifo_top_wr_2_2, fifo_top_wr_1_1)
    asi_fifo2_sel <= mux(fifo_shift, fifo_top_wr_3_3, fifo_top_wr_2_2)
    asi_fifo0_din <= mux(asi_fifo0_sel, thrid_g, asi_fifo1_q)
    asi_fifo1_din <= mux(asi_fifo1_sel, thrid_g, asi_fifo2_q)
    asi_fifo2_din <= mux(asi_fifo2_sel, thrid_g, asi_fifo3_q)
    asi_fifo3_din <= thrid_g
    wr_not_sh <= (fifo_wr & (~fifo_shift))
    sh_not_wr <= ((~fifo_wr) & fifo_shift)
    wr_and_sh <= (fifo_wr & fifo_shift)
    asi_fifo0_vin <= (((wr_not_sh & fifo_top_0_0) | (sh_not_wr & asi_fifo1_vld)) | (wr_and_sh & asi_fifo0_vld))
    asi_fifo1_vin <= (((wr_not_sh & fifo_top_1_1) | (sh_not_wr & asi_fifo2_vld)) | (wr_and_sh & asi_fifo1_vld))
    asi_fifo2_vin <= (((wr_not_sh & fifo_top_2_2) | (sh_not_wr & asi_fifo3_vld)) | (wr_and_sh & asi_fifo2_vld))
    asi_fifo3_vin <= ((wr_not_sh & fifo_top_3_3) | (wr_and_sh & asi_fifo3_vld))
    asi_fifo0_en <= ((fifo_wr & fifo_top_0_0) | fifo_shift)
    asi_fifo1_en <= ((fifo_wr & fifo_top_1_1) | fifo_shift)
    asi_fifo2_en <= ((fifo_wr & fifo_top_2_2) | fifo_shift)
    asi_fifo3_en <= ((fifo_wr & fifo_top_3_3) | fifo_shift)
    asi_fifo0_rst <= reset
    asi_fifo1_rst <= reset
    asi_fifo2_rst <= reset
    asi_fifo3_rst <= reset
    asi_sel_thrd0 <= (((~asi_fifo0_q[1]) & (~asi_fifo0_q[0])) & (tlb_ld_inst0 | tlb_st_inst0))
    asi_sel_thrd1 <= (((~asi_fifo0_q[1]) & asi_fifo0_q[0]) & (tlb_ld_inst1 | tlb_st_inst1))
    asi_sel_thrd2 <= ((asi_fifo0_q[1] & (~asi_fifo0_q[0])) & (tlb_ld_inst2 | tlb_st_inst2))
    asi_sel_thrd3 <= ((asi_fifo0_q[1] & asi_fifo0_q[0]) & (tlb_ld_inst3 | tlb_st_inst3))
    _tlb_access_initiated_43 = (((tlb_access_sel_thrd0 & (~tlb_access_rst0)) | (tlb_access_sel_thrd1 & (~tlb_access_rst1))) | (tlb_access_sel_thrd2 & (~tlb_access_rst2)))
    tlb_access_initiated <= ((_tlb_access_initiated_43 | (tlb_access_sel_thrd3 & (~tlb_access_rst3))) & (~tlb_access_pending))
    _tlb_blocking_rst_44 = ((((reset | tlu_lsu_stxa_ack) | tlu_lsu_ldxa_async_data_vld) | ifu_tlb_rd_cmplt0) | ifu_tlb_rd_cmplt1)
    tlb_blocking_rst <= ((((_tlb_blocking_rst_44 | ifu_tlb_rd_cmplt2) | ifu_tlb_rd_cmplt3) | ifu_lsu_asi_ack) | lsu_diagnstc_wr_src_sel_e)
    tlb_access_blocked <= (((tlb_access_pending & (~ifu_asi_vld_d1)) & (~diag_wr_src_d1)) | ((st_sqsh_m & (~(ifu_asi_vld_d1 & (~ifu_asi_ack_d1)))) & (~diag_wr_src_d1)))
    tlb_access_sel_thrd0 <= (((~rst_tri_en) & asi_sel_thrd0) & (~tlb_access_blocked))
    tlb_access_sel_thrd1 <= (((~rst_tri_en) & asi_sel_thrd1) & (~tlb_access_blocked))
    tlb_access_sel_thrd2 <= (((~rst_tri_en) & asi_sel_thrd2) & (~tlb_access_blocked))
    tlb_access_sel_thrd3 <= (((~rst_tri_en) & asi_sel_thrd3) & (~tlb_access_blocked))
    tlb_access_sel_default <= (rst_tri_en | (~((tlb_access_sel_thrd2 | tlb_access_sel_thrd1) | tlb_access_sel_thrd0)))
    st_sqsh_m <= ((st_inst_vld_m & asi_internal_m) & lsu_alt_space_m)
    lsu_ifu_asi_data_en_l <= (~(ifu_asi_vld & tlb_access_initiated))
    _lsu_tlu_tlb_ld_inst_m_45 = (((tlb_access_sel_thrd0 & tlb_ld_inst0) & (~nontlb_asi0)) | ((tlb_access_sel_thrd1 & tlb_ld_inst1) & (~nontlb_asi1)))
    lsu_tlu_tlb_ld_inst_m <= ((_lsu_tlu_tlb_ld_inst_m_45 | ((tlb_access_sel_thrd2 & tlb_ld_inst2) & (~nontlb_asi2))) | ((tlb_access_sel_thrd3 & tlb_ld_inst3) & (~nontlb_asi3)))
    _lsu_tlu_tlb_st_inst_m_46 = (((tlb_access_sel_thrd0 & tlb_st_inst0) & (~nontlb_asi0)) | ((tlb_access_sel_thrd1 & tlb_st_inst1) & (~nontlb_asi1)))
    lsu_tlu_tlb_st_inst_m <= ((_lsu_tlu_tlb_st_inst_m_46 | ((tlb_access_sel_thrd2 & tlb_st_inst2) & (~nontlb_asi2))) | ((tlb_access_sel_thrd3 & tlb_st_inst3) & (~nontlb_asi3)))
    dc0_diagnstc_wr_en <= ((tlb_access_sel_thrd0 & tlb_st_inst0) & dc0_diagnstc_asi)
    dc1_diagnstc_wr_en <= ((tlb_access_sel_thrd1 & tlb_st_inst1) & dc1_diagnstc_asi)
    dc2_diagnstc_wr_en <= ((tlb_access_sel_thrd2 & tlb_st_inst2) & dc2_diagnstc_asi)
    dc3_diagnstc_wr_en <= ((tlb_access_sel_thrd3 & tlb_st_inst3) & dc3_diagnstc_asi)
    dc_diagnstc_wr_en <= (((dc0_diagnstc_wr_en | dc1_diagnstc_wr_en) | dc2_diagnstc_wr_en) | dc3_diagnstc_wr_en)
    dtagv0_diagnstc_wr_en <= ((tlb_access_sel_thrd0 & tlb_st_inst0) & dtagv0_diagnstc_asi)
    dtagv1_diagnstc_wr_en <= ((tlb_access_sel_thrd1 & tlb_st_inst1) & dtagv1_diagnstc_asi)
    dtagv2_diagnstc_wr_en <= ((tlb_access_sel_thrd2 & tlb_st_inst2) & dtagv2_diagnstc_asi)
    dtagv3_diagnstc_wr_en <= ((tlb_access_sel_thrd3 & tlb_st_inst3) & dtagv3_diagnstc_asi)
    dtagv_diagnstc_wr_en <= (((dtagv0_diagnstc_wr_en | dtagv1_diagnstc_wr_en) | dtagv2_diagnstc_wr_en) | dtagv3_diagnstc_wr_en)
    diag_wr_src <= (dtagv_diagnstc_wr_en | dc_diagnstc_wr_en)
    diag_wr_src_with_rst <= (diag_wr_src & (~lsu_diagnstc_wr_src_sel_e))
    diag_wr_src_d1_with_rst <= (diag_wr_src_d1 & (~lsu_diagnstc_wr_src_sel_e))
    diag_wr_src_sel_din <= (diag_wr_src_d2 & (~(memref_e | lsu_dfq_vld)))
    lsu_diagnstc_wr_src_sel_e <= ((~diag_wr_src_sel_d1) & diag_wr_src_sel_din)
    lsu_diagnstc_dtagv_prty_invrt_e <= ((lsu_diag_va_prty_invrt & dtagv_diagnstc_wr_en) & lsu_diagnstc_wr_src_sel_e)
    _lsu_ifu_asi_load_47 = (((tlb_access_sel_thrd0 & tlb_ld_inst0) & ifu_nontlb0_asi) | ((tlb_access_sel_thrd1 & tlb_ld_inst1) & ifu_nontlb1_asi))
    lsu_ifu_asi_load <= ((_lsu_ifu_asi_load_47 | ((tlb_access_sel_thrd2 & tlb_ld_inst2) & ifu_nontlb2_asi)) | ((tlb_access_sel_thrd3 & tlb_ld_inst3) & ifu_nontlb3_asi))
    _ifu_asi_store_48 = (((tlb_access_sel_thrd0 & tlb_st_inst0) & ifu_nontlb0_asi) | ((tlb_access_sel_thrd1 & tlb_st_inst1) & ifu_nontlb1_asi))
    ifu_asi_store <= ((_ifu_asi_store_48 | ((tlb_access_sel_thrd2 & tlb_st_inst2) & ifu_nontlb2_asi)) | ((tlb_access_sel_thrd3 & tlb_st_inst3) & ifu_nontlb3_asi))
    ifu_asi_vld <= (lsu_ifu_asi_load | ifu_asi_store)
    lsu_ifu_asi_vld <= (ifu_asi_vld_d1 & (~ifu_asi_ack_d1))
    ifu_asi_store_cmplt_en <= (ifu_asi_store & ifu_lsu_asi_ack)
    lsu_ifu_asi_thrid <= lsu_tlu_tlb_access_tid_m
    lsu_flsh_inst_m <= flsh_inst_m
    flsh_cmplt_d1 <= lsu_dfq_flsh_cmplt
    mbar_inst_g <= (mbar_inst_unflushed & lsu_inst_vld_w)
    flsh_inst_g <= (flsh_inst_unflushed & lsu_inst_vld_w)
    bsync0_reset <= ((reset | ((mbar_vld0 & lsu_stb_empty[0]) & no_spc_rmo_st_0_0)) | (flsh_vld0 & flsh_cmplt_d1[0]))
    bsync0_en <= (((flush_inst0_g | mbar_inst0_g) & lsu_inst_vld_w) & (~dctl_flush_pipe_w))
    flush_inst0_g <= (flsh_inst_g & thread0_g)
    mbar_inst0_g <= (mbar_inst_g & thread0_g)
    bsync1_reset <= ((reset | ((mbar_vld1 & lsu_stb_empty[1]) & no_spc_rmo_st_1_1)) | (flsh_vld1 & flsh_cmplt_d1[1]))
    bsync1_en <= (((flush_inst1_g | mbar_inst1_g) & lsu_inst_vld_w) & (~dctl_flush_pipe_w))
    flush_inst1_g <= (flsh_inst_g & thread1_g)
    mbar_inst1_g <= (mbar_inst_g & thread1_g)
    bsync2_reset <= ((reset | ((mbar_vld2 & lsu_stb_empty[2]) & no_spc_rmo_st_2_2)) | (flsh_vld2 & flsh_cmplt_d1[2]))
    bsync2_en <= (((flush_inst2_g | mbar_inst2_g) & lsu_inst_vld_w) & (~dctl_flush_pipe_w))
    flush_inst2_g <= (flsh_inst_g & thread2_g)
    mbar_inst2_g <= (mbar_inst_g & thread2_g)
    bsync3_reset <= ((reset | ((mbar_vld3 & lsu_stb_empty[3]) & no_spc_rmo_st_3_3)) | (flsh_vld3 & flsh_cmplt_d1[3]))
    bsync3_en <= (((flush_inst3_g | mbar_inst3_g) & lsu_inst_vld_w) & (~dctl_flush_pipe_w))
    flush_inst3_g <= (flsh_inst_g & thread3_g)
    mbar_inst3_g <= (mbar_inst_g & thread3_g)
    acknt_mx_incr_sel <= lsu_stb_rmo_st_issue
    _ackcnt_mx_incr_49 = (mux(acknt_mx_incr_sel[0], ackcnt0, lit(0, width: 4)) | mux(acknt_mx_incr_sel[1], ackcnt1, lit(0, width: 4)))
    ackcnt_mx_incr <= ((_ackcnt_mx_incr_49 | mux(acknt_mx_incr_sel[2], ackcnt2, lit(0, width: 4))) | mux(acknt_mx_incr_sel[3], ackcnt3, lit(0, width: 4)))
    acknt_mx_decr_sel <= lsu_cpx_rmo_st_ack
    _ackcnt_mx_decr_50 = (mux(acknt_mx_decr_sel[0], ackcnt0, lit(0, width: 4)) | mux(acknt_mx_decr_sel[1], ackcnt1, lit(0, width: 4)))
    ackcnt_mx_decr <= ((_ackcnt_mx_decr_50 | mux(acknt_mx_decr_sel[2], ackcnt2, lit(0, width: 4))) | mux(acknt_mx_decr_sel[3], ackcnt3, lit(0, width: 4)))
    ackcnt_incr <= (ackcnt_mx_incr + lit(1, width: 4)).resize(4)
    ackcnt_decr <= (ackcnt_mx_decr - lit(1, width: 4))
    ackcnt0_din <= mux(lsu_cpx_rmo_st_ack[0], ackcnt_decr, ackcnt_incr)
    ackcnt1_din <= mux(lsu_cpx_rmo_st_ack[1], ackcnt_decr, ackcnt_incr)
    ackcnt2_din <= mux(lsu_cpx_rmo_st_ack[2], ackcnt_decr, ackcnt_incr)
    ackcnt3_din <= mux(lsu_cpx_rmo_st_ack[3], ackcnt_decr, ackcnt_incr)
    thread0_d <= ((~thrid_d[1]) & (~thrid_d[0]))
    thread1_d <= ((~thrid_d[1]) & thrid_d[0])
    thread2_d <= (thrid_d[1] & (~thrid_d[0]))
    thread3_d <= (thrid_d[1] & thrid_d[0])
    thread0_e <= ((~thrid_e[1]) & (~thrid_e[0]))
    thread1_e <= ((~thrid_e[1]) & thrid_e[0])
    thread2_e <= (thrid_e[1] & (~thrid_e[0]))
    thread3_e <= (thrid_e[1] & thrid_e[0])
    thread0_m <= ((~thrid_m[1]) & (~thrid_m[0]))
    thread1_m <= ((~thrid_m[1]) & thrid_m[0])
    thread2_m <= (thrid_m[1] & (~thrid_m[0]))
    thread3_m <= (thrid_m[1] & thrid_m[0])
    thread0_g <= ((~thrid_g[1]) & (~thrid_g[0]))
    thread1_g <= ((~thrid_g[1]) & thrid_g[0])
    thread2_g <= (thrid_g[1] & (~thrid_g[0]))
    thread3_g <= (thrid_g[1] & thrid_g[0])
    thread0_w2 <= ((~thrid_w2[1]) & (~thrid_w2[0]))
    thread1_w2 <= ((~thrid_w2[1]) & thrid_w2[0])
    thread2_w2 <= (thrid_w2[1] & (~thrid_w2[0]))
    thread3_w2 <= (thrid_w2[1] & thrid_w2[0])
    thread0_w3 <= ((~thrid_w3[1]) & (~thrid_w3[0]))
    thread1_w3 <= ((~thrid_w3[1]) & thrid_w3[0])
    thread2_w3 <= (thrid_w3[1] & (~thrid_w3[0]))
    thread3_w3 <= (thrid_w3[1] & thrid_w3[0])
    ldxa_thrid_w2 <= tlu_lsu_ldxa_tid_w2
    tlu_ldxa_thread0_w2 <= ((~ldxa_thrid_w2[1]) & (~ldxa_thrid_w2[0]))
    tlu_ldxa_thread1_w2 <= ((~ldxa_thrid_w2[1]) & ldxa_thrid_w2[0])
    tlu_ldxa_thread2_w2 <= (ldxa_thrid_w2[1] & (~ldxa_thrid_w2[0]))
    tlu_ldxa_thread3_w2 <= (ldxa_thrid_w2[1] & ldxa_thrid_w2[0])
    spu_stxa_thread0 <= ((~spu_lsu_stxa_ack_tid[1]) & (~spu_lsu_stxa_ack_tid[0]))
    spu_stxa_thread1 <= ((~spu_lsu_stxa_ack_tid[1]) & spu_lsu_stxa_ack_tid[0])
    spu_stxa_thread2 <= (spu_lsu_stxa_ack_tid[1] & (~spu_lsu_stxa_ack_tid[0]))
    spu_stxa_thread3 <= (spu_lsu_stxa_ack_tid[1] & spu_lsu_stxa_ack_tid[0])
    spu_ldxa_thread0_w2 <= ((~spu_lsu_ldxa_tid_w2[1]) & (~spu_lsu_ldxa_tid_w2[0]))
    spu_ldxa_thread1_w2 <= ((~spu_lsu_ldxa_tid_w2[1]) & spu_lsu_ldxa_tid_w2[0])
    spu_ldxa_thread2_w2 <= (spu_lsu_ldxa_tid_w2[1] & (~spu_lsu_ldxa_tid_w2[0]))
    spu_ldxa_thread3_w2 <= (spu_lsu_ldxa_tid_w2[1] & spu_lsu_ldxa_tid_w2[0])
    ifu_ldxa_thread0_w2 <= ((~ifu_lsu_ldxa_tid_w2[1]) & (~ifu_lsu_ldxa_tid_w2[0]))
    ifu_ldxa_thread1_w2 <= ((~ifu_lsu_ldxa_tid_w2[1]) & ifu_lsu_ldxa_tid_w2[0])
    ifu_ldxa_thread2_w2 <= (ifu_lsu_ldxa_tid_w2[1] & (~ifu_lsu_ldxa_tid_w2[0]))
    ifu_ldxa_thread3_w2 <= (ifu_lsu_ldxa_tid_w2[1] & ifu_lsu_ldxa_tid_w2[0])
    ifu_stxa_thread0_w2 <= ((~ifu_nontlb_asi_tid[1]) & (~ifu_nontlb_asi_tid[0]))
    ifu_stxa_thread1_w2 <= ((~ifu_nontlb_asi_tid[1]) & ifu_nontlb_asi_tid[0])
    ifu_stxa_thread2_w2 <= (ifu_nontlb_asi_tid[1] & (~ifu_nontlb_asi_tid[0]))
    ifu_stxa_thread3_w2 <= (ifu_nontlb_asi_tid[1] & ifu_nontlb_asi_tid[0])
    tlu_stxa_thread0_w2 <= ((~tlu_lsu_stxa_ack_tid[1]) & (~tlu_lsu_stxa_ack_tid[0]))
    tlu_stxa_thread1_w2 <= ((~tlu_lsu_stxa_ack_tid[1]) & tlu_lsu_stxa_ack_tid[0])
    tlu_stxa_thread2_w2 <= (tlu_lsu_stxa_ack_tid[1] & (~tlu_lsu_stxa_ack_tid[0]))
    tlu_stxa_thread3_w2 <= (tlu_lsu_stxa_ack_tid[1] & tlu_lsu_stxa_ack_tid[0])
    hw_size <= hword_m
    wd_size <= word_m
    dw_size <= dword_m
    lsu_tlu_nonalt_ldst_m <= ((st_inst_vld_m | ld_inst_vld_m) & (~lsu_alt_space_m))
    lsu_tlu_xslating_ldst_m <= ((st_inst_vld_m | ld_inst_vld_m) & ((((~asi_internal_m) & recognized_asi_m) & lsu_alt_space_m) | (~lsu_alt_space_m)))
    lsu_tlu_nucleus_ctxt_m <= lsu_tlu_ctxt_sel_m[2]
    lsu_tlu_write_op_m <= (st_inst_vld_m | atomic_m)
    lsu_tlu_squash_va_oor_m <= ((dtlb_bypass_m | (asi_internal_m & lsu_alt_space_m)) | ((~recognized_asi_tmp) & lsu_alt_space_m))
    lsu_squash_va_oor_m <= lsu_tlu_squash_va_oor_m
    dcache_perr_en <= (((dcache_enable_g & (~(asi_internal_g & lsu_alt_space_g))) & (~atomic_g)) & (lsu_dtlb_bypass_g | ((~lsu_dtlb_bypass_g) & tlb_cam_hit_g)))
    dcache_rd_parity_error <= (dcache_rparity_err_wb & dcache_perr_en)
    lsu_dcache_data_perror_g <= ((((dcache_rd_parity_error & ld_inst_vld_unflushed) & lsu_inst_vld_w) & (~dtag_perror_g)) & dcache_perr_en)
    dva_vld_m_bf <= dva_vld_m
    _dtag_perr_en_51 = (((dcache_enable_g & (~(asi_internal_g & lsu_alt_space_g))) & (~(lsu_alt_space_g & blk_asi_g))) & (~atomic_g))
    dtag_perr_en <= (_dtag_perr_en_51 & (~pref_inst_g))
    dtag_perror_g <= reduce_or(dtag_parity_error)
    lsu_dcache_tag_perror_g <= (((reduce_or(dtag_parity_error) & ld_inst_vld_unflushed) & lsu_inst_vld_w) & (~(tlb_pgnum[29] & (lsu_dtlb_bypass_g | ((~lsu_dtlb_bypass_g) & tlb_cam_hit_g)))))
    lsu_ifu_dcache_data_perror <= (dcache_error_w2 & (~bld_squash_err_w2))
    lsu_ifu_dcache_tag_perror <= dtag_error_w2
    l2_unc_error_e <= ((lsu_cpx_pkt_ld_err[1] & l2fill_vld_e) & (~ignore_fill))
    l2_corr_error_e <= ((lsu_cpx_pkt_ld_err[0] & l2fill_vld_e) & (~ignore_fill))
    lsu_ifu_l2_unc_error <= (((l2_unc_error_w2 | bld_unc_err_pend_w2) & (~lsu_ifu_err_addr_b39)) & (~bld_squash_err_w2))
    lsu_ifu_l2_corr_error <= ((l2_corr_error_w2 | bld_corr_err_pend_w2) & (~bld_squash_err_w2))
    fill_err_trap_e <= (lsu_cpx_pkt_ld_err[1] & l2fill_vld_e)
    unc_err_trap_e <= fill_err_trap_e
    spu_trap <= spu_lsu_unc_error_w2
    spu_trap0 <= (spu_trap & spu_ldxa_thread0_w2)
    spu_trap1 <= (spu_trap & spu_ldxa_thread1_w2)
    spu_trap2 <= (spu_trap & spu_ldxa_thread2_w2)
    spu_trap3 <= (spu_trap & spu_ldxa_thread3_w2)
    spu_ttype <= mux(spu_lsu_int_w2, lit(112, width: 7), lit(50, width: 7))
    ldbyp0_vld_rst <= ((reset | ld_thrd_byp_sel_e_0_0) | atm_st_cmplt0)
    atm_ld_w_uerr <= ((l2fill_vld_e & lsu_cpx_pkt_atm_st_cmplt) & lsu_cpx_pkt_ld_err[1])
    _ldbyp0_vld_en_52 = ((lmq_byp_data_raw_sel_d2[0] | lmq_byp_data_sel0_3_3) | ((atm_ld_w_uerr & lsu_nceen_d1[0]) & dfill_thread0))
    ldbyp0_vld_en <= (((_ldbyp0_vld_en_52 | lmq_byp_data_fmx_sel_0_0) | tlb_err_en_w2_0_0) | spu_trap0)
    fp_ldst_thrd0_w2 <= ((fp_ldst_w2 & thread0_w2) & ld_inst_vld_w2)
    ldbyp0_vld <= (ldbyp0_vld_tmp & (~pend_atm_ld_ue_0_0))
    misc_sel <= (asi_tte_data_perror_w2 | asi_tte_tag_perror_w2)
    misc_data_in <= mux(misc_sel, cat(lit(0, width: 1), rw_index_d1), spu_ttype)
    ldbyp1_vld_rst <= ((reset | ld_thrd_byp_sel_e_1_1) | atm_st_cmplt1)
    fp_ldst_thrd1_w2 <= ((fp_ldst_w2 & thread1_w2) & ld_inst_vld_w2)
    _ldbyp1_vld_en_53 = ((lmq_byp_data_raw_sel_d2[1] | lmq_byp_data_sel1_3_3) | ((atm_ld_w_uerr & lsu_nceen_d1[1]) & dfill_thread1))
    ldbyp1_vld_en <= (((_ldbyp1_vld_en_53 | lmq_byp_data_fmx_sel_1_1) | tlb_err_en_w2_1_1) | spu_trap1)
    ldbyp1_vld <= (ldbyp1_vld_tmp & (~pend_atm_ld_ue_1_1))
    ldbyp2_vld_rst <= ((reset | ld_thrd_byp_sel_e_2_2) | atm_st_cmplt2)
    _ldbyp2_vld_en_54 = ((lmq_byp_data_raw_sel_d2[2] | lmq_byp_data_sel2_3_3) | ((atm_ld_w_uerr & lsu_nceen_d1[2]) & dfill_thread2))
    ldbyp2_vld_en <= (((_ldbyp2_vld_en_54 | lmq_byp_data_fmx_sel_2_2) | tlb_err_en_w2_2_2) | spu_trap2)
    fp_ldst_thrd2_w2 <= ((fp_ldst_w2 & thread2_w2) & ld_inst_vld_w2)
    ldbyp2_vld <= (ldbyp2_vld_tmp & (~pend_atm_ld_ue_2_2))
    ldbyp3_vld_rst <= ((reset | ld_thrd_byp_sel_e_3_3) | atm_st_cmplt3)
    _ldbyp3_vld_en_55 = ((lmq_byp_data_raw_sel_d2[3] | lmq_byp_data_sel3_3_3) | ((atm_ld_w_uerr & lsu_nceen_d1[3]) & dfill_thread3))
    ldbyp3_vld_en <= (((_ldbyp3_vld_en_55 | lmq_byp_data_fmx_sel_3_3) | tlb_err_en_w2_3_3) | spu_trap3)
    fp_ldst_thrd3_w2 <= ((fp_ldst_w2 & thread3_w2) & ld_inst_vld_w2)
    ldbyp3_vld <= (ldbyp3_vld_tmp & (~pend_atm_ld_ue_3_3))
    _fpld_byp_data_vld_56 = (((ld_thrd_byp_sel_g[0] & ldbyp0_fpld) & (~squash_byp_cmplt_g[0])) | ((ld_thrd_byp_sel_g[1] & ldbyp1_fpld) & (~squash_byp_cmplt_g[1])))
    fpld_byp_data_vld <= ((_fpld_byp_data_vld_56 | ((ld_thrd_byp_sel_g[2] & ldbyp2_fpld) & (~squash_byp_cmplt_g[2]))) | ((ld_thrd_byp_sel_g[3] & ldbyp3_fpld) & (~squash_byp_cmplt_g[3])))
    intld_byp_data_vld_e <= (((intld_byp_cmplt_0_0 | intld_byp_cmplt_1_1) | intld_byp_cmplt_2_2) | intld_byp_cmplt_3_3)
    _spubyp_trap_active_e_57 = (((ld_thrd_byp_sel_e_0_0 & spubyp0_trap) | (ld_thrd_byp_sel_e_1_1 & spubyp1_trap)) | (ld_thrd_byp_sel_e_2_2 & spubyp2_trap))
    spubyp_trap_active_e <= (_spubyp_trap_active_e_57 | (ld_thrd_byp_sel_e_3_3 & spubyp3_trap))
    spubyp0_ttype <= misc_data0
    spubyp1_ttype <= misc_data1
    spubyp2_ttype <= misc_data2
    spubyp3_ttype <= misc_data3
    int_ldxa_vld <= (tlu_lsu_int_ldxa_vld_w2 & (~tlu_lsu_int_ld_ill_va_w2))
    ifu_ldxa_vld <= (ifu_lsu_ldxa_data_vld_w2 & (~ifu_lsu_ldxa_illgl_va_w2))
    spu_ldxa_vld <= (spu_lsu_ldxa_data_vld_w2 & (~spu_lsu_ldxa_illgl_va_w2))
    int_ldxa_ivld <= (tlu_lsu_int_ldxa_vld_w2 & tlu_lsu_int_ld_ill_va_w2)
    fraw_annul0 <= ((ld_stb_full_raw_w3 & thread0_w3) & ld_inst_vld_w3)
    fraw_annul1 <= ((ld_stb_full_raw_w3 & thread1_w3) & ld_inst_vld_w3)
    fraw_annul2 <= ((ld_stb_full_raw_w3 & thread2_w3) & ld_inst_vld_w3)
    fraw_annul3 <= ((ld_stb_full_raw_w3 & thread3_w3) & ld_inst_vld_w3)
    ldst_miss0 <= (lsu_ldst_miss_w2 & thread0_w2)
    ldst_miss1 <= (lsu_ldst_miss_w2 & thread1_w2)
    ldst_miss2 <= (lsu_ldst_miss_w2 & thread2_w2)
    ldst_miss3 <= (lsu_ldst_miss_w2 & thread3_w2)
    lsu_irf_raw_byp_e <= ((~l2fill_vld_e) & (~memref_e))
    _cam_perr_unc_e_58 = (((ld_thrd_byp_sel_e_0_0 & cam_perr_unc0) | (ld_thrd_byp_sel_e_1_1 & cam_perr_unc1)) | (ld_thrd_byp_sel_e_2_2 & cam_perr_unc2))
    cam_perr_unc_e <= (_cam_perr_unc_e_58 | (ld_thrd_byp_sel_e_3_3 & cam_perr_unc3))
    _asi_data_perr_e_59 = (((ld_thrd_byp_sel_e_0_0 & asi_data_perr0) | (ld_thrd_byp_sel_e_1_1 & asi_data_perr1)) | (ld_thrd_byp_sel_e_2_2 & asi_data_perr2))
    asi_data_perr_e <= (_asi_data_perr_e_59 | (ld_thrd_byp_sel_e_3_3 & asi_data_perr3))
    _asi_tag_perr_e_60 = (((ld_thrd_byp_sel_e_0_0 & asi_tag_perr0) | (ld_thrd_byp_sel_e_1_1 & asi_tag_perr1)) | (ld_thrd_byp_sel_e_2_2 & asi_tag_perr2))
    asi_tag_perr_e <= (_asi_tag_perr_e_60 | (ld_thrd_byp_sel_e_3_3 & asi_tag_perr3))
    _ifu_unc_err_e_61 = (((ld_thrd_byp_sel_e_0_0 & ifu_unc_err0) | (ld_thrd_byp_sel_e_1_1 & ifu_unc_err1)) | (ld_thrd_byp_sel_e_2_2 & ifu_unc_err2))
    ifu_unc_err_e <= (_ifu_unc_err_e_61 | (ld_thrd_byp_sel_e_3_3 & ifu_unc_err3))
    _atm_st_unc_err_e_62 = (((atm_st_cmplt0 & pend_atm_ld_ue_0_0) | (atm_st_cmplt1 & pend_atm_ld_ue_1_1)) | (atm_st_cmplt2 & pend_atm_ld_ue_2_2))
    atm_st_unc_err_e <= (_atm_st_unc_err_e_62 | (atm_st_cmplt3 & pend_atm_ld_ue_3_3))
    lsu_tlb_asi_data_perr_g <= asi_data_perr_g
    lsu_tlb_asi_tag_perr_g <= asi_tag_perr_g
    _nceen_m_63 = (((ld_thrd_byp_sel_m[0] & lsu_nceen_d1[0]) | (ld_thrd_byp_sel_m[1] & lsu_nceen_d1[1])) | (ld_thrd_byp_sel_m[2] & lsu_nceen_d1[2]))
    nceen_m <= (_nceen_m_63 | (ld_thrd_byp_sel_m[3] & lsu_nceen_d1[3]))
    _nceen_dfq_m_64 = ((((~dfq_tid_m[1]) & (~dfq_tid_m[0])) & lsu_nceen_d1[0]) | (((~dfq_tid_m[1]) & dfq_tid_m[0]) & lsu_nceen_d1[1]))
    nceen_dfq_m <= ((_nceen_dfq_m_64 | ((dfq_tid_m[1] & (~dfq_tid_m[0])) & lsu_nceen_d1[2])) | ((dfq_tid_m[1] & dfq_tid_m[0]) & lsu_nceen_d1[3]))
    pmem_unc_error_m <= (l2_unc_error_m & (~atm_ld_w_uerr_m))
    pmem_unc_error_g <= ((pmem_unc_error_tmp | bld_unc_err_pend_g) & (~bld_squash_err_g))
    _async_ttype_vld_g_65 = (((((cam_perr_unc_g | asi_data_perr_g) | asi_tag_perr_g) | ifu_unc_err_g) & nceen_g) | (pmem_unc_error_g & nceen_dfq_g))
    async_ttype_vld_g <= ((_async_ttype_vld_g_65 | atm_st_unc_err_g) | spubyp_trap_active_g)
    async_ttype_m <= mux(spubyp_trap_active_m, spubyp_ttype, lit(50, width: 7))
    sel_dfq_tid <= (pmem_unc_error_g | atm_st_unc_err_g)
    async_tid_g <= mux(sel_dfq_tid, dfq_tid_g, async_err_tid_g)
    sync_error_sel <= memref_g
    async_error_sel <= (asi_data_perr_g | asi_tag_perr_g)
    _async_tlb_index_66 = (mux(ld_thrd_byp_sel_g[0], misc_data0[5..0], lit(0, width: 6)) | mux(ld_thrd_byp_sel_g[1], misc_data1[5..0], lit(0, width: 6)))
    async_tlb_index <= ((_async_tlb_index_66 | mux(ld_thrd_byp_sel_g[2], misc_data2[5..0], lit(0, width: 6))) | mux(ld_thrd_byp_sel_g[3], misc_data3[5..0], lit(0, width: 6)))
    lsu_ifu_io_error <= (((l2_unc_error_w2 | bld_unc_err_pend_w2) & lsu_ifu_err_addr_b39) & (~bld_squash_err_w2))
    _stxa_internal_cmplt_67 = (((intrpt_disp_asi_g | stxa_stall_asi_g) | (ifu_nontlb_asi_g & (~ifu_asi42_flush_g))) | tlb_lng_ltncy_asi_g)
    stxa_internal_cmplt <= (((stxa_internal & (~_stxa_internal_cmplt_67)) & lsu_inst_vld_w) & (~dctl_early_flush_w))
    lfsr_incr <= (((ld_inst_vld_g & (~lsu_way_hit_or)) & (~ldxa_internal)) & (~ncache_pcx_rq_g))
    lfsr_rst <= ((reset | (~gdbginit_l)) | dc_direct_map)
    lsu_way_hit_or <= reduce_or(cache_way_hit_buf1)
    ld_pcx_pkt_vld_e <= (ld_inst_vld_e & (~(ldsta_internal_e & alt_space_e)))
    atomic_m <= ((casa_m | ldstub_m) | swap_m)
    lsu_ldstub_g <= ldstub_g
    lsu_swap_g <= swap_g
    ld_rq_type <= mux(atomic_g, lit(3, width: 3), lit(0, width: 3))
    lmq_pkt_vld_g <= (ld_pcx_pkt_vld_g | pref_inst_g)
    qword_access_g <= (((quad_asi_g | blk_asi_g) & lsu_alt_space_g) & ld_inst_vld_unflushed)
    lsu_quad_word_access_g <= qword_access_g
    fp_ld_inst_g <= (fp_ldst_g & ld_inst_vld_g)
    ldst_sz_b0_g <= (ldst_sz_g[0] & (~((ldst_dbl_g & (~fp_ldst_g)) & ((~lsu_alt_space_g) | (lsu_alt_space_g & (~quad_asi_g))))))
    asi_real_iomem_m <= ((dtlb_bypass_m & (phy_use_ec_asi_m | phy_byp_ec_asi_m)) & lsu_alt_space_m)
    _ncache_pcx_rq_g_68 = (((tlb_pgnum[29] & (~lsu_dtlb_bypass_g)) & tlb_cam_hit_g) | (tlb_pgnum[29] & lsu_dtlb_bypass_g))
    _ncache_pcx_rq_g_69 = ((((atomic_g | asi_real_iomem_g) | (~dcache_enable_g)) | _ncache_pcx_rq_g_68) | ((~lsu_tte_data_cp_g) & tlb_cam_hit_g))
    _ncache_pcx_rq_g_70 = (((((quad_asi_g | binit_quad_asi_g) | blk_asi_g) & lsu_alt_space_g) & ldst_dbl_g) & ld_inst_vld_unflushed)
    ncache_pcx_rq_g <= ((_ncache_pcx_rq_g_69 | _ncache_pcx_rq_g_70) | pref_inst_g)
    dbl_data_return <= (ldst_dbl_g & (~(fp_ldst_g & (~(blk_asi_g & lsu_alt_space_g)))))
    ld_pcx_pkt_g <= cat(
      lmq_pkt_vld_g, lit(0, width: 1), pref_inst_g, fp_ld_inst_g, l1hit_sign_extend_g, bendian_g,
      ld_rd_g, dbl_data_return, cat(ld_rd_g[4..1], (~ld_rd_g[0])), ld_rq_type, ncache_pcx_rq_g,
      lit(0, width: 2), ldst_sz_g[1], ldst_sz_b0_g
    )
    lsu_memref_m <= memref_m
    rwaddr_enc <= mux(memref_m, lsu_ldst_va_b7_b0_m[2..0], dc_waddr_m)
    wr_size <= dcache_wr_size_e
    wr_hword <= ((~wr_size[1]) & wr_size[0])
    wr_word <= (wr_size[1] & (~wr_size[0]))
    wr_dword <= (wr_size[1] & wr_size[0])
    ldst_byte <= ((~ldst_sz_e[1]) & (~ldst_sz_e[0]))
    ldst_hword <= ((~ldst_sz_e[1]) & ldst_sz_e[0])
    ldst_word <= (ldst_sz_e[1] & (~ldst_sz_e[0]))
    ldst_dword <= (ldst_sz_e[1] & ldst_sz_e[0])
    tlb_invert_endian_g <= ((lsu_tlb_invert_endian_g & (~lsu_dtlb_bypass_g)) & tlb_cam_hit_g)
    _l1hit_lendian_g_71 = ((non_altspace_ldst_g & (pstate_cle_g ^ tlb_invert_endian_g)) | (altspace_ldst_g & (lendian_asi_g ^ tlb_invert_endian_g)))
    l1hit_lendian_g <= (_l1hit_lendian_g_71 & (~(asi_internal_g & lsu_alt_space_g)))
    l1hit_lendian_predict_m <= (((non_altspace_ldst_m & pstate_cle_m) | (altspace_ldst_m & lendian_asi_m)) & (~asi_internal_m))
    bendian_pred_m <= mux((ld_inst_vld_m | st_inst_vld_m), (~l1hit_lendian_predict_m), lsu_l2fill_bendian_m)
    endian_mispred_g <= (bendian_pred_g ^ (~l1hit_lendian_g))
    baddr_m <= rwaddr_dcd_part
    write_16byte_e <= (l2fill_vld_e | lsu_bist_wvld_e)
    dcache_byte_wr_en_e <= byte_wr_enable
    misc_byte_m <= ((~lsu_byp_misc_sz_m[1]) & (~lsu_byp_misc_sz_m[0]))
    misc_hword_m <= ((~lsu_byp_misc_sz_m[1]) & lsu_byp_misc_sz_m[0])
    misc_word_m <= (lsu_byp_misc_sz_m[1] & (~lsu_byp_misc_sz_m[0]))
    misc_dword_m <= (lsu_byp_misc_sz_m[1] & lsu_byp_misc_sz_m[0])
    byp_byte_m <= mux(ld_inst_vld_m, byte_m, misc_byte_m)
    byp_hword_m <= mux(ld_inst_vld_m, hword_m, misc_hword_m)
    byp_word_m <= mux(ld_inst_vld_m, word_m, misc_word_m)
    byp_dword_m <= mux(ld_inst_vld_m, dword_m, misc_dword_m)
    misc_waddr_m <= cat((lsu_byp_misc_addr_m[2] ^ lsu_byp_ldd_oddrd_m), lsu_byp_misc_addr_m[1..0])
    byp_baddr_m <= mux((~(ld_inst_vld_m | st_inst_vld_m)), misc_baddr_m, baddr_m)
    l2fill_sign_extend_m <= lsu_l2fill_sign_extend_m
    signed_ldst_m <= mux((ld_inst_vld_m | st_inst_vld_m), l1hit_sign_extend_m, l2fill_sign_extend_m)
    signed_ldst_byte_m <= (signed_ldst_m & byp_byte_m)
    signed_ldst_hw_m <= (signed_ldst_m & (byp_byte_m | byp_hword_m))
    signed_ldst_w_m <= (signed_ldst_m & ((byp_byte_m | byp_hword_m) | byp_word_m))
    merged_addr_m <= byp_baddr_m
    swap0_sel_byte0 <= (bendian_pred_m | ((~bendian_pred_m) & byp_byte_m))
    swap0_sel_byte1 <= ((~bendian_pred_m) & byp_hword_m)
    swap0_sel_byte3 <= ((~bendian_pred_m) & byp_word_m)
    swap1_sel_byte0 <= ((~bendian_pred_m) & byp_hword_m)
    swap1_sel_byte1 <= (bendian_pred_m | ((~bendian_pred_m) & byp_byte_m))
    swap1_sel_byte2 <= ((~bendian_pred_m) & byp_word_m)
    swap1_sel_byte6 <= ((~bendian_pred_m) & (~((byp_word_m | byp_hword_m) | byp_byte_m)))
    swap2_sel_byte1 <= ((~bendian_pred_m) & byp_word_m)
    swap2_sel_byte2 <= (bendian_pred_m | ((~bendian_pred_m) & byp_byte_m))
    swap2_sel_byte3 <= ((~bendian_pred_m) & byp_hword_m)
    swap2_sel_byte5 <= ((~bendian_pred_m) & (~((byp_word_m | byp_hword_m) | byp_byte_m)))
    swap3_sel_byte0 <= ((~bendian_pred_m) & byp_word_m)
    swap3_sel_byte2 <= ((~bendian_pred_m) & byp_hword_m)
    swap3_sel_byte3 <= (bendian_pred_m | ((~bendian_pred_m) & byp_byte_m))
    swap3_sel_byte4 <= ((~bendian_pred_m) & (~((byp_word_m | byp_hword_m) | byp_byte_m)))
    swap4_sel_byte3 <= ((~bendian_pred_m) & (~((byp_word_m | byp_hword_m) | byp_byte_m)))
    swap4_sel_byte4 <= (bendian_pred_m | ((~bendian_pred_m) & byp_byte_m))
    swap4_sel_byte5 <= ((~bendian_pred_m) & byp_hword_m)
    swap5_sel_byte2 <= ((~bendian_pred_m) & (~((byp_word_m | byp_hword_m) | byp_byte_m)))
    swap5_sel_byte4 <= ((~bendian_pred_m) & byp_hword_m)
    swap5_sel_byte5 <= (bendian_pred_m | ((~bendian_pred_m) & byp_byte_m))
    swap5_sel_byte6 <= ((~bendian_pred_m) & byp_word_m)
    swap6_sel_byte1 <= ((~bendian_pred_m) & (~((byp_word_m | byp_hword_m) | byp_byte_m)))
    swap6_sel_byte5 <= ((~bendian_pred_m) & byp_word_m)
    swap6_sel_byte6 <= (bendian_pred_m | ((~bendian_pred_m) & byp_byte_m))
    swap7_sel_byte0 <= ((~bendian_pred_m) & (~((byp_word_m | byp_hword_m) | byp_byte_m)))
    swap7_sel_byte4 <= ((~bendian_pred_m) & byp_word_m)
    swap7_sel_byte6 <= ((~bendian_pred_m) & byp_hword_m)
    swap7_sel_byte7 <= (bendian_pred_m | ((~bendian_pred_m) & byp_byte_m))
    _rjust0_sel_sbyte0_72 = ((((rjust0_sel_sbyte1 | rjust0_sel_sbyte2) | rjust0_sel_sbyte3) | rjust0_sel_sbyte4) | rjust0_sel_sbyte5)
    rjust0_sel_sbyte0 <= (~((_rjust0_sel_sbyte0_72 | rjust0_sel_sbyte6) | rjust0_sel_sbyte7))
    rjust0_sel_sbyte1 <= (byp_baddr_m[6] & byp_byte_m)
    rjust0_sel_sbyte2 <= ((byp_baddr_m[4] & byp_hword_m) | (byp_baddr_m[5] & byp_byte_m))
    rjust0_sel_sbyte3 <= (byp_baddr_m[4] & byp_byte_m)
    rjust0_sel_sbyte4 <= (((byp_baddr_m[2] & byp_hword_m) | (byp_baddr_m[3] & byp_byte_m)) | (byp_baddr_m[0] & byp_word_m))
    rjust0_sel_sbyte5 <= (byp_baddr_m[2] & byp_byte_m)
    rjust0_sel_sbyte6 <= ((byp_baddr_m[0] & byp_hword_m) | (byp_baddr_m[1] & byp_byte_m))
    rjust0_sel_sbyte7 <= (byp_baddr_m[0] & byp_byte_m)
    rjust1_sel_sbyte1 <= (~((rjust1_sel_sbyte3 | rjust1_sel_sbyte5) | rjust1_sel_sbyte7))
    rjust1_sel_sbyte3 <= (byp_baddr_m[4] & byp_hword_m)
    rjust1_sel_sbyte5 <= ((byp_baddr_m[2] & byp_hword_m) | (byp_baddr_m[0] & byp_word_m))
    rjust1_sel_sbyte7 <= (byp_baddr_m[0] & byp_hword_m)
    rjust2_sel_sbyte2 <= (~rjust2_sel_sbyte6)
    rjust2_sel_sbyte6 <= (byp_baddr_m[0] & byp_word_m)
    rjust3_sel_sbyte3 <= (~rjust3_sel_sbyte7)
    rjust3_sel_sbyte7 <= (byp_baddr_m[0] & byp_word_m)
    _merge0_sel_byte0_m_73 = (((rjust0_sel_sbyte0 & swap0_sel_byte0) | (rjust0_sel_sbyte1 & swap1_sel_byte0)) | (rjust0_sel_sbyte3 & swap3_sel_byte0))
    merge0_sel_byte0_m <= (_merge0_sel_byte0_m_73 | (rjust0_sel_sbyte7 & swap7_sel_byte0))
    _merge0_sel_byte1_m_74 = (((rjust0_sel_sbyte0 & swap0_sel_byte1) | (rjust0_sel_sbyte1 & swap1_sel_byte1)) | (rjust0_sel_sbyte2 & swap2_sel_byte1))
    merge0_sel_byte1_m <= (_merge0_sel_byte1_m_74 | (rjust0_sel_sbyte6 & swap6_sel_byte1))
    _merge0_sel_byte2_m_75 = (((rjust0_sel_sbyte1 & swap1_sel_byte2) | (rjust0_sel_sbyte2 & swap2_sel_byte2)) | (rjust0_sel_sbyte3 & swap3_sel_byte2))
    merge0_sel_byte2_m <= (_merge0_sel_byte2_m_75 | (rjust0_sel_sbyte5 & swap5_sel_byte2))
    _merge0_sel_byte3_m_76 = (((rjust0_sel_sbyte0 & swap0_sel_byte3) | (rjust0_sel_sbyte2 & swap2_sel_byte3)) | (rjust0_sel_sbyte3 & swap3_sel_byte3))
    merge0_sel_byte3_m <= (_merge0_sel_byte3_m_76 | (rjust0_sel_sbyte4 & swap4_sel_byte3))
    merge0_sel_byte3_default_m <= (~((merge0_sel_byte0_m | merge0_sel_byte1_m) | merge0_sel_byte2_m))
    _merge0_sel_byte4_m_77 = (((rjust0_sel_sbyte3 & swap3_sel_byte4) | (rjust0_sel_sbyte4 & swap4_sel_byte4)) | (rjust0_sel_sbyte5 & swap5_sel_byte4))
    merge0_sel_byte4_m <= (_merge0_sel_byte4_m_77 | (rjust0_sel_sbyte7 & swap7_sel_byte4))
    _merge0_sel_byte5_m_78 = (((rjust0_sel_sbyte2 & swap2_sel_byte5) | (rjust0_sel_sbyte4 & swap4_sel_byte5)) | (rjust0_sel_sbyte5 & swap5_sel_byte5))
    merge0_sel_byte5_m <= (_merge0_sel_byte5_m_78 | (rjust0_sel_sbyte6 & swap6_sel_byte5))
    _merge0_sel_byte6_m_79 = (((rjust0_sel_sbyte1 & swap1_sel_byte6) | (rjust0_sel_sbyte5 & swap5_sel_byte6)) | (rjust0_sel_sbyte6 & swap6_sel_byte6))
    merge0_sel_byte6_m <= (_merge0_sel_byte6_m_79 | (rjust0_sel_sbyte7 & swap7_sel_byte6))
    merge0_sel_byte7_default_m <= (~((merge0_sel_byte4_m | merge0_sel_byte5_m) | merge0_sel_byte6_m))
    merge0_sel_byte_1h_m <= (((merge0_sel_byte0_m | merge0_sel_byte1_m) | merge0_sel_byte2_m) | merge0_sel_byte3_m)
    merge1_sel_byte0_m <= (((rjust1_sel_sbyte1 & swap1_sel_byte0) | (rjust1_sel_sbyte3 & swap3_sel_byte0)) | (rjust1_sel_sbyte7 & swap7_sel_byte0))
    merge1_sel_byte1_m <= (rjust1_sel_sbyte1 & swap1_sel_byte1)
    merge1_sel_byte2_m <= (((rjust1_sel_sbyte1 & swap1_sel_byte2) | (rjust1_sel_sbyte3 & swap3_sel_byte2)) | (rjust1_sel_sbyte5 & swap5_sel_byte2))
    merge1_sel_byte3_m <= (rjust1_sel_sbyte3 & swap3_sel_byte3)
    merge1_sel_byte3_default_m <= (~((merge1_sel_byte0_m | merge1_sel_byte1_m) | merge1_sel_byte2_m))
    merge1_sel_byte4_m <= (((rjust1_sel_sbyte3 & swap3_sel_byte4) | (rjust1_sel_sbyte5 & swap5_sel_byte4)) | (rjust1_sel_sbyte7 & swap7_sel_byte4))
    merge1_sel_byte5_m <= (rjust1_sel_sbyte5 & swap5_sel_byte5)
    merge1_sel_byte6_m <= (((rjust1_sel_sbyte1 & swap1_sel_byte6) | (rjust1_sel_sbyte5 & swap5_sel_byte6)) | (rjust1_sel_sbyte7 & swap7_sel_byte6))
    merge1_sel_byte7_m <= (rjust1_sel_sbyte7 & swap7_sel_byte7)
    merge1_sel_byte7_default_m <= (~((merge1_sel_byte4_m | merge1_sel_byte5_m) | merge1_sel_byte6_m))
    merge1_sel_byte_1h_m <= ((~byp_byte_m) & (((merge1_sel_byte0_m | merge1_sel_byte1_m) | merge1_sel_byte2_m) | merge1_sel_byte3_m))
    merge1_sel_byte_2h_m <= ((~byp_byte_m) & (((merge1_sel_byte4_m | merge1_sel_byte5_m) | merge1_sel_byte6_m) | merge1_sel_byte7_m))
    merge2_sel_byte1_m <= ((rjust2_sel_sbyte2 & swap2_sel_byte1) | (rjust2_sel_sbyte6 & swap6_sel_byte1))
    merge2_sel_byte2_m <= (rjust2_sel_sbyte2 & swap2_sel_byte2)
    merge2_sel_byte5_m <= ((rjust2_sel_sbyte2 & swap2_sel_byte5) | (rjust2_sel_sbyte6 & swap6_sel_byte5))
    merge2_sel_byte6_m <= (rjust2_sel_sbyte6 & swap6_sel_byte6)
    merge2_sel_byte6_default_m <= (~((merge2_sel_byte1_m | merge2_sel_byte2_m) | merge2_sel_byte5_m))
    merge2_sel_byte_m <= (((~byp_byte_m) & (~byp_hword_m)) & (((merge2_sel_byte1_m | merge2_sel_byte2_m) | merge2_sel_byte5_m) | merge2_sel_byte6_m))
    merge3_sel_byte0_m <= ((rjust3_sel_sbyte3 & swap3_sel_byte0) | (rjust3_sel_sbyte7 & swap7_sel_byte0))
    merge3_sel_byte3_m <= (rjust3_sel_sbyte3 & swap3_sel_byte3)
    merge3_sel_byte4_m <= ((rjust3_sel_sbyte3 & swap3_sel_byte4) | (rjust3_sel_sbyte7 & swap7_sel_byte4))
    merge3_sel_byte7_m <= (rjust3_sel_sbyte7 & swap7_sel_byte7)
    merge3_sel_byte7_default_m <= (~((merge3_sel_byte0_m | merge3_sel_byte3_m) | merge3_sel_byte4_m))
    merge3_sel_byte_m <= (((~byp_byte_m) & (~byp_hword_m)) & (((merge3_sel_byte0_m | merge3_sel_byte3_m) | merge3_sel_byte4_m) | merge3_sel_byte7_m))
    merge4_sel_byte3_m <= (byp_dword_m & swap4_sel_byte3)
    merge4_sel_byte4_m <= (byp_dword_m & swap4_sel_byte4)
    merge5_sel_byte2_m <= (byp_dword_m & swap5_sel_byte2)
    merge5_sel_byte5_m <= (byp_dword_m & swap5_sel_byte5)
    merge6_sel_byte1_m <= (byp_dword_m & swap6_sel_byte1)
    merge6_sel_byte6_m <= (byp_dword_m & swap6_sel_byte6)
    merge7_sel_byte0_m <= (byp_dword_m & swap7_sel_byte0)
    merge7_sel_byte7_m <= (byp_dword_m & swap7_sel_byte7)
    casa_wd_g <= (casa_g & byp_word_g)
    casa_dwd_g <= (casa_g & (~byp_word_g))
    lsu_ffu_blk_asi_e <= (blk_asi_e & alt_space_e)
    lsu_quad_asi_e <= quad_asi_e
    lsu_blk_asi_m <= blk_asi_m
    pa_wtchpt_unimp_m <= (dmmu_asi58_m & (lsu_ldst_va_b7_b0_m == lit(64, width: 8)))
    d_tsb_unimp_m <= (dmmu_asi58_m & (lsu_ldst_va_b7_b0_m == lit(40, width: 8)))
    pctxt_unimp_m <= (dmmu_asi58_m & (lsu_ldst_va_b7_b0_m == lit(8, width: 8)))
    sctxt_unimp_m <= (dmmu_asi58_m & (lsu_ldst_va_b7_b0_m == lit(16, width: 8)))
    i_tsb_unimp_m <= (immu_asi50_m & (lsu_ldst_va_b7_b0_m == lit(40, width: 8)))
    unimp_m <= ((((pa_wtchpt_unimp_m | d_tsb_unimp_m) | i_tsb_unimp_m) | pctxt_unimp_m) | sctxt_unimp_m)
    unimp_asi_m <= (unimp_asi_tmp | unimp_m)
    recognized_asi_m <= (recognized_asi_tmp | unimp_m)
    ncache_asild_rq_g <= (dcache_byp_asi_g & altspace_ldst_g)
    stdbl_m <= ldst_dbl_m
    bendian_g <= (~l1hit_lendian_g)
    swap_sel_default_g <= (~((st_hw_le_g | st_w_or_dbl_le_g) | st_x_le_g))
    swap_sel_default_byte_7_2_g <= (~(st_w_or_dbl_le_g | st_x_le_g))
    st_hw_le_g <= (((st_sz_hw_g & (~bendian_g)) & ((~stdbl_g) | fp_ldst_g)) & st_inst_vld_unflushed)
    st_w_or_dbl_le_g <= (((st_sz_w_g | (stdbl_g & (~fp_ldst_g))) & (~bendian_g)) & st_inst_vld_unflushed)
    st_x_le_g <= (((st_sz_dw_g & ((~stdbl_g) | fp_ldst_g)) & (~bendian_g)) & st_inst_vld_unflushed)
    blkst_m <= (blkst_m_tmp & (~((st_inst_vld_m | flsh_inst_m) | ld_inst_vld_m)))
    lsu_blk_st_m <= blkst_m
    lsu_swap_sel_default_g <= (mux(blkst_g, bst_swap_sel_default_g, swap_sel_default_g) | rst_tri_en)
    lsu_swap_sel_default_byte_7_2_g <= (mux(blkst_g, bst_swap_sel_default_byte_7_2_g, swap_sel_default_byte_7_2_g) | rst_tri_en)
    lsu_st_hw_le_g <= (mux(blkst_g, bst_st_hw_le_g, st_hw_le_g) & (~rst_tri_en))
    lsu_st_w_or_dbl_le_g <= (mux(blkst_g, bst_st_w_or_dbl_le_g, st_w_or_dbl_le_g) & (~rst_tri_en))
    lsu_st_x_le_g <= (mux(blkst_g, bst_st_x_le_g, st_x_le_g) & (~rst_tri_en))
    snap_blk_st_m <= (((st_inst_vld_m & blk_asi_m) & lsu_alt_space_m) & fp_ldst_m)
    lsu_snap_blk_st_m <= snap_blk_st_m
    snap_blk_st_local_m <= (snap_blk_st_m & ifu_tlu_inst_vld_m)
    pref_acknt_mx_incr_sel <= lsu_pcx_pref_issue
    _pref_ackcnt_mx_incr_80 = (mux(pref_acknt_mx_incr_sel[0], pref_ackcnt0, lit(0, width: 4)) | mux(pref_acknt_mx_incr_sel[1], pref_ackcnt1, lit(0, width: 4)))
    pref_ackcnt_mx_incr <= ((_pref_ackcnt_mx_incr_80 | mux(pref_acknt_mx_incr_sel[2], pref_ackcnt2, lit(0, width: 4))) | mux(pref_acknt_mx_incr_sel[3], pref_ackcnt3, lit(0, width: 4)))
    dcfill_active_e <= (lsu_dfq_ld_vld & (~memref_e))
    dfq_thread0 <= dfill_thread0
    dfq_thread1 <= dfill_thread1
    dfq_thread2 <= dfill_thread2
    dfq_thread3 <= dfill_thread3
    pref_acknt_mx_decr_sel <= lsu_cpx_pref_ack
    _pref_ackcnt_mx_decr_81 = (mux(pref_acknt_mx_decr_sel[0], pref_ackcnt0, lit(0, width: 4)) | mux(pref_acknt_mx_decr_sel[1], pref_ackcnt1, lit(0, width: 4)))
    pref_ackcnt_mx_decr <= ((_pref_ackcnt_mx_decr_81 | mux(pref_acknt_mx_decr_sel[2], pref_ackcnt2, lit(0, width: 4))) | mux(pref_acknt_mx_decr_sel[3], pref_ackcnt3, lit(0, width: 4)))
    pref_ackcnt_incr <= (pref_ackcnt_mx_incr + lit(1, width: 4)).resize(4)
    pref_ackcnt_decr <= (pref_ackcnt_mx_decr - lit(1, width: 4))
    pref_ackcnt0_din <= mux(lsu_cpx_pref_ack_0_0, pref_ackcnt_decr, pref_ackcnt_incr)
    pref_ackcnt1_din <= mux(lsu_cpx_pref_ack_1_1, pref_ackcnt_decr, pref_ackcnt_incr)
    pref_ackcnt2_din <= mux(lsu_cpx_pref_ack_2_2, pref_ackcnt_decr, pref_ackcnt_incr)
    pref_ackcnt3_din <= mux(lsu_cpx_pref_ack_3_3, pref_ackcnt_decr, pref_ackcnt_incr)
    lsu_no_spc_pref <= no_spc_pref
    lsu_bist_e <= (lsu_bist_wvld_e | lsu_bist_rvld_e)
    lmq_ld_addr_b3 <= lmq_pcx_pkt_addr[3]
    _dcache_fill_addr_e_82 = ((lsu_bist_wvld_e | lsu_bist_rvld_e).replicate(11) & cat(mbist_dcache_index, mbist_dcache_word, lit(0, width: 3)))
    _dcache_fill_addr_e_83 = ((lsu_dc_iob_access_e.replicate(11) & cat(dcache_iob_addr_e, lit(0, width: 3))) | _dcache_fill_addr_e_82)
    _dcache_fill_addr_e_84 = ((_dcache_fill_addr_e_83 | (lsu_diagnstc_wr_src_sel_e.replicate(11) & lsu_diagnstc_wr_addr_e)) | (lsu_dfq_st_vld.replicate(11) & st_dcfill_addr))
    dcache_fill_addr_e <= (_dcache_fill_addr_e_84 | (lsu_dfq_ld_vld.replicate(11) & cat(lmq_pcx_pkt_addr_minbf, lmq_pcx_pkt_addr[3..0])))
    lsu_dcache_fill_addr_e <= dcache_fill_addr_e[10..3]
    dcache_fill_addr_e_tmp <= dcache_fill_addr_e[10..4]
    dcache_wr_addr_e <= dcache_fill_addr_e[2..0]
    _waddr_enc_85 = ((lsu_dc_iob_access_e.replicate(4) & cat(dcache_iob_addr_e[0], lit(0, width: 3))) | (lsu_bist_e.replicate(4) & cat(mbist_dcache_word, lit(0, width: 3))))
    waddr_enc <= ((_waddr_enc_85 | (lsu_diagnstc_wr_src_sel_e.replicate(4) & lsu_diagnstc_wr_addr_e[3..0])) | (lsu_dfq_st_vld.replicate(4) & st_dcfill_addr[3..0]))
    bist_way_enc_e <= mux(lsu_dc_iob_access_e, lsu_dcache_iob_way_e, mbist_dcache_way)
    lsu_bist_rsel_way_e <= bist_way_e
    _lmq_l2fill_fp_din_86 = (((dfq_byp_thrd_sel_0_0 & lmq0_l2fill_fpld) | (dfq_byp_thrd_sel_1_1 & lmq1_l2fill_fpld)) | (dfq_byp_thrd_sel_2_2 & lmq2_l2fill_fpld))
    lmq_l2fill_fp_din <= (_lmq_l2fill_fp_din_86 | (dfq_byp_thrd_sel_3_3 & lmq3_l2fill_fpld))
    _lmq_ncache_ld_din_87 = (((dfq_byp_thrd_sel_0_0 & lmq0_ncache_ld) | (dfq_byp_thrd_sel_1_1 & lmq1_ncache_ld)) | (dfq_byp_thrd_sel_2_2 & lmq2_ncache_ld))
    lmq_ncache_ld_din <= (_lmq_ncache_ld_din_87 | (dfq_byp_thrd_sel_3_3 & lmq3_ncache_ld))
    _dcache_fill_way_enc_e_88 = ((lsu_dc_iob_access_e.replicate(2) & lsu_dcache_iob_way_e) | (lsu_bist_e.replicate(2) & bist_way_enc_e))
    _dcache_fill_way_enc_e_89 = ((_dcache_fill_way_enc_e_88 | (lsu_diagnstc_wr_src_sel_e.replicate(2) & lsu_diagnstc_wr_way_e)) | (lsu_dfq_st_vld.replicate(2) & lsu_st_way_e))
    dcache_fill_way_enc_e <= (_dcache_fill_way_enc_e_89 | (lsu_dfq_ld_vld.replicate(2) & lmq_ldfill_way))
    other_flush_pipe_w <= (tlu_early_flush_pipe2_w | (lsu_ttype_vld_m2 & lsu_inst_vld_w))
    dctl_flush_pipe_w <= (other_flush_pipe_w | ifu_lsu_flush_w)
    dctl_early_flush_w <= ((lsu_local_early_flush_g | tlu_early_flush_pipe2_w) | ifu_lsu_flush_w)
    dcfill_size_mx_sel_e <= (lsu_dc_iob_access_e | lsu_diagnstc_wr_src_sel_e)
    _byp_misc_addr_e_90 = (mux(lmq_byp_misc_sel_e_0_0, lmq0_pcx_pkt_addr[2..0], lit(0, width: 3)) | mux(lmq_byp_misc_sel_e_1_1, lmq1_pcx_pkt_addr[2..0], lit(0, width: 3)))
    byp_misc_addr_e <= ((_byp_misc_addr_e_90 | mux(lmq_byp_misc_sel_e_2_2, lmq2_pcx_pkt_addr[2..0], lit(0, width: 3))) | mux(lmq_byp_misc_sel_e_3_3, lmq3_pcx_pkt_addr[2..0], lit(0, width: 3)))
    _byp_misc_sz_e_91 = (mux(lmq_byp_misc_sel_e_0_0, lmq0_byp_misc_sz, lit(0, width: 2)) | mux(lmq_byp_misc_sel_e_1_1, lmq1_byp_misc_sz, lit(0, width: 2)))
    byp_misc_sz_e <= ((_byp_misc_sz_e_91 | mux(lmq_byp_misc_sel_e_2_2, lmq2_byp_misc_sz, lit(0, width: 2))) | mux(lmq_byp_misc_sel_e_3_3, lmq3_byp_misc_sz, lit(0, width: 2)))
    rstff_si <= lit(0, width: 1)
    mbist_stge_din <= cat(mbist_dcache_write, mbist_dcache_read)
    lsu_bist_rvld_e <= mbist_stge_q[0]
    lsu_bist_wvld_e <= mbist_stge_q[1]
    mbist_stge_si <= lit(0, width: 2)
    stge_ad_e_si <= lit(0, width: 1)
    stg_d1_din <= cat(sscan_data_14, sscan_data_13)
    lsu_sscan_data <= stg_d1_q
    stg_d1_si <= lit(0, width: 2)
    stgw_ivld_si <= lit(0, width: 1)
    ifu_tlu_flush_stgw_din <= cat(ifu_tlu_flush_m, ifu_tlu_flush_m, ifu_tlu_flush_m, ifu_tlu_flush_m)
    ifu_tlu_flush_fd3_w_q <= ifu_tlu_flush_stgw_q[0]
    ifu_tlu_flush_fd2_w_q <= ifu_tlu_flush_stgw_q[1]
    ifu_tlu_flush_fd_w_q <= ifu_tlu_flush_stgw_q[2]
    ifu_lsu_flush_w <= ifu_tlu_flush_stgw_q[3]
    ifu_tlu_flush_stgw_si <= lit(0, width: 4)
    aspace_e_si <= lit(0, width: 1)
    aspace_stgm_din <= cat(altspace_ldst_e, non_altspace_ldst_e)
    non_altspace_ldst_m <= aspace_stgm_q[0]
    altspace_ldst_m <= aspace_stgm_q[1]
    aspace_stgm_si <= lit(0, width: 2)
    aspace_stgg_din <= cat(altspace_ldst_m, non_altspace_ldst_m)
    non_altspace_ldst_g <= aspace_stgg_q[0]
    altspace_ldst_g <= aspace_stgg_q[1]
    aspace_stgg_si <= lit(0, width: 2)
    tl_zero_d1 <= tlz_stgd1_q
    tlz_stgd1_si <= lit(0, width: 4)
    trap_level_zero_mux_in0 <= tl_zero_d1[0]
    trap_level_zero_mux_in1 <= tl_zero_d1[1]
    trap_level_zero_mux_in2 <= tl_zero_d1[2]
    trap_level_zero_mux_in3 <= tl_zero_d1[3]
    ttlz_stgm_si <= lit(0, width: 1)
    pstate_am <= psam_stgd1_q
    psam_stgd1_si <= lit(0, width: 4)
    pstate_am_mux_in0 <= (~pstate_am[0])
    pstate_am_mux_in1 <= (~pstate_am[1])
    pstate_am_mux_in2 <= (~pstate_am[2])
    pstate_am_mux_in3 <= (~pstate_am[3])
    twr_stgd1_si <= lit(0, width: 1)
    tlbop_stgd1_din <= cat(
      local_dtlb_wr_vld_g, tlu_dtlb_tag_rd_g, tlu_dtlb_data_rd_g, tlu_dtlb_dmp_vld_g,
      tlu_dtlb_invalidate_all_g
    )
    dtlb_inv_all_d1 <= tlbop_stgd1_q[0]
    dtlb_dmp_vld_d1 <= tlbop_stgd1_q[1]
    dtlb_data_rd_d1 <= tlbop_stgd1_q[2]
    dtlb_tag_rd_d1 <= tlbop_stgd1_q[3]
    dtlb_wr_vld_d1 <= tlbop_stgd1_q[4]
    tlbop_stgd1_si <= lit(0, width: 5)
    tlbinit_stgd1_si <= lit(0, width: 1)
    tlbinit_stgd2_din <= (tlbop_init_d1 & ldst_in_pipe)
    tlbinit_stgd2_si <= lit(0, width: 1)
    tlbinit_stgd3_din <= (tlbop_init_d2 & ldst_in_pipe)
    tlbinit_stgd3_si <= lit(0, width: 1)
    tlbinit_stgd4_din <= (tlbop_init_d3 & ldst_in_pipe)
    tlbinit_stgd4_si <= lit(0, width: 1)
    tlbinit_stgd5_din <= (tlbop_init_d4 & ldst_in_pipe)
    tlbinit_stgd5_si <= lit(0, width: 1)
    dn_stgd1_din <= cat(dtlb_done, lsu_dtlb_tag_rd_e, lsu_dtlb_data_rd_e)
    data_rd_vld_m <= dn_stgd1_q[0]
    tag_rd_vld_m <= dn_stgd1_q[1]
    dtlb_done_d1 <= dn_stgd1_q[2]
    dn_stgd1_si <= lit(0, width: 3)
    dinv_stgd1_si <= lit(0, width: 1)
    dn_stgd2_din <= cat(dtlb_done_d1, tag_rd_vld_m, data_rd_vld_m)
    data_rd_vld_g <= dn_stgd2_q[0]
    tag_rd_vld_g <= dn_stgd2_q[1]
    dtlb_done_d2 <= dn_stgd2_q[2]
    dn_stgd2_si <= lit(0, width: 3)
    stctl_stg_e_din <= cat(ifu_tlu_sraddr_d, ifu_tlu_wsr_inst_d)
    lsu_wsr_inst_e <= stctl_stg_e_q[0]
    lsu_sraddr_e <= stctl_stg_e_q[7..1]
    stctl_stg_e_si <= lit(0, width: 8)
    stctl_stg_m_din <= cat(asi_state_wr_en_e, alt_space_e)
    lsu_alt_space_m <= stctl_stg_m_q[0]
    asi_state_wr_en_m <= stctl_stg_m_q[1]
    stctl_stg_m_si <= lit(0, width: 2)
    stctl_stg_w_din <= cat(asi_state_wr_en_m, lsu_alt_space_m)
    lsu_alt_space_g <= stctl_stg_w_q[0]
    asi_state_wr_en <= stctl_stg_w_q[1]
    stctl_stg_w_si <= lit(0, width: 2)
    asi_stgw_din <= cat(tlu_lsu_asi_update_m, tlu_lsu_tid_m)
    tlu_lsu_tid_g <= asi_stgw_q[1..0]
    tlu_lsu_asi_update_g <= asi_stgw_q[2]
    asi_stgw_si <= lit(0, width: 3)
    stai_stgm_din <= cat(sta_internal_e, lda_internal_e)
    lda_internal_m <= stai_stgm_q[0]
    sta_internal_m <= stai_stgm_q[1]
    stai_stgm_si <= lit(0, width: 2)
    stai_stgg_din <= cat(stxa_internal_m, lda_internal_m)
    ldxa_internal <= stai_stgg_q[0]
    stxa_internal <= stai_stgg_q[1]
    stai_stgg_si <= lit(0, width: 2)
    lsu_asi_state <= asistate_stgg_q
    asistate_stgg_si <= lit(0, width: 8)
    dbyp_stgm_din <= cat(dtlb_bypass_e, lsu_dcache_enable)
    dcache_enable_m <= dbyp_stgm_q[0]
    dtlb_bypass_m <= dbyp_stgm_q[1]
    dbyp_stgm_si <= lit(0, width: 2)
    dbyp_stgg_din <= cat(dtlb_bypass_m, dcache_enable_m)
    dcache_enable_g <= dbyp_stgg_q[0]
    lsu_dtlb_bypass_g <= dbyp_stgg_q[1]
    dbyp_stgg_si <= lit(0, width: 2)
    self.UZsize_ctl_reg0_b0_a <= lsu_ctl_reg0[0]
    self.UZsize_ctl_reg0_b2_a <= lsu_ctl_reg0[2]
    self.UZsize_ctl_reg1_b0_a <= lsu_ctl_reg1[0]
    self.UZsize_ctl_reg1_b2_a <= lsu_ctl_reg1[2]
    self.UZsize_ctl_reg2_b0_a <= lsu_ctl_reg2[0]
    self.UZsize_ctl_reg2_b2_a <= lsu_ctl_reg2[2]
    self.UZsize_ctl_reg3_b0_a <= lsu_ctl_reg3[0]
    self.UZsize_ctl_reg3_b2_a <= lsu_ctl_reg3[2]
    iobvld_stg_si <= lit(0, width: 1)
    dcrw_stge_din <= cat(dcache_iob_wr, dcache_iob_rd)
    dcache_iob_rd_e <= dcrw_stge_q[0]
    dcache_iob_wr_e <= dcrw_stge_q[1]
    dcrw_stge_si <= lit(0, width: 2)
    bist_tap_wr_en <= bstrw_stge_q
    bstrw_stge_si <= lit(0, width: 1)
    mrgn_tap_wr_en <= mrgnrw_stge_q
    mrgnrw_stge_si <= lit(0, width: 1)
    dftrw_stge_din <= cat(
      dfture_tap_rd_default, cat(dfture_tap_rd_2_2, dfture_tap_rd_1_1, dfture_tap_rd_0_0),
      dfture_tap_wr
    )
    dfture_tap_wr_en <= dftrw_stge_q[3..0]
    dfture_tap_rd_d1 <= dftrw_stge_q[7..4]
    dftrw_stge_si <= lit(0, width: 8)
    bistdcd_stw_din <= cat(bistctl_va_vld_m, bistctl_state_en_m)
    bistctl_state_en <= bistdcd_stw_q[0]
    bistctl_va_vld <= bistdcd_stw_q[1]
    bistdcd_stw_si <= lit(0, width: 2)
    mrgndcd_stw_din <= cat(mrgnctl_va_vld_m, mrgnctl_state_en_m)
    mrgnctl_state_en <= mrgndcd_stw_q[0]
    mrgnctl_va_vld <= mrgndcd_stw_q[1]
    mrgndcd_stw_si <= lit(0, width: 2)
    ldiagdcd_stw_din <= cat(ldiagctl_va_vld_m, ldiagctl_state_en_m)
    ldiagctl_state_en <= ldiagdcd_stw_q[0]
    ldiagctl_va_vld <= ldiagdcd_stw_q[1]
    ldiagdcd_stw_si <= lit(0, width: 2)
    lldxa_stw2_si <= lit(0, width: 1)
    tlbrd_stw3_din <= cat(ldxa_tlbrd3_w2, ldxa_tlbrd2_w2, ldxa_tlbrd1_w2, ldxa_tlbrd0_w2)
    ldxa_tlbrd0_w3 <= tlbrd_stw3_q[0]
    ldxa_tlbrd1_w3 <= tlbrd_stw3_q[1]
    ldxa_tlbrd2_w3 <= tlbrd_stw3_q[2]
    ldxa_tlbrd3_w3 <= tlbrd_stw3_q[3]
    tlbrd_stw3_si <= lit(0, width: 4)
    lsu_asi_illgl_va_cmplt_w2 <= lsuillgl_stgw2_q
    lsuillgl_stgw2_si <= lit(0, width: 4)
    dtag_rsel_hold <= dtag_hold_q
    dtag_hold_si <= lit(0, width: 4)
    stg_m_din <= cat(ld_inst_vld_e, st_inst_vld_e, ldst_sz_e, ifu_lsu_rd_e, ifu_lsu_ldst_fp_e)
    fp_ldst_m <= stg_m_q[0]
    ld_rd_m <= stg_m_q[5..1]
    ldst_sz_m <= stg_m_q[7..6]
    st_inst_vld_m <= stg_m_q[8]
    ld_inst_vld_m <= stg_m_q[9]
    stg_m_si <= lit(0, width: 10)
    dcache_arry_data_sel_stgm_si <= lit(0, width: 1)
    stg_g_din <= cat(ld_inst_vld_m, st_inst_vld_m, ldst_sz_m, ld_rd_m, fp_ldst_m)
    fp_ldst_g <= stg_g_q[0]
    ld_rd_g <= stg_g_q[5..1]
    ldst_sz_g <= stg_g_q[7..6]
    st_inst_vld_unflushed <= stg_g_q[8]
    ld_inst_vld_unflushed <= stg_g_q[9]
    stg_g_si <= lit(0, width: 10)
    stgcmiss_g_si <= lit(0, width: 1)
    lsu_nceen_d1 <= nceen_stg_q
    nceen_stg_si <= lit(0, width: 4)
    stgg_een_si <= lit(0, width: 1)
    stgw2_perr_si <= lit(0, width: 1)
    stgw3_perr_si <= lit(0, width: 1)
    stgm_prf_si <= lit(0, width: 1)
    stgg_prf_si <= lit(0, width: 1)
    dfill_vld_stgg_si <= lit(0, width: 1)
    lderr_stgm_din <= cat(lsu_cpx_pkt_ld_err, bld_cnt_max_m)
    bld_cnt_max_g <= lderr_stgm_q[0]
    cpx_ld_err_m <= lderr_stgm_q[2..1]
    lderr_stgm_si <= lit(0, width: 3)
    bld_err <= blderr_ff_q
    blderr_ff_si <= lit(0, width: 2)
    bldh_stgg_si <= lit(0, width: 1)
    bldsq_stgw2_din <= cat(bld_squash_err_g, bld_unc_err_pend_g, bld_corr_err_pend_g)
    bld_corr_err_pend_w2 <= bldsq_stgw2_q[0]
    bld_unc_err_pend_w2 <= bldsq_stgw2_q[1]
    bld_squash_err_w2 <= bldsq_stgw2_q[2]
    bldsq_stgw2_si <= lit(0, width: 3)
    stbchit_stg_din <= cat(stb_cam_hit, fld_vld_sync_no_camhit, fld_vld_async)
    fld_vld_async_w2 <= stbchit_stg_q[0]
    fld_vld_sync_no_camhit_w2 <= stbchit_stg_q[1]
    stb_cam_hit_w2 <= stbchit_stg_q[2]
    stbchit_stg_si <= lit(0, width: 3)
    dfq_tid_m <= dtid_stgm_q
    dtid_stgm_si <= lit(0, width: 2)
    dfq_tid_g <= dtid_stgg_q
    dtid_stgg_si <= lit(0, width: 2)
    self.UZsize_dva_snp_addr_e_bf_b4_a <= dva_snp_addr_e[4]
    self.UZsize_dva_snp_addr_e_bf_b3_a <= dva_snp_addr_e[3]
    self.UZsize_dva_snp_addr_e_bf_b2_a <= dva_snp_addr_e[2]
    self.UZsize_dva_snp_addr_e_bf_b1_a <= dva_snp_addr_e[1]
    self.UZsize_dva_snp_addr_e_bf_b0_a <= dva_snp_addr_e[0]
    pref_tlbmiss_cmplt_d1 <= pfcmpl_stgd1_q
    pfcmpl_stgd1_si <= lit(0, width: 4)
    pref_tlbmiss_cmplt_d2 <= pfcmpl_stgd2_q
    pfcmpl_stgd2_si <= lit(0, width: 4)
    ldstcmplt_d1_din <= cat(ldst_cmplt_late_3, ldst_cmplt_late_2, ldst_cmplt_late_1, ldst_cmplt_late_0)
    ldst_cmplt_late_0_d1 <= ldstcmplt_d1_q[0]
    ldst_cmplt_late_1_d1 <= ldstcmplt_d1_q[1]
    ldst_cmplt_late_2_d1 <= ldstcmplt_d1_q[2]
    ldst_cmplt_late_3_d1 <= ldstcmplt_d1_q[3]
    ldstcmplt_d1_si <= lit(0, width: 4)
    ldaswo_stgg_din <= cat(ldxa_internal_swo_m, asi_internal_ld_m)
    asi_internal_ld_g <= ldaswo_stgg_q[0]
    ldxa_internal_swo_g <= ldaswo_stgg_q[1]
    ldaswo_stgg_si <= lit(0, width: 2)
    lsu_ifu_dc_parity_error_stgw2_si <= lit(0, width: 1)
    ld_inst_vld_no_flush_stgw2_si <= lit(0, width: 1)
    exuldstmiss_stgw2_si <= lit(0, width: 1)
    strm_stgg_si <= lit(0, width: 1)
    dtlbw_stgd1_si <= lit(0, width: 1)
    dtlbw_stgd2_si <= lit(0, width: 1)
    dtlbw_stgd3_si <= lit(0, width: 1)
    dtlbw_stgd4_si <= lit(0, width: 1)
    stxastall_stgd1_din <= cat(stxa_stall_wr_cmplt3, stxa_stall_wr_cmplt2, stxa_stall_wr_cmplt1, stxa_stall_wr_cmplt0)
    stxa_stall_wr_cmplt0_d1 <= stxastall_stgd1_q[0]
    stxa_stall_wr_cmplt1_d1 <= stxastall_stgd1_q[1]
    stxa_stall_wr_cmplt2_d1 <= stxastall_stgd1_q[2]
    stxa_stall_wr_cmplt3_d1 <= stxastall_stgd1_q[3]
    stxastall_stgd1_si <= lit(0, width: 4)
    tlbac_stgm_din <= cat(tlb_access_en0_e, tlb_access_en1_e, tlb_access_en2_e, tlb_access_en3_e)
    tlb_access_en3_tmp <= tlbac_stgm_q[0]
    tlb_access_en2_tmp <= tlbac_stgm_q[1]
    tlb_access_en1_tmp <= tlbac_stgm_q[2]
    tlb_access_en0_tmp <= tlbac_stgm_q[3]
    tlbac_stgm_si <= lit(0, width: 4)
    tlbac_stgw_din <= cat(tlb_access_en0_m, tlb_access_en1_m, tlb_access_en2_m, tlb_access_en3_m)
    tlb_access_en3_unflushed <= tlbac_stgw_q[0]
    tlb_access_en2_unflushed <= tlbac_stgw_q[1]
    tlb_access_en1_unflushed <= tlbac_stgw_q[2]
    tlb_access_en0_unflushed <= tlbac_stgw_q[3]
    tlbac_stgw_si <= lit(0, width: 4)
    asiv_thrd0_din <= cat(ld_inst_vld_g, st_inst_vld_g)
    tlb_st_inst0 <= asiv_thrd0_q[0]
    tlb_ld_inst0 <= asiv_thrd0_q[1]
    asiv_thrd0_si <= lit(0, width: 2)
    asiv_thrd0_sec_din <= cat(dc_diagnstc_asi_g, dtagv_diagnstc_asi_g, ifu_nontlb_asi_g)
    ifu_nontlb0_asi <= asiv_thrd0_sec_q[0]
    dtagv0_diagnstc_asi <= asiv_thrd0_sec_q[1]
    dc0_diagnstc_asi <= asiv_thrd0_sec_q[2]
    asiv_thrd0_sec_si <= lit(0, width: 3)
    asiv_thrd1_din <= cat(ld_inst_vld_g, st_inst_vld_g)
    tlb_st_inst1 <= asiv_thrd1_q[0]
    tlb_ld_inst1 <= asiv_thrd1_q[1]
    asiv_thrd1_si <= lit(0, width: 2)
    asiv_thrd1_sec_din <= cat(dc_diagnstc_asi_g, dtagv_diagnstc_asi_g, ifu_nontlb_asi_g)
    ifu_nontlb1_asi <= asiv_thrd1_sec_q[0]
    dtagv1_diagnstc_asi <= asiv_thrd1_sec_q[1]
    dc1_diagnstc_asi <= asiv_thrd1_sec_q[2]
    asiv_thrd1_sec_si <= lit(0, width: 3)
    asiv_thrd2_din <= cat(ld_inst_vld_g, st_inst_vld_g)
    tlb_st_inst2 <= asiv_thrd2_q[0]
    tlb_ld_inst2 <= asiv_thrd2_q[1]
    asiv_thrd2_si <= lit(0, width: 2)
    asiv_thrd2_sec_din <= cat(dc_diagnstc_asi_g, dtagv_diagnstc_asi_g, ifu_nontlb_asi_g)
    ifu_nontlb2_asi <= asiv_thrd2_sec_q[0]
    dtagv2_diagnstc_asi <= asiv_thrd2_sec_q[1]
    dc2_diagnstc_asi <= asiv_thrd2_sec_q[2]
    asiv_thrd2_sec_si <= lit(0, width: 3)
    asiv_thrd3_din <= cat(ld_inst_vld_g, st_inst_vld_g)
    tlb_st_inst3 <= asiv_thrd3_q[0]
    tlb_ld_inst3 <= asiv_thrd3_q[1]
    asiv_thrd3_si <= lit(0, width: 2)
    asiv_thrd3_sec_din <= cat(dc_diagnstc_asi_g, dtagv_diagnstc_asi_g, ifu_nontlb_asi_g)
    ifu_nontlb3_asi <= asiv_thrd3_sec_q[0]
    dtagv3_diagnstc_asi <= asiv_thrd3_sec_q[1]
    dc3_diagnstc_asi <= asiv_thrd3_sec_q[2]
    asiv_thrd3_sec_si <= lit(0, width: 3)
    asi_fifo0_q <= asiq_fifo_0_q
    asiq_fifo_0_si <= lit(0, width: 2)
    asiqv_fifo_0_si <= lit(0, width: 1)
    asi_fifo1_q <= asiq_fifo_1_q
    asiq_fifo_1_si <= lit(0, width: 2)
    asiqv_fifo_1_si <= lit(0, width: 1)
    asi_fifo2_q <= asiq_fifo_2_q
    asiq_fifo_2_si <= lit(0, width: 2)
    asiqv_fifo_2_si <= lit(0, width: 1)
    asi_fifo3_q <= asiq_fifo_3_q
    asiq_fifo_3_si <= lit(0, width: 2)
    asiqv_fifo_3_si <= lit(0, width: 1)
    tlbpnd_si <= lit(0, width: 1)
    selt_stgd1_din <= cat(tlb_access_sel_thrd3, tlb_access_sel_thrd2, tlb_access_sel_thrd1, tlb_access_sel_thrd0)
    tlb_access_sel_thrd0_d1 <= selt_stgd1_q[0]
    tlb_access_sel_thrd1_d1 <= selt_stgd1_q[1]
    tlb_access_sel_thrd2_d1 <= selt_stgd1_q[2]
    tlb_access_sel_thrd3_d1 <= selt_stgd1_q[3]
    selt_stgd1_si <= lit(0, width: 4)
    lsu_diagnstc_data_sel_ff_din <= cat(tlb_access_sel_default, tlb_access_sel_thrd2, tlb_access_sel_thrd1, tlb_access_sel_thrd0)
    lsu_diagnstc_data_sel <= lsu_diagnstc_data_sel_ff_q
    lsu_diagnstc_data_sel_ff_si <= lit(0, width: 4)
    lsu_diagnstc_va_sel_ff_din <= cat(tlb_access_sel_default, tlb_access_sel_thrd2, tlb_access_sel_thrd1, tlb_access_sel_thrd0)
    lsu_diagnstc_va_sel <= lsu_diagnstc_va_sel_ff_q
    lsu_diagnstc_va_sel_ff_si <= lit(0, width: 4)
    diagwr_d1_si <= lit(0, width: 1)
    diagwr_d2_si <= lit(0, width: 1)
    diagwrsel_d1_si <= lit(0, width: 1)
    iasiv_d1_din <= cat(ifu_asi_vld, ifu_lsu_asi_ack)
    ifu_asi_ack_d1 <= iasiv_d1_q[0]
    ifu_asi_vld_d1 <= iasiv_d1_q[1]
    iasiv_d1_si <= lit(0, width: 2)
    iasist_d1_si <= lit(0, width: 1)
    bsync_stgm_din <= cat(ifu_tlu_mb_inst_e, ifu_tlu_flsh_inst_e)
    flsh_inst_m <= bsync_stgm_q[0]
    mbar_inst_m <= bsync_stgm_q[1]
    bsync_stgm_si <= lit(0, width: 2)
    bsync_stgg_din <= cat(mbar_inst_m, flsh_inst_m)
    flsh_inst_unflushed <= bsync_stgg_q[0]
    mbar_inst_unflushed <= bsync_stgg_q[1]
    bsync_stgg_si <= lit(0, width: 2)
    bsync_vld0_din <= cat(mbar_inst0_g, flush_inst0_g)
    flsh_vld0 <= bsync_vld0_q[0]
    mbar_vld0 <= bsync_vld0_q[1]
    bsync_vld0_si <= lit(0, width: 2)
    bsync_vld1_din <= cat(mbar_inst1_g, flush_inst1_g)
    flsh_vld1 <= bsync_vld1_q[0]
    mbar_vld1 <= bsync_vld1_q[1]
    bsync_vld1_si <= lit(0, width: 2)
    bsync_vld2_din <= cat(mbar_inst2_g, flush_inst2_g)
    flsh_vld2 <= bsync_vld2_q[0]
    mbar_vld2 <= bsync_vld2_q[1]
    bsync_vld2_si <= lit(0, width: 2)
    bsync_vld3_din <= cat(mbar_inst3_g, flush_inst3_g)
    flsh_vld3 <= bsync_vld3_q[0]
    mbar_vld3 <= bsync_vld3_q[1]
    bsync_vld3_si <= lit(0, width: 2)
    ackcnt0_ff_en <= ackcnt_en_0_0
    ackcnt0 <= ackcnt0_ff_q
    ackcnt0_ff_si <= lit(0, width: 4)
    ackcnt1_ff_en <= ackcnt_en_1_1
    ackcnt1 <= ackcnt1_ff_q
    ackcnt1_ff_si <= lit(0, width: 4)
    ackcnt2_ff_en <= ackcnt_en_2_2
    ackcnt2 <= ackcnt2_ff_q
    ackcnt2_ff_si <= lit(0, width: 4)
    ackcnt3_ff_en <= ackcnt_en_3_3
    ackcnt3 <= ackcnt3_ff_q
    ackcnt3_ff_si <= lit(0, width: 4)
    thrid_d <= thrid_stgd_q
    thrid_stgd_si <= lit(0, width: 2)
    lsu_tlu_thrid_d <= lsu_tlu_thrid_stgd_q
    lsu_tlu_thrid_stgd_si <= lit(0, width: 2)
    thrid_e <= thrid_stge_q
    thrid_stge_si <= lit(0, width: 2)
    thrid_m <= thrid_stgm_q
    thrid_stgm_si <= lit(0, width: 2)
    thrid_g <= thrid_stgg_q
    thrid_stgg_si <= lit(0, width: 2)
    thrid_w2 <= thrid_stgw2_q
    thrid_stgw2_si <= lit(0, width: 2)
    thrid_w3 <= thrid_stgw3_q
    thrid_stgw3_si <= lit(0, width: 2)
    ifu_nontlb_asi_tid <= iasi_tid_q
    iasi_tid_si <= lit(0, width: 2)
    hpv_stgd1_din <= cat(tlu_lsu_hpv_priv, tlu_lsu_hpstate_en)
    hpstate_en_d1 <= hpv_stgd1_q[3..0]
    hpv_priv_d1 <= hpv_stgd1_q[7..4]
    hpv_stgd1_si <= lit(0, width: 8)
    hpv_priv_e_mux_in0 <= hpv_priv_d1[0]
    hpv_priv_e_mux_in1 <= hpv_priv_d1[1]
    hpv_priv_e_mux_in2 <= hpv_priv_d1[2]
    hpv_priv_e_mux_in3 <= hpv_priv_d1[3]
    hpstate_en_e_mux_in0 <= hpstate_en_d1[0]
    hpstate_en_e_mux_in1 <= hpstate_en_d1[1]
    hpstate_en_e_mux_in2 <= hpstate_en_d1[2]
    hpstate_en_e_mux_in3 <= hpstate_en_d1[3]
    hpv_stgm_din <= cat(hpv_priv_e, hpstate_en_e)
    hpstate_en_m <= hpv_stgm_q[0]
    hpv_priv_m <= hpv_stgm_q[1]
    hpv_stgm_si <= lit(0, width: 2)
    real_stgm_si <= lit(0, width: 1)
    lsu_tlu_ctxt_sel_m <= ctxsel_q
    ctxsel_si <= lit(0, width: 3)
    dva_vld_g <= dva_vld_g_ff_q
    dva_vld_g_ff_si <= lit(0, width: 4)
    derrtrp_stgm_din <= cat((lsu_cpx_ld_dtag_perror_e & (~ignore_fill)), (lsu_cpx_ld_dcache_perror_e & (~ignore_fill)))
    dcache_error_m <= derrtrp_stgm_q[0]
    dtag_error_m <= derrtrp_stgm_q[1]
    derrtrp_stgm_si <= lit(0, width: 2)
    derrtrp_stgg_din <= cat(dtag_error_m, dcache_error_m)
    dcache_error_g <= derrtrp_stgg_q[0]
    dtag_error_g <= derrtrp_stgg_q[1]
    derrtrp_stgg_si <= lit(0, width: 2)
    derrtrp_stgw2_din <= cat(dtag_error_g, dcache_error_g)
    dcache_error_w2 <= derrtrp_stgw2_q[0]
    dtag_error_w2 <= derrtrp_stgw2_q[1]
    derrtrp_stgw2_si <= lit(0, width: 2)
    lerrtrp_stgm_din <= cat(l2_unc_error_e, l2_corr_error_e)
    l2_corr_error_m <= lerrtrp_stgm_q[0]
    l2_unc_error_m <= lerrtrp_stgm_q[1]
    lerrtrp_stgm_si <= lit(0, width: 2)
    lerrtrp_stgg_din <= cat(l2_unc_error_m, l2_corr_error_m)
    l2_corr_error_g <= lerrtrp_stgg_q[0]
    l2_unc_error_g <= lerrtrp_stgg_q[1]
    lerrtrp_stgg_si <= lit(0, width: 2)
    lerrtrp_stgw2_din <= cat(l2_unc_error_g, l2_corr_error_g)
    l2_corr_error_w2 <= lerrtrp_stgw2_q[0]
    l2_unc_error_w2 <= lerrtrp_stgw2_q[1]
    lerrtrp_stgw2_si <= lit(0, width: 2)
    unc_err_trap_m <= errtrp_stgm_q
    errtrp_stgm_si <= lit(0, width: 1)
    unc_err_trap_g <= errtrp_stgg_q
    errtrp_stgg_si <= lit(0, width: 1)
    dfill_tid_m <= filla_stgm_q
    filla_stgm_si <= lit(0, width: 2)
    dfill_tid_g <= filla_stgg_q
    filla_stgg_si <= lit(0, width: 2)
    lfraw_stgw2_din <= cat(ld_inst_vld_g, fp_ldst_g)
    fp_ldst_w2 <= lfraw_stgw2_q[0]
    ld_inst_vld_w2 <= lfraw_stgw2_q[1]
    lfraw_stgw2_si <= lit(0, width: 2)
    lfraw_stgw3_din <= cat(ld_stb_full_raw_w2, ld_inst_vld_w2)
    ld_inst_vld_w3 <= lfraw_stgw3_q[0]
    ld_stb_full_raw_w3 <= lfraw_stgw3_q[1]
    lfraw_stgw3_si <= lit(0, width: 2)
    fp_ldst_stg_w3_din <= cat(fp_ldst_thrd0_w2, fp_ldst_thrd1_w2, fp_ldst_thrd2_w2, fp_ldst_thrd3_w2)
    fp_ldst_thrd3_w3 <= fp_ldst_stg_w3_q[0]
    fp_ldst_thrd2_w3 <= fp_ldst_stg_w3_q[1]
    fp_ldst_thrd1_w3 <= fp_ldst_stg_w3_q[2]
    fp_ldst_thrd0_w3 <= fp_ldst_stg_w3_q[3]
    fp_ldst_stg_w3_si <= lit(0, width: 4)
    fp_ldst_stg_w4_din <= cat(fp_ldst_thrd0_w3, fp_ldst_thrd1_w3, fp_ldst_thrd2_w3, fp_ldst_thrd3_w3)
    fp_ldst_thrd3_w4 <= fp_ldst_stg_w4_q[0]
    fp_ldst_thrd2_w4 <= fp_ldst_stg_w4_q[1]
    fp_ldst_thrd1_w4 <= fp_ldst_stg_w4_q[2]
    fp_ldst_thrd0_w4 <= fp_ldst_stg_w4_q[3]
    fp_ldst_stg_w4_si <= lit(0, width: 4)
    fp_ldst_stg_w5_din <= cat(fp_ldst_thrd0_w4, fp_ldst_thrd1_w4, fp_ldst_thrd2_w4, fp_ldst_thrd3_w4)
    fp_ldst_thrd3_w5 <= fp_ldst_stg_w5_q[0]
    fp_ldst_thrd2_w5 <= fp_ldst_stg_w5_q[1]
    fp_ldst_thrd1_w5 <= fp_ldst_stg_w5_q[2]
    fp_ldst_thrd0_w5 <= fp_ldst_stg_w5_q[3]
    fp_ldst_stg_w5_si <= lit(0, width: 4)
    ltlbrd_w2_din <= cat(tte_data_perror_unc_en, asi_tte_data_perror, asi_tte_tag_perror)
    asi_tte_tag_perror_w2 <= ltlbrd_w2_q[0]
    asi_tte_data_perror_w2 <= ltlbrd_w2_q[1]
    tte_data_perror_unc_w2 <= ltlbrd_w2_q[2]
    ltlbrd_w2_si <= lit(0, width: 3)
    ldbyp0_vld_ff_si <= lit(0, width: 1)
    rw_index_d1 <= rwind_d1_q
    rwind_d1_si <= lit(0, width: 6)
    ldbyp0_other_ff_din <= cat(fp_ldst_thrd0_w5, spu_trap0, misc_data_in)
    misc_data0 <= ldbyp0_other_ff_q[6..0]
    spubyp0_trap <= ldbyp0_other_ff_q[7]
    ldbyp0_fpld <= ldbyp0_other_ff_q[8]
    ldbyp0_other_ff_si <= lit(0, width: 9)
    ldbyp0_err_ff_din <= cat(
      tte_data_perror_unc_w2, atm_ld_w_uerr, asi_tte_data_perror_w2, asi_tte_tag_perror_w2,
      ifu_lsu_asi_rd_unc
    )
    ldbyp0_err_ff_en <= ((ldbyp0_vld_en & (~spu_trap0)) & (~lmq_byp_ldxa_sel0_1_1))
    ifu_unc_err0 <= ldbyp0_err_ff_q[0]
    asi_tag_perr0 <= ldbyp0_err_ff_q[1]
    asi_data_perr0 <= ldbyp0_err_ff_q[2]
    cam_perr_unc0 <= ldbyp0_err_ff_q[4]
    ldbyp0_err_ff_si <= lit(0, width: 5)
    ldbyp1_vld_ff_si <= lit(0, width: 1)
    ldbyp1_other_ff_din <= cat(fp_ldst_thrd1_w5, spu_trap1, misc_data_in)
    misc_data1 <= ldbyp1_other_ff_q[6..0]
    spubyp1_trap <= ldbyp1_other_ff_q[7]
    ldbyp1_fpld <= ldbyp1_other_ff_q[8]
    ldbyp1_other_ff_si <= lit(0, width: 9)
    ldbyp1_err_ff_din <= cat(
      tte_data_perror_unc_w2, atm_ld_w_uerr, asi_tte_data_perror_w2, asi_tte_tag_perror_w2,
      ifu_lsu_asi_rd_unc
    )
    ldbyp1_err_ff_en <= ((ldbyp1_vld_en & (~spu_trap1)) & (~lmq_byp_ldxa_sel1_1_1))
    ifu_unc_err1 <= ldbyp1_err_ff_q[0]
    asi_tag_perr1 <= ldbyp1_err_ff_q[1]
    asi_data_perr1 <= ldbyp1_err_ff_q[2]
    cam_perr_unc1 <= ldbyp1_err_ff_q[4]
    ldbyp1_err_ff_si <= lit(0, width: 5)
    ldbyp2_vld_ff_si <= lit(0, width: 1)
    ldbyp2_other_ff_din <= cat(fp_ldst_thrd2_w5, spu_trap2, misc_data_in)
    misc_data2 <= ldbyp2_other_ff_q[6..0]
    spubyp2_trap <= ldbyp2_other_ff_q[7]
    ldbyp2_fpld <= ldbyp2_other_ff_q[8]
    ldbyp2_other_ff_si <= lit(0, width: 9)
    ldbyp2_err_ff_din <= cat(
      tte_data_perror_unc_w2, atm_ld_w_uerr, asi_tte_data_perror_w2, asi_tte_tag_perror_w2,
      ifu_lsu_asi_rd_unc
    )
    ldbyp2_err_ff_en <= ((ldbyp2_vld_en & (~spu_trap2)) & (~lmq_byp_ldxa_sel2_1_1))
    ifu_unc_err2 <= ldbyp2_err_ff_q[0]
    asi_tag_perr2 <= ldbyp2_err_ff_q[1]
    asi_data_perr2 <= ldbyp2_err_ff_q[2]
    cam_perr_unc2 <= ldbyp2_err_ff_q[4]
    ldbyp2_err_ff_si <= lit(0, width: 5)
    ldbyp3_vld_ff_si <= lit(0, width: 1)
    ldbyp3_other_ff_din <= cat(fp_ldst_thrd3_w5, spu_trap3, misc_data_in)
    misc_data3 <= ldbyp3_other_ff_q[6..0]
    spubyp3_trap <= ldbyp3_other_ff_q[7]
    ldbyp3_fpld <= ldbyp3_other_ff_q[8]
    ldbyp3_other_ff_si <= lit(0, width: 9)
    ldbyp3_err_ff_din <= cat(
      tte_data_perror_unc_w2, atm_ld_w_uerr, asi_tte_data_perror_w2, asi_tte_tag_perror_w2,
      ifu_lsu_asi_rd_unc
    )
    ldbyp3_err_ff_en <= ((ldbyp3_vld_en & (~spu_trap3)) & (~lmq_byp_ldxa_sel3_1_1))
    ifu_unc_err3 <= ldbyp3_err_ff_q[0]
    asi_tag_perr3 <= ldbyp3_err_ff_q[1]
    asi_data_perr3 <= ldbyp3_err_ff_q[2]
    cam_perr_unc3 <= ldbyp3_err_ff_q[4]
    ldbyp3_err_ff_si <= lit(0, width: 5)
    squash_byp_cmplt_m <= stgm_sqshcmplt_q
    stgm_sqshcmplt_si <= lit(0, width: 4)
    squash_byp_cmplt_g <= stgg_sqshcmplt_q
    stgg_sqshcmplt_si <= lit(0, width: 4)
    stgm_ibvld_si <= lit(0, width: 1)
    stgm_strmtrp_si <= lit(0, width: 1)
    stgg_strmtrp_si <= lit(0, width: 1)
    spubyp_ttype <= mux_spubyp_ttype_dout
    mux_spubyp_ttype_sel0 <= ld_thrd_byp_mxsel_m_0_0
    mux_spubyp_ttype_sel1 <= ld_thrd_byp_mxsel_m_1_1
    mux_spubyp_ttype_sel2 <= ld_thrd_byp_mxsel_m_2_2
    mux_spubyp_ttype_sel3 <= ld_thrd_byp_mxsel_m_3_3
    stgm_l2fv_din <= cat(l2fill_vld_e, lsu_l2fill_fpld_e)
    l2fill_fpld_m <= stgm_l2fv_q[0]
    l2fill_vld_m <= stgm_l2fv_q[1]
    stgm_l2fv_si <= lit(0, width: 2)
    stgg_l2fv_din <= cat(l2fill_vld_m, l2fill_fpld_m)
    l2fill_fpld_g <= stgg_l2fv_q[0]
    l2fill_vld_g <= stgg_l2fv_q[1]
    stgg_l2fv_si <= lit(0, width: 2)
    ldxa_illgl_va_cmplt_d1 <= illglva_cmplt_d1_q
    illglva_cmplt_d1_si <= lit(0, width: 4)
    fraw_d1_din <= cat(fraw_annul3, fraw_annul2, fraw_annul1, fraw_annul0)
    fraw_annul0_d1 <= fraw_d1_q[0]
    fraw_annul1_d1 <= fraw_d1_q[1]
    fraw_annul2_d1 <= fraw_d1_q[2]
    fraw_annul3_d1 <= fraw_d1_q[3]
    fraw_d1_si <= lit(0, width: 4)
    ldstm_d1_din <= cat(ldst_miss3, ldst_miss2, ldst_miss1, ldst_miss0)
    ldst_miss0_d1 <= ldstm_d1_q[0]
    ldst_miss1_d1 <= ldstm_d1_q[1]
    ldst_miss2_d1 <= ldstm_d1_q[2]
    ldst_miss3_d1 <= ldstm_d1_q[3]
    ldstm_d1_si <= lit(0, width: 4)
    ff_lmq_byp_data_raw_sel_d1_din <= cat(lmq_byp_data_sel3_0_0, lmq_byp_data_sel2_0_0, lmq_byp_data_sel1_0_0, lmq_byp_data_sel0_0_0)
    lmq_byp_data_raw_sel_d1 <= ff_lmq_byp_data_raw_sel_d1_q
    ff_lmq_byp_data_raw_sel_d1_si <= lit(0, width: 4)
    lmq_byp_data_raw_sel_d2 <= ff_lmq_byp_data_raw_sel_d2_q
    ff_lmq_byp_data_raw_sel_d2_si <= lit(0, width: 4)
    self.UZsize_lsu_ld_thrd_byp_sel_e_b2_a <= ld_thrd_byp_sel_e_2_2
    self.UZsize_lsu_ld_thrd_byp_sel_e_b1_a <= ld_thrd_byp_sel_e_1_1
    self.UZsize_lsu_ld_thrd_byp_sel_e_b0_a <= ld_thrd_byp_sel_e_0_0
    ld_thrd_byp_sel_m <= tbyp_stgd1_q
    tbyp_stgd1_si <= lit(0, width: 4)
    ld_thrd_byp_sel_g <= tbyp_stgd2_q
    tbyp_stgd2_si <= lit(0, width: 4)
    stgm_tlberr_din <= cat(cam_perr_unc_e, asi_data_perr_e, asi_tag_perr_e, ifu_unc_err_e, atm_st_unc_err_e)
    atm_st_unc_err_m <= stgm_tlberr_q[0]
    ifu_unc_err_m <= stgm_tlberr_q[1]
    asi_tag_perr_m <= stgm_tlberr_q[2]
    asi_data_perr_m <= stgm_tlberr_q[3]
    cam_perr_unc_m <= stgm_tlberr_q[4]
    stgm_tlberr_si <= lit(0, width: 5)
    stgg_tlberr_din <= cat(cam_perr_unc_m, asi_data_perr_m, asi_tag_perr_m, ifu_unc_err_m, atm_st_unc_err_m)
    atm_st_unc_err_g <= stgg_tlberr_q[0]
    ifu_unc_err_g <= stgg_tlberr_q[1]
    asi_tag_perr_g <= stgg_tlberr_q[2]
    asi_data_perr_g <= stgg_tlberr_q[3]
    cam_perr_unc_g <= stgg_tlberr_q[4]
    stgg_tlberr_si <= lit(0, width: 5)
    trpen_stg_din <= cat(nceen_m, nceen_dfq_m)
    nceen_dfq_g <= trpen_stg_q[0]
    nceen_g <= trpen_stg_q[1]
    trpen_stg_si <= lit(0, width: 2)
    atmldu_stm_si <= lit(0, width: 1)
    pmem_stg_si <= lit(0, width: 1)
    async_ttype_g <= attype_stg_q
    attype_stg_si <= lit(0, width: 7)
    async_err_tid_m <= ldbyperr_stgm_q
    ldbyperr_stgm_si <= lit(0, width: 2)
    async_err_tid_g <= ldbyperr_stgg_q
    ldbyperr_stgg_si <= lit(0, width: 2)
    asynctrp_stgw2_din <= cat(async_ttype_vld_g, async_tid_g, async_ttype_g)
    lsu_tlu_async_ttype_w2 <= asynctrp_stgw2_q[6..0]
    lsu_tlu_async_tid_w2 <= asynctrp_stgw2_q[8..7]
    lsu_tlu_async_ttype_vld_w2 <= asynctrp_stgw2_q[9]
    asynctrp_stgw2_si <= lit(0, width: 10)
    memref_stgg_si <= lit(0, width: 1)
    err_tid_g <= err_tid_mx_dout
    err_tid_mx_sel0 <= lsu_err_addr_sel_0_0
    err_tid_mx_sel1 <= lsu_err_addr_sel_1_1
    err_tid_mx_sel2 <= lsu_err_addr_sel_2_2
    lsu_ifu_error_tid <= errad_stgg_q
    errad_stgg_si <= lit(0, width: 2)
    stxa_int_d1_si <= lit(0, width: 1)
    stxa_int_d2_si <= lit(0, width: 1)
    lfsrd1_ff_si <= lit(0, width: 1)
    lsu_dcache_rand <= lfsr_out
    lfsr_si <= lit(0, width: 1)
    lfsr_so <= lit(0, width: 1)
    pktctl_stgm_din <= cat(ifu_lsu_ldst_dbl_e, ld_pcx_pkt_vld_e, ifu_lsu_casa_e, ifu_lsu_ldstub_e, ifu_lsu_swap_e)
    swap_m <= pktctl_stgm_q[0]
    ldstub_m <= pktctl_stgm_q[1]
    casa_m <= pktctl_stgm_q[2]
    ld_pcx_pkt_vld_m <= pktctl_stgm_q[3]
    ldst_dbl_m <= pktctl_stgm_q[4]
    pktctl_stgm_si <= lit(0, width: 5)
    pktctl_stgg_din <= cat(ldst_dbl_m, ld_pcx_pkt_vld_m, casa_m, ldstub_m, swap_m, atomic_m)
    atomic_g <= pktctl_stgg_q[0]
    swap_g <= pktctl_stgg_q[1]
    ldstub_g <= pktctl_stgg_q[2]
    casa_g <= pktctl_stgg_q[3]
    ld_pcx_pkt_vld_g <= pktctl_stgg_q[4]
    ldst_dbl_g <= pktctl_stgg_q[5]
    pktctl_stgg_si <= lit(0, width: 6)
    pktctl_stgw2_din <= cat(ldd_force_l2access_g, atomic_g)
    atomic_w2 <= pktctl_stgw2_q[0]
    ldd_force_l2access_w2 <= pktctl_stgw2_q[1]
    pktctl_stgw2_si <= lit(0, width: 2)
    pktctl_stgw3_din <= cat(ldd_force_l2access_w2, atomic_w2)
    atomic_w3 <= pktctl_stgw3_q[0]
    ldd_force_l2access_w3 <= pktctl_stgw3_q[1]
    pktctl_stgw3_si <= lit(0, width: 2)
    stgg_asir_si <= lit(0, width: 1)
    stgm_addr_din <= cat(memref_e, dcache_wr_addr_e)
    dc_waddr_m <= stgm_addr_q[2..0]
    memref_m <= stgm_addr_q[3]
    stgm_addr_si <= lit(0, width: 4)
    pstate_cle_e_mux_in0 <= tlu_lsu_pstate_cle[0]
    pstate_cle_e_mux_in1 <= tlu_lsu_pstate_cle[1]
    pstate_cle_e_mux_in2 <= tlu_lsu_pstate_cle[2]
    pstate_cle_e_mux_in3 <= tlu_lsu_pstate_cle[3]
    stgm_pstatecle_si <= lit(0, width: 1)
    stgg_pstatecle_si <= lit(0, width: 1)
    stgg_bendpr_si <= lit(0, width: 1)
    stgm_sz_din <= cat(ldst_byte, ldst_hword, ldst_word, ldst_dword)
    dword_m <= stgm_sz_q[0]
    word_m <= stgm_sz_q[1]
    hword_m <= stgm_sz_q[2]
    byte_m <= stgm_sz_q[3]
    stgm_sz_si <= lit(0, width: 4)
    l1hit_sign_extend_m <= stgm_msb_q
    stgm_msb_si <= lit(0, width: 1)
    l1hit_sign_extend_g <= stgg_msb_q
    stgg_msb_si <= lit(0, width: 1)
    byp_word_g <= bypsz_stgg_q
    bypsz_stgg_si <= lit(0, width: 1)
    asidcd_stge_din <= cat(
      asi_internal_d, primary_asi_d, secondary_asi_d, nucleus_asi_d, lendian_asi_d, tlb_byp_asi_d,
      dcache_byp_asi_d, nofault_asi_d, tlb_lng_ltncy_asi_d, as_if_user_asi_d, atomic_asi_d, blk_asi_d,
      dc_diagnstc_asi_d, dtagv_diagnstc_asi_d, wr_only_asi_d, rd_only_asi_d, mmu_rd_only_asi_d,
      unimp_asi_d, dmmu_asi58_d, immu_asi50_d, quad_asi_d, binit_quad_asi_d, ifu_nontlb_asi_d,
      recognized_asi_d, ifill_tlb_asi_d, dfill_tlb_asi_d, rd_only_ltlb_asi_d, wr_only_ltlb_asi_d,
      phy_use_ec_asi_d, phy_byp_ec_asi_d, intrpt_disp_asi_d
    )
    intrpt_disp_asi_e <= asidcd_stge_q[0]
    phy_byp_ec_asi_e <= asidcd_stge_q[1]
    phy_use_ec_asi_e <= asidcd_stge_q[2]
    wr_only_ltlb_asi_e <= asidcd_stge_q[3]
    rd_only_ltlb_asi_e <= asidcd_stge_q[4]
    dfill_tlb_asi_e <= asidcd_stge_q[5]
    ifill_tlb_asi_e <= asidcd_stge_q[6]
    recognized_asi_e <= asidcd_stge_q[7]
    ifu_nontlb_asi_e <= asidcd_stge_q[8]
    binit_quad_asi_e <= asidcd_stge_q[9]
    quad_asi_e <= asidcd_stge_q[10]
    immu_asi50_e <= asidcd_stge_q[11]
    dmmu_asi58_e <= asidcd_stge_q[12]
    unimp_asi_e <= asidcd_stge_q[13]
    mmu_rd_only_asi_e <= asidcd_stge_q[14]
    rd_only_asi_e <= asidcd_stge_q[15]
    wr_only_asi_e <= asidcd_stge_q[16]
    dtagv_diagnstc_asi_e <= asidcd_stge_q[17]
    dc_diagnstc_asi_e <= asidcd_stge_q[18]
    blk_asi_e <= asidcd_stge_q[19]
    atomic_asi_e <= asidcd_stge_q[20]
    as_if_user_asi_e <= asidcd_stge_q[21]
    tlb_lng_ltncy_asi_e <= asidcd_stge_q[22]
    nofault_asi_e <= asidcd_stge_q[23]
    dcache_byp_asi_e <= asidcd_stge_q[24]
    tlb_byp_asi_e <= asidcd_stge_q[25]
    lendian_asi_e <= asidcd_stge_q[26]
    nucleus_asi_e <= asidcd_stge_q[27]
    secondary_asi_e <= asidcd_stge_q[28]
    primary_asi_e <= asidcd_stge_q[29]
    asi_internal_e <= asidcd_stge_q[30]
    asidcd_stge_si <= lit(0, width: 31)
    asidcd_stgm_din <= cat(
      asi_internal_e, dcache_byp_asi_e, nofault_asi_e, lendian_asi_e, tlb_lng_ltncy_asi_e,
      as_if_user_asi_e, atomic_asi_e, blk_asi_e, dc_diagnstc_asi_e, dtagv_diagnstc_asi_e,
      wr_only_asi_e, rd_only_asi_e, mmu_rd_only_asi_e, unimp_asi_e, dmmu_asi58_e, immu_asi50_e,
      quad_asi_e, binit_quad_asi_e, recognized_asi_e, ifu_nontlb_asi_e, phy_use_ec_asi_e,
      phy_byp_ec_asi_e, intrpt_disp_asi_e
    )
    intrpt_disp_asi_m <= asidcd_stgm_q[0]
    phy_byp_ec_asi_m <= asidcd_stgm_q[1]
    phy_use_ec_asi_m <= asidcd_stgm_q[2]
    ifu_nontlb_asi_m <= asidcd_stgm_q[3]
    recognized_asi_tmp <= asidcd_stgm_q[4]
    binit_quad_asi_m <= asidcd_stgm_q[5]
    quad_asi_m <= asidcd_stgm_q[6]
    immu_asi50_m <= asidcd_stgm_q[7]
    dmmu_asi58_m <= asidcd_stgm_q[8]
    unimp_asi_tmp <= asidcd_stgm_q[9]
    mmu_rd_only_asi_m <= asidcd_stgm_q[10]
    rd_only_asi_m <= asidcd_stgm_q[11]
    wr_only_asi_m <= asidcd_stgm_q[12]
    dtagv_diagnstc_asi_m <= asidcd_stgm_q[13]
    dc_diagnstc_asi_m <= asidcd_stgm_q[14]
    blk_asi_m <= asidcd_stgm_q[15]
    atomic_asi_m <= asidcd_stgm_q[16]
    as_if_user_asi_m <= asidcd_stgm_q[17]
    tlb_lng_ltncy_asi_m <= asidcd_stgm_q[18]
    lendian_asi_m <= asidcd_stgm_q[19]
    nofault_asi_m <= asidcd_stgm_q[20]
    dcache_byp_asi_m <= asidcd_stgm_q[21]
    asi_internal_m <= asidcd_stgm_q[22]
    asidcd_stgm_si <= lit(0, width: 23)
    asidcd_stgg_din <= cat(
      asi_internal_m, dcache_byp_asi_m, lendian_asi_m, tlb_lng_ltncy_asi_m, blk_asi_m,
      dc_diagnstc_asi_m, dtagv_diagnstc_asi_m, quad_asi_m, binit_quad_asi_m, recognized_asi_m,
      ifu_nontlb_asi_m, intrpt_disp_asi_m
    )
    intrpt_disp_asi_g <= asidcd_stgg_q[0]
    ifu_nontlb_asi_g <= asidcd_stgg_q[1]
    recognized_asi_g <= asidcd_stgg_q[2]
    binit_quad_asi_g <= asidcd_stgg_q[3]
    quad_asi_g <= asidcd_stgg_q[4]
    dtagv_diagnstc_asi_g <= asidcd_stgg_q[5]
    dc_diagnstc_asi_g <= asidcd_stgg_q[6]
    blk_asi_g <= asidcd_stgg_q[7]
    tlb_lng_ltncy_asi_g <= asidcd_stgg_q[8]
    lendian_asi_g <= asidcd_stgg_q[9]
    dcache_byp_asi_g <= asidcd_stgg_q[10]
    asi_internal_g <= asidcd_stgg_q[11]
    asidcd_stgg_si <= lit(0, width: 12)
    ff_st_sz_m_din <= cat(hw_size, wd_size, dw_size, stdbl_m)
    stdbl_g <= ff_st_sz_m_q[0]
    st_sz_dw_g <= ff_st_sz_m_q[1]
    st_sz_w_g <= ff_st_sz_m_q[2]
    st_sz_hw_g <= ff_st_sz_m_q[3]
    ff_st_sz_m_si <= lit(0, width: 4)
    stgm_bst_si <= lit(0, width: 1)
    stgg_bst_si <= lit(0, width: 1)
    stgg_snap_si <= lit(0, width: 1)
    bst_state_g_din <= cat(
      lsu_swap_sel_default_g, lsu_swap_sel_default_byte_7_2_g, lsu_st_hw_le_g, lsu_st_w_or_dbl_le_g,
      lsu_st_x_le_g
    )
    bst_st_x_le_g <= bst_state_g_q[0]
    bst_st_w_or_dbl_le_g <= bst_state_g_q[1]
    bst_st_hw_le_g <= bst_state_g_q[2]
    bst_swap_sel_default_byte_7_2_g <= bst_state_g_q[3]
    bst_swap_sel_default_g <= bst_state_g_q[4]
    bst_state_g_si <= lit(0, width: 5)
    blkst_pgnum_m <= bst_pg_g_q
    bst_pg_g_si <= lit(0, width: 30)
    self.UZfix_lsu_blkst_pgnum_m_b10_a <= blkst_pgnum_m[0]
    self.UZfix_lsu_blkst_pgnum_m_b11_a <= blkst_pgnum_m[1]
    self.UZfix_lsu_blkst_pgnum_m_b12_a <= blkst_pgnum_m[2]
    self.UZfix_lsu_blkst_pgnum_m_b13_a <= blkst_pgnum_m[3]
    self.UZfix_lsu_blkst_pgnum_m_b14_a <= blkst_pgnum_m[4]
    self.UZfix_lsu_blkst_pgnum_m_b15_a <= blkst_pgnum_m[5]
    self.UZfix_lsu_blkst_pgnum_m_b16_a <= blkst_pgnum_m[6]
    self.UZfix_lsu_blkst_pgnum_m_b17_a <= blkst_pgnum_m[7]
    self.UZfix_lsu_blkst_pgnum_m_b18_a <= blkst_pgnum_m[8]
    self.UZfix_lsu_blkst_pgnum_m_b19_a <= blkst_pgnum_m[9]
    self.UZfix_lsu_blkst_pgnum_m_b20_a <= blkst_pgnum_m[10]
    self.UZfix_lsu_blkst_pgnum_m_b21_a <= blkst_pgnum_m[11]
    self.UZfix_lsu_blkst_pgnum_m_b22_a <= blkst_pgnum_m[12]
    self.UZfix_lsu_blkst_pgnum_m_b23_a <= blkst_pgnum_m[13]
    self.UZfix_lsu_blkst_pgnum_m_b24_a <= blkst_pgnum_m[14]
    self.UZfix_lsu_blkst_pgnum_m_b25_a <= blkst_pgnum_m[15]
    self.UZfix_lsu_blkst_pgnum_m_b26_a <= blkst_pgnum_m[16]
    self.UZfix_lsu_blkst_pgnum_m_b27_a <= blkst_pgnum_m[17]
    self.UZfix_lsu_blkst_pgnum_m_b28_a <= blkst_pgnum_m[18]
    self.UZfix_lsu_blkst_pgnum_m_b29_a <= blkst_pgnum_m[19]
    self.UZfix_lsu_blkst_pgnum_m_b30_a <= blkst_pgnum_m[20]
    self.UZfix_lsu_blkst_pgnum_m_b31_a <= blkst_pgnum_m[21]
    self.UZfix_lsu_blkst_pgnum_m_b32_a <= blkst_pgnum_m[22]
    self.UZfix_lsu_blkst_pgnum_m_b33_a <= blkst_pgnum_m[23]
    self.UZfix_lsu_blkst_pgnum_m_b34_a <= blkst_pgnum_m[24]
    self.UZfix_lsu_blkst_pgnum_m_b35_a <= blkst_pgnum_m[25]
    self.UZfix_lsu_blkst_pgnum_m_b36_a <= blkst_pgnum_m[26]
    self.UZfix_lsu_blkst_pgnum_m_b37_a <= blkst_pgnum_m[27]
    self.UZfix_lsu_blkst_pgnum_m_b38_a <= blkst_pgnum_m[28]
    self.UZfix_lsu_blkst_pgnum_m_b39_a <= blkst_pgnum_m[29]
    pref_pcx_req_stg_si <= lit(0, width: 1)
    pref_ackcnt0_ff_en <= pref_ackcnt_en_0_0
    pref_ackcnt0 <= pref_ackcnt0_ff_q
    pref_ackcnt0_ff_si <= lit(0, width: 4)
    pref_ackcnt1_ff_en <= pref_ackcnt_en_1_1
    pref_ackcnt1 <= pref_ackcnt1_ff_q
    pref_ackcnt1_ff_si <= lit(0, width: 4)
    pref_ackcnt2_ff_en <= pref_ackcnt_en_2_2
    pref_ackcnt2 <= pref_ackcnt2_ff_q
    pref_ackcnt2_ff_si <= lit(0, width: 4)
    pref_ackcnt3_ff_en <= pref_ackcnt_en_3_3
    pref_ackcnt3 <= pref_ackcnt3_ff_q
    pref_ackcnt3_ff_si <= lit(0, width: 4)
    lmq_pcx_pkt_addr_din <= lmq_pcx_pkt_addr_mux_dout
    lmq_pcx_pkt_addr_mux_sel0 <= dfq_byp_thrd_sel_0_0
    lmq_pcx_pkt_addr_mux_sel1 <= dfq_byp_thrd_sel_1_1
    lmq_pcx_pkt_addr_mux_sel2 <= dfq_byp_thrd_sel_2_2
    lmq_pcx_pkt_addr_mux_sel3 <= dfq_byp_thrd_sel_3_3
    lmq_pcx_pkt_addr <= lmq_pcx_pkt_addr_ff_q
    lmq_pcx_pkt_addr_ff_si <= lit(0, width: 11)
    self.UZfix_lmq_pcx_pkt_addr_minbf_b10_a <= lmq_pcx_pkt_addr[10]
    self.UZfix_lmq_pcx_pkt_addr_minbf_b9_a <= lmq_pcx_pkt_addr[9]
    self.UZfix_lmq_pcx_pkt_addr_minbf_b8_a <= lmq_pcx_pkt_addr[8]
    self.UZfix_lmq_pcx_pkt_addr_minbf_b7_a <= lmq_pcx_pkt_addr[7]
    self.UZfix_lmq_pcx_pkt_addr_minbf_b6_a <= lmq_pcx_pkt_addr[6]
    self.UZfix_lmq_pcx_pkt_addr_minbf_b5_a <= lmq_pcx_pkt_addr[5]
    self.UZfix_lmq_pcx_pkt_addr_minbf_b4_a <= lmq_pcx_pkt_addr[4]
    self.UZfix_lsu_dcache_fill_addr_e_err_b10_a <= dcache_fill_addr_e_tmp[6]
    self.UZfix_lsu_dcache_fill_addr_e_err_b9_a <= dcache_fill_addr_e_tmp[5]
    self.UZfix_lsu_dcache_fill_addr_e_err_b8_a <= dcache_fill_addr_e_tmp[4]
    self.UZfix_lsu_dcache_fill_addr_e_err_b7_a <= dcache_fill_addr_e_tmp[3]
    self.UZfix_lsu_dcache_fill_addr_e_err_b6_a <= dcache_fill_addr_e_tmp[2]
    self.UZfix_lsu_dcache_fill_addr_e_err_b5_a <= dcache_fill_addr_e_tmp[1]
    self.UZfix_lsu_dcache_fill_addr_e_err_b4_a <= dcache_fill_addr_e_tmp[0]
    lmq_ldd_vld_din <= lmq_ldd_vld_mux_dout
    lmq_ldd_vld_mux_sel0 <= dfq_byp_thrd_sel_0_0
    lmq_ldd_vld_mux_sel1 <= dfq_byp_thrd_sel_1_1
    lmq_ldd_vld_mux_sel2 <= dfq_byp_thrd_sel_2_2
    lmq_ldd_vld_mux_sel3 <= dfq_byp_thrd_sel_3_3
    lmq_ldd_vld <= lmq_ldd_vld_ff_q
    lmq_ldd_vld_ff_si <= lit(0, width: 1)
    lmq_l2fill_fp_ff_si <= lit(0, width: 1)
    lmq_ncache_ld_ff_si <= lit(0, width: 1)
    lmq_ldfill_way_din <= lmq_ldfill_way_mux_dout
    lmq_ldfill_way_mux_sel0 <= dfq_byp_thrd_sel_0_0
    lmq_ldfill_way_mux_sel1 <= dfq_byp_thrd_sel_1_1
    lmq_ldfill_way_mux_sel2 <= dfq_byp_thrd_sel_2_2
    lmq_ldfill_way_mux_sel3 <= dfq_byp_thrd_sel_3_3
    lmq_ldfill_way <= lmq_ldfill_way_ff_q
    lmq_ldfill_way_ff_si <= lit(0, width: 2)
    lmq_ld_rq_type_din <= lmq_ld_rq_type_mux_dout
    lmq_ld_rq_type_mux_sel0 <= dfq_byp_thrd_sel_0_0
    lmq_ld_rq_type_mux_sel1 <= dfq_byp_thrd_sel_1_1
    lmq_ld_rq_type_mux_sel2 <= dfq_byp_thrd_sel_2_2
    lmq_ld_rq_type_mux_sel3 <= dfq_byp_thrd_sel_3_3
    lmq_ld_rq_type_e <= lmq_ld_rq_type_e_ff_q
    lmq_ld_rq_type_e_ff_si <= lit(0, width: 3)
    dcache_wr_size_e <= dcache_wr_size_e_mux_dout
    dcache_wr_size_e_mux_in0 <= lit(3, width: 2)
    dcache_wr_size_e_mux_sel1 <= (~dcfill_size_mx_sel_e)
    lmq_byp_misc_stgm_din <= cat(byp_misc_addr_e, byp_misc_sz_e)
    lsu_byp_misc_sz_m <= lmq_byp_misc_stgm_q[1..0]
    lsu_byp_misc_addr_m <= lmq_byp_misc_stgm_q[4..2]
    lmq_byp_misc_stgm_si <= lit(0, width: 5)
    lsu_ld_inst_vld_g_0_0 <= (ld_vld_w_flush & thread0_g)
    lsu_ld_inst_vld_g_1_1 <= (ld_vld_w_flush & thread1_g)
    lsu_ld_inst_vld_g_2_2 <= (ld_vld_w_flush & thread2_g)
    lsu_ld_inst_vld_g_3_3 <= (ld_vld_w_flush & thread3_g)
    lsu_ld_inst_vld_g <= cat(lsu_ld_inst_vld_g_3_3, lsu_ld_inst_vld_g_2_2, lsu_ld_inst_vld_g_1_1, lsu_ld_inst_vld_g_0_0)
    asi_state_wr_thrd_0_0 <= ((((asi_state_wr_en & thread0_g) | tsa_update_asi0) & lsu_inst_vld_w) & (~dctl_early_flush_w))
    asi_state_wr_thrd_1_1 <= ((((asi_state_wr_en & thread1_g) | tsa_update_asi1) & lsu_inst_vld_w) & (~dctl_early_flush_w))
    asi_state_wr_thrd_2_2 <= ((((asi_state_wr_en & thread2_g) | tsa_update_asi2) & lsu_inst_vld_w) & (~dctl_early_flush_w))
    asi_state_wr_thrd_3_3 <= ((((asi_state_wr_en & thread3_g) | tsa_update_asi3) & lsu_inst_vld_w) & (~dctl_early_flush_w))
    asi_state_wr_thrd <= cat(asi_state_wr_thrd_3_3, asi_state_wr_thrd_2_2, asi_state_wr_thrd_1_1, asi_state_wr_thrd_0_0)
    pctxt_state_wr_thrd_0_0 <= ((pctxt_state_en & asi_st_vld_g) & thread0_g)
    pctxt_state_wr_thrd_1_1 <= ((pctxt_state_en & asi_st_vld_g) & thread1_g)
    pctxt_state_wr_thrd_2_2 <= ((pctxt_state_en & asi_st_vld_g) & thread2_g)
    pctxt_state_wr_thrd_3_3 <= ((pctxt_state_en & asi_st_vld_g) & thread3_g)
    pctxt_state_wr_thrd <= cat(
      pctxt_state_wr_thrd_3_3, pctxt_state_wr_thrd_2_2, pctxt_state_wr_thrd_1_1,
      pctxt_state_wr_thrd_0_0
    )
    sctxt_state_wr_thrd_0_0 <= ((sctxt_state_en & asi_st_vld_g) & thread0_g)
    sctxt_state_wr_thrd_1_1 <= ((sctxt_state_en & asi_st_vld_g) & thread1_g)
    sctxt_state_wr_thrd_2_2 <= ((sctxt_state_en & asi_st_vld_g) & thread2_g)
    sctxt_state_wr_thrd_3_3 <= ((sctxt_state_en & asi_st_vld_g) & thread3_g)
    sctxt_state_wr_thrd <= cat(
      sctxt_state_wr_thrd_3_3, sctxt_state_wr_thrd_2_2, sctxt_state_wr_thrd_1_1,
      sctxt_state_wr_thrd_0_0
    )
    lsu_ctl_state_wr_en_0_0 <= (((lsu_ctl_state_en & asi_st_vld_g) & thread0_g) | lctl_rst_0_0)
    lsu_ctl_state_wr_en_1_1 <= (((lsu_ctl_state_en & asi_st_vld_g) & thread1_g) | lctl_rst_1_1)
    lsu_ctl_state_wr_en_2_2 <= (((lsu_ctl_state_en & asi_st_vld_g) & thread2_g) | lctl_rst_2_2)
    lsu_ctl_state_wr_en_3_3 <= (((lsu_ctl_state_en & asi_st_vld_g) & thread3_g) | lctl_rst_3_3)
    lsu_ctl_state_wr_en <= cat(
      lsu_ctl_state_wr_en_3_3, lsu_ctl_state_wr_en_2_2, lsu_ctl_state_wr_en_1_1,
      lsu_ctl_state_wr_en_0_0
    )
    lctl_rst_0_0 <= (redmode_rst[0] | reset)
    lctl_rst_1_1 <= (redmode_rst[1] | reset)
    lctl_rst_2_2 <= (redmode_rst[2] | reset)
    lctl_rst_3_3 <= (redmode_rst[3] | reset)
    lctl_rst <= cat(lctl_rst_3_3, lctl_rst_2_2, lctl_rst_1_1, lctl_rst_0_0)
    lsuctl_ctlbits_wr_en_0_0 <= ((lsu_ctl_state_wr_en_0_0 | dfture_tap_wr_en[0]) | lctl_rst_0_0)
    lsuctl_ctlbits_wr_en_1_1 <= ((lsu_ctl_state_wr_en_1_1 | dfture_tap_wr_en[1]) | lctl_rst_1_1)
    lsuctl_ctlbits_wr_en_2_2 <= ((lsu_ctl_state_wr_en_2_2 | dfture_tap_wr_en[2]) | lctl_rst_2_2)
    lsuctl_ctlbits_wr_en_3_3 <= ((lsu_ctl_state_wr_en_3_3 | dfture_tap_wr_en[3]) | lctl_rst_3_3)
    lsuctl_ctlbits_wr_en <= cat(
      lsuctl_ctlbits_wr_en_3_3, lsuctl_ctlbits_wr_en_2_2, lsuctl_ctlbits_wr_en_1_1,
      lsuctl_ctlbits_wr_en_0_0
    )
    tap_thread_0_0 <= ((~lsu_iobrdge_tap_rq_type_b1_b0[1]) & (~lsu_iobrdge_tap_rq_type_b1_b0[0]))
    tap_thread_1_1 <= ((~lsu_iobrdge_tap_rq_type_b1_b0[1]) & lsu_iobrdge_tap_rq_type_b1_b0[0])
    tap_thread_2_2 <= (lsu_iobrdge_tap_rq_type_b1_b0[1] & (~lsu_iobrdge_tap_rq_type_b1_b0[0]))
    tap_thread_3_3 <= (lsu_iobrdge_tap_rq_type_b1_b0[1] & lsu_iobrdge_tap_rq_type_b1_b0[0])
    tap_thread <= cat(tap_thread_3_3, tap_thread_2_2, tap_thread_1_1, tap_thread_0_0)
    dfture_tap_rd_0_0 <= ((lsu_iobrdge_tap_rq_type_b8 & dfture_access_vld) & tap_thread_0_0)
    dfture_tap_rd_1_1 <= ((lsu_iobrdge_tap_rq_type_b8 & dfture_access_vld) & tap_thread_1_1)
    dfture_tap_rd_2_2 <= ((lsu_iobrdge_tap_rq_type_b8 & dfture_access_vld) & tap_thread_2_2)
    dfture_tap_rd_3_3 <= ((lsu_iobrdge_tap_rq_type_b8 & dfture_access_vld) & tap_thread_3_3)
    dfture_tap_rd <= cat(dfture_tap_rd_3_3, dfture_tap_rd_2_2, dfture_tap_rd_1_1, dfture_tap_rd_0_0)
    dfture_tap_wr_0_0 <= (((~lsu_iobrdge_tap_rq_type_b8) & dfture_access_vld) & tap_thread_0_0)
    dfture_tap_wr_1_1 <= (((~lsu_iobrdge_tap_rq_type_b8) & dfture_access_vld) & tap_thread_1_1)
    dfture_tap_wr_2_2 <= (((~lsu_iobrdge_tap_rq_type_b8) & dfture_access_vld) & tap_thread_2_2)
    dfture_tap_wr_3_3 <= (((~lsu_iobrdge_tap_rq_type_b8) & dfture_access_vld) & tap_thread_3_3)
    dfture_tap_wr <= cat(dfture_tap_wr_3_3, dfture_tap_wr_2_2, dfture_tap_wr_1_1, dfture_tap_wr_0_0)
    dfture_tap_rd_en_0_0 <= (dfture_tap_rd_d1[0] & (~rst_tri_en))
    dfture_tap_rd_en_1_1 <= (dfture_tap_rd_d1[1] & (~rst_tri_en))
    dfture_tap_rd_en_2_2 <= (dfture_tap_rd_d1[2] & (~rst_tri_en))
    dfture_tap_rd_en_3_3 <= (dfture_tap_rd_d1[3] | rst_tri_en)
    dfture_tap_rd_en <= cat(dfture_tap_rd_en_3_3, dfture_tap_rd_en_2_2, dfture_tap_rd_en_1_1, dfture_tap_rd_en_0_0)
    pid_state_wr_en_0_0 <= (((pid_state_en & asi_st_vld_g) & thread0_g) | reset)
    pid_state_wr_en_1_1 <= (((pid_state_en & asi_st_vld_g) & thread1_g) | reset)
    pid_state_wr_en_2_2 <= (((pid_state_en & asi_st_vld_g) & thread2_g) | reset)
    pid_state_wr_en_3_3 <= (((pid_state_en & asi_st_vld_g) & thread3_g) | reset)
    pid_state_wr_en <= cat(pid_state_wr_en_3_3, pid_state_wr_en_2_2, pid_state_wr_en_1_1, pid_state_wr_en_0_0)
    misc_ctl_sel_din_0_0 <= (bist_tap_rd | (((~misc_tap_rd_sel) & bistctl_state_en_m) & ld_inst_vld_m))
    misc_ctl_sel_din_1_1 <= (((~bist_tap_rd) & mrgn_tap_rd) | (((~misc_tap_rd_sel) & mrgnctl_state_en_m) & ld_inst_vld_m))
    misc_ctl_sel_din_2_2 <= (~((misc_ctl_sel_din_0_0 | misc_ctl_sel_din_1_1) | misc_ctl_sel_din_3_3))
    misc_ctl_sel_din_3_3 <= (((~bist_tap_rd) & (~mrgn_tap_rd)) & dfture_tap_rd_or)
    misc_ctl_sel_din <= cat(misc_ctl_sel_din_3_3, misc_ctl_sel_din_2_2, misc_ctl_sel_din_1_1, misc_ctl_sel_din_0_0)
    lsu_asi_sel_fmx1_0_0 <= (pctxt_state_en & ld_inst_vld_unflushed)
    lsu_asi_sel_fmx1_1_1 <= ((sctxt_state_en & ld_inst_vld_unflushed) & (~lsu_asi_sel_fmx1_0_0))
    lsu_asi_sel_fmx1_2_2 <= (~reduce_or(cat(lsu_asi_sel_fmx1_1_1, lsu_asi_sel_fmx1_0_0)))
    lsu_asi_sel_fmx1 <= cat(lsu_asi_sel_fmx1_2_2, lsu_asi_sel_fmx1_1_1, lsu_asi_sel_fmx1_0_0)
    lsu_asi_sel_fmx2_0_0 <= _lsu_asi_rd_sel_9
    lsu_asi_sel_fmx2_1_1 <= ((lsu_ctl_state_en & ld_inst_vld_unflushed) & (~lsu_asi_sel_fmx2_0_0))
    lsu_asi_sel_fmx2_2_2 <= (~reduce_or(cat(lsu_asi_sel_fmx2_1_1, lsu_asi_sel_fmx2_0_0)))
    lsu_asi_sel_fmx2 <= cat(lsu_asi_sel_fmx2_2_2, lsu_asi_sel_fmx2_1_1, lsu_asi_sel_fmx2_0_0)
    lsu_asi_illgl_va_cmplt_0_0 <= ((lsu_asi_illgl_va & ld_inst_vld_g) & thread0_g)
    lsu_asi_illgl_va_cmplt_1_1 <= ((lsu_asi_illgl_va & ld_inst_vld_g) & thread1_g)
    lsu_asi_illgl_va_cmplt_2_2 <= ((lsu_asi_illgl_va & ld_inst_vld_g) & thread2_g)
    lsu_asi_illgl_va_cmplt_3_3 <= ((lsu_asi_illgl_va & ld_inst_vld_g) & thread3_g)
    lsu_asi_illgl_va_cmplt <= cat(
      lsu_asi_illgl_va_cmplt_3_3, lsu_asi_illgl_va_cmplt_2_2, lsu_asi_illgl_va_cmplt_1_1,
      lsu_asi_illgl_va_cmplt_0_0
    )
    lsu_way_hit_0_0 <= (cache_way_hit_buf1[0] & dcache_enable_g)
    lsu_way_hit_1_1 <= (cache_way_hit_buf1[1] & dcache_enable_g)
    lsu_way_hit_2_2 <= (cache_way_hit_buf1[2] & dcache_enable_g)
    lsu_way_hit_3_3 <= (cache_way_hit_buf1[3] & dcache_enable_g)
    lsu_way_hit <= cat(lsu_way_hit_3_3, lsu_way_hit_2_2, lsu_way_hit_1_1, lsu_way_hit_0_0)
    ldbyp_tid_m_0_0 <= (ld_thrd_byp_sel_m[1] | ld_thrd_byp_sel_m[3])
    ldbyp_tid_m_1_1 <= (ld_thrd_byp_sel_m[2] | ld_thrd_byp_sel_m[3])
    ldbyp_tid_m <= cat(ldbyp_tid_m_1_1, ldbyp_tid_m_0_0)
    dva_fill_bit_wr_en_e_0_0 <= (((~dcache_fill_addr_e[5]) & (~dcache_fill_addr_e[4])) & lsu_dcache_fill_way_e_0_0)
    dva_fill_bit_wr_en_e_1_1 <= (((~dcache_fill_addr_e[5]) & (~dcache_fill_addr_e[4])) & lsu_dcache_fill_way_e_1_1)
    dva_fill_bit_wr_en_e_2_2 <= (((~dcache_fill_addr_e[5]) & (~dcache_fill_addr_e[4])) & lsu_dcache_fill_way_e_2_2)
    dva_fill_bit_wr_en_e_3_3 <= (((~dcache_fill_addr_e[5]) & (~dcache_fill_addr_e[4])) & lsu_dcache_fill_way_e_3_3)
    dva_fill_bit_wr_en_e_4_4 <= (((~dcache_fill_addr_e[5]) & dcache_fill_addr_e[4]) & lsu_dcache_fill_way_e_0_0)
    dva_fill_bit_wr_en_e_5_5 <= (((~dcache_fill_addr_e[5]) & dcache_fill_addr_e[4]) & lsu_dcache_fill_way_e_1_1)
    dva_fill_bit_wr_en_e_6_6 <= (((~dcache_fill_addr_e[5]) & dcache_fill_addr_e[4]) & lsu_dcache_fill_way_e_2_2)
    dva_fill_bit_wr_en_e_7_7 <= (((~dcache_fill_addr_e[5]) & dcache_fill_addr_e[4]) & lsu_dcache_fill_way_e_3_3)
    dva_fill_bit_wr_en_e_8_8 <= ((dcache_fill_addr_e[5] & (~dcache_fill_addr_e[4])) & lsu_dcache_fill_way_e_0_0)
    dva_fill_bit_wr_en_e_9_9 <= ((dcache_fill_addr_e[5] & (~dcache_fill_addr_e[4])) & lsu_dcache_fill_way_e_1_1)
    dva_fill_bit_wr_en_e_10_10 <= ((dcache_fill_addr_e[5] & (~dcache_fill_addr_e[4])) & lsu_dcache_fill_way_e_2_2)
    dva_fill_bit_wr_en_e_11_11 <= ((dcache_fill_addr_e[5] & (~dcache_fill_addr_e[4])) & lsu_dcache_fill_way_e_3_3)
    dva_fill_bit_wr_en_e_12_12 <= ((dcache_fill_addr_e[5] & dcache_fill_addr_e[4]) & lsu_dcache_fill_way_e_0_0)
    dva_fill_bit_wr_en_e_13_13 <= ((dcache_fill_addr_e[5] & dcache_fill_addr_e[4]) & lsu_dcache_fill_way_e_1_1)
    dva_fill_bit_wr_en_e_14_14 <= ((dcache_fill_addr_e[5] & dcache_fill_addr_e[4]) & lsu_dcache_fill_way_e_2_2)
    dva_fill_bit_wr_en_e_15_15 <= ((dcache_fill_addr_e[5] & dcache_fill_addr_e[4]) & lsu_dcache_fill_way_e_3_3)
    dva_fill_bit_wr_en_e <= cat(
      dva_fill_bit_wr_en_e_15_15, dva_fill_bit_wr_en_e_14_14, dva_fill_bit_wr_en_e_13_13,
      dva_fill_bit_wr_en_e_12_12, dva_fill_bit_wr_en_e_11_11, dva_fill_bit_wr_en_e_10_10,
      dva_fill_bit_wr_en_e_9_9, dva_fill_bit_wr_en_e_8_8, dva_fill_bit_wr_en_e_7_7,
      dva_fill_bit_wr_en_e_6_6, dva_fill_bit_wr_en_e_5_5, dva_fill_bit_wr_en_e_4_4,
      dva_fill_bit_wr_en_e_3_3, dva_fill_bit_wr_en_e_2_2, dva_fill_bit_wr_en_e_1_1,
      dva_fill_bit_wr_en_e_0_0
    )
    pref_tlbmiss_cmplt_0_0 <= (pref_tlbmiss_g & thread0_g)
    pref_tlbmiss_cmplt_1_1 <= (pref_tlbmiss_g & thread1_g)
    pref_tlbmiss_cmplt_2_2 <= (pref_tlbmiss_g & thread2_g)
    pref_tlbmiss_cmplt_3_3 <= (pref_tlbmiss_g & thread3_g)
    pref_tlbmiss_cmplt <= cat(
      pref_tlbmiss_cmplt_3_3, pref_tlbmiss_cmplt_2_2, pref_tlbmiss_cmplt_1_1, pref_tlbmiss_cmplt_0_0
    )
    _lsu_ifu_ldst_cmplt_0_0_92 = ((((l2fill_vld_e & (~ignore_fill)) & (~l2fill_fpld_e)) & (~lsu_cpx_pkt_atm_st_cmplt)) & (~(lsu_cpx_pkt_ld_err[1] & lsu_nceen_d1[0])))
    _lsu_ifu_ldst_cmplt_0_0_93 = (((stxa_internal_d2 & thread0_w3) | stxa_stall_wr_cmplt0_d1) | (_lsu_ifu_ldst_cmplt_0_0_92 & dfill_thread0))
    lsu_ifu_ldst_cmplt_0_0 <= ((_lsu_ifu_ldst_cmplt_0_0_93 | intld_byp_cmplt_0_0) | ldst_cmplt_late_0_d1)
    _lsu_ifu_ldst_cmplt_1_1_94 = ((((l2fill_vld_e & (~ignore_fill)) & (~l2fill_fpld_e)) & (~lsu_cpx_pkt_atm_st_cmplt)) & (~(lsu_cpx_pkt_ld_err[1] & lsu_nceen_d1[1])))
    _lsu_ifu_ldst_cmplt_1_1_95 = (((stxa_internal_d2 & thread1_w3) | stxa_stall_wr_cmplt1_d1) | (_lsu_ifu_ldst_cmplt_1_1_94 & dfill_thread1))
    lsu_ifu_ldst_cmplt_1_1 <= ((_lsu_ifu_ldst_cmplt_1_1_95 | intld_byp_cmplt_1_1) | ldst_cmplt_late_1_d1)
    _lsu_ifu_ldst_cmplt_2_2_96 = ((((l2fill_vld_e & (~ignore_fill)) & (~l2fill_fpld_e)) & (~lsu_cpx_pkt_atm_st_cmplt)) & (~(lsu_cpx_pkt_ld_err[1] & lsu_nceen_d1[2])))
    _lsu_ifu_ldst_cmplt_2_2_97 = (((stxa_internal_d2 & thread2_w3) | stxa_stall_wr_cmplt2_d1) | (_lsu_ifu_ldst_cmplt_2_2_96 & dfill_thread2))
    lsu_ifu_ldst_cmplt_2_2 <= ((_lsu_ifu_ldst_cmplt_2_2_97 | intld_byp_cmplt_2_2) | ldst_cmplt_late_2_d1)
    _lsu_ifu_ldst_cmplt_3_3_98 = ((((l2fill_vld_e & (~ignore_fill)) & (~l2fill_fpld_e)) & (~lsu_cpx_pkt_atm_st_cmplt)) & (~(lsu_cpx_pkt_ld_err[1] & lsu_nceen_d1[3])))
    _lsu_ifu_ldst_cmplt_3_3_99 = (((stxa_internal_d2 & thread3_w3) | stxa_stall_wr_cmplt3_d1) | (_lsu_ifu_ldst_cmplt_3_3_98 & dfill_thread3))
    lsu_ifu_ldst_cmplt_3_3 <= ((_lsu_ifu_ldst_cmplt_3_3_99 | intld_byp_cmplt_3_3) | ldst_cmplt_late_3_d1)
    lsu_ifu_ldst_cmplt <= cat(
      lsu_ifu_ldst_cmplt_3_3, lsu_ifu_ldst_cmplt_2_2, lsu_ifu_ldst_cmplt_1_1, lsu_ifu_ldst_cmplt_0_0
    )
    fifo_top_0_0 <= (~asi_fifo0_vld)
    fifo_top_1_1 <= ((~asi_fifo1_vld) & asi_fifo0_vld)
    fifo_top_2_2 <= (((~asi_fifo2_vld) & asi_fifo1_vld) & asi_fifo0_vld)
    fifo_top_3_3 <= ((((~asi_fifo3_vld) & asi_fifo2_vld) & asi_fifo1_vld) & asi_fifo0_vld)
    fifo_top <= cat(fifo_top_3_3, fifo_top_2_2, fifo_top_1_1, fifo_top_0_0)
    fifo_top_wr_0_0 <= (fifo_top_0_0 & fifo_wr)
    fifo_top_wr_1_1 <= (fifo_top_1_1 & fifo_wr)
    fifo_top_wr_2_2 <= (fifo_top_2_2 & fifo_wr)
    fifo_top_wr_3_3 <= (fifo_top_3_3 & fifo_wr)
    fifo_top_wr <= cat(fifo_top_wr_3_3, fifo_top_wr_2_2, fifo_top_wr_1_1, fifo_top_wr_0_0)
    tlb_st_data_sel_m_0_0 <= ((tlb_access_sel_thrd0 & (~st_sqsh_m)) | (st_sqsh_m & thread0_m))
    tlb_st_data_sel_m_1_1 <= ((tlb_access_sel_thrd1 & (~st_sqsh_m)) | (st_sqsh_m & thread1_m))
    tlb_st_data_sel_m_2_2 <= ((tlb_access_sel_thrd2 & (~st_sqsh_m)) | (st_sqsh_m & thread2_m))
    tlb_st_data_sel_m_3_3 <= (~reduce_or(cat(tlb_st_data_sel_m_2_2, tlb_st_data_sel_m_1_1, tlb_st_data_sel_m_0_0)))
    tlb_st_data_sel_m <= cat(tlb_st_data_sel_m_3_3, tlb_st_data_sel_m_2_2, tlb_st_data_sel_m_1_1, tlb_st_data_sel_m_0_0)
    lsu_tlb_st_sel_m_0_0 <= (tlb_st_data_sel_m_0_0 & (~rst_tri_en))
    lsu_tlb_st_sel_m_1_1 <= (tlb_st_data_sel_m_1_1 & (~rst_tri_en))
    lsu_tlb_st_sel_m_2_2 <= (tlb_st_data_sel_m_2_2 & (~rst_tri_en))
    lsu_tlb_st_sel_m_3_3 <= (tlb_st_data_sel_m_3_3 | rst_tri_en)
    lsu_tlb_st_sel_m <= cat(lsu_tlb_st_sel_m_3_3, lsu_tlb_st_sel_m_2_2, lsu_tlb_st_sel_m_1_1, lsu_tlb_st_sel_m_0_0)
    lsu_tlu_tlb_access_tid_m_0_0 <= (tlb_access_sel_thrd1 | tlb_access_sel_thrd3)
    lsu_tlu_tlb_access_tid_m_1_1 <= (tlb_access_sel_thrd2 | tlb_access_sel_thrd3)
    lsu_tlu_tlb_access_tid_m <= cat(lsu_tlu_tlb_access_tid_m_1_1, lsu_tlu_tlb_access_tid_m_0_0)
    ackcnt_en_0_0 <= (lsu_stb_rmo_st_issue[0] ^ lsu_cpx_rmo_st_ack[0])
    ackcnt_en_1_1 <= (lsu_stb_rmo_st_issue[1] ^ lsu_cpx_rmo_st_ack[1])
    ackcnt_en_2_2 <= (lsu_stb_rmo_st_issue[2] ^ lsu_cpx_rmo_st_ack[2])
    ackcnt_en_3_3 <= (lsu_stb_rmo_st_issue[3] ^ lsu_cpx_rmo_st_ack[3])
    ackcnt_en <= cat(ackcnt_en_3_3, ackcnt_en_2_2, ackcnt_en_1_1, ackcnt_en_0_0)
    no_spc_rmo_st_0_0 <= (~reduce_or(ackcnt0))
    no_spc_rmo_st_1_1 <= (~reduce_or(ackcnt1))
    no_spc_rmo_st_2_2 <= (~reduce_or(ackcnt2))
    no_spc_rmo_st_3_3 <= (~reduce_or(ackcnt3))
    no_spc_rmo_st <= cat(no_spc_rmo_st_3_3, no_spc_rmo_st_2_2, no_spc_rmo_st_1_1, no_spc_rmo_st_0_0)
    lsu_outstanding_rmo_st_max_0_0 <= ackcnt0[3]
    lsu_outstanding_rmo_st_max_1_1 <= ackcnt1[3]
    lsu_outstanding_rmo_st_max_2_2 <= ackcnt2[3]
    lsu_outstanding_rmo_st_max_3_3 <= ackcnt3[3]
    lsu_outstanding_rmo_st_max <= cat(
      lsu_outstanding_rmo_st_max_3_3, lsu_outstanding_rmo_st_max_2_2, lsu_outstanding_rmo_st_max_1_1,
      lsu_outstanding_rmo_st_max_0_0
    )
    ctxt_sel_e_2_2 <= (thread_nctxt | ((~(thread_pctxt | thread_sctxt)) & (~(alt_space_e & (asi_internal_e | (~recognized_asi_e))))))
    ctxt_sel_e <= cat(ctxt_sel_e_2_2, thread_sctxt, thread_pctxt)
    dtag_parity_error_0_0 <= ((lsu_rd_dtag_parity_g[0] & dva_vld_g[0]) & dtag_perr_en)
    dtag_parity_error_1_1 <= ((lsu_rd_dtag_parity_g[1] & dva_vld_g[1]) & dtag_perr_en)
    dtag_parity_error_2_2 <= ((lsu_rd_dtag_parity_g[2] & dva_vld_g[2]) & dtag_perr_en)
    dtag_parity_error_3_3 <= ((lsu_rd_dtag_parity_g[3] & dva_vld_g[3]) & dtag_perr_en)
    dtag_parity_error <= cat(dtag_parity_error_3_3, dtag_parity_error_2_2, dtag_parity_error_1_1, dtag_parity_error_0_0)
    tlb_err_en_w2_0_0 <= (tte_data_perror_unc_w2 & thread0_w2)
    tlb_err_en_w2_1_1 <= (tte_data_perror_unc_w2 & thread1_w2)
    tlb_err_en_w2_2_2 <= (tte_data_perror_unc_w2 & thread2_w2)
    tlb_err_en_w2_3_3 <= (tte_data_perror_unc_w2 & thread3_w2)
    tlb_err_en_w2 <= cat(tlb_err_en_w2_3_3, tlb_err_en_w2_2_2, tlb_err_en_w2_1_1, tlb_err_en_w2_0_0)
    intld_byp_cmplt_0_0 <= (ld_thrd_byp_sel_e_0_0 & (~(ldbyp0_fpld | squash_byp_cmplt_0_0)))
    intld_byp_cmplt_1_1 <= (ld_thrd_byp_sel_e_1_1 & (~(ldbyp1_fpld | squash_byp_cmplt_1_1)))
    intld_byp_cmplt_2_2 <= (ld_thrd_byp_sel_e_2_2 & (~(ldbyp2_fpld | squash_byp_cmplt_2_2)))
    intld_byp_cmplt_3_3 <= (ld_thrd_byp_sel_e_3_3 & (~(ldbyp3_fpld | squash_byp_cmplt_3_3)))
    intld_byp_cmplt <= cat(intld_byp_cmplt_3_3, intld_byp_cmplt_2_2, intld_byp_cmplt_1_1, intld_byp_cmplt_0_0)
    lmq_byp_data_fmx_sel_0_0 <= (int_ldxa_vld & thread0_w2)
    lmq_byp_data_fmx_sel_1_1 <= (int_ldxa_vld & thread1_w2)
    lmq_byp_data_fmx_sel_2_2 <= (int_ldxa_vld & thread2_w2)
    lmq_byp_data_fmx_sel_3_3 <= (int_ldxa_vld & thread3_w2)
    lmq_byp_data_fmx_sel <= cat(
      lmq_byp_data_fmx_sel_3_3, lmq_byp_data_fmx_sel_2_2, lmq_byp_data_fmx_sel_1_1,
      lmq_byp_data_fmx_sel_0_0
    )
    lmq_byp_data_en_w2_0_0 <= (reduce_or(lmq_byp_data_sel0) | lmq_byp_data_fmx_sel_0_0)
    lmq_byp_data_en_w2_1_1 <= (reduce_or(lmq_byp_data_sel1) | lmq_byp_data_fmx_sel_1_1)
    lmq_byp_data_en_w2_2_2 <= (reduce_or(lmq_byp_data_sel2) | lmq_byp_data_fmx_sel_2_2)
    lmq_byp_data_en_w2_3_3 <= (reduce_or(lmq_byp_data_sel3) | lmq_byp_data_fmx_sel_3_3)
    lmq_byp_data_en_w2 <= cat(
      lmq_byp_data_en_w2_3_3, lmq_byp_data_en_w2_2_2, lmq_byp_data_en_w2_1_1, lmq_byp_data_en_w2_0_0
    )
    _ldxa_illgl_va_cmplt_0_0_100 = (((ifu_lsu_ldxa_data_vld_w2 & ifu_lsu_ldxa_illgl_va_w2) & ifu_ldxa_thread0_w2) | ((spu_lsu_ldxa_data_vld_w2 & spu_lsu_ldxa_illgl_va_w2) & spu_ldxa_thread0_w2))
    ldxa_illgl_va_cmplt_0_0 <= ((_ldxa_illgl_va_cmplt_0_0_100 | (int_ldxa_ivld & thread0_w2)) | lsu_asi_illgl_va_cmplt_w2[0])
    _ldxa_illgl_va_cmplt_1_1_101 = (((ifu_lsu_ldxa_data_vld_w2 & ifu_lsu_ldxa_illgl_va_w2) & ifu_ldxa_thread1_w2) | ((spu_lsu_ldxa_data_vld_w2 & spu_lsu_ldxa_illgl_va_w2) & spu_ldxa_thread1_w2))
    ldxa_illgl_va_cmplt_1_1 <= ((_ldxa_illgl_va_cmplt_1_1_101 | (int_ldxa_ivld & thread1_w2)) | lsu_asi_illgl_va_cmplt_w2[1])
    _ldxa_illgl_va_cmplt_2_2_102 = (((ifu_lsu_ldxa_data_vld_w2 & ifu_lsu_ldxa_illgl_va_w2) & ifu_ldxa_thread2_w2) | ((spu_lsu_ldxa_data_vld_w2 & spu_lsu_ldxa_illgl_va_w2) & spu_ldxa_thread2_w2))
    ldxa_illgl_va_cmplt_2_2 <= ((_ldxa_illgl_va_cmplt_2_2_102 | (int_ldxa_ivld & thread2_w2)) | lsu_asi_illgl_va_cmplt_w2[2])
    _ldxa_illgl_va_cmplt_3_3_103 = (((ifu_lsu_ldxa_data_vld_w2 & ifu_lsu_ldxa_illgl_va_w2) & ifu_ldxa_thread3_w2) | ((spu_lsu_ldxa_data_vld_w2 & spu_lsu_ldxa_illgl_va_w2) & spu_ldxa_thread3_w2))
    ldxa_illgl_va_cmplt_3_3 <= ((_ldxa_illgl_va_cmplt_3_3_103 | (int_ldxa_ivld & thread3_w2)) | lsu_asi_illgl_va_cmplt_w2[3])
    ldxa_illgl_va_cmplt <= cat(
      ldxa_illgl_va_cmplt_3_3, ldxa_illgl_va_cmplt_2_2, ldxa_illgl_va_cmplt_1_1,
      ldxa_illgl_va_cmplt_0_0
    )
    lmq_byp_ldxa_sel0_0_0 <= (ifu_ldxa_vld & ifu_ldxa_thread0_w2)
    lmq_byp_ldxa_sel0_1_1 <= (spu_ldxa_vld & spu_ldxa_thread0_w2)
    lmq_byp_ldxa_sel0_2_2 <= ((lsu_asi_rd_en_w2 & thread0_w2) | ldxa_tlbrd0_w3)
    lmq_byp_ldxa_sel0 <= cat(lmq_byp_ldxa_sel0_2_2, lmq_byp_ldxa_sel0_1_1, lmq_byp_ldxa_sel0_0_0)
    _lmq_byp_data_sel0_0_0_104 = ((ld_stb_full_raw_w3 & (~((ldd_force_l2access_w3 | atomic_w3) | dtlb_perror_en_w3))) & thread0_w3)
    lmq_byp_data_sel0_0_0 <= (_lmq_byp_data_sel0_0_0_104 & ld_inst_vld_w3)
    lmq_byp_data_sel0_1_1 <= (((((~lmq_byp_data_sel0_0_0) & memref_e) & thread0_e) & (~ifu_lsu_casa_e)) & (~(((fraw_annul0 | fraw_annul0_d1) | ldst_miss0) | ldst_miss0_d1)))
    _lmq_byp_data_sel0_2_2_105 = ((((~reduce_or(cat(lmq_byp_data_sel0_1_1, lmq_byp_data_sel0_0_0))) & casa_g) & thread0_g) & lsu_inst_vld_w)
    lmq_byp_data_sel0_2_2 <= (_lmq_byp_data_sel0_2_2_105 & (~fraw_annul0_d1))
    lmq_byp_data_sel0_3_3 <= reduce_or(lmq_byp_ldxa_sel0)
    lmq_byp_data_sel0 <= cat(lmq_byp_data_sel0_3_3, lmq_byp_data_sel0_2_2, lmq_byp_data_sel0_1_1, lmq_byp_data_sel0_0_0)
    lmq_byp_ldxa_sel1_0_0 <= (ifu_ldxa_vld & ifu_ldxa_thread1_w2)
    lmq_byp_ldxa_sel1_1_1 <= (spu_ldxa_vld & spu_ldxa_thread1_w2)
    lmq_byp_ldxa_sel1_2_2 <= ((lsu_asi_rd_en_w2 & thread1_w2) | ldxa_tlbrd1_w3)
    lmq_byp_ldxa_sel1 <= cat(lmq_byp_ldxa_sel1_2_2, lmq_byp_ldxa_sel1_1_1, lmq_byp_ldxa_sel1_0_0)
    _lmq_byp_data_sel1_0_0_106 = ((ld_stb_full_raw_w3 & (~((ldd_force_l2access_w3 | atomic_w3) | dtlb_perror_en_w3))) & ld_inst_vld_w3)
    lmq_byp_data_sel1_0_0 <= (_lmq_byp_data_sel1_0_0_106 & thread1_w3)
    lmq_byp_data_sel1_1_1 <= (((((~lmq_byp_data_sel1_0_0) & memref_e) & thread1_e) & (~ifu_lsu_casa_e)) & (~(((fraw_annul1 | fraw_annul1_d1) | ldst_miss1) | ldst_miss1_d1)))
    _lmq_byp_data_sel1_2_2_107 = ((((~reduce_or(cat(lmq_byp_data_sel1_1_1, lmq_byp_data_sel1_0_0))) & casa_g) & thread1_g) & lsu_inst_vld_w)
    lmq_byp_data_sel1_2_2 <= (_lmq_byp_data_sel1_2_2_107 & (~fraw_annul1_d1))
    lmq_byp_data_sel1_3_3 <= reduce_or(lmq_byp_ldxa_sel1)
    lmq_byp_data_sel1 <= cat(lmq_byp_data_sel1_3_3, lmq_byp_data_sel1_2_2, lmq_byp_data_sel1_1_1, lmq_byp_data_sel1_0_0)
    lmq_byp_ldxa_sel2_0_0 <= (ifu_ldxa_vld & ifu_ldxa_thread2_w2)
    lmq_byp_ldxa_sel2_1_1 <= (spu_ldxa_vld & spu_ldxa_thread2_w2)
    lmq_byp_ldxa_sel2_2_2 <= ((lsu_asi_rd_en_w2 & thread2_w2) | ldxa_tlbrd2_w3)
    lmq_byp_ldxa_sel2 <= cat(lmq_byp_ldxa_sel2_2_2, lmq_byp_ldxa_sel2_1_1, lmq_byp_ldxa_sel2_0_0)
    lmq_byp_data_sel2_0_0 <= (_lmq_byp_data_sel1_0_0_106 & thread2_w3)
    lmq_byp_data_sel2_1_1 <= (((((~lmq_byp_data_sel2_0_0) & memref_e) & thread2_e) & (~ifu_lsu_casa_e)) & (~(((fraw_annul2 | fraw_annul2_d1) | ldst_miss2) | ldst_miss2_d1)))
    _lmq_byp_data_sel2_2_2_108 = ((((~reduce_or(cat(lmq_byp_data_sel2_1_1, lmq_byp_data_sel2_0_0))) & casa_g) & thread2_g) & lsu_inst_vld_w)
    lmq_byp_data_sel2_2_2 <= (_lmq_byp_data_sel2_2_2_108 & (~fraw_annul2_d1))
    lmq_byp_data_sel2_3_3 <= reduce_or(lmq_byp_ldxa_sel2)
    lmq_byp_data_sel2 <= cat(lmq_byp_data_sel2_3_3, lmq_byp_data_sel2_2_2, lmq_byp_data_sel2_1_1, lmq_byp_data_sel2_0_0)
    lmq_byp_ldxa_sel3_0_0 <= (ifu_ldxa_vld & ifu_ldxa_thread3_w2)
    lmq_byp_ldxa_sel3_1_1 <= (spu_ldxa_vld & spu_ldxa_thread3_w2)
    lmq_byp_ldxa_sel3_2_2 <= ((lsu_asi_rd_en_w2 & thread3_w2) | ldxa_tlbrd3_w3)
    lmq_byp_ldxa_sel3 <= cat(lmq_byp_ldxa_sel3_2_2, lmq_byp_ldxa_sel3_1_1, lmq_byp_ldxa_sel3_0_0)
    lmq_byp_data_sel3_0_0 <= (_lmq_byp_data_sel1_0_0_106 & thread3_w3)
    lmq_byp_data_sel3_1_1 <= (((((~lmq_byp_data_sel3_0_0) & memref_e) & thread3_e) & (~ifu_lsu_casa_e)) & (~(((fraw_annul3 | fraw_annul3_d1) | ldst_miss3) | ldst_miss3_d1)))
    _lmq_byp_data_sel3_2_2_109 = ((((~reduce_or(cat(lmq_byp_data_sel3_1_1, lmq_byp_data_sel3_0_0))) & casa_g) & thread3_g) & lsu_inst_vld_w)
    lmq_byp_data_sel3_2_2 <= (_lmq_byp_data_sel3_2_2_109 & (~fraw_annul3_d1))
    lmq_byp_data_sel3_3_3 <= reduce_or(lmq_byp_ldxa_sel3)
    lmq_byp_data_sel3 <= cat(lmq_byp_data_sel3_3_3, lmq_byp_data_sel3_2_2, lmq_byp_data_sel3_1_1, lmq_byp_data_sel3_0_0)
    bypass_sel_0_0 <= mux(lsu_dcache_rand[0], ldbyp0_vld, (ldbyp0_vld & (~((ldbyp3_vld | ldbyp2_vld) | ldbyp1_vld))))
    bypass_sel_1_1 <= mux(lsu_dcache_rand[0], (ldbyp1_vld & (~ldbyp0_vld)), (ldbyp1_vld & (~(ldbyp3_vld | ldbyp2_vld))))
    bypass_sel_2_2 <= mux(lsu_dcache_rand[0], (ldbyp2_vld & (~(ldbyp0_vld | ldbyp1_vld))), (ldbyp2_vld & (~ldbyp3_vld)))
    bypass_sel_3_3 <= mux(lsu_dcache_rand[0], (ldbyp3_vld & (~((ldbyp0_vld | ldbyp1_vld) | ldbyp2_vld))), ldbyp3_vld)
    bypass_sel <= cat(bypass_sel_3_3, bypass_sel_2_2, bypass_sel_1_1, bypass_sel_0_0)
    ld_thrd_byp_sel_e_0_0 <= (bypass_sel_0_0 & lsu_irf_raw_byp_e)
    ld_thrd_byp_sel_e_1_1 <= (bypass_sel_1_1 & lsu_irf_raw_byp_e)
    ld_thrd_byp_sel_e_2_2 <= (bypass_sel_2_2 & lsu_irf_raw_byp_e)
    ld_thrd_byp_sel_e_3_3 <= (bypass_sel_3_3 & lsu_irf_raw_byp_e)
    ld_thrd_byp_sel_e <= cat(ld_thrd_byp_sel_e_3_3, ld_thrd_byp_sel_e_2_2, ld_thrd_byp_sel_e_1_1, ld_thrd_byp_sel_e_0_0)
    ld_thrd_byp_mxsel_m_0_0 <= (ld_thrd_byp_sel_m[0] & (~rst_tri_en))
    ld_thrd_byp_mxsel_m_1_1 <= (ld_thrd_byp_sel_m[1] & (~rst_tri_en))
    ld_thrd_byp_mxsel_m_2_2 <= (ld_thrd_byp_sel_m[2] & (~rst_tri_en))
    ld_thrd_byp_mxsel_m_3_3 <= ((~reduce_or(ld_thrd_byp_sel_m[2..0])) | rst_tri_en)
    ld_thrd_byp_mxsel_m <= cat(
      ld_thrd_byp_mxsel_m_3_3, ld_thrd_byp_mxsel_m_2_2, ld_thrd_byp_mxsel_m_1_1,
      ld_thrd_byp_mxsel_m_0_0
    )
    lmq_byp_ldxa_mxsel0_1_0 <= cat(lmq_byp_ldxa_sel0_1_1, lmq_byp_ldxa_sel0_0_0)
    lmq_byp_ldxa_mxsel0_2_2 <= (~reduce_or(cat(lmq_byp_ldxa_sel0_1_1, lmq_byp_ldxa_sel0_0_0)))
    lmq_byp_ldxa_mxsel0 <= cat(lmq_byp_ldxa_mxsel0_2_2, lmq_byp_ldxa_mxsel0_1_0)
    lmq_byp_ldxa_mxsel1_1_0 <= cat(lmq_byp_ldxa_sel1_1_1, lmq_byp_ldxa_sel1_0_0)
    lmq_byp_ldxa_mxsel1_2_2 <= (~reduce_or(cat(lmq_byp_ldxa_sel1_1_1, lmq_byp_ldxa_sel1_0_0)))
    lmq_byp_ldxa_mxsel1 <= cat(lmq_byp_ldxa_mxsel1_2_2, lmq_byp_ldxa_mxsel1_1_0)
    lmq_byp_ldxa_mxsel2_1_0 <= cat(lmq_byp_ldxa_sel2_1_1, lmq_byp_ldxa_sel2_0_0)
    lmq_byp_ldxa_mxsel2_2_2 <= (~reduce_or(cat(lmq_byp_ldxa_sel2_1_1, lmq_byp_ldxa_sel2_0_0)))
    lmq_byp_ldxa_mxsel2 <= cat(lmq_byp_ldxa_mxsel2_2_2, lmq_byp_ldxa_mxsel2_1_0)
    lmq_byp_ldxa_mxsel3_1_0 <= cat(lmq_byp_ldxa_sel3_1_1, lmq_byp_ldxa_sel3_0_0)
    lmq_byp_ldxa_mxsel3_2_2 <= (~reduce_or(cat(lmq_byp_ldxa_sel3_1_1, lmq_byp_ldxa_sel3_0_0)))
    lmq_byp_ldxa_mxsel3 <= cat(lmq_byp_ldxa_mxsel3_2_2, lmq_byp_ldxa_mxsel3_1_0)
    lmq_byp_data_mxsel0_0_0 <= ((lmq_byp_data_sel0_0_0 & (~rst_tri_en)) | sehold)
    lmq_byp_data_mxsel0_1_1 <= ((lmq_byp_data_sel0_1_1 & (~rst_tri_en)) & (~sehold))
    lmq_byp_data_mxsel0_2_2 <= ((lmq_byp_data_sel0_2_2 & (~rst_tri_en)) & (~sehold))
    _lmq_byp_data_mxsel0_3_3_110 = ((~reduce_or(cat(lmq_byp_data_sel0_2_2, lmq_byp_data_sel0_1_1, lmq_byp_data_sel0_0_0))) | rst_tri_en)
    lmq_byp_data_mxsel0_3_3 <= (_lmq_byp_data_mxsel0_3_3_110 & (~sehold))
    lmq_byp_data_mxsel0 <= cat(
      lmq_byp_data_mxsel0_3_3, lmq_byp_data_mxsel0_2_2, lmq_byp_data_mxsel0_1_1,
      lmq_byp_data_mxsel0_0_0
    )
    lmq_byp_data_mxsel1_0_0 <= ((lmq_byp_data_sel1_0_0 & (~rst_tri_en)) | sehold)
    lmq_byp_data_mxsel1_1_1 <= ((lmq_byp_data_sel1_1_1 & (~rst_tri_en)) & (~sehold))
    lmq_byp_data_mxsel1_2_2 <= ((lmq_byp_data_sel1_2_2 & (~rst_tri_en)) & (~sehold))
    _lmq_byp_data_mxsel1_3_3_111 = ((~reduce_or(cat(lmq_byp_data_sel1_2_2, lmq_byp_data_sel1_1_1, lmq_byp_data_sel1_0_0))) | rst_tri_en)
    lmq_byp_data_mxsel1_3_3 <= (_lmq_byp_data_mxsel1_3_3_111 & (~sehold))
    lmq_byp_data_mxsel1 <= cat(
      lmq_byp_data_mxsel1_3_3, lmq_byp_data_mxsel1_2_2, lmq_byp_data_mxsel1_1_1,
      lmq_byp_data_mxsel1_0_0
    )
    lmq_byp_data_mxsel2_0_0 <= ((lmq_byp_data_sel2_0_0 & (~rst_tri_en)) | sehold)
    lmq_byp_data_mxsel2_1_1 <= ((lmq_byp_data_sel2_1_1 & (~rst_tri_en)) & (~sehold))
    lmq_byp_data_mxsel2_2_2 <= ((lmq_byp_data_sel2_2_2 & (~rst_tri_en)) & (~sehold))
    _lmq_byp_data_mxsel2_3_3_112 = ((~reduce_or(cat(lmq_byp_data_sel2_2_2, lmq_byp_data_sel2_1_1, lmq_byp_data_sel2_0_0))) | rst_tri_en)
    lmq_byp_data_mxsel2_3_3 <= (_lmq_byp_data_mxsel2_3_3_112 & (~sehold))
    lmq_byp_data_mxsel2 <= cat(
      lmq_byp_data_mxsel2_3_3, lmq_byp_data_mxsel2_2_2, lmq_byp_data_mxsel2_1_1,
      lmq_byp_data_mxsel2_0_0
    )
    lmq_byp_data_mxsel3_0_0 <= ((lmq_byp_data_sel3_0_0 & (~rst_tri_en)) | sehold)
    lmq_byp_data_mxsel3_1_1 <= ((lmq_byp_data_sel3_1_1 & (~rst_tri_en)) & (~sehold))
    lmq_byp_data_mxsel3_2_2 <= ((lmq_byp_data_sel3_2_2 & (~rst_tri_en)) & (~sehold))
    _lmq_byp_data_mxsel3_3_3_113 = ((~reduce_or(cat(lmq_byp_data_sel3_2_2, lmq_byp_data_sel3_1_1, lmq_byp_data_sel3_0_0))) | rst_tri_en)
    lmq_byp_data_mxsel3_3_3 <= (_lmq_byp_data_mxsel3_3_3_113 & (~sehold))
    lmq_byp_data_mxsel3 <= cat(
      lmq_byp_data_mxsel3_3_3, lmq_byp_data_mxsel3_2_2, lmq_byp_data_mxsel3_1_1,
      lmq_byp_data_mxsel3_0_0
    )
    _squash_byp_cmplt_0_0_114 = (((((cam_perr_unc0 | asi_data_perr0) | asi_tag_perr0) | ifu_unc_err0) & lsu_nceen_d1[0]) | pend_atm_ld_ue_0_0)
    squash_byp_cmplt_0_0 <= (_squash_byp_cmplt_0_0_114 | spubyp0_trap)
    _squash_byp_cmplt_1_1_115 = (((((cam_perr_unc1 | asi_data_perr1) | asi_tag_perr1) | ifu_unc_err1) & lsu_nceen_d1[1]) | pend_atm_ld_ue_1_1)
    squash_byp_cmplt_1_1 <= (_squash_byp_cmplt_1_1_115 | spubyp1_trap)
    _squash_byp_cmplt_2_2_116 = (((((cam_perr_unc2 | asi_data_perr2) | asi_tag_perr2) | ifu_unc_err2) & lsu_nceen_d1[2]) | pend_atm_ld_ue_2_2)
    squash_byp_cmplt_2_2 <= (_squash_byp_cmplt_2_2_116 | spubyp2_trap)
    _squash_byp_cmplt_3_3_117 = (((((cam_perr_unc3 | asi_data_perr3) | asi_tag_perr3) | ifu_unc_err3) & lsu_nceen_d1[3]) | pend_atm_ld_ue_3_3)
    squash_byp_cmplt_3_3 <= (_squash_byp_cmplt_3_3_117 | spubyp3_trap)
    squash_byp_cmplt <= cat(squash_byp_cmplt_3_3, squash_byp_cmplt_2_2, squash_byp_cmplt_1_1, squash_byp_cmplt_0_0)
    async_err_tid_e_0_0 <= (ld_thrd_byp_sel_e_1_1 | ld_thrd_byp_sel_e_3_3)
    async_err_tid_e_1_1 <= (ld_thrd_byp_sel_e_3_3 | ld_thrd_byp_sel_e_2_2)
    async_err_tid_e <= cat(async_err_tid_e_1_1, async_err_tid_e_0_0)
    lsu_err_addr_sel_0_0 <= (sync_error_sel & (~rst_tri_en))
    lsu_err_addr_sel_1_1 <= (async_error_sel & (~rst_tri_en))
    lsu_err_addr_sel_2_2 <= ((~(sync_error_sel | async_error_sel)) | rst_tri_en)
    lsu_err_addr_sel <= cat(lsu_err_addr_sel_2_2, lsu_err_addr_sel_1_1, lsu_err_addr_sel_0_0)
    lsu_encd_way_hit_0_0 <= (cache_way_hit_buf1[1] | cache_way_hit_buf1[3])
    lsu_encd_way_hit_1_1 <= (cache_way_hit_buf1[2] | cache_way_hit_buf1[3])
    lsu_encd_way_hit <= cat(lsu_encd_way_hit_1_1, lsu_encd_way_hit_0_0)
    rwaddr_dcd_part_0_0 <= (((~rwaddr_enc[2]) & (~rwaddr_enc[1])) & (~rwaddr_enc[0]))
    rwaddr_dcd_part_1_1 <= (((~rwaddr_enc[2]) & (~rwaddr_enc[1])) & rwaddr_enc[0])
    rwaddr_dcd_part_2_2 <= (((~rwaddr_enc[2]) & rwaddr_enc[1]) & (~rwaddr_enc[0]))
    rwaddr_dcd_part_3_3 <= (((~rwaddr_enc[2]) & rwaddr_enc[1]) & rwaddr_enc[0])
    rwaddr_dcd_part_4_4 <= ((rwaddr_enc[2] & (~rwaddr_enc[1])) & (~rwaddr_enc[0]))
    rwaddr_dcd_part_5_5 <= ((rwaddr_enc[2] & (~rwaddr_enc[1])) & rwaddr_enc[0])
    rwaddr_dcd_part_6_6 <= ((rwaddr_enc[2] & rwaddr_enc[1]) & (~rwaddr_enc[0]))
    rwaddr_dcd_part_7_7 <= ((rwaddr_enc[2] & rwaddr_enc[1]) & rwaddr_enc[0])
    rwaddr_dcd_part <= cat(
      rwaddr_dcd_part_7_7, rwaddr_dcd_part_6_6, rwaddr_dcd_part_5_5, rwaddr_dcd_part_4_4,
      rwaddr_dcd_part_3_3, rwaddr_dcd_part_2_2, rwaddr_dcd_part_1_1, rwaddr_dcd_part_0_0
    )
    waddr_dcd_part_0_0 <= (((~waddr_enc[2]) & (~waddr_enc[1])) & (~waddr_enc[0]))
    waddr_dcd_part_1_1 <= (((~waddr_enc[2]) & (~waddr_enc[1])) & waddr_enc[0])
    waddr_dcd_part_2_2 <= (((~waddr_enc[2]) & waddr_enc[1]) & (~waddr_enc[0]))
    waddr_dcd_part_3_3 <= (((~waddr_enc[2]) & waddr_enc[1]) & waddr_enc[0])
    waddr_dcd_part_4_4 <= ((waddr_enc[2] & (~waddr_enc[1])) & (~waddr_enc[0]))
    waddr_dcd_part_5_5 <= ((waddr_enc[2] & (~waddr_enc[1])) & waddr_enc[0])
    waddr_dcd_part_6_6 <= ((waddr_enc[2] & waddr_enc[1]) & (~waddr_enc[0]))
    waddr_dcd_part_7_7 <= ((waddr_enc[2] & waddr_enc[1]) & waddr_enc[0])
    waddr_dcd_part <= cat(
      waddr_dcd_part_7_7, waddr_dcd_part_6_6, waddr_dcd_part_5_5, waddr_dcd_part_4_4,
      waddr_dcd_part_3_3, waddr_dcd_part_2_2, waddr_dcd_part_1_1, waddr_dcd_part_0_0
    )
    waddr_dcd_0_0 <= ((~waddr_enc[3]) & waddr_dcd_part_0_0)
    waddr_dcd_1_1 <= ((~waddr_enc[3]) & waddr_dcd_part_1_1)
    waddr_dcd_2_2 <= ((~waddr_enc[3]) & waddr_dcd_part_2_2)
    waddr_dcd_3_3 <= ((~waddr_enc[3]) & waddr_dcd_part_3_3)
    waddr_dcd_4_4 <= ((~waddr_enc[3]) & waddr_dcd_part_4_4)
    waddr_dcd_5_5 <= ((~waddr_enc[3]) & waddr_dcd_part_5_5)
    waddr_dcd_6_6 <= ((~waddr_enc[3]) & waddr_dcd_part_6_6)
    waddr_dcd_7_7 <= ((~waddr_enc[3]) & waddr_dcd_part_7_7)
    waddr_dcd_8_8 <= (waddr_enc[3] & waddr_dcd_part_0_0)
    waddr_dcd_9_9 <= (waddr_enc[3] & waddr_dcd_part_1_1)
    waddr_dcd_10_10 <= (waddr_enc[3] & waddr_dcd_part_2_2)
    waddr_dcd_11_11 <= (waddr_enc[3] & waddr_dcd_part_3_3)
    waddr_dcd_12_12 <= (waddr_enc[3] & waddr_dcd_part_4_4)
    waddr_dcd_13_13 <= (waddr_enc[3] & waddr_dcd_part_5_5)
    waddr_dcd_14_14 <= (waddr_enc[3] & waddr_dcd_part_6_6)
    waddr_dcd_15_15 <= (waddr_enc[3] & waddr_dcd_part_7_7)
    waddr_dcd <= cat(
      waddr_dcd_15_15, waddr_dcd_14_14, waddr_dcd_13_13, waddr_dcd_12_12, waddr_dcd_11_11,
      waddr_dcd_10_10, waddr_dcd_9_9, waddr_dcd_8_8, waddr_dcd_7_7, waddr_dcd_6_6, waddr_dcd_5_5,
      waddr_dcd_4_4, waddr_dcd_3_3, waddr_dcd_2_2, waddr_dcd_1_1, waddr_dcd_0_0
    )
    _byte_wr_enable_0_0_118 = (((write_16byte_e | waddr_dcd_15_15) | (wr_hword & waddr_dcd_14_14)) | (wr_word & waddr_dcd_12_12))
    byte_wr_enable_0_0 <= (_byte_wr_enable_0_0_118 | (wr_dword & waddr_dcd_8_8))
    byte_wr_enable_1_1 <= (((write_16byte_e | waddr_dcd_14_14) | (wr_word & waddr_dcd_12_12)) | (wr_dword & waddr_dcd_8_8))
    _byte_wr_enable_2_2_119 = (((write_16byte_e | waddr_dcd_13_13) | (wr_hword & waddr_dcd_12_12)) | (wr_word & waddr_dcd_12_12))
    byte_wr_enable_2_2 <= (_byte_wr_enable_2_2_119 | (wr_dword & waddr_dcd_8_8))
    byte_wr_enable_3_3 <= ((write_16byte_e | waddr_dcd_12_12) | (wr_dword & waddr_dcd_8_8))
    _byte_wr_enable_4_4_120 = (((write_16byte_e | waddr_dcd_11_11) | (wr_hword & waddr_dcd_10_10)) | (wr_word & waddr_dcd_8_8))
    byte_wr_enable_4_4 <= (_byte_wr_enable_4_4_120 | (wr_dword & waddr_dcd_8_8))
    byte_wr_enable_5_5 <= (((write_16byte_e | waddr_dcd_10_10) | (wr_word & waddr_dcd_8_8)) | (wr_dword & waddr_dcd_8_8))
    byte_wr_enable_6_6 <= ((((write_16byte_e | waddr_dcd_9_9) | (wr_hword & waddr_dcd_8_8)) | (wr_word & waddr_dcd_8_8)) | (wr_dword & waddr_dcd_8_8))
    byte_wr_enable_7_7 <= (write_16byte_e | waddr_dcd_8_8)
    byte_wr_enable_8_8 <= ((((write_16byte_e | waddr_dcd_7_7) | (wr_hword & waddr_dcd_6_6)) | (wr_word & waddr_dcd_4_4)) | (wr_dword & waddr_dcd_0_0))
    byte_wr_enable_9_9 <= (((write_16byte_e | waddr_dcd_6_6) | (wr_word & waddr_dcd_4_4)) | (wr_dword & waddr_dcd_0_0))
    byte_wr_enable_10_10 <= ((((write_16byte_e | waddr_dcd_5_5) | (wr_hword & waddr_dcd_4_4)) | (wr_word & waddr_dcd_4_4)) | (wr_dword & waddr_dcd_0_0))
    byte_wr_enable_11_11 <= ((write_16byte_e | waddr_dcd_4_4) | (wr_dword & waddr_dcd_0_0))
    byte_wr_enable_12_12 <= ((((write_16byte_e | waddr_dcd_3_3) | (wr_hword & waddr_dcd_2_2)) | (wr_word & waddr_dcd_0_0)) | (wr_dword & waddr_dcd_0_0))
    byte_wr_enable_13_13 <= (((write_16byte_e | waddr_dcd_2_2) | (wr_word & waddr_dcd_0_0)) | (wr_dword & waddr_dcd_0_0))
    byte_wr_enable_14_14 <= ((((write_16byte_e | waddr_dcd_1_1) | (wr_hword & waddr_dcd_0_0)) | (wr_word & waddr_dcd_0_0)) | (wr_dword & waddr_dcd_0_0))
    byte_wr_enable_15_15 <= (write_16byte_e | waddr_dcd_0_0)
    byte_wr_enable <= cat(
      byte_wr_enable_15_15, byte_wr_enable_14_14, byte_wr_enable_13_13, byte_wr_enable_12_12,
      byte_wr_enable_11_11, byte_wr_enable_10_10, byte_wr_enable_9_9, byte_wr_enable_8_8,
      byte_wr_enable_7_7, byte_wr_enable_6_6, byte_wr_enable_5_5, byte_wr_enable_4_4,
      byte_wr_enable_3_3, byte_wr_enable_2_2, byte_wr_enable_1_1, byte_wr_enable_0_0
    )
    misc_baddr_m_0_0 <= (((~misc_waddr_m[2]) & (~misc_waddr_m[1])) & (~misc_waddr_m[0]))
    misc_baddr_m_1_1 <= (((~misc_waddr_m[2]) & (~misc_waddr_m[1])) & misc_waddr_m[0])
    misc_baddr_m_2_2 <= (((~misc_waddr_m[2]) & misc_waddr_m[1]) & (~misc_waddr_m[0]))
    misc_baddr_m_3_3 <= (((~misc_waddr_m[2]) & misc_waddr_m[1]) & misc_waddr_m[0])
    misc_baddr_m_4_4 <= ((misc_waddr_m[2] & (~misc_waddr_m[1])) & (~misc_waddr_m[0]))
    misc_baddr_m_5_5 <= ((misc_waddr_m[2] & (~misc_waddr_m[1])) & misc_waddr_m[0])
    misc_baddr_m_6_6 <= ((misc_waddr_m[2] & misc_waddr_m[1]) & (~misc_waddr_m[0]))
    misc_baddr_m_7_7 <= ((misc_waddr_m[2] & misc_waddr_m[1]) & misc_waddr_m[0])
    misc_baddr_m <= cat(
      misc_baddr_m_7_7, misc_baddr_m_6_6, misc_baddr_m_5_5, misc_baddr_m_4_4, misc_baddr_m_3_3,
      misc_baddr_m_2_2, misc_baddr_m_1_1, misc_baddr_m_0_0
    )
    morphed_addr_m_0_0 <= (merged_addr_m[0] & (~((~bendian_pred_m) & (~byp_byte_m))))
    morphed_addr_m_1_1 <= (merged_addr_m[1] | ((merged_addr_m[0] & (~bendian_pred_m)) & byp_hword_m))
    morphed_addr_m_2_2 <= (merged_addr_m[2] & (~((~bendian_pred_m) & byp_hword_m)))
    morphed_addr_m_3_3 <= ((merged_addr_m[3] | ((merged_addr_m[0] & (~bendian_pred_m)) & byp_word_m)) | ((merged_addr_m[2] & (~bendian_pred_m)) & byp_hword_m))
    morphed_addr_m_4_4 <= (merged_addr_m[4] & (~((~bendian_pred_m) & (byp_hword_m | byp_word_m))))
    morphed_addr_m_5_5 <= (merged_addr_m[5] | ((merged_addr_m[4] & (~bendian_pred_m)) & byp_hword_m))
    morphed_addr_m_6_6 <= (merged_addr_m[6] & (~((~bendian_pred_m) & byp_hword_m)))
    _morphed_addr_m_7_7_121 = (merged_addr_m[7] | ((merged_addr_m[0] & (~bendian_pred_m)) & (~((byp_byte_m | byp_hword_m) | byp_word_m))))
    morphed_addr_m_7_7 <= ((_morphed_addr_m_7_7_121 | ((merged_addr_m[4] & (~bendian_pred_m)) & byp_word_m)) | ((merged_addr_m[6] & (~bendian_pred_m)) & byp_hword_m))
    morphed_addr_m <= cat(
      morphed_addr_m_7_7, morphed_addr_m_6_6, morphed_addr_m_5_5, morphed_addr_m_4_4,
      morphed_addr_m_3_3, morphed_addr_m_2_2, morphed_addr_m_1_1, morphed_addr_m_0_0
    )
    lsu_atomic_pkt2_bsel_g_0_0 <= (((casa_dwd_g & (~bendian_g)) | ((casa_wd_g & (~bendian_g)) & (~ldst_va_g[2]))) & (~rst_tri_en))
    lsu_atomic_pkt2_bsel_g_1_1 <= ((((casa_wd_g & bendian_g) & (~ldst_va_g[2])) | ((casa_wd_g & (~bendian_g)) & ldst_va_g[2])) & (~rst_tri_en))
    lsu_atomic_pkt2_bsel_g_2_2 <= ((~reduce_or(cat(lsu_atomic_pkt2_bsel_g_1_1, lsu_atomic_pkt2_bsel_g_0_0))) | rst_tri_en)
    lsu_atomic_pkt2_bsel_g <= cat(lsu_atomic_pkt2_bsel_g_2_2, lsu_atomic_pkt2_bsel_g_1_1, lsu_atomic_pkt2_bsel_g_0_0)
    lsu_pcx_pref_issue_0_0 <= ((lsu_pref_pcx_req_d1 & lsu_ld_pcx_rq_sel_d2[0]) & (~lsu_pcx_req_squash_d1))
    lsu_pcx_pref_issue_1_1 <= ((lsu_pref_pcx_req_d1 & lsu_ld_pcx_rq_sel_d2[1]) & (~lsu_pcx_req_squash_d1))
    lsu_pcx_pref_issue_2_2 <= ((lsu_pref_pcx_req_d1 & lsu_ld_pcx_rq_sel_d2[2]) & (~lsu_pcx_req_squash_d1))
    lsu_pcx_pref_issue_3_3 <= ((lsu_pref_pcx_req_d1 & lsu_ld_pcx_rq_sel_d2[3]) & (~lsu_pcx_req_squash_d1))
    lsu_pcx_pref_issue <= cat(
      lsu_pcx_pref_issue_3_3, lsu_pcx_pref_issue_2_2, lsu_pcx_pref_issue_1_1, lsu_pcx_pref_issue_0_0
    )
    lsu_cpx_pref_ack_0_0 <= ((dfq_thread0 & dcfill_active_e) & lsu_cpx_pkt_prefetch2)
    lsu_cpx_pref_ack_1_1 <= ((dfq_thread1 & dcfill_active_e) & lsu_cpx_pkt_prefetch2)
    lsu_cpx_pref_ack_2_2 <= ((dfq_thread2 & dcfill_active_e) & lsu_cpx_pkt_prefetch2)
    lsu_cpx_pref_ack_3_3 <= ((dfq_thread3 & dcfill_active_e) & lsu_cpx_pkt_prefetch2)
    lsu_cpx_pref_ack <= cat(lsu_cpx_pref_ack_3_3, lsu_cpx_pref_ack_2_2, lsu_cpx_pref_ack_1_1, lsu_cpx_pref_ack_0_0)
    pref_ackcnt_en_0_0 <= (lsu_pcx_pref_issue_0_0 ^ lsu_cpx_pref_ack_0_0)
    pref_ackcnt_en_1_1 <= (lsu_pcx_pref_issue_1_1 ^ lsu_cpx_pref_ack_1_1)
    pref_ackcnt_en_2_2 <= (lsu_pcx_pref_issue_2_2 ^ lsu_cpx_pref_ack_2_2)
    pref_ackcnt_en_3_3 <= (lsu_pcx_pref_issue_3_3 ^ lsu_cpx_pref_ack_3_3)
    pref_ackcnt_en <= cat(pref_ackcnt_en_3_3, pref_ackcnt_en_2_2, pref_ackcnt_en_1_1, pref_ackcnt_en_0_0)
    no_spc_pref_0_0 <= pref_ackcnt0[3]
    no_spc_pref_1_1 <= pref_ackcnt1[3]
    no_spc_pref_2_2 <= pref_ackcnt2[3]
    no_spc_pref_3_3 <= pref_ackcnt3[3]
    no_spc_pref <= cat(no_spc_pref_3_3, no_spc_pref_2_2, no_spc_pref_1_1, no_spc_pref_0_0)
    lsu_thread_g <= cat(thread3_g, thread2_g, thread1_g, thread0_g)
    dfq_byp_thrd_sel_0_0 <= ((~lsu_dfq_byp_tid[1]) & (~lsu_dfq_byp_tid[0]))
    dfq_byp_thrd_sel_1_1 <= ((~lsu_dfq_byp_tid[1]) & lsu_dfq_byp_tid[0])
    dfq_byp_thrd_sel_2_2 <= (lsu_dfq_byp_tid[1] & (~lsu_dfq_byp_tid[0]))
    dfq_byp_thrd_sel_3_3 <= (lsu_dfq_byp_tid[1] & lsu_dfq_byp_tid[0])
    dfq_byp_thrd_sel <= cat(dfq_byp_thrd_sel_3_3, dfq_byp_thrd_sel_2_2, dfq_byp_thrd_sel_1_1, dfq_byp_thrd_sel_0_0)
    bist_way_e_0_0 <= ((~bist_way_enc_e[1]) & (~bist_way_enc_e[0]))
    bist_way_e_1_1 <= ((~bist_way_enc_e[1]) & bist_way_enc_e[0])
    bist_way_e_2_2 <= (bist_way_enc_e[1] & (~bist_way_enc_e[0]))
    bist_way_e_3_3 <= (bist_way_enc_e[1] & bist_way_enc_e[0])
    bist_way_e <= cat(bist_way_e_3_3, bist_way_e_2_2, bist_way_e_1_1, bist_way_e_0_0)
    lsu_dcache_fill_way_e_0_0 <= ((~dcache_fill_way_enc_e[1]) & (~dcache_fill_way_enc_e[0]))
    lsu_dcache_fill_way_e_1_1 <= ((~dcache_fill_way_enc_e[1]) & dcache_fill_way_enc_e[0])
    lsu_dcache_fill_way_e_2_2 <= (dcache_fill_way_enc_e[1] & (~dcache_fill_way_enc_e[0]))
    lsu_dcache_fill_way_e_3_3 <= (dcache_fill_way_enc_e[1] & dcache_fill_way_enc_e[0])
    lsu_dcache_fill_way_e <= cat(
      lsu_dcache_fill_way_e_3_3, lsu_dcache_fill_way_e_2_2, lsu_dcache_fill_way_e_1_1,
      lsu_dcache_fill_way_e_0_0
    )
    dfq_thread_e_0_0 <= ((~lsu_dfill_tid_e[1]) & (~lsu_dfill_tid_e[0]))
    dfq_thread_e_1_1 <= ((~lsu_dfill_tid_e[1]) & lsu_dfill_tid_e[0])
    dfq_thread_e_2_2 <= (lsu_dfill_tid_e[1] & (~lsu_dfill_tid_e[0]))
    dfq_thread_e_3_3 <= (lsu_dfill_tid_e[1] & lsu_dfill_tid_e[0])
    dfq_thread_e <= cat(dfq_thread_e_3_3, dfq_thread_e_2_2, dfq_thread_e_1_1, dfq_thread_e_0_0)
    dfq_byp_sel_e_0_0 <= ((dfq_thread_e_0_0 & dcfill_active_e) & (~lsu_cpx_pkt_prefetch2))
    dfq_byp_sel_e_1_1 <= ((dfq_thread_e_1_1 & dcfill_active_e) & (~lsu_cpx_pkt_prefetch2))
    dfq_byp_sel_e_2_2 <= ((dfq_thread_e_2_2 & dcfill_active_e) & (~lsu_cpx_pkt_prefetch2))
    dfq_byp_sel_e_3_3 <= ((dfq_thread_e_3_3 & dcfill_active_e) & (~lsu_cpx_pkt_prefetch2))
    dfq_byp_sel_e <= cat(dfq_byp_sel_e_3_3, dfq_byp_sel_e_2_2, dfq_byp_sel_e_1_1, dfq_byp_sel_e_0_0)
    lmq_byp_misc_sel_e_0_0 <= (ld_thrd_byp_sel_e_0_0 | dfq_byp_sel_e_0_0)
    lmq_byp_misc_sel_e_1_1 <= (ld_thrd_byp_sel_e_1_1 | dfq_byp_sel_e_1_1)
    lmq_byp_misc_sel_e_2_2 <= (ld_thrd_byp_sel_e_2_2 | dfq_byp_sel_e_2_2)
    lmq_byp_misc_sel_e_3_3 <= (ld_thrd_byp_sel_e_3_3 | dfq_byp_sel_e_3_3)
    lmq_byp_misc_sel_e <= cat(
      lmq_byp_misc_sel_e_3_3, lmq_byp_misc_sel_e_2_2, lmq_byp_misc_sel_e_1_1, lmq_byp_misc_sel_e_0_0
    )
    dva_snp_addr_e_bf <= cat(
      self.UZsize_dva_snp_addr_e_bf_b4_z, self.UZsize_dva_snp_addr_e_bf_b3_z,
      self.UZsize_dva_snp_addr_e_bf_b2_z, self.UZsize_dva_snp_addr_e_bf_b1_z,
      self.UZsize_dva_snp_addr_e_bf_b0_z
    )
    pend_atm_ld_ue_0_0 <= ldbyp0_err_ff_q[3]
    pend_atm_ld_ue_1_1 <= ldbyp1_err_ff_q[3]
    pend_atm_ld_ue_2_2 <= ldbyp2_err_ff_q[3]
    pend_atm_ld_ue_3_3 <= ldbyp3_err_ff_q[3]
    pend_atm_ld_ue <= cat(pend_atm_ld_ue_3_3, pend_atm_ld_ue_2_2, pend_atm_ld_ue_1_1, pend_atm_ld_ue_0_0)
    lsu_ld_thrd_byp_sel_e <= cat(
      self.UZsize_lsu_ld_thrd_byp_sel_e_b2_z, self.UZsize_lsu_ld_thrd_byp_sel_e_b1_z,
      self.UZsize_lsu_ld_thrd_byp_sel_e_b0_z
    )
    lsu_blkst_pgnum_m <= cat(
      self.UZfix_lsu_blkst_pgnum_m_b39_z, self.UZfix_lsu_blkst_pgnum_m_b38_z,
      self.UZfix_lsu_blkst_pgnum_m_b37_z, self.UZfix_lsu_blkst_pgnum_m_b36_z,
      self.UZfix_lsu_blkst_pgnum_m_b35_z, self.UZfix_lsu_blkst_pgnum_m_b34_z,
      self.UZfix_lsu_blkst_pgnum_m_b33_z, self.UZfix_lsu_blkst_pgnum_m_b32_z,
      self.UZfix_lsu_blkst_pgnum_m_b31_z, self.UZfix_lsu_blkst_pgnum_m_b30_z,
      self.UZfix_lsu_blkst_pgnum_m_b29_z, self.UZfix_lsu_blkst_pgnum_m_b28_z,
      self.UZfix_lsu_blkst_pgnum_m_b27_z, self.UZfix_lsu_blkst_pgnum_m_b26_z,
      self.UZfix_lsu_blkst_pgnum_m_b25_z, self.UZfix_lsu_blkst_pgnum_m_b24_z,
      self.UZfix_lsu_blkst_pgnum_m_b23_z, self.UZfix_lsu_blkst_pgnum_m_b22_z,
      self.UZfix_lsu_blkst_pgnum_m_b21_z, self.UZfix_lsu_blkst_pgnum_m_b20_z,
      self.UZfix_lsu_blkst_pgnum_m_b19_z, self.UZfix_lsu_blkst_pgnum_m_b18_z,
      self.UZfix_lsu_blkst_pgnum_m_b17_z, self.UZfix_lsu_blkst_pgnum_m_b16_z,
      self.UZfix_lsu_blkst_pgnum_m_b15_z, self.UZfix_lsu_blkst_pgnum_m_b14_z,
      self.UZfix_lsu_blkst_pgnum_m_b13_z, self.UZfix_lsu_blkst_pgnum_m_b12_z,
      self.UZfix_lsu_blkst_pgnum_m_b11_z, self.UZfix_lsu_blkst_pgnum_m_b10_z
    )
    lmq_pcx_pkt_addr_minbf <= cat(
      self.UZfix_lmq_pcx_pkt_addr_minbf_b10_z, self.UZfix_lmq_pcx_pkt_addr_minbf_b9_z,
      self.UZfix_lmq_pcx_pkt_addr_minbf_b8_z, self.UZfix_lmq_pcx_pkt_addr_minbf_b7_z,
      self.UZfix_lmq_pcx_pkt_addr_minbf_b6_z, self.UZfix_lmq_pcx_pkt_addr_minbf_b5_z,
      self.UZfix_lmq_pcx_pkt_addr_minbf_b4_z
    )
    lsu_dcache_fill_addr_e_err <= cat(
      self.UZfix_lsu_dcache_fill_addr_e_err_b10_z, self.UZfix_lsu_dcache_fill_addr_e_err_b9_z,
      self.UZfix_lsu_dcache_fill_addr_e_err_b8_z, self.UZfix_lsu_dcache_fill_addr_e_err_b7_z,
      self.UZfix_lsu_dcache_fill_addr_e_err_b6_z, self.UZfix_lsu_dcache_fill_addr_e_err_b5_z,
      self.UZfix_lsu_dcache_fill_addr_e_err_b4_z
    )
    so <= lit(0, width: 1)
  end
end
