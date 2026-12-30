# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: lsu.v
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

# design/sys/iop/sparc/lsu/rtl/lsu.v:37 (fixed configuration)
class Lsu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu"
  end

  output :spc_pcx_req_pq, width: 5
  output :spc_pcx_data_pa, width: 124
  output :spc_pcx_atom_pq
  output :spc_efc_dfuse_data
  output :mbist_dcache_data_in, width: 72
  output :lsu_tlu_wsr_inst_e
  output :lsu_tlu_ttype_vld_m2
  output :lsu_tlu_ttype_m2, width: 9
  output :lsu_tlu_tlb_st_inst_m
  output :lsu_tlu_tlb_ldst_va_m, width: 11
  output :lsu_tlu_tlb_ld_inst_m
  output :lsu_tlu_tlb_dmp_va_m, width: 35
  output :lsu_tlu_tlb_asi_state_m, width: 8
  output :lsu_tlu_tlb_access_tid_m, width: 2
  output :lsu_tlu_thrid_d, width: 2
  output :lsu_tlu_stb_full_w2, width: 4
  output :lsu_tlu_rsr_data_e, width: 8
  output :lsu_tlu_rs3_data_g, width: 64
  output :lsu_tlu_pcxpkt_ack
  output :lsu_tlu_pctxt_m, width: 13
  output :lsu_tlu_misalign_addr_ldst_atm_m
  output :lsu_tlu_ldst_va_m, width: 10
  output :lsu_tlu_l2_dmiss, width: 4
  output :lsu_tlu_intpkt, width: 18
  output :lsu_tlu_early_flush_w
  output :lsu_tlu_early_flush2_w
  output :lsu_tlu_dtlb_done
  output :lsu_tlu_dside_ctxt_m, width: 13
  output :lsu_tlu_dmmu_miss_g
  output :lsu_tlu_defr_trp_taken_g
  output :lsu_tlu_dcache_miss_w2, width: 4
  output :lsu_tlu_daccess_excptn_g
  output :lsu_tlu_cpx_vld
  output :lsu_tlu_cpx_req, width: 4
  output :lsu_tlu_async_ttype_w2, width: 7
  output :lsu_tlu_async_ttype_vld_w2
  output :lsu_tlu_async_tid_w2, width: 2
  output :lsu_t3_pctxt_state, width: 13
  output :lsu_t2_pctxt_state, width: 13
  output :lsu_t1_pctxt_state, width: 13
  output :lsu_t0_pctxt_state, width: 13
  output :lsu_spu_strm_ack_cmplt, width: 2
  output :lsu_spu_stb_empty, width: 4
  output :lsu_spu_ldst_ack
  output :lsu_spu_early_flush_g
  output :lsu_spu_asi_state_e, width: 8
  output :lsu_pid_state3, width: 3
  output :lsu_pid_state2, width: 3
  output :lsu_pid_state1, width: 3
  output :lsu_pid_state0, width: 3
  output :lsu_mmu_rs3_data_g, width: 64
  output :lsu_mmu_flush_pipe_w
  output :lsu_mmu_defr_trp_taken_g
  output :lsu_mamem_mrgn, width: 4
  output :lsu_itlb_mrgn, width: 8
  output :lsu_ifu_tlb_tag_ue
  output :lsu_ifu_tlb_data_ue
  output :lsu_ifu_tlb_data_su
  output :lsu_ifu_stxa_data, width: 48
  output :lsu_ifu_stbcnt3, width: 4
  output :lsu_ifu_stbcnt2, width: 4
  output :lsu_ifu_stbcnt1, width: 4
  output :lsu_ifu_stbcnt0, width: 4
  output :lsu_ifu_stallreq
  output :lsu_ifu_pcxpkt_ack_d
  output :lsu_ifu_ldsta_internal_e
  output :lsu_ifu_ldst_miss_w
  output :lsu_ifu_ldst_cmplt, width: 4
  output :lsu_ifu_ld_pcxpkt_vld
  output :lsu_ifu_ld_pcxpkt_tid, width: 2
  output :lsu_ifu_ld_icache_index, width: 7
  output :lsu_ifu_l2_unc_error
  output :lsu_ifu_l2_corr_error
  output :lsu_ifu_itlb_en, width: 4
  output :lsu_ifu_io_error
  output :lsu_ifu_icache_en, width: 4
  output :lsu_ifu_flush_pipe_w
  output :lsu_ifu_error_tid, width: 2
  output :lsu_ifu_direct_map_l1
  output :lsu_ifu_dcache_tag_perror
  output :lsu_ifu_dcache_data_perror
  output :lsu_ifu_dc_parity_error_w2
  output :lsu_ifu_cpxpkt_vld_i1
  output :lsu_ifu_cpxpkt_i1, width: 144
  output :lsu_ifu_asi_vld
  output :lsu_ifu_asi_thrid, width: 2
  output :lsu_ifu_asi_state, width: 8
  output :lsu_ifu_asi_load
  output :lsu_ifu_asi_addr, width: 18
  output :lsu_ictag_mrgn, width: 4
  output :lsu_ffu_stb_full3
  output :lsu_ffu_stb_full2
  output :lsu_ffu_stb_full1
  output :lsu_ffu_stb_full0
  output :lsu_ffu_st_dtlb_perr_g
  output :lsu_ffu_ld_vld
  output :lsu_ffu_ld_data, width: 64
  output :lsu_ffu_flush_pipe_w
  output :lsu_ffu_blk_asi_e
  output :lsu_ffu_ack
  output :lsu_exu_thr_m, width: 2
  output :lsu_exu_st_dtlb_perr_g
  output :lsu_exu_rd_m, width: 5
  output :lsu_exu_ldst_miss_w2
  output :lsu_exu_flush_pipe_w
  output :lsu_exu_dfill_vld_w2
  output :lsu_exu_dfill_data_w2, width: 64
  output :lsu_dsfsr_din_g, width: 24
  output :lsu_dmmu_sfsr_trp_wr, width: 4
  output :lsu_asi_reg3, width: 8
  output :lsu_asi_reg2, width: 8
  output :lsu_asi_reg1, width: 8
  output :lsu_asi_reg0, width: 8
  output :ifu_tlu_flush_fd_w
  output :ifu_tlu_flush_fd3_w
  output :ifu_tlu_flush_fd2_w
  output :bist_ctl_reg_wr_en
  output :bist_ctl_reg_in, width: 7
  output :lsu_asi_state, width: 8
  output :lsu_ifu_err_addr, width: 44
  output :lsu_sscan_data, width: 16
  output :ifu_tlu_inst_vld_m_bf1
  output :lsu_ffu_bld_cnt_w, width: 3
  output :so0
  output :so1
  output :short_so0
  output :short_so1
  output :lsu_tlu_nucleus_ctxt_m
  output :lsu_tlu_tte_pg_sz_g, width: 3
  output :lsu_tlu_squash_va_oor_m
  output :lsu_tlu_wtchpt_trp_g
  output :lsu_tlu_daccess_prot_g
  output :lsu_tlu_priv_action_g
  input :tlu_lsu_tl_zero, width: 4
  input :tlu_lsu_tid_m, width: 2
  input :tlu_lsu_stxa_ack_tid, width: 2
  input :tlu_lsu_stxa_ack
  input :tlu_lsu_redmode_rst_d1, width: 4
  input :tlu_lsu_redmode, width: 4
  input :tlu_lsu_pstate_priv, width: 4
  input :tlu_lsu_pstate_cle, width: 4
  input :tlu_lsu_pstate_am, width: 4
  input :tlu_lsu_priv_trap_m
  input :tlu_lsu_pcxpkt, width: 26
  input :tlu_lsu_ldxa_tid_w2, width: 2
  input :tlu_lsu_ldxa_async_data_vld
  input :tlu_lsu_int_ldxa_vld_w2
  input :tlu_lsu_int_ldxa_data_w2, width: 64
  input :tlu_lsu_int_ld_ill_va_w2
  input :tlu_lsu_hpv_priv, width: 4
  input :tlu_lsu_hpstate_en, width: 4
  input :tlu_lsu_asi_update_m
  input :tlu_lsu_asi_m, width: 8
  input :tlu_idtlb_dmp_thrid_g, width: 2
  input :tlu_idtlb_dmp_key_g, width: 41
  input :tlu_exu_early_flush_pipe_w
  input :tlu_early_flush_pipe_w
  input :tlu_early_flush_pipe2_w
  input :tlu_dtlb_tte_tag_w2, width: 59
  input :tlu_dtlb_tte_data_w2, width: 43
  input :tlu_dtlb_tag_rd_g
  input :tlu_dtlb_rw_index_vld_g
  input :tlu_dtlb_rw_index_g, width: 6
  input :tlu_dtlb_invalidate_all_g
  input :tlu_dtlb_dmp_vld_g
  input :tlu_dtlb_dmp_sctxt_g
  input :tlu_dtlb_dmp_pctxt_g
  input :tlu_dtlb_dmp_nctxt_g
  input :tlu_dtlb_dmp_all_g
  input :tlu_dtlb_dmp_actxt_g
  input :tlu_dtlb_data_rd_g
  input :tlu_dsfsr_flt_vld, width: 4
  input :testmode_l
  input :spu_lsu_unc_error_w2
  input :spu_lsu_stxa_ack_tid, width: 2
  input :spu_lsu_stxa_ack
  input :spu_lsu_ldxa_tid_w2, width: 2
  input :spu_lsu_ldxa_illgl_va_w2
  input :spu_lsu_ldxa_data_w2, width: 64
  input :spu_lsu_ldxa_data_vld_w2
  input :spu_lsu_int_w2
  input :sehold
  input :se
  input :pcx_spc_grant_px, width: 5
  input :mux_drive_disable
  input :mem_write_disable
  input :mbist_write_data, width: 8
  input :mbist_dcache_write
  input :mbist_dcache_word
  input :mbist_dcache_way, width: 2
  input :mbist_dcache_read
  input :mbist_dcache_index, width: 7
  input :ifu_tlu_wsr_inst_d
  input :ifu_tlu_thrid_e, width: 2
  input :ifu_tlu_sraddr_d, width: 7
  input :ifu_tlu_mb_inst_e
  input :ifu_tlu_inst_vld_m
  input :ifu_tlu_flush_m
  input :ifu_tlu_flsh_inst_e
  input :ifu_lsu_thrid_s, width: 2
  input :ifu_lsu_swap_e
  input :ifu_lsu_st_inst_e
  input :ifu_lsu_sign_ext_e
  input :ifu_lsu_rd_e, width: 5
  input :ifu_lsu_pref_inst_e
  input :ifu_lsu_pcxreq_d
  input :ifu_lsu_pcxpkt_e, width: 52
  input :ifu_lsu_nceen, width: 4
  input :ifu_lsu_memref_d
  input :ifu_lsu_ldxa_tid_w2, width: 2
  input :ifu_lsu_ldxa_illgl_va_w2
  input :ifu_lsu_ldxa_data_w2, width: 64
  input :ifu_lsu_ldxa_data_vld_w2
  input :ifu_lsu_ldstub_e
  input :ifu_lsu_ldst_size_e, width: 2
  input :ifu_lsu_ldst_fp_e
  input :ifu_lsu_ldst_dbl_e
  input :ifu_lsu_ld_inst_e
  input :ifu_lsu_inv_clear
  input :ifu_lsu_imm_asi_vld_d
  input :ifu_lsu_imm_asi_d, width: 8
  input :ifu_lsu_ibuf_busy
  input :ifu_lsu_fwd_wr_ack
  input :ifu_lsu_fwd_data_vld
  input :ifu_lsu_destid_s, width: 3
  input :ifu_lsu_casa_e
  input :ifu_lsu_asi_rd_unc
  input :ifu_lsu_asi_ack
  input :ifu_lsu_alt_space_e
  input :ifu_lsu_alt_space_d
  input :grst_l
  input :gdbginit_l
  input :ffu_lsu_kill_fst_w
  input :ffu_lsu_fpop_rq_vld
  input :ffu_lsu_blk_st_va_e, width: 3
  input :ffu_lsu_blk_st_e
  input :exu_tlu_va_oor_m
  input :exu_tlu_misalign_addr_jmpl_rtn_m
  input :exu_lsu_rs3_data_e, width: 64
  input :exu_lsu_rs2_data_e, width: 64
  input :efc_spc_fuse_clk2
  input :efc_spc_fuse_clk1
  input :efc_spc_dfuse_dshift
  input :efc_spc_dfuse_data
  input :efc_spc_dfuse_ashift
  input :ctu_sscan_tid, width: 4
  input :const_cpuid, width: 3
  input :clk
  input :bist_ctl_reg_out, width: 11
  input :arst_l
  input :cpx_spc_data_cx, width: 145
  input :spu_lsu_ldst_pckt, width: 124
  input :exu_lsu_ldst_va_e, width: 48
  input :exu_lsu_early_va_e, width: 8
  input :ffu_lsu_data, width: 81
  input :si0
  input :si1
  input :short_si1
  input :short_si0
  input :exu_tlu_wsr_data_m, width: 8

  wire :as_if_user_asi_m
  wire :asi_d, width: 8
  wire :asi_internal_m
  wire :asi_state_wr_thrd, width: 4
  wire :asi_tte_data_perror
  wire :asi_tte_tag_perror
  wire :async_tlb_index, width: 6
  wire :atomic_asi_m
  wire :atomic_m
  wire :binit_quad_asi_m
  wire :bist_tap_wr_en
  wire :blk_asi_m
  wire :cache_hit
  wire :cache_way_hit, width: 4
  wire :cache_way_hit_buf1, width: 4
  wire :cache_way_hit_buf2, width: 4
  wire :cam_real_m
  wire :cpx_fwd_pkt_en_cx
  wire :cpx_st_ack_tid0
  wire :cpx_st_ack_tid1
  wire :cpx_st_ack_tid2
  wire :cpx_st_ack_tid3
  wire :data_rd_vld_g
  wire :dc_direct_map
  wire :dcache_alt_data_w0_m, width: 64
  wire :dcache_alt_mx_sel_e
  wire :dcache_alt_mx_sel_e_bf
  wire :dcache_arry_data_sel_m
  wire :dcache_byte_wr_en_e, width: 16
  wire :dcache_iob_addr_e, width: 8
  wire :dcache_rdata_msb_w0_m, width: 8
  wire :dcache_rdata_msb_w1_m, width: 8
  wire :dcache_rdata_msb_w2_m, width: 8
  wire :dcache_rdata_msb_w3_m, width: 8
  wire :dcache_rdata_wb, width: 64
  wire :dcache_rdata_wb_buf, width: 64
  wire :dcache_rparity_err_wb
  wire :dcache_rparity_wb, width: 8
  wire :dcache_rvld_e
  wire :dcd_fuse_repair_en, width: 2
  wire :dcd_fuse_repair_value, width: 8
  wire :dctl_rst_l
  wire :dfill_tlb_asi_e
  wire :dfq_byp_ff_en
  wire :dfq_byp_sel, width: 4
  wire :dfq_rptr, width: 5
  wire :dfq_rptr_vld
  wire :dfq_tid, width: 2
  wire :dfq_wptr, width: 5
  wire :dfq_wptr_vld
  wire :dfture_tap_rd_en, width: 4
  wire :dfture_tap_wr_mx_sel
  wire :dtag_rdata_w0_m, width: 33
  wire :dtag_rdata_w1_m, width: 33
  wire :dtag_rdata_w2_m, width: 33
  wire :dtag_rdata_w3_m, width: 33
  wire :dtlb_bypass_m
  wire :dva_bit_wr_en_e, width: 16
  wire :dva_din_e
  wire :dva_snp_addr_e, width: 5
  wire :dva_snp_bit_wr_en_e, width: 16
  wire :dva_svld_e
  wire :dva_vld_m, width: 4
  wire :dva_vld_m_bf, width: 4
  wire :dva_wr_adr_e, width: 5
  wire :flsh_inst_m
  wire :fp_ldst_m
  wire :fuse_dcd_repair_en, width: 2
  wire :fuse_dcd_repair_value, width: 8
  wire :fuse_dcd_rid, width: 6
  wire :fuse_dcd_wren
  wire :fwd_int_fp_pcx_mx_sel, width: 3
  wire :hpstate_en_m
  wire :hpv_priv_m
  wire :ifill_tlb_asi_e
  wire :ifu_lsu_flush_w
  wire :ifu_tlu_inst_vld_m_bf2
  wire :imiss_pcx_mx_sel
  wire :l2fill_vld_m
  wire :lctl_rst, width: 4
  wire :ld_pcx_pkt_g, width: 25
  wire :ld_pcx_thrd, width: 2
  wire :ld_rawp_st_ackid_w2, width: 3
  wire :ld_rawp_st_ced_w2
  wire :ld_sec_active
  wire :ld_sec_hit_thrd0
  wire :ld_sec_hit_thrd1
  wire :ld_sec_hit_thrd2
  wire :ld_sec_hit_thrd3
  wire :ld_stb_full_raw_w2
  wire :ld_thrd_byp_mxsel_m, width: 4
  wire :lda_internal_m
  wire :ldd_in_dfq_out
  wire :ldiagctl_wr_en
  wire :ldst_dbl_m
  wire :ldst_sz_m, width: 2
  wire :ldxa_internal
  wire :lmq0_byp_misc_sz, width: 2
  wire :lmq0_l2fill_fpld
  wire :lmq0_ld_rq_type, width: 3
  wire :lmq0_ldd_vld
  wire :lmq0_ncache_ld
  wire :lmq0_pcx_pkt_addr, width: 11
  wire :lmq0_pcx_pkt_way, width: 2
  wire :lmq1_byp_misc_sz, width: 2
  wire :lmq1_l2fill_fpld
  wire :lmq1_ld_rq_type, width: 3
  wire :lmq1_ldd_vld
  wire :lmq1_ncache_ld
  wire :lmq1_pcx_pkt_addr, width: 11
  wire :lmq1_pcx_pkt_way, width: 2
  wire :lmq2_byp_misc_sz, width: 2
  wire :lmq2_l2fill_fpld
  wire :lmq2_ld_rq_type, width: 3
  wire :lmq2_ldd_vld
  wire :lmq2_ncache_ld
  wire :lmq2_pcx_pkt_addr, width: 11
  wire :lmq2_pcx_pkt_way, width: 2
  wire :lmq3_byp_misc_sz, width: 2
  wire :lmq3_l2fill_fpld
  wire :lmq3_ld_rq_type, width: 3
  wire :lmq3_ldd_vld
  wire :lmq3_ncache_ld
  wire :lmq3_pcx_pkt_addr, width: 11
  wire :lmq3_pcx_pkt_way, width: 2
  wire :lmq_byp_data_en_w2, width: 4
  wire :lmq_byp_data_fmx_sel, width: 4
  wire :lmq_byp_data_mxsel0, width: 4
  wire :lmq_byp_data_mxsel1, width: 4
  wire :lmq_byp_data_mxsel2, width: 4
  wire :lmq_byp_data_mxsel3, width: 4
  wire :lmq_byp_ldxa_mxsel0, width: 3
  wire :lmq_byp_ldxa_mxsel1, width: 3
  wire :lmq_byp_ldxa_mxsel2, width: 3
  wire :lmq_byp_ldxa_mxsel3, width: 3
  wire :lmq_enable, width: 4
  wire :lmq_ld_addr_b3
  wire :lmq_ld_rd1, width: 5
  wire :lmq_ldd_vld
  wire :lsu_alt_space_m
  wire :lsu_asi_sel_fmx1, width: 3
  wire :lsu_asi_sel_fmx2, width: 3
  wire :lsu_atm_st_cmplt_e
  wire :lsu_atomic_pkt2_bsel_g, width: 3
  wire :lsu_bist_rsel_way_e, width: 4
  wire :lsu_bld_cnt_m, width: 3
  wire :lsu_bld_helper_cmplt_m
  wire :lsu_bld_pcx_rq
  wire :lsu_bld_reset
  wire :lsu_bld_rq_addr, width: 2
  wire :lsu_blk_asi_m
  wire :lsu_blk_st_m
  wire :lsu_blkst_pgnum_m, width: 30
  wire :lsu_bst_in_pipe_m
  wire :lsu_byp_ldd_oddrd_m
  wire :lsu_byp_misc_sz_e, width: 2
  wire :lsu_cpu_dcd_sel, width: 8
  wire :lsu_cpu_inv_data_b0
  wire :lsu_cpu_inv_data_b13to9, width: 5
  wire :lsu_cpu_inv_data_b7to2, width: 6
  wire :lsu_cpu_uhlf_sel
  wire :lsu_cpx_ld_dcache_perror_e
  wire :lsu_cpx_ld_dtag_perror_e
  wire :lsu_cpx_pkt_atm_st_cmplt
  wire :lsu_cpx_pkt_atomic
  wire :lsu_cpx_pkt_binit_st
  wire :lsu_cpx_pkt_ifill_type
  wire :lsu_cpx_pkt_inv_pa, width: 5
  wire :lsu_cpx_pkt_invwy, width: 2
  wire :lsu_cpx_pkt_l2miss
  wire :lsu_cpx_pkt_ld_err, width: 2
  wire :lsu_cpx_pkt_perror_dinv
  wire :lsu_cpx_pkt_perror_iinv
  wire :lsu_cpx_pkt_perror_set, width: 2
  wire :lsu_cpx_pkt_prefetch
  wire :lsu_cpx_pkt_prefetch2
  wire :lsu_cpx_pkt_strm_ack
  wire :lsu_cpx_pkt_tid, width: 2
  wire :lsu_cpx_rmo_st_ack, width: 4
  wire :lsu_cpx_spc_inv_vld
  wire :lsu_cpx_stack_dcfill_vld
  wire :lsu_cpx_thrdid, width: 4
  wire :lsu_cpxpkt_type_dcd_cx, width: 6
  wire :lsu_ctl_state_wr_en, width: 4
  wire :lsu_dc_iob_access_e
  wire :lsu_dcache_data_perror_g
  wire :lsu_dcache_fill_addr_e, width: 8
  wire :lsu_dcache_fill_addr_e_err, width: 7
  wire :lsu_dcache_fill_data_e, width: 144
  wire :lsu_dcache_fill_way_e, width: 4
  wire :lsu_dcache_iob_rd_w
  wire :lsu_dcache_iob_way_e, width: 2
  wire :lsu_dcache_rand, width: 2
  wire :lsu_dcache_tag_perror_g
  wire :lsu_dcache_wr_vld_e
  wire :lsu_dcfill_active_e
  wire :lsu_dcfill_data_mx_sel_e
  wire :lsu_dctag_mrgn, width: 4
  wire :lsu_dctl_asi_state_m, width: 8
  wire :lsu_dctldp_thread0_m
  wire :lsu_dctldp_thread1_m
  wire :lsu_dctldp_thread2_m
  wire :lsu_dctldp_thread3_m
  wire :lsu_defr_trp_taken_g
  wire :lsu_dfill_data_sel_hi
  wire :lsu_dfill_dcd_thrd, width: 4
  wire :lsu_dfq_byp_atm
  wire :lsu_dfq_byp_binit_st
  wire :lsu_dfq_byp_cpx_inv
  wire :lsu_dfq_byp_ff_en
  wire :lsu_dfq_byp_flush
  wire :lsu_dfq_byp_invwy_vld
  wire :lsu_dfq_byp_stack_adr_b54, width: 2
  wire :lsu_dfq_byp_stack_wrway, width: 2
  wire :lsu_dfq_byp_tid, width: 2
  wire :lsu_dfq_byp_tid_d1_sel, width: 4
  wire :lsu_dfq_byp_type, width: 6
  wire :lsu_dfq_flsh_cmplt, width: 4
  wire :lsu_dfq_ld_vld
  wire :lsu_dfq_ldst_vld
  wire :lsu_dfq_rd_vld_d1
  wire :lsu_dfq_st_vld
  wire :lsu_dfq_vld
  wire :lsu_diag_va_prty_invrt
  wire :lsu_diagnstc_data_sel, width: 4
  wire :lsu_diagnstc_dc_prty_invrt_e, width: 8
  wire :lsu_diagnstc_dtagv_prty_invrt_e
  wire :lsu_diagnstc_va_sel, width: 4
  wire :lsu_diagnstc_wr_addr_e, width: 11
  wire :lsu_diagnstc_wr_data_b0
  wire :lsu_diagnstc_wr_data_e, width: 64
  wire :lsu_diagnstc_wr_way_e, width: 2
  wire :lsu_dp_ctl_reg0, width: 6
  wire :lsu_dp_ctl_reg1, width: 6
  wire :lsu_dp_ctl_reg2, width: 6
  wire :lsu_dp_ctl_reg3, width: 6
  wire :lsu_dtag_index_sel_x_e
  wire :lsu_dtag_rsel_m, width: 4
  wire :lsu_dtag_wrreq_x_e
  wire :lsu_dtagv_wr_vld_e
  wire :lsu_dtlb_addr_mask_l_e
  wire :lsu_dtlb_bypass_e
  wire :lsu_dtlb_cam_pid_e, width: 3
  wire :lsu_dtlb_data_rd_e
  wire :lsu_dtlb_dmp_all_e
  wire :lsu_dtlb_dmp_vld_e
  wire :lsu_dtlb_invalid_all_l_m
  wire :lsu_dtlb_mrgn, width: 8
  wire :lsu_dtlb_rwindex_vld_e
  wire :lsu_dtlb_tag_rd_e
  wire :lsu_dtlb_wr_vld_e
  wire :lsu_encd_way_hit, width: 2
  wire :lsu_err_addr_sel, width: 3
  wire :lsu_error_pa_m, width: 29
  wire :lsu_excpctl_asi_state_m, width: 8
  wire :lsu_fldd_vld_en
  wire :lsu_flsh_inst_m
  wire :lsu_fwd_rply_sz1_unc
  wire :lsu_fwdpkt_dest, width: 5
  wire :lsu_fwdpkt_pcx_rq_sel
  wire :lsu_fwdpkt_vld
  wire :lsu_ifu_asi_data_en_l
  wire :lsu_imiss_pcx_rq_sel_d1
  wire :lsu_intrpt_cmplt, width: 4
  wire :lsu_iobrdge_fwd_pkt_vld
  wire :lsu_iobrdge_rply_data_sel, width: 3
  wire :lsu_iobrdge_tap_rq_type, width: 9
  wire :lsu_iobrdge_wr_data, width: 44
  wire :lsu_l2fill_bendian_m
  wire :lsu_l2fill_data, width: 64
  wire :lsu_l2fill_fpld_e
  wire :lsu_l2fill_sign_extend_m
  wire :lsu_l2fill_vld
  wire :lsu_ld0_spec_vld_kill_w2
  wire :lsu_ld1_spec_vld_kill_w2
  wire :lsu_ld2_spec_vld_kill_w2
  wire :lsu_ld3_spec_vld_kill_w2
  wire :lsu_ld_inst_vld_g, width: 4
  wire :lsu_ld_miss_wb
  wire :lsu_ld_pcx_rq_mxsel, width: 4
  wire :lsu_ld_pcx_rq_sel_d2, width: 4
  wire :lsu_ld_thrd_byp_sel_e, width: 3
  wire :lsu_ldquad_inst_m
  wire :lsu_ldst_inst_vld_e
  wire :lsu_ldst_va_g, width: 8
  wire :lsu_ldst_va_m, width: 13
  wire :lsu_ldst_va_m_buf, width: 48
  wire :lsu_ldst_va_way_g, width: 2
  wire :lsu_ldstub_g
  wire :lsu_lmq_byp_misc_sel, width: 4
  wire :lsu_local_diagnstc_tagrd_sel_g
  wire :lsu_local_early_flush_g
  wire :lsu_local_ldxa_sel_g
  wire :lsu_local_ldxa_tlbrd_sel_g
  wire :lsu_memref_m
  wire :lsu_misc_rdata_w2, width: 64
  wire :lsu_no_spc_pref, width: 4
  wire :lsu_nonalt_nucl_access_m
  wire :lsu_outstanding_rmo_st_max, width: 4
  wire :lsu_pcx_fwd_pkt, width: 108
  wire :lsu_pcx_fwd_reply
  wire :lsu_pcx_ld_dtag_perror_w2
  wire :lsu_pcx_req_squash0
  wire :lsu_pcx_req_squash1
  wire :lsu_pcx_req_squash2
  wire :lsu_pcx_req_squash3
  wire :lsu_pcx_req_squash_d1
  wire :lsu_pcx_rq_sz_b3
  wire :lsu_pref_pcx_req
  wire :lsu_qdp2_dfq_ld_vld
  wire :lsu_qdp2_dfq_st_vld
  wire :lsu_quad_asi_e
  wire :lsu_quad_word_access_g
  wire :lsu_ramtest_rd_w
  wire :lsu_rd_dtag_parity_g, width: 4
  wire :lsu_snap_blk_st_m
  wire :lsu_squash_va_oor_m
  wire :lsu_st_ack_dq_stb, width: 4
  wire :lsu_st_dcfill_size_e, width: 2
  wire :lsu_st_dtlb_perr_g, width: 4
  wire :lsu_st_hw_le_g
  wire :lsu_st_pcx_rq_kill_w2, width: 4
  wire :lsu_st_pcx_rq_pick, width: 4
  wire :lsu_st_pcx_rq_vld
  wire :lsu_st_rmo_m
  wire :lsu_st_rq_type_m, width: 2
  wire :lsu_st_sz_b_m
  wire :lsu_st_sz_bhw_m
  wire :lsu_st_sz_bhww_m
  wire :lsu_st_sz_dw_m
  wire :lsu_st_sz_hw_m
  wire :lsu_st_sz_hww_m
  wire :lsu_st_sz_w_m
  wire :lsu_st_sz_wdw_m
  wire :lsu_st_w_or_dbl_le_g
  wire :lsu_st_way_e, width: 2
  wire :lsu_st_wr_dcache
  wire :lsu_st_x_le_g
  wire :lsu_stb_data_early_sel_e, width: 4
  wire :lsu_stb_data_final_sel_m
  wire :lsu_stb_empty, width: 4
  wire :lsu_stb_empty_buf, width: 4
  wire :lsu_stb_pcx_rvld_d1
  wire :lsu_stb_rd_tid, width: 2
  wire :lsu_stb_rmo_st_issue, width: 4
  wire :lsu_stb_va_m, width: 7
  wire :lsu_stbcnt0, width: 4
  wire :lsu_stbcnt1, width: 4
  wire :lsu_stbcnt2, width: 4
  wire :lsu_stbcnt3, width: 4
  wire :lsu_stbctl_flush_pipe_w
  wire :lsu_swap_g
  wire :lsu_swap_sel_default_byte_7_2_g
  wire :lsu_swap_sel_default_g
  wire :lsu_thread_g, width: 4
  wire :lsu_tlb_asi_data_perr_g
  wire :lsu_tlb_asi_tag_perr_g
  wire :lsu_tlb_data_rd_vld_g
  wire :lsu_tlb_perr_ld_rq_kill_w
  wire :lsu_tlb_rd_data, width: 64
  wire :lsu_tlb_st_sel_m, width: 4
  wire :lsu_tlbop_force_swo
  wire :lsu_tlu_ctxt_sel_m, width: 3
  wire :lsu_tlu_nonalt_ldst_m
  wire :lsu_tlu_write_op_m
  wire :lsu_tlu_xslating_ldst_m
  wire :lsu_ttype_vld_m2
  wire :lsu_ttype_vld_m2_bf1
  wire :lsu_va_match_b31_b3_m
  wire :lsu_va_match_b47_b32_m
  wire :lsu_va_wtchpt0_wr_en_l
  wire :lsu_va_wtchpt1_wr_en_l
  wire :lsu_va_wtchpt2_wr_en_l
  wire :lsu_va_wtchpt3_wr_en_l
  wire :lsu_va_wtchpt_addr, width: 45
  wire :lsu_va_wtchpt_sel_g
  wire :lsu_way_hit_or
  wire :lsuctl_ctlbits_wr_en, width: 4
  wire :merge0_sel_byte0_m
  wire :merge0_sel_byte1_m
  wire :merge0_sel_byte2_m
  wire :merge0_sel_byte3_default_m
  wire :merge0_sel_byte4_m
  wire :merge0_sel_byte5_m
  wire :merge0_sel_byte6_m
  wire :merge0_sel_byte7_default_m
  wire :merge0_sel_byte_1h_m
  wire :merge1_sel_byte0_m
  wire :merge1_sel_byte1_m
  wire :merge1_sel_byte2_m
  wire :merge1_sel_byte3_default_m
  wire :merge1_sel_byte4_m
  wire :merge1_sel_byte5_m
  wire :merge1_sel_byte6_m
  wire :merge1_sel_byte7_default_m
  wire :merge1_sel_byte_1h_m
  wire :merge1_sel_byte_2h_m
  wire :merge2_sel_byte1_m
  wire :merge2_sel_byte2_m
  wire :merge2_sel_byte5_m
  wire :merge2_sel_byte6_default_m
  wire :merge2_sel_byte_m
  wire :merge3_sel_byte0_m
  wire :merge3_sel_byte3_m
  wire :merge3_sel_byte4_m
  wire :merge3_sel_byte7_default_m
  wire :merge3_sel_byte_m
  wire :merge4_sel_byte3_m
  wire :merge4_sel_byte4_m
  wire :merge5_sel_byte2_m
  wire :merge5_sel_byte5_m
  wire :merge6_sel_byte1_m
  wire :merge6_sel_byte6_m
  wire :merge7_sel_byte0_m
  wire :merge7_sel_byte7_m
  wire :misc_ctl_sel_din, width: 4
  wire :mmu_rd_only_asi_m
  wire :morphed_addr_m, width: 8
  wire :mrgn_tap_wr_en
  wire :mrgnctl_wr_en
  wire :nofault_asi_m
  wire :pctxt_state_wr_thrd, width: 4
  wire :pcx_pkt_src_sel, width: 4
  wire :pcx_rq_for_stb, width: 4
  wire :pcx_rq_for_stb_d1, width: 4
  wire :phy_byp_ec_asi_m
  wire :phy_use_ec_asi_m
  wire :pid_state_wr_en, width: 4
  wire :quad_asi_m
  wire :rd_only_asi_m
  wire :rd_only_ltlb_asi_e
  wire :recognized_asi_m
  wire :sctxt_state_wr_thrd, width: 4
  wire :signed_ldst_byte_m
  wire :signed_ldst_hw_m
  wire :signed_ldst_w_m
  wire :st_dcfill_addr, width: 11
  wire :st_rs3_data_g, width: 64
  wire :sta_internal_m
  wire :stb0_atm_rq_type, width: 2
  wire :stb0_clk_en_l, width: 8
  wire :stb0_crnt_ack_id, width: 3
  wire :stb0_l2b_addr, width: 3
  wire :stb0_state_rmo, width: 8
  wire :stb0_state_rtype_0, width: 2
  wire :stb0_state_rtype_1, width: 2
  wire :stb0_state_rtype_2, width: 2
  wire :stb0_state_rtype_3, width: 2
  wire :stb0_state_rtype_4, width: 2
  wire :stb0_state_rtype_5, width: 2
  wire :stb0_state_rtype_6, width: 2
  wire :stb0_state_rtype_7, width: 2
  wire :stb0_state_si_0, width: 2
  wire :stb0_state_si_1, width: 2
  wire :stb0_state_si_2, width: 2
  wire :stb0_state_si_3, width: 2
  wire :stb0_state_si_4, width: 2
  wire :stb0_state_si_5, width: 2
  wire :stb0_state_si_6, width: 2
  wire :stb0_state_si_7, width: 2
  wire :stb1_atm_rq_type, width: 2
  wire :stb1_clk_en_l, width: 8
  wire :stb1_crnt_ack_id, width: 3
  wire :stb1_l2b_addr, width: 3
  wire :stb1_state_rmo, width: 8
  wire :stb1_state_rtype_0, width: 2
  wire :stb1_state_rtype_1, width: 2
  wire :stb1_state_rtype_2, width: 2
  wire :stb1_state_rtype_3, width: 2
  wire :stb1_state_rtype_4, width: 2
  wire :stb1_state_rtype_5, width: 2
  wire :stb1_state_rtype_6, width: 2
  wire :stb1_state_rtype_7, width: 2
  wire :stb1_state_si_0, width: 2
  wire :stb1_state_si_1, width: 2
  wire :stb1_state_si_2, width: 2
  wire :stb1_state_si_3, width: 2
  wire :stb1_state_si_4, width: 2
  wire :stb1_state_si_5, width: 2
  wire :stb1_state_si_6, width: 2
  wire :stb1_state_si_7, width: 2
  wire :stb2_atm_rq_type, width: 2
  wire :stb2_clk_en_l, width: 8
  wire :stb2_crnt_ack_id, width: 3
  wire :stb2_l2b_addr, width: 3
  wire :stb2_state_rmo, width: 8
  wire :stb2_state_rtype_0, width: 2
  wire :stb2_state_rtype_1, width: 2
  wire :stb2_state_rtype_2, width: 2
  wire :stb2_state_rtype_3, width: 2
  wire :stb2_state_rtype_4, width: 2
  wire :stb2_state_rtype_5, width: 2
  wire :stb2_state_rtype_6, width: 2
  wire :stb2_state_rtype_7, width: 2
  wire :stb2_state_si_0, width: 2
  wire :stb2_state_si_1, width: 2
  wire :stb2_state_si_2, width: 2
  wire :stb2_state_si_3, width: 2
  wire :stb2_state_si_4, width: 2
  wire :stb2_state_si_5, width: 2
  wire :stb2_state_si_6, width: 2
  wire :stb2_state_si_7, width: 2
  wire :stb3_atm_rq_type, width: 2
  wire :stb3_clk_en_l, width: 8
  wire :stb3_crnt_ack_id, width: 3
  wire :stb3_l2b_addr, width: 3
  wire :stb3_state_rmo, width: 8
  wire :stb3_state_rtype_0, width: 2
  wire :stb3_state_rtype_1, width: 2
  wire :stb3_state_rtype_2, width: 2
  wire :stb3_state_rtype_3, width: 2
  wire :stb3_state_rtype_4, width: 2
  wire :stb3_state_rtype_5, width: 2
  wire :stb3_state_rtype_6, width: 2
  wire :stb3_state_rtype_7, width: 2
  wire :stb3_state_si_0, width: 2
  wire :stb3_state_si_1, width: 2
  wire :stb3_state_si_2, width: 2
  wire :stb3_state_si_3, width: 2
  wire :stb3_state_si_4, width: 2
  wire :stb3_state_si_5, width: 2
  wire :stb3_state_si_6, width: 2
  wire :stb3_state_si_7, width: 2
  wire :stb_cam_cm_tid, width: 2
  wire :stb_cam_hit
  wire :stb_cam_hit_bf
  wire :stb_cam_hit_bf1
  wire :stb_cam_hit_ptr, width: 3
  wire :stb_cam_mhit
  wire :stb_cam_rptr_vld
  wire :stb_cam_rw_ptr, width: 5
  wire :stb_cam_sqsh_msk, width: 8
  wire :stb_cam_vld
  wire :stb_cam_wptr_vld
  wire :stb_cam_wr_no_ivld_m
  wire :stb_cam_wvld_m, width: 4
  wire :stb_data_rd_ptr, width: 5
  wire :stb_data_rptr_vld
  wire :stb_data_wptr_vld
  wire :stb_data_wr_ptr, width: 5
  wire :stb_flush_st_g, width: 4
  wire :stb_ld_full_raw, width: 8
  wire :stb_ld_partial_raw, width: 8
  wire :stb_ldst_byte_msk, width: 8
  wire :stb_pcx_rptr0, width: 3
  wire :stb_pcx_rptr1, width: 3
  wire :stb_pcx_rptr2, width: 3
  wire :stb_pcx_rptr3, width: 3
  wire :stb_rd_for_pcx, width: 4
  wire :stb_rdata_ramc, width: 45
  wire :stb_rdata_ramc_buf, width: 6
  wire :stb_rdata_ramd_b74_buf
  wire :stb_rdata_ramd_buf, width: 70
  wire :stb_state_ced0, width: 8
  wire :stb_state_ced1, width: 8
  wire :stb_state_ced2, width: 8
  wire :stb_state_ced3, width: 8
  wire :stb_state_vld0, width: 8
  wire :stb_state_vld1, width: 8
  wire :stb_state_vld2, width: 8
  wire :stb_state_vld3, width: 8
  wire :stb_thrd_en_g, width: 4
  wire :stb_wrptr0, width: 3
  wire :stb_wrptr0_prev, width: 3
  wire :stb_wrptr1, width: 3
  wire :stb_wrptr1_prev, width: 3
  wire :stb_wrptr2, width: 3
  wire :stb_wrptr2_prev, width: 3
  wire :stb_wrptr3, width: 3
  wire :stb_wrptr3_prev, width: 3
  wire :strm_asi_m
  wire :tag_rd_vld_g
  wire :thread0_ctxt
  wire :thread0_d
  wire :thread0_e
  wire :thread0_g
  wire :thread0_m
  wire :thread1_ctxt
  wire :thread1_d
  wire :thread1_e
  wire :thread1_g
  wire :thread1_m
  wire :thread2_ctxt
  wire :thread2_d
  wire :thread2_e
  wire :thread2_g
  wire :thread2_m
  wire :thread3_ctxt
  wire :thread3_d
  wire :thread3_e
  wire :thread3_g
  wire :thread3_m
  wire :thread_actxt
  wire :thread_default
  wire :thread_pctxt
  wire :thread_sctxt
  wire :tlb_access_en0_g
  wire :tlb_access_en1_g
  wire :tlb_access_en2_g
  wire :tlb_access_en3_g
  wire :tlb_access_sel_default
  wire :tlb_access_sel_thrd0
  wire :tlb_access_sel_thrd1
  wire :tlb_access_sel_thrd2
  wire :tlb_cam_hit
  wire :tlb_cam_hit_g
  wire :tlb_ctxt, width: 13
  wire :tlb_ldst_cam_vld
  wire :tlb_pgnum, width: 30
  wire :tlb_pgnum_buf, width: 30
  wire :tlb_pgnum_buf2, width: 3
  wire :tlb_pgnum_crit, width: 30
  wire :tlb_rd_tte_data, width: 43
  wire :tlb_rd_tte_data_ie_buf
  wire :tlb_rd_tte_tag, width: 59
  wire :tlu_lsu_asi_update_g
  wire :tte_data_parity_error
  wire :tte_data_perror_unc
  wire :tte_tag_parity_error
  wire :unimp_asi_m
  wire :va_wtchpt_cmp_en_m
  wire :va_wtchpt_msk_match_m
  wire :wr_only_asi_m
  wire :wr_only_ltlb_asi_e
  wire :lsu_local_ldxa_data_g, width: 48
  wire :lsu_iobrdge_rd_data, width: 44
  wire :stb_rdata_ramd, width: 80
  wire :stb_wdata_ramd_b75_b64, width: 12
  wire :lsu_stb_st_data_g, width: 64
  wire :dfq_rdata, width: 152
  wire :dfq_wdata, width: 152
  wire :lsu_cpx_stack_icfill_vld
  wire :dtag_wdata_m, width: 30
  wire :lsu_cpx_stack_dcfill_vld_b130
  wire :stb_ldst_byte_msk_min, width: 8
  wire :short_scan1_1
  wire :short_scan1_2
  wire :short_scan1_3
  wire :short_scan1_4
  wire :short_scan1_5
  wire :short_scan1_6
  wire :short_scan1_7
  wire :short_scan1_8
  wire :short_scan0_1
  wire :short_scan0_2
  wire :short_scan0_3
  wire :short_scan0_4
  wire :short_scan0_5
  wire :short_scan0_6
  wire :short_scan0_7
  wire :short_scan0_8
  wire :short_scan0_9
  wire :scan1_1
  wire :scan1_2
  wire :scan1_3
  wire :scan1_4
  wire :scan0_1
  wire :scan0_2
  wire :lsu_tlu_stb_full_w2_t, width: 4
  wire :lsu_asi_reg0_t, width: 8
  wire :lsu_asi_reg1_t, width: 8
  wire :lsu_asi_reg2_t, width: 8
  wire :lsu_asi_reg3_t, width: 8
  wire :lsu_t0_pctxt_state_t, width: 13
  wire :lsu_t1_pctxt_state_t, width: 13
  wire :lsu_t2_pctxt_state_t, width: 13
  wire :lsu_t3_pctxt_state_t, width: 13
  wire :lsu_pid_state0_t, width: 3
  wire :lsu_pid_state1_t, width: 3
  wire :lsu_pid_state2_t, width: 3
  wire :lsu_pid_state3_t, width: 3
  wire :lsu_dtlb_cam_real_e
  wire :qctl1_lsu_bld_cnt_m, width: 3
  wire :qctl1_lsu_ld_pcx_rq_sel_d2, width: 4
  wire :qctl1_spc_pcx_req_pq, width: 5
  wire :qctl1_pcx_pkt_src_sel, width: 4
  wire :qctl1_lmq_enable, width: 4
  wire :qctl1_fwd_int_fp_pcx_mx_sel, width: 3
  wire :qctl1_lsu_ffu_bld_cnt_w, width: 3
  wire :qctl1_lsu_ld_pcx_rq_mxsel, width: 4
  wire :qctl1_ld_pcx_thrd, width: 2
  wire :qctl1_pcx_rq_for_stb, width: 4
  wire :qctl1_pcx_rq_for_stb_d1, width: 4
  wire :qctl1_lsu_tlu_dcache_miss_w2, width: 4
  wire :qctl1_lsu_bld_rq_addr, width: 2
  wire :qctl1_lsu_intrpt_cmplt, width: 4
  wire :qctl1_lsu_lmq_byp_misc_sel, width: 4
  wire :qctl1_lsu_sscan_data, width: 13
  wire :qctl1_lsu_dfq_byp_tid_d1_sel, width: 4
  wire :qctl1_lmq0_pcx_pkt_way, width: 2
  wire :qctl1_lmq1_pcx_pkt_way, width: 2
  wire :qctl1_lmq2_pcx_pkt_way, width: 2
  wire :qctl1_lmq3_pcx_pkt_way, width: 2
  wire :qctl1_lsu_st_pcx_rq_pick, width: 4
  wire :qctl1_lsu_stb_rd_tid, width: 2
  wire :qctl1_lsu_ldst_va_m, width: 2
  wire :qctl1_spu_lsu_ldst_pckt, width: 2
  wire :qctl1_spu_lsu_ldst_pckt_vld
  wire :qctl1_tlb_pgnum_g, width: 3
  wire :qctl1_ffu_lsu_data, width: 2
  wire :qctl1_tlu_lsu_pcxpkt_tid, width: 2
  wire :qctl1_tlu_lsu_pcxpkt_vld
  wire :qctl1_tlu_lsu_pcxpkt_l2baddr, width: 2
  wire :qctl1_ifu_lsu_pcxpkt_e_b50
  wire :qctl2_lsu_cpxpkt_type_dcd_cx, width: 6
  wire :qctl2_lsu_cpu_dcd_sel, width: 8
  wire :qctl2_lsu_iobrdge_rply_data_sel, width: 3
  wire :qctl2_lsu_tlu_cpx_req, width: 4
  wire :qctl2_lsu_tlu_intpkt, width: 18
  wire :qctl2_dfq_byp_sel, width: 4
  wire :qctl2_lsu_exu_rd_m, width: 5
  wire :qctl2_lsu_spu_strm_ack_cmplt, width: 2
  wire :qctl2_dfq_wptr, width: 5
  wire :qctl2_lsu_dfq_flsh_cmplt, width: 4
  wire :qctl2_dfq_rptr, width: 5
  wire :qctl2_dva_snp_addr_e, width: 5
  wire :qctl2_lsu_st_ack_dq_stb, width: 4
  wire :qctl2_lsu_cpx_rmo_st_ack, width: 4
  wire :qctl2_lsu_tlu_l2_dmiss, width: 4
  wire :qctl2_lsu_dfill_dcd_thrd, width: 4
  wire :qctl2_lsu_fwdpkt_dest, width: 5
  wire :qctl2_dva_snp_bit_wr_en_e, width: 16
  wire :qctl2_lsu_cpx_thrdid, width: 4
  wire :qctl2_lsu_dfq_vld_entry_w
  wire :qctl2_ifu_pcx_pkt_b51
  wire :qctl2_ifu_pcx_pkt_b41t40, width: 2
  wire :qctl2_ifu_pcx_pkt_b10t5, width: 6
  wire :qctl2_lsu_dfq_rdata_flush_bit
  wire :qctl2_lsu_dfq_rdata_b17_b0, width: 18
  wire :qctl2_cpx_spc_data_cx_b144to140, width: 5
  wire :qctl2_cpx_spc_data_cx_b138
  wire :qctl2_cpx_spc_data_cx_b135to134, width: 2
  wire :qctl2_cpx_spc_data_cx_b133
  wire :qctl2_cpx_spc_data_cx_b130
  wire :qctl2_cpx_spc_data_cx_b129
  wire :qctl2_cpx_spc_data_cx_b128
  wire :qctl2_cpx_spc_data_cx_b125
  wire :qctl2_cpx_spc_data_cx_b124to123, width: 2
  wire :qctl2_cpx_spc_data_cx_b120to118, width: 3
  wire :qctl2_cpx_spc_data_cx_b71to70, width: 2
  wire :qctl2_cpx_spc_data_cx_b0
  wire :qctl2_cpx_spc_data_cx_b4
  wire :qctl2_cpx_spc_data_cx_b8
  wire :qctl2_cpx_spc_data_cx_b12
  wire :qctl2_cpx_spc_data_cx_b16
  wire :qctl2_cpx_spc_data_cx_b20
  wire :qctl2_cpx_spc_data_cx_b24
  wire :qctl2_cpx_spc_data_cx_b28
  wire :qctl2_cpx_spc_data_cx_b32
  wire :qctl2_cpx_spc_data_cx_b35
  wire :qctl2_cpx_spc_data_cx_b38
  wire :qctl2_cpx_spc_data_cx_b41
  wire :qctl2_cpx_spc_data_cx_b44
  wire :qctl2_cpx_spc_data_cx_b47
  wire :qctl2_cpx_spc_data_cx_b50
  wire :qctl2_cpx_spc_data_cx_b53
  wire :qctl2_cpx_spc_data_cx_b56
  wire :qctl2_cpx_spc_data_cx_b60
  wire :qctl2_cpx_spc_data_cx_b64
  wire :qctl2_cpx_spc_data_cx_b68
  wire :qctl2_cpx_spc_data_cx_b72
  wire :qctl2_cpx_spc_data_cx_b76
  wire :qctl2_cpx_spc_data_cx_b80
  wire :qctl2_cpx_spc_data_cx_b84
  wire :qctl2_cpx_spc_data_cx_b88
  wire :qctl2_cpx_spc_data_cx_b91
  wire :qctl2_cpx_spc_data_cx_b94
  wire :qctl2_cpx_spc_data_cx_b97
  wire :qctl2_cpx_spc_data_cx_b100
  wire :qctl2_cpx_spc_data_cx_b103
  wire :qctl2_cpx_spc_data_cx_b106
  wire :qctl2_cpx_spc_data_cx_b109
  wire :qctl2_cpx_spc_data_cx_b1
  wire :qctl2_cpx_spc_data_cx_b5
  wire :qctl2_cpx_spc_data_cx_b9
  wire :qctl2_cpx_spc_data_cx_b13
  wire :qctl2_cpx_spc_data_cx_b17
  wire :qctl2_cpx_spc_data_cx_b21
  wire :qctl2_cpx_spc_data_cx_b25
  wire :qctl2_cpx_spc_data_cx_b29
  wire :qctl2_cpx_spc_data_cx_b57
  wire :qctl2_cpx_spc_data_cx_b61
  wire :qctl2_cpx_spc_data_cx_b65
  wire :qctl2_cpx_spc_data_cx_b69
  wire :qctl2_cpx_spc_data_cx_b73
  wire :qctl2_cpx_spc_data_cx_b77
  wire :qctl2_cpx_spc_data_cx_b81
  wire :qctl2_cpx_spc_data_cx_b85
  wire :qctl2_lsu_iobrdge_tap_rq_type, width: 5
  wire :qctl2_lsu_dfq_rdata_st_ack_type
  wire :qctl2_lsu_dfq_rdata_stack_dcfill_vld
  wire :qctl2_lsu_dfq_rdata_stack_iinv_vld
  wire :qctl2_lsu_dfq_rdata_cpuid, width: 3
  wire :qctl2_lsu_dfq_rdata_type, width: 6
  wire :qctl2_lsu_dfq_rdata_invwy_vld
  wire :qctl2_lsu_dfq_rdata_rq_type, width: 4
  wire :qctl2_lsu_dfq_rdata_b103
  wire :dcdhdr_fuse_ary_rid, width: 6
  wire :dcdhdr_fuse_ary_repair_value, width: 8
  wire :dcdhdr_fuse_ary_repair_en, width: 2
  wire :dcache_dcache_rdata_wb, width: 64
  wire :dcache_dcache_rparity_wb, width: 8
  wire :dcache_dcache_rdata_msb_w0_m, width: 8
  wire :dcache_dcache_rdata_msb_w1_m, width: 8
  wire :dcache_dcache_rdata_msb_w2_m, width: 8
  wire :dcache_dcache_rdata_msb_w3_m, width: 8
  wire :dcache_dcd_fuse_repair_value, width: 8
  wire :dcache_dcd_fuse_repair_en, width: 2
  wire :dcache_fuse_dcd_rid, width: 3
  wire :dva_dout, width: 4
  wire :dva_rd_adr1, width: 7
  wire :dva_rd_adr2, width: 7
  wire :dva_rd_adr1_sel
  wire :dtag_rdtag_w0_y, width: 33
  wire :dtag_rdtag_w1_y, width: 33
  wire :dtag_rdtag_w2_y, width: 33
  wire :dtag_rdtag_w3_y, width: 33
  wire :dtag_index0_x, width: 7
  wire :dtag_index1_x, width: 7
  wire :dtag_wrtag_w0_y, width: 33
  wire :dtag_wrtag_w1_y, width: 33
  wire :dtag_wrtag_w2_y, width: 33
  wire :dtag_wrtag_w3_y, width: 33
  wire :tlbdp_lsu_tlb_rd_data, width: 64
  wire :tlbdp_tlb_pgnum_buf, width: 30
  wire :tlbdp_tlb_pgnum_buf2, width: 3
  wire :tlbdp_cache_way_hit_buf1, width: 4
  wire :tlbdp_cache_way_hit_buf2, width: 4
  wire :tlbdp_lsu_tlu_tte_pg_sz_g, width: 3
  wire :tlbdp_tlb_rd_tte_data_parity
  wire :tlbdp_tlb_rd_tte_tag_parity
  wire :tagdp_lsu_misc_rdata_w2, width: 64
  wire :tagdp_lsu_rd_dtag_parity_g, width: 4
  wire :tagdp_dtag_rdata_w0_m, width: 30
  wire :tagdp_dtag_rdata_w1_m, width: 30
  wire :tagdp_dtag_rdata_w2_m, width: 30
  wire :tagdp_dtag_rdata_w3_m, width: 30
  wire :tagdp_lsu_local_ldxa_data_g, width: 48
  wire :excpctl_lsu_st_dtlb_perr_g, width: 4
  wire :excpctl_lsu_dmmu_sfsr_trp_wr, width: 4
  wire :excpctl_lsu_dsfsr_din_g, width: 24
  wire :excpctl_lsu_tlu_ttype_m2, width: 9
  wire :excpctl_stb_cam_sqsh_msk, width: 8
  wire :excpctl_tlb_rd_tte_data_ebit
  wire :excpctl_tlb_rd_tte_data_pbit
  wire :excpctl_tlb_rd_tte_data_nfobit
  wire :excpctl_tlb_rd_tte_data_wbit
  wire :excpctl_tlb_pgnum_b39
  wire :excpctl_lsu_ldst_va_b39_m
  wire :excpctl_lsu_sun4r_va_m_l
  wire :excpctl_lsu_sun4r_pgsz_b2t0_e, width: 3
  wire :excpctl_lsu_sun4v_pgsz_b2t0_e, width: 3
  wire :excpctl_lsu_ldst_va_m, width: 8
  wire :dctldp_asi_d, width: 8
  wire :dctldp_lsu_excpctl_asi_state_m, width: 8
  wire :dctldp_lsu_dctl_asi_state_m, width: 8
  wire :dctldp_lsu_spu_asi_state_e, width: 8
  wire :dctldp_lsu_tlu_rsr_data_e, width: 8
  wire :dctldp_lsu_asi_state, width: 8
  wire :dctldp_lsu_asi_reg0, width: 8
  wire :dctldp_lsu_asi_reg1, width: 8
  wire :dctldp_lsu_asi_reg2, width: 8
  wire :dctldp_lsu_asi_reg3, width: 8
  wire :dctldp_lsu_t0_pctxt_state, width: 13
  wire :dctldp_lsu_t1_pctxt_state, width: 13
  wire :dctldp_lsu_t2_pctxt_state, width: 13
  wire :dctldp_lsu_t3_pctxt_state, width: 13
  wire :dctldp_lsu_tlu_dside_ctxt_m, width: 13
  wire :dctldp_lsu_tlu_pctxt_m, width: 13
  wire :dctldp_tlb_ctxt, width: 13
  wire :dctldp_lsu_pid_state0, width: 3
  wire :dctldp_lsu_pid_state1, width: 3
  wire :dctldp_lsu_pid_state2, width: 3
  wire :dctldp_lsu_pid_state3, width: 3
  wire :dctldp_lsu_dtlb_cam_pid_e, width: 3
  wire :dctldp_bist_ctl_reg_in, width: 7
  wire :dctldp_lsu_iobrdge_rd_data, width: 44
  wire :dctldp_lsu_ictag_mrgn, width: 4
  wire :dctldp_lsu_dctag_mrgn, width: 4
  wire :dctldp_lsu_mamem_mrgn, width: 4
  wire :dctldp_lsu_dtlb_mrgn, width: 8
  wire :dctldp_lsu_itlb_mrgn, width: 8
  wire :dctldp_lsu_local_ldxa_data_g, width: 48
  wire :dctldp_lsu_ldst_va_m, width: 13
  wire :dctldp_lsu_ldst_va_m_buf, width: 48
  wire :dctldp_lsu_tlu_ldst_va_m, width: 10
  wire :dctldp_lsu_tlu_tlb_asi_state_m, width: 8
  wire :dctldp_lsu_ifu_asi_state, width: 8
  wire :dctldp_lsu_tlu_tlb_ldst_va_m, width: 11
  wire :dctldp_lsu_tlu_tlb_dmp_va_m, width: 35
  wire :dctldp_lsu_ifu_asi_addr, width: 18
  wire :dctldp_lsu_diagnstc_wr_addr_e, width: 11
  wire :dctldp_lsu_diagnstc_dc_prty_invrt_e, width: 8
  wire :dctldp_lsu_ifu_err_addr, width: 44
  wire :dctldp_lsu_ldst_va_g, width: 8
  wire :dctldp_lsu_dp_ctl_reg0, width: 6
  wire :dctldp_lsu_dp_ctl_reg1, width: 6
  wire :dctldp_lsu_dp_ctl_reg2, width: 6
  wire :dctldp_lsu_dp_ctl_reg3, width: 6
  wire :dctldp_lsu_diagnstc_wr_way_e, width: 2
  wire :dctldp_st_rs3_data_g, width: 33
  wire :dctldp_tlu_dtlb_tte_tag_w2, width: 13
  wire :dctldp_tlu_dtlb_tte_tag_b58t56, width: 3
  wire :dctldp_lsu_iobrdge_wr_data, width: 28
  wire :dctl_dva_vld_m_bf, width: 4
  wire :dctl_lsu_no_spc_pref, width: 4
  wire :dctl_lsu_tlu_thrid_d, width: 2
  wire :dctl_lsu_diagnstc_data_sel, width: 4
  wire :dctl_lsu_diagnstc_va_sel, width: 4
  wire :dctl_lsu_err_addr_sel, width: 3
  wire :dctl_dva_bit_wr_en_e, width: 16
  wire :dctl_dva_wr_adr_e, width: 5
  wire :dctl_ld_pcx_pkt_g, width: 25
  wire :dctl_lsu_ifu_ldst_cmplt, width: 4
  wire :dctl_lsu_ifu_itlb_en, width: 4
  wire :dctl_lsu_ifu_icache_en, width: 4
  wire :dctl_lmq_byp_data_en_w2, width: 4
  wire :dctl_lmq_byp_data_fmx_sel, width: 4
  wire :dctl_lmq_byp_data_mxsel0, width: 4
  wire :dctl_lmq_byp_data_mxsel1, width: 4
  wire :dctl_lmq_byp_data_mxsel2, width: 4
  wire :dctl_lmq_byp_data_mxsel3, width: 4
  wire :dctl_lmq_byp_ldxa_mxsel0, width: 3
  wire :dctl_lmq_byp_ldxa_mxsel1, width: 3
  wire :dctl_lmq_byp_ldxa_mxsel2, width: 3
  wire :dctl_lmq_byp_ldxa_mxsel3, width: 3
  wire :dctl_lsu_ld_thrd_byp_sel_e, width: 3
  wire :dctl_dcache_byte_wr_en_e, width: 16
  wire :dctl_lsu_exu_thr_m, width: 2
  wire :dctl_lsu_tlu_tlb_access_tid_m, width: 2
  wire :dctl_lsu_tlb_st_sel_m, width: 4
  wire :dctl_lsu_tlu_ctxt_sel_m, width: 3
  wire :dctl_lsu_ifu_asi_thrid, width: 2
  wire :dctl_lsu_dtag_rsel_m, width: 4
  wire :dctl_lsu_atomic_pkt2_bsel_g, width: 3
  wire :dctl_lsu_ifu_error_tid, width: 2
  wire :dctl_lsu_blkst_pgnum_m, width: 30
  wire :dctl_asi_state_wr_thrd, width: 4
  wire :dctl_pctxt_state_wr_thrd, width: 4
  wire :dctl_sctxt_state_wr_thrd, width: 4
  wire :dctl_pid_state_wr_en, width: 4
  wire :dctl_lctl_rst, width: 4
  wire :dctl_lsu_ctl_state_wr_en, width: 4
  wire :dctl_lsuctl_ctlbits_wr_en, width: 4
  wire :dctl_dfture_tap_rd_en, width: 4
  wire :dctl_misc_ctl_sel_din, width: 4
  wire :dctl_lsu_asi_sel_fmx1, width: 3
  wire :dctl_lsu_asi_sel_fmx2, width: 3
  wire :dctl_ldst_sz_m, width: 2
  wire :dctl_lsu_tlu_async_ttype_w2, width: 7
  wire :dctl_lsu_tlu_async_tid_w2, width: 2
  wire :dctl_async_tlb_index, width: 6
  wire :dctl_ld_thrd_byp_mxsel_m, width: 4
  wire :dctl_morphed_addr_m, width: 8
  wire :dctl_lsu_sscan_data, width: 2
  wire :dctl_lsu_ld_inst_vld_g, width: 4
  wire :dctl_lsu_dcache_rand, width: 2
  wire :dctl_lsu_encd_way_hit, width: 2
  wire :dctl_lsu_dcache_fill_addr_e, width: 8
  wire :dctl_lsu_dcache_fill_addr_e_err, width: 7
  wire :dctl_lsu_thread_g, width: 4
  wire :dctl_lsu_bist_rsel_way_e, width: 4
  wire :dctl_lsu_dcache_fill_way_e, width: 4
  wire :dctl_lsu_outstanding_rmo_st_max, width: 4
  wire :dctl_lsu_tte_data_cp_g
  wire :dctl_lsu_ldst_va_b12_b11_m, width: 2
  wire :dctl_lsu_ldst_va_b7_b0_m, width: 8
  wire :dctl_lsu_iobrdge_tap_rq_type_b8
  wire :dctl_lsu_iobrdge_tap_rq_type_b6_b3, width: 4
  wire :dctl_lsu_iobrdge_tap_rq_type_b1_b0, width: 2
  wire :dctl_lsu_ifu_err_addr_b39
  wire :dcdp_dcache_rdata_wb_buf, width: 64
  wire :dcdp_mbist_dcache_data_in, width: 72
  wire :dcdp_lsu_exu_dfill_data_w2, width: 64
  wire :dcdp_lsu_ffu_ld_data, width: 64
  wire :dcdp_stb_rdata_ramc_buf, width: 6
  wire :dcdp_stb_rdata_ramc, width: 6
  wire :dtlb_tlb_rd_tte_tag, width: 59
  wire :dtlb_tlb_rd_tte_data, width: 43
  wire :dtlb_tlb_pgnum, width: 30
  wire :dtlb_tlb_pgnum_crit, width: 30
  wire :dtlb_cache_way_hit, width: 4
  wire :dtlb_tlb_cam_key, width: 41
  wire :dtlb_cache_ptag_w0, width: 30
  wire :dtlb_cache_ptag_w1, width: 30
  wire :dtlb_cache_ptag_w2, width: 30
  wire :dtlb_cache_ptag_w3, width: 30
  wire :dtlb_tlb_bypass_va, width: 3
  wire :stb_rwctl_stb_data_wr_ptr, width: 5
  wire :stb_rwctl_stb_data_rd_ptr, width: 5
  wire :stb_rwctl_stb_wdata_ramd_b75_b64, width: 12
  wire :stb_rwctl_stb_cam_cm_tid, width: 2
  wire :stb_rwctl_stb_ldst_byte_msk, width: 8
  wire :stb_rwctl_stb_ldst_byte_msk_min, width: 8
  wire :stb_rwctl_stb_cam_rw_ptr, width: 5
  wire :stb_rwctl_ld_rawp_st_ackid_w2, width: 3
  wire :stb_rwctl_stb_flush_st_g, width: 4
  wire :stb_rwctl_stb_cam_wvld_m, width: 4
  wire :stb_rwctl_lsu_st_rq_type_m, width: 2
  wire :stb_rwctl_lsu_stb_data_early_sel_e, width: 4
  wire :stb_rwctl_stb_thrd_en_g, width: 4
  wire :stb_rwctl_lsu_stb_va_m, width: 7
  wire :stb_rwctl_lsu_stb_empty_buf, width: 4
  wire :stb_rwctl_lsu_spu_stb_empty, width: 4
  wire :stb_rwctl_lsu_ifu_stbcnt0, width: 4
  wire :stb_rwctl_lsu_ifu_stbcnt1, width: 4
  wire :stb_rwctl_lsu_ifu_stbcnt2, width: 4
  wire :stb_rwctl_lsu_ifu_stbcnt3, width: 4
  wire :stb_rwctl_lsu_ldst_va_m, width: 10
  wire :stb_rwctl_ffu_lsu_blk_st_tid_m, width: 2
  wire :stb_rwctl_tlb_pgnum_b39_g
  wire :stb_rwctl_stb_rdata_ramc_b8t0, width: 9
  wire :stb_rwdp_stb_rdata_ramd_buf, width: 70
  wire :stb_rwdp_lsu_stb_st_data_g, width: 64
  wire :stb_rwdp_ffu_lsu_data, width: 64
  wire :stb_rwdp_stb_rdata_ramd, width: 70
  wire :stb_rwdp_stb_rdata_ramd_b74
  wire :stb_cam_stb_rdata_ramc, width: 45
  wire :stb_cam_stb_ld_full_raw, width: 8
  wire :stb_cam_stb_ld_partial_raw, width: 8
  wire :stb_cam_stb_cam_hit_ptr, width: 3
  wire :stb_cam_stb_camwr_data, width: 15
  wire :stb_cam_stb_cam_rw_ptr, width: 3
  wire :stb_cam_stb_cam_rw_tid, width: 2
  wire :stb_data_dout, width: 80
  wire :stb_data_nib_wr_en, width: 20
  wire :stb_data_din, width: 80
  wire :stb_ctl0_stb_clk_en_l, width: 8
  wire :stb_ctl0_stb_crnt_ack_id, width: 3
  wire :stb_ctl0_lsu_stb_empty
  wire :stb_ctl0_stb_l2bnk_addr, width: 3
  wire :stb_ctl0_stb_atm_rq_type, width: 2
  wire :stb_ctl0_stb_wrptr, width: 3
  wire :stb_ctl0_stb_rd_for_pcx
  wire :stb_ctl0_stb_pcx_rptr, width: 3
  wire :stb_ctl0_stb_wrptr_prev, width: 3
  wire :stb_ctl0_stb_state_ced_mod, width: 8
  wire :stb_ctl0_stb_state_vld_out, width: 8
  wire :stb_ctl0_lsu_stbcnt, width: 4
  wire :stb_ctl0_stb_rmo_st_issue
  wire :stb_ctl0_stb_full
  wire :stb_ctl0_st_pcx_rq_kill_w2
  wire :stb_ctl0_thrd_en_g
  wire :stb_ctl0_pcx_rq_for_stb
  wire :stb_ctl0_st_ack_dq_stb
  wire :stb_ctl0_stb_flush_st_g
  wire :stb_ctl0_stb_cam_wvld_m
  wire :stb_ctl0_flshinst_rst
  wire :stb_ctl0_stb_alt_addr, width: 3
  wire :stb_ctl0_lsu_outstanding_rmo_st_max
  wire :stb_ctl0_st_dtlb_perr_g
  wire :stb_ctldp0_stb_state_si_0, width: 2
  wire :stb_ctldp0_stb_state_si_1, width: 2
  wire :stb_ctldp0_stb_state_si_2, width: 2
  wire :stb_ctldp0_stb_state_si_3, width: 2
  wire :stb_ctldp0_stb_state_si_4, width: 2
  wire :stb_ctldp0_stb_state_si_5, width: 2
  wire :stb_ctldp0_stb_state_si_6, width: 2
  wire :stb_ctldp0_stb_state_si_7, width: 2
  wire :stb_ctldp0_stb_state_rtype_0, width: 2
  wire :stb_ctldp0_stb_state_rtype_1, width: 2
  wire :stb_ctldp0_stb_state_rtype_2, width: 2
  wire :stb_ctldp0_stb_state_rtype_3, width: 2
  wire :stb_ctldp0_stb_state_rtype_4, width: 2
  wire :stb_ctldp0_stb_state_rtype_5, width: 2
  wire :stb_ctldp0_stb_state_rtype_6, width: 2
  wire :stb_ctldp0_stb_state_rtype_7, width: 2
  wire :stb_ctldp0_stb_state_rmo, width: 8
  wire :stb_ctldp0_lsu_stb_va_m, width: 2
  wire :stb_ctl1_stb_clk_en_l, width: 8
  wire :stb_ctl1_stb_crnt_ack_id, width: 3
  wire :stb_ctl1_lsu_stb_empty
  wire :stb_ctl1_stb_l2bnk_addr, width: 3
  wire :stb_ctl1_stb_atm_rq_type, width: 2
  wire :stb_ctl1_stb_wrptr, width: 3
  wire :stb_ctl1_stb_rd_for_pcx
  wire :stb_ctl1_stb_pcx_rptr, width: 3
  wire :stb_ctl1_stb_wrptr_prev, width: 3
  wire :stb_ctl1_stb_state_ced_mod, width: 8
  wire :stb_ctl1_stb_state_vld_out, width: 8
  wire :stb_ctl1_lsu_stbcnt, width: 4
  wire :stb_ctl1_stb_rmo_st_issue
  wire :stb_ctl1_stb_full
  wire :stb_ctl1_st_pcx_rq_kill_w2
  wire :stb_ctl1_thrd_en_g
  wire :stb_ctl1_pcx_rq_for_stb
  wire :stb_ctl1_st_ack_dq_stb
  wire :stb_ctl1_stb_flush_st_g
  wire :stb_ctl1_stb_cam_wvld_m
  wire :stb_ctl1_flshinst_rst
  wire :stb_ctl1_stb_alt_addr, width: 3
  wire :stb_ctl1_lsu_outstanding_rmo_st_max
  wire :stb_ctl1_st_dtlb_perr_g
  wire :stb_ctldp1_stb_state_si_0, width: 2
  wire :stb_ctldp1_stb_state_si_1, width: 2
  wire :stb_ctldp1_stb_state_si_2, width: 2
  wire :stb_ctldp1_stb_state_si_3, width: 2
  wire :stb_ctldp1_stb_state_si_4, width: 2
  wire :stb_ctldp1_stb_state_si_5, width: 2
  wire :stb_ctldp1_stb_state_si_6, width: 2
  wire :stb_ctldp1_stb_state_si_7, width: 2
  wire :stb_ctldp1_stb_state_rtype_0, width: 2
  wire :stb_ctldp1_stb_state_rtype_1, width: 2
  wire :stb_ctldp1_stb_state_rtype_2, width: 2
  wire :stb_ctldp1_stb_state_rtype_3, width: 2
  wire :stb_ctldp1_stb_state_rtype_4, width: 2
  wire :stb_ctldp1_stb_state_rtype_5, width: 2
  wire :stb_ctldp1_stb_state_rtype_6, width: 2
  wire :stb_ctldp1_stb_state_rtype_7, width: 2
  wire :stb_ctldp1_stb_state_rmo, width: 8
  wire :stb_ctldp1_lsu_stb_va_m, width: 2
  wire :stb_ctl2_stb_clk_en_l, width: 8
  wire :stb_ctl2_stb_crnt_ack_id, width: 3
  wire :stb_ctl2_lsu_stb_empty
  wire :stb_ctl2_stb_l2bnk_addr, width: 3
  wire :stb_ctl2_stb_atm_rq_type, width: 2
  wire :stb_ctl2_stb_wrptr, width: 3
  wire :stb_ctl2_stb_rd_for_pcx
  wire :stb_ctl2_stb_pcx_rptr, width: 3
  wire :stb_ctl2_stb_wrptr_prev, width: 3
  wire :stb_ctl2_stb_state_ced_mod, width: 8
  wire :stb_ctl2_stb_state_vld_out, width: 8
  wire :stb_ctl2_lsu_stbcnt, width: 4
  wire :stb_ctl2_stb_rmo_st_issue
  wire :stb_ctl2_stb_full
  wire :stb_ctl2_st_pcx_rq_kill_w2
  wire :stb_ctl2_thrd_en_g
  wire :stb_ctl2_pcx_rq_for_stb
  wire :stb_ctl2_st_ack_dq_stb
  wire :stb_ctl2_stb_flush_st_g
  wire :stb_ctl2_stb_cam_wvld_m
  wire :stb_ctl2_flshinst_rst
  wire :stb_ctl2_stb_alt_addr, width: 3
  wire :stb_ctl2_lsu_outstanding_rmo_st_max
  wire :stb_ctl2_st_dtlb_perr_g
  wire :stb_ctldp2_stb_state_si_0, width: 2
  wire :stb_ctldp2_stb_state_si_1, width: 2
  wire :stb_ctldp2_stb_state_si_2, width: 2
  wire :stb_ctldp2_stb_state_si_3, width: 2
  wire :stb_ctldp2_stb_state_si_4, width: 2
  wire :stb_ctldp2_stb_state_si_5, width: 2
  wire :stb_ctldp2_stb_state_si_6, width: 2
  wire :stb_ctldp2_stb_state_si_7, width: 2
  wire :stb_ctldp2_stb_state_rtype_0, width: 2
  wire :stb_ctldp2_stb_state_rtype_1, width: 2
  wire :stb_ctldp2_stb_state_rtype_2, width: 2
  wire :stb_ctldp2_stb_state_rtype_3, width: 2
  wire :stb_ctldp2_stb_state_rtype_4, width: 2
  wire :stb_ctldp2_stb_state_rtype_5, width: 2
  wire :stb_ctldp2_stb_state_rtype_6, width: 2
  wire :stb_ctldp2_stb_state_rtype_7, width: 2
  wire :stb_ctldp2_stb_state_rmo, width: 8
  wire :stb_ctldp2_lsu_stb_va_m, width: 2
  wire :stb_ctl3_stb_clk_en_l, width: 8
  wire :stb_ctl3_stb_crnt_ack_id, width: 3
  wire :stb_ctl3_lsu_stb_empty
  wire :stb_ctl3_stb_l2bnk_addr, width: 3
  wire :stb_ctl3_stb_atm_rq_type, width: 2
  wire :stb_ctl3_stb_wrptr, width: 3
  wire :stb_ctl3_stb_rd_for_pcx
  wire :stb_ctl3_stb_pcx_rptr, width: 3
  wire :stb_ctl3_stb_wrptr_prev, width: 3
  wire :stb_ctl3_stb_state_ced_mod, width: 8
  wire :stb_ctl3_stb_state_vld_out, width: 8
  wire :stb_ctl3_lsu_stbcnt, width: 4
  wire :stb_ctl3_stb_rmo_st_issue
  wire :stb_ctl3_stb_full
  wire :stb_ctl3_st_pcx_rq_kill_w2
  wire :stb_ctl3_thrd_en_g
  wire :stb_ctl3_pcx_rq_for_stb
  wire :stb_ctl3_st_ack_dq_stb
  wire :stb_ctl3_stb_flush_st_g
  wire :stb_ctl3_stb_cam_wvld_m
  wire :stb_ctl3_flshinst_rst
  wire :stb_ctl3_stb_alt_addr, width: 3
  wire :stb_ctl3_lsu_outstanding_rmo_st_max
  wire :stb_ctl3_st_dtlb_perr_g
  wire :stb_ctldp3_stb_state_si_0, width: 2
  wire :stb_ctldp3_stb_state_si_1, width: 2
  wire :stb_ctldp3_stb_state_si_2, width: 2
  wire :stb_ctldp3_stb_state_si_3, width: 2
  wire :stb_ctldp3_stb_state_si_4, width: 2
  wire :stb_ctldp3_stb_state_si_5, width: 2
  wire :stb_ctldp3_stb_state_si_6, width: 2
  wire :stb_ctldp3_stb_state_si_7, width: 2
  wire :stb_ctldp3_stb_state_rtype_0, width: 2
  wire :stb_ctldp3_stb_state_rtype_1, width: 2
  wire :stb_ctldp3_stb_state_rtype_2, width: 2
  wire :stb_ctldp3_stb_state_rtype_3, width: 2
  wire :stb_ctldp3_stb_state_rtype_4, width: 2
  wire :stb_ctldp3_stb_state_rtype_5, width: 2
  wire :stb_ctldp3_stb_state_rtype_6, width: 2
  wire :stb_ctldp3_stb_state_rtype_7, width: 2
  wire :stb_ctldp3_stb_state_rmo, width: 8
  wire :stb_ctldp3_lsu_stb_va_m, width: 2
  wire :qdp1_lsu_va_wtchpt_addr, width: 45
  wire :qdp1_spc_pcx_data_pa, width: 124
  wire :qdp1_dtag_wdata_m, width: 30
  wire :qdp1_lmq0_byp_misc_sz, width: 2
  wire :qdp1_lmq1_byp_misc_sz, width: 2
  wire :qdp1_lmq2_byp_misc_sz, width: 2
  wire :qdp1_lmq3_byp_misc_sz, width: 2
  wire :qdp1_lsu_byp_misc_sz_e, width: 2
  wire :qdp1_lmq_ld_rd1, width: 5
  wire :qdp1_lmq0_ld_rq_type, width: 3
  wire :qdp1_lmq1_ld_rq_type, width: 3
  wire :qdp1_lmq2_ld_rq_type, width: 3
  wire :qdp1_lmq3_ld_rq_type, width: 3
  wire :qdp1_lmq0_pcx_pkt_addr, width: 11
  wire :qdp1_lmq1_pcx_pkt_addr, width: 11
  wire :qdp1_lmq2_pcx_pkt_addr, width: 11
  wire :qdp1_lmq3_pcx_pkt_addr, width: 11
  wire :qdp1_lsu_mmu_rs3_data_g, width: 64
  wire :qdp1_lsu_tlu_rs3_data_g, width: 64
  wire :qdp1_lsu_diagnstc_wr_data_e, width: 64
  wire :qdp1_lsu_ifu_stxa_data, width: 48
  wire :qdp1_lsu_ifu_ld_icache_index, width: 7
  wire :qdp1_lsu_ifu_ld_pcxpkt_tid, width: 2
  wire :qdp1_lsu_error_pa_m, width: 29
  wire :qdp1_st_rs3_data_g, width: 64
  wire :qdp1_lsu_ldst_va_way_g, width: 2
  wire :qdp1_dcache_alt_data_w0_m, width: 64
  wire :qdp1_stb_rdata_ramd, width: 76
  wire :qdp1_stb_rdata_ramc, width: 36
  wire :qdp1_lsu_iobrdge_rd_data, width: 44
  wire :qdp1_tlb_pgnum, width: 27
  wire :qdp2_lsu_l2fill_data, width: 64
  wire :qdp2_dfq_wdata, width: 152
  wire :qdp2_dfq_tid, width: 2
  wire :qdp2_lsu_dcache_fill_data_e, width: 144
  wire :qdp2_lsu_ifill_pkt, width: 144
  wire :qdp2_lsu_pcx_fwd_pkt, width: 108
  wire :qdp2_lsu_cpx_pkt_tid, width: 2
  wire :qdp2_lsu_cpx_pkt_invwy, width: 2
  wire :qdp2_lsu_cpx_pkt_inv_pa, width: 5
  wire :qdp2_lsu_dfq_byp_type, width: 6
  wire :qdp2_lsu_dfq_byp_tid, width: 2
  wire :qdp2_lsu_cpu_inv_data_b13to9, width: 5
  wire :qdp2_lsu_cpu_inv_data_b7to2, width: 6
  wire :qdp2_lsu_iobrdge_wr_data, width: 44
  wire :qdp2_lsu_iobrdge_tap_rq_type, width: 9
  wire :qdp2_lsu_cpx_pkt_perror_set, width: 2
  wire :qdp2_lsu_cpx_pkt_ld_err, width: 2
  wire :qdp2_lsu_dfq_byp_stack_adr_b54, width: 2
  wire :qdp2_lsu_dfq_byp_stack_wrway, width: 2
  wire :qdp2_dcache_iob_addr_e, width: 8
  wire :qdp2_st_dcfill_addr, width: 11
  wire :qdp2_lsu_st_way_e, width: 2
  wire :qdp2_lsu_dcache_iob_way_e, width: 2
  wire :qdp2_lsu_st_dcfill_size_e, width: 2
  wire :dfq_dout, width: 152
  wire :dfq_din, width: 152

  instance :qctl1, LsuQctl1
  port [:qctl1, :lsu_bld_helper_cmplt_m] => :lsu_bld_helper_cmplt_m
  port [:qctl1, :lsu_bld_cnt_m] => :qctl1_lsu_bld_cnt_m
  port [:qctl1, :lsu_bld_reset] => :lsu_bld_reset
  port [:qctl1, :lsu_pcx_rq_sz_b3] => :lsu_pcx_rq_sz_b3
  port [:qctl1, :lsu_ramtest_rd_w] => :lsu_ramtest_rd_w
  port [:qctl1, :ld_stb_full_raw_w2] => :ld_stb_full_raw_w2
  port [:qctl1, :lsu_ld_pcx_rq_sel_d2] => :qctl1_lsu_ld_pcx_rq_sel_d2
  port [:qctl1, :spc_pcx_req_pq] => :qctl1_spc_pcx_req_pq
  port [:qctl1, :spc_pcx_atom_pq] => :spc_pcx_atom_pq
  port [:qctl1, :lsu_ifu_pcxpkt_ack_d] => :lsu_ifu_pcxpkt_ack_d
  port [:qctl1, :pcx_pkt_src_sel] => :qctl1_pcx_pkt_src_sel
  port [:qctl1, :lmq_enable] => :qctl1_lmq_enable
  port [:qctl1, :imiss_pcx_mx_sel] => :imiss_pcx_mx_sel
  port [:qctl1, :fwd_int_fp_pcx_mx_sel] => :qctl1_fwd_int_fp_pcx_mx_sel
  port [:qctl1, :lsu_ffu_bld_cnt_w] => :qctl1_lsu_ffu_bld_cnt_w
  port [:qctl1, :lsu_ld_pcx_rq_mxsel] => :qctl1_lsu_ld_pcx_rq_mxsel
  port [:qctl1, :ld_pcx_thrd] => :qctl1_ld_pcx_thrd
  port [:qctl1, :lsu_spu_ldst_ack] => :lsu_spu_ldst_ack
  port [:qctl1, :pcx_rq_for_stb] => :qctl1_pcx_rq_for_stb
  port [:qctl1, :pcx_rq_for_stb_d1] => :qctl1_pcx_rq_for_stb_d1
  port [:qctl1, :lsu_ffu_ack] => :lsu_ffu_ack
  port [:qctl1, :lsu_ifu_ld_pcxpkt_vld] => :lsu_ifu_ld_pcxpkt_vld
  port [:qctl1, :lsu_pcx_req_squash0] => :lsu_pcx_req_squash0
  port [:qctl1, :lsu_pcx_req_squash1] => :lsu_pcx_req_squash1
  port [:qctl1, :lsu_pcx_req_squash2] => :lsu_pcx_req_squash2
  port [:qctl1, :lsu_pcx_req_squash3] => :lsu_pcx_req_squash3
  port [:qctl1, :lsu_pcx_req_squash_d1] => :lsu_pcx_req_squash_d1
  port [:qctl1, :lsu_pcx_ld_dtag_perror_w2] => :lsu_pcx_ld_dtag_perror_w2
  port [:qctl1, :lsu_tlu_dcache_miss_w2] => :qctl1_lsu_tlu_dcache_miss_w2
  port [:qctl1, :lsu_bld_pcx_rq] => :lsu_bld_pcx_rq
  port [:qctl1, :lsu_bld_rq_addr] => :qctl1_lsu_bld_rq_addr
  port [:qctl1, :lsu_fwdpkt_pcx_rq_sel] => :lsu_fwdpkt_pcx_rq_sel
  port [:qctl1, :lsu_imiss_pcx_rq_sel_d1] => :lsu_imiss_pcx_rq_sel_d1
  port [:qctl1, :lsu_tlu_pcxpkt_ack] => :lsu_tlu_pcxpkt_ack
  port [:qctl1, :lsu_intrpt_cmplt] => :qctl1_lsu_intrpt_cmplt
  port [:qctl1, :lsu_lmq_byp_misc_sel] => :qctl1_lsu_lmq_byp_misc_sel
  port [:qctl1, :lsu_sscan_data] => :qctl1_lsu_sscan_data
  port [:qctl1, :so] => :short_scan1_1
  port [:qctl1, :lsu_dfq_byp_tid_d1_sel] => :qctl1_lsu_dfq_byp_tid_d1_sel
  port [:qctl1, :lmq0_pcx_pkt_way] => :qctl1_lmq0_pcx_pkt_way
  port [:qctl1, :lmq1_pcx_pkt_way] => :qctl1_lmq1_pcx_pkt_way
  port [:qctl1, :lmq2_pcx_pkt_way] => :qctl1_lmq2_pcx_pkt_way
  port [:qctl1, :lmq3_pcx_pkt_way] => :qctl1_lmq3_pcx_pkt_way
  port [:qctl1, :lsu_st_pcx_rq_pick] => :qctl1_lsu_st_pcx_rq_pick
  port [:qctl1, :lsu_stb_pcx_rvld_d1] => :lsu_stb_pcx_rvld_d1
  port [:qctl1, :lsu_stb_rd_tid] => :qctl1_lsu_stb_rd_tid
  port [:qctl1, :lsu_ld0_spec_vld_kill_w2] => :lsu_ld0_spec_vld_kill_w2
  port [:qctl1, :lsu_ld1_spec_vld_kill_w2] => :lsu_ld1_spec_vld_kill_w2
  port [:qctl1, :lsu_ld2_spec_vld_kill_w2] => :lsu_ld2_spec_vld_kill_w2
  port [:qctl1, :lsu_ld3_spec_vld_kill_w2] => :lsu_ld3_spec_vld_kill_w2
  port [:qctl1, :lsu_st_pcx_rq_vld] => :lsu_st_pcx_rq_vld
  port :clk => [:qctl1, :rclk]
  port :short_si1 => [:qctl1, :si]
  port :se => [:qctl1, :se]
  port :sehold => [:qctl1, :sehold]
  port :gdbginit_l => [:qctl1, :grst_l]
  port :arst_l => [:qctl1, :arst_l]
  port :lsu_quad_word_access_g => [:qctl1, :lsu_quad_word_access_g]
  port :pcx_spc_grant_px => [:qctl1, :pcx_spc_grant_px]
  port :ifu_lsu_ld_inst_e => [:qctl1, :ld_inst_vld_e]
  port :qctl1_lsu_ldst_va_m => [:qctl1, :lsu_ldst_va_m]
  port :stb0_l2b_addr => [:qctl1, :stb0_l2b_addr]
  port :stb1_l2b_addr => [:qctl1, :stb1_l2b_addr]
  port :stb2_l2b_addr => [:qctl1, :stb2_l2b_addr]
  port :stb3_l2b_addr => [:qctl1, :stb3_l2b_addr]
  port :lsu_ld_miss_wb => [:qctl1, :lsu_ld_miss_g]
  port :ifu_lsu_ldst_fp_e => [:qctl1, :ifu_lsu_ldst_fp_e]
  port :ld_rawp_st_ced_w2 => [:qctl1, :ld_rawp_st_ced_w2]
  port :ld_rawp_st_ackid_w2 => [:qctl1, :ld_rawp_st_ackid_w2]
  port :stb0_crnt_ack_id => [:qctl1, :stb0_crnt_ack_id]
  port :stb1_crnt_ack_id => [:qctl1, :stb1_crnt_ack_id]
  port :stb2_crnt_ack_id => [:qctl1, :stb2_crnt_ack_id]
  port :stb3_crnt_ack_id => [:qctl1, :stb3_crnt_ack_id]
  port :ifu_tlu_thrid_e => [:qctl1, :ifu_tlu_thrid_e]
  port :ldxa_internal => [:qctl1, :ldxa_internal]
  port :qctl1_spu_lsu_ldst_pckt => [:qctl1, :spu_lsu_ldst_pckt]
  port :qctl1_spu_lsu_ldst_pckt_vld => [:qctl1, :spu_lsu_ldst_pckt_vld]
  port :ifu_tlu_inst_vld_m => [:qctl1, :ifu_tlu_inst_vld_m]
  port :ifu_lsu_flush_w => [:qctl1, :ifu_lsu_flush_w]
  port :ifu_lsu_casa_e => [:qctl1, :ifu_lsu_casa_e]
  port :lsu_ldstub_g => [:qctl1, :lsu_ldstub_g]
  port :lsu_swap_g => [:qctl1, :lsu_swap_g]
  port :stb0_atm_rq_type => [:qctl1, :stb0_atm_rq_type]
  port :stb1_atm_rq_type => [:qctl1, :stb1_atm_rq_type]
  port :stb2_atm_rq_type => [:qctl1, :stb2_atm_rq_type]
  port :stb3_atm_rq_type => [:qctl1, :stb3_atm_rq_type]
  port :qctl1_tlb_pgnum_g => [:qctl1, :tlb_pgnum_g]
  port :stb_rd_for_pcx => [:qctl1, :stb_rd_for_pcx]
  port :qctl1_ffu_lsu_data => [:qctl1, :ffu_lsu_data]
  port :ffu_lsu_fpop_rq_vld => [:qctl1, :ffu_lsu_fpop_rq_vld]
  port :ifu_lsu_ldst_dbl_e => [:qctl1, :ifu_lsu_ldst_dbl_e]
  port :ifu_lsu_pcxreq_d => [:qctl1, :ifu_lsu_pcxreq_d]
  port :ifu_lsu_destid_s => [:qctl1, :ifu_lsu_destid_s]
  port :ifu_lsu_pref_inst_e => [:qctl1, :ifu_lsu_pref_inst_e]
  port :tlb_cam_hit_g => [:qctl1, :tlb_cam_hit_g]
  port :lsu_blk_asi_m => [:qctl1, :lsu_blk_asi_m]
  port :stb_cam_hit_bf => [:qctl1, :stb_cam_hit_bf]
  port :lsu_fwdpkt_vld => [:qctl1, :lsu_fwdpkt_vld]
  port :lsu_dcfill_active_e => [:qctl1, :lsu_dcfill_active_e]
  port :dfq_byp_sel => [:qctl1, :dfq_byp_sel]
  port :lsu_dfq_ld_vld => [:qctl1, :lsu_dfq_ld_vld]
  port :lsu_fldd_vld_en => [:qctl1, :lsu_fldd_vld_en]
  port :lsu_dfill_dcd_thrd => [:qctl1, :lsu_dfill_dcd_thrd]
  port :lsu_fwdpkt_dest => [:qctl1, :lsu_fwdpkt_dest]
  port :qctl1_tlu_lsu_pcxpkt_tid => [:qctl1, :tlu_lsu_pcxpkt_tid]
  port :lsu_stb_empty_buf => [:qctl1, :lsu_stb_empty]
  port :qctl1_tlu_lsu_pcxpkt_vld => [:qctl1, :tlu_lsu_pcxpkt_vld]
  port :qctl1_tlu_lsu_pcxpkt_l2baddr => [:qctl1, :tlu_lsu_pcxpkt_l2baddr]
  port :ld_sec_hit_thrd0 => [:qctl1, :ld_sec_hit_thrd0]
  port :ld_sec_hit_thrd1 => [:qctl1, :ld_sec_hit_thrd1]
  port :ld_sec_hit_thrd2 => [:qctl1, :ld_sec_hit_thrd2]
  port :ld_sec_hit_thrd3 => [:qctl1, :ld_sec_hit_thrd3]
  port :lsu_ld_thrd_byp_sel_e => [:qctl1, :ld_thrd_byp_sel_e]
  port :lsu_st_pcx_rq_kill_w2 => [:qctl1, :lsu_st_pcx_rq_kill_w2]
  port :ifu_lsu_alt_space_e => [:qctl1, :ifu_lsu_alt_space_e]
  port :lsu_dfq_byp_tid => [:qctl1, :lsu_dfq_byp_tid]
  port :dfq_byp_ff_en => [:qctl1, :dfq_byp_ff_en]
  port :stb_ld_full_raw => [:qctl1, :stb_ld_full_raw]
  port :stb_ld_partial_raw => [:qctl1, :stb_ld_partial_raw]
  port :stb_cam_mhit => [:qctl1, :stb_cam_mhit]
  port :lsu_ldquad_inst_m => [:qctl1, :lsu_ldquad_inst_m]
  port :stb_cam_wr_no_ivld_m => [:qctl1, :stb_cam_wr_no_ivld_m]
  port :lsu_ldst_va_way_g => [:qctl1, :lsu_ldst_va_way_g]
  port :lsu_dcache_rand => [:qctl1, :lsu_dcache_rand]
  port :lsu_encd_way_hit => [:qctl1, :lsu_encd_way_hit]
  port :lsu_way_hit_or => [:qctl1, :lsu_way_hit_or]
  port :dc_direct_map => [:qctl1, :dc_direct_map]
  port :lsu_tlb_perr_ld_rq_kill_w => [:qctl1, :lsu_tlb_perr_ld_rq_kill_w]
  port :lsu_dcache_tag_perror_g => [:qctl1, :lsu_dcache_tag_perror_g]
  port :lsu_ld_inst_vld_g => [:qctl1, :lsu_ld_inst_vld_g]
  port :asi_internal_m => [:qctl1, :asi_internal_m]
  port :qctl1_ifu_lsu_pcxpkt_e_b50 => [:qctl1, :ifu_lsu_pcxpkt_e_b50]
  port :lda_internal_m => [:qctl1, :lda_internal_m]
  port :atomic_m => [:qctl1, :atomic_m]
  port :lsu_dcache_iob_rd_w => [:qctl1, :lsu_dcache_iob_rd_w]
  port :ifu_lsu_fwd_data_vld => [:qctl1, :ifu_lsu_fwd_data_vld]
  port :mux_drive_disable => [:qctl1, :rst_tri_en]
  port :lsu_no_spc_pref => [:qctl1, :lsu_no_spc_pref]
  port :tlu_early_flush_pipe2_w => [:qctl1, :tlu_early_flush_pipe2_w]
  port :lsu_ttype_vld_m2_bf1 => [:qctl1, :lsu_ttype_vld_m2]

  instance :qctl2, LsuQctl2
  port [:qctl2, :so] => :scan1_1
  port [:qctl2, :lsu_fwd_rply_sz1_unc] => :lsu_fwd_rply_sz1_unc
  port [:qctl2, :lsu_dcache_iob_rd_w] => :lsu_dcache_iob_rd_w
  port [:qctl2, :ldd_in_dfq_out] => :ldd_in_dfq_out
  port [:qctl2, :lsu_dfq_rd_vld_d1] => :lsu_dfq_rd_vld_d1
  port [:qctl2, :dfq_byp_ff_en] => :dfq_byp_ff_en
  port [:qctl2, :lsu_dfill_data_sel_hi] => :lsu_dfill_data_sel_hi
  port [:qctl2, :lsu_ifill_pkt_vld] => :lsu_ifu_cpxpkt_vld_i1
  port [:qctl2, :cpx_fwd_pkt_en_cx] => :cpx_fwd_pkt_en_cx
  port [:qctl2, :lsu_cpxpkt_type_dcd_cx] => :qctl2_lsu_cpxpkt_type_dcd_cx
  port [:qctl2, :lsu_cpu_dcd_sel] => :qctl2_lsu_cpu_dcd_sel
  port [:qctl2, :lsu_cpu_uhlf_sel] => :lsu_cpu_uhlf_sel
  port [:qctl2, :lsu_iobrdge_rply_data_sel] => :qctl2_lsu_iobrdge_rply_data_sel
  port [:qctl2, :lsu_iobrdge_fwd_pkt_vld] => :lsu_iobrdge_fwd_pkt_vld
  port [:qctl2, :lsu_tlu_cpx_vld] => :lsu_tlu_cpx_vld
  port [:qctl2, :lsu_tlu_cpx_req] => :qctl2_lsu_tlu_cpx_req
  port [:qctl2, :lsu_tlu_intpkt] => :qctl2_lsu_tlu_intpkt
  port [:qctl2, :ld_sec_active] => :ld_sec_active
  port [:qctl2, :dfq_byp_sel] => :qctl2_dfq_byp_sel
  port [:qctl2, :lsu_cpx_ld_dtag_perror_e] => :lsu_cpx_ld_dtag_perror_e
  port [:qctl2, :lsu_cpx_ld_dcache_perror_e] => :lsu_cpx_ld_dcache_perror_e
  port [:qctl2, :lsu_exu_rd_m] => :qctl2_lsu_exu_rd_m
  port [:qctl2, :lsu_spu_strm_ack_cmplt] => :qctl2_lsu_spu_strm_ack_cmplt
  port [:qctl2, :lsu_atm_st_cmplt_e] => :lsu_atm_st_cmplt_e
  port [:qctl2, :dva_svld_e] => :dva_svld_e
  port [:qctl2, :dfq_wptr_vld] => :dfq_wptr_vld
  port [:qctl2, :dfq_wptr] => :qctl2_dfq_wptr
  port [:qctl2, :lsu_dfq_flsh_cmplt] => :qctl2_lsu_dfq_flsh_cmplt
  port [:qctl2, :dfq_rptr_vld] => :dfq_rptr_vld
  port [:qctl2, :dfq_rptr] => :qctl2_dfq_rptr
  port [:qctl2, :lsu_ifu_stallreq] => :lsu_ifu_stallreq
  port [:qctl2, :dva_snp_addr_e] => :qctl2_dva_snp_addr_e
  port [:qctl2, :lsu_st_ack_dq_stb] => :qctl2_lsu_st_ack_dq_stb
  port [:qctl2, :lsu_cpx_rmo_st_ack] => :qctl2_lsu_cpx_rmo_st_ack
  port [:qctl2, :lsu_st_wr_dcache] => :lsu_st_wr_dcache
  port [:qctl2, :cpx_st_ack_tid0] => :cpx_st_ack_tid0
  port [:qctl2, :cpx_st_ack_tid1] => :cpx_st_ack_tid1
  port [:qctl2, :cpx_st_ack_tid2] => :cpx_st_ack_tid2
  port [:qctl2, :cpx_st_ack_tid3] => :cpx_st_ack_tid3
  port [:qctl2, :lsu_tlu_l2_dmiss] => :qctl2_lsu_tlu_l2_dmiss
  port [:qctl2, :lsu_l2fill_vld] => :lsu_l2fill_vld
  port [:qctl2, :lsu_byp_ldd_oddrd_m] => :lsu_byp_ldd_oddrd_m
  port [:qctl2, :lsu_pcx_fwd_reply] => :lsu_pcx_fwd_reply
  port [:qctl2, :lsu_fwdpkt_vld] => :lsu_fwdpkt_vld
  port [:qctl2, :lsu_dcfill_active_e] => :lsu_dcfill_active_e
  port [:qctl2, :lsu_dfq_ld_vld] => :lsu_dfq_ld_vld
  port [:qctl2, :lsu_fldd_vld_en] => :lsu_fldd_vld_en
  port [:qctl2, :lsu_dfill_dcd_thrd] => :qctl2_lsu_dfill_dcd_thrd
  port [:qctl2, :lsu_fwdpkt_dest] => :qctl2_lsu_fwdpkt_dest
  port [:qctl2, :dva_snp_bit_wr_en_e] => :qctl2_dva_snp_bit_wr_en_e
  port [:qctl2, :lsu_cpx_spc_inv_vld] => :lsu_cpx_spc_inv_vld
  port [:qctl2, :lsu_cpx_thrdid] => :qctl2_lsu_cpx_thrdid
  port [:qctl2, :lsu_cpx_stack_dcfill_vld] => :lsu_cpx_stack_dcfill_vld
  port [:qctl2, :lsu_dfq_vld_entry_w] => :qctl2_lsu_dfq_vld_entry_w
  port [:qctl2, :lsu_cpx_stack_icfill_vld] => :lsu_cpx_stack_icfill_vld
  port [:qctl2, :lsu_dfq_st_vld] => :lsu_dfq_st_vld
  port [:qctl2, :lsu_dfq_ldst_vld] => :lsu_dfq_ldst_vld
  port [:qctl2, :lsu_qdp2_dfq_ld_vld] => :lsu_qdp2_dfq_ld_vld
  port [:qctl2, :lsu_qdp2_dfq_st_vld] => :lsu_qdp2_dfq_st_vld
  port [:qctl2, :lsu_cpx_stack_dcfill_vld_b130] => :lsu_cpx_stack_dcfill_vld_b130
  port [:qctl2, :lsu_dfq_vld] => :lsu_dfq_vld
  port [:qctl2, :lsu_dfq_byp_ff_en] => :lsu_dfq_byp_ff_en
  port :clk => [:qctl2, :rclk]
  port :grst_l => [:qctl2, :grst_l]
  port :arst_l => [:qctl2, :arst_l]
  port :si1 => [:qctl2, :si]
  port :se => [:qctl2, :se]
  port :mux_drive_disable => [:qctl2, :rst_tri_en]
  port :ifu_lsu_ld_inst_e => [:qctl2, :ld_inst_vld_e]
  port :qctl2_ifu_pcx_pkt_b51 => [:qctl2, :ifu_pcx_pkt_b51]
  port :qctl2_ifu_pcx_pkt_b41t40 => [:qctl2, :ifu_pcx_pkt_b41t40]
  port :qctl2_ifu_pcx_pkt_b10t5 => [:qctl2, :ifu_pcx_pkt_b10t5]
  port :qctl2_lsu_dfq_rdata_flush_bit => [:qctl2, :lsu_dfq_rdata_flush_bit]
  port :qctl2_lsu_dfq_rdata_b17_b0 => [:qctl2, :lsu_dfq_rdata_b17_b0]
  port :qctl2_cpx_spc_data_cx_b144to140 => [:qctl2, :cpx_spc_data_cx_b144to140]
  port :qctl2_cpx_spc_data_cx_b138 => [:qctl2, :cpx_spc_data_cx_b138]
  port :qctl2_cpx_spc_data_cx_b135to134 => [:qctl2, :cpx_spc_data_cx_b135to134]
  port :qctl2_cpx_spc_data_cx_b133 => [:qctl2, :cpx_spc_data_cx_b133]
  port :qctl2_cpx_spc_data_cx_b130 => [:qctl2, :cpx_spc_data_cx_b130]
  port :qctl2_cpx_spc_data_cx_b129 => [:qctl2, :cpx_spc_data_cx_b129]
  port :qctl2_cpx_spc_data_cx_b128 => [:qctl2, :cpx_spc_data_cx_b128]
  port :qctl2_cpx_spc_data_cx_b125 => [:qctl2, :cpx_spc_data_cx_b125]
  port :qctl2_cpx_spc_data_cx_b124to123 => [:qctl2, :cpx_spc_data_cx_b124to123]
  port :qctl2_cpx_spc_data_cx_b120to118 => [:qctl2, :cpx_spc_data_cx_b120to118]
  port :qctl2_cpx_spc_data_cx_b71to70 => [:qctl2, :cpx_spc_data_cx_b71to70]
  port :qctl2_cpx_spc_data_cx_b0 => [:qctl2, :cpx_spc_data_cx_b0]
  port :qctl2_cpx_spc_data_cx_b4 => [:qctl2, :cpx_spc_data_cx_b4]
  port :qctl2_cpx_spc_data_cx_b8 => [:qctl2, :cpx_spc_data_cx_b8]
  port :qctl2_cpx_spc_data_cx_b12 => [:qctl2, :cpx_spc_data_cx_b12]
  port :qctl2_cpx_spc_data_cx_b16 => [:qctl2, :cpx_spc_data_cx_b16]
  port :qctl2_cpx_spc_data_cx_b20 => [:qctl2, :cpx_spc_data_cx_b20]
  port :qctl2_cpx_spc_data_cx_b24 => [:qctl2, :cpx_spc_data_cx_b24]
  port :qctl2_cpx_spc_data_cx_b28 => [:qctl2, :cpx_spc_data_cx_b28]
  port :qctl2_cpx_spc_data_cx_b32 => [:qctl2, :cpx_spc_data_cx_b32]
  port :qctl2_cpx_spc_data_cx_b35 => [:qctl2, :cpx_spc_data_cx_b35]
  port :qctl2_cpx_spc_data_cx_b38 => [:qctl2, :cpx_spc_data_cx_b38]
  port :qctl2_cpx_spc_data_cx_b41 => [:qctl2, :cpx_spc_data_cx_b41]
  port :qctl2_cpx_spc_data_cx_b44 => [:qctl2, :cpx_spc_data_cx_b44]
  port :qctl2_cpx_spc_data_cx_b47 => [:qctl2, :cpx_spc_data_cx_b47]
  port :qctl2_cpx_spc_data_cx_b50 => [:qctl2, :cpx_spc_data_cx_b50]
  port :qctl2_cpx_spc_data_cx_b53 => [:qctl2, :cpx_spc_data_cx_b53]
  port :qctl2_cpx_spc_data_cx_b56 => [:qctl2, :cpx_spc_data_cx_b56]
  port :qctl2_cpx_spc_data_cx_b60 => [:qctl2, :cpx_spc_data_cx_b60]
  port :qctl2_cpx_spc_data_cx_b64 => [:qctl2, :cpx_spc_data_cx_b64]
  port :qctl2_cpx_spc_data_cx_b68 => [:qctl2, :cpx_spc_data_cx_b68]
  port :qctl2_cpx_spc_data_cx_b72 => [:qctl2, :cpx_spc_data_cx_b72]
  port :qctl2_cpx_spc_data_cx_b76 => [:qctl2, :cpx_spc_data_cx_b76]
  port :qctl2_cpx_spc_data_cx_b80 => [:qctl2, :cpx_spc_data_cx_b80]
  port :qctl2_cpx_spc_data_cx_b84 => [:qctl2, :cpx_spc_data_cx_b84]
  port :qctl2_cpx_spc_data_cx_b88 => [:qctl2, :cpx_spc_data_cx_b88]
  port :qctl2_cpx_spc_data_cx_b91 => [:qctl2, :cpx_spc_data_cx_b91]
  port :qctl2_cpx_spc_data_cx_b94 => [:qctl2, :cpx_spc_data_cx_b94]
  port :qctl2_cpx_spc_data_cx_b97 => [:qctl2, :cpx_spc_data_cx_b97]
  port :qctl2_cpx_spc_data_cx_b100 => [:qctl2, :cpx_spc_data_cx_b100]
  port :qctl2_cpx_spc_data_cx_b103 => [:qctl2, :cpx_spc_data_cx_b103]
  port :qctl2_cpx_spc_data_cx_b106 => [:qctl2, :cpx_spc_data_cx_b106]
  port :qctl2_cpx_spc_data_cx_b109 => [:qctl2, :cpx_spc_data_cx_b109]
  port :qctl2_cpx_spc_data_cx_b1 => [:qctl2, :cpx_spc_data_cx_b1]
  port :qctl2_cpx_spc_data_cx_b5 => [:qctl2, :cpx_spc_data_cx_b5]
  port :qctl2_cpx_spc_data_cx_b9 => [:qctl2, :cpx_spc_data_cx_b9]
  port :qctl2_cpx_spc_data_cx_b13 => [:qctl2, :cpx_spc_data_cx_b13]
  port :qctl2_cpx_spc_data_cx_b17 => [:qctl2, :cpx_spc_data_cx_b17]
  port :qctl2_cpx_spc_data_cx_b21 => [:qctl2, :cpx_spc_data_cx_b21]
  port :qctl2_cpx_spc_data_cx_b25 => [:qctl2, :cpx_spc_data_cx_b25]
  port :qctl2_cpx_spc_data_cx_b29 => [:qctl2, :cpx_spc_data_cx_b29]
  port :qctl2_cpx_spc_data_cx_b57 => [:qctl2, :cpx_spc_data_cx_b57]
  port :qctl2_cpx_spc_data_cx_b61 => [:qctl2, :cpx_spc_data_cx_b61]
  port :qctl2_cpx_spc_data_cx_b65 => [:qctl2, :cpx_spc_data_cx_b65]
  port :qctl2_cpx_spc_data_cx_b69 => [:qctl2, :cpx_spc_data_cx_b69]
  port :qctl2_cpx_spc_data_cx_b73 => [:qctl2, :cpx_spc_data_cx_b73]
  port :qctl2_cpx_spc_data_cx_b77 => [:qctl2, :cpx_spc_data_cx_b77]
  port :qctl2_cpx_spc_data_cx_b81 => [:qctl2, :cpx_spc_data_cx_b81]
  port :qctl2_cpx_spc_data_cx_b85 => [:qctl2, :cpx_spc_data_cx_b85]
  port :ifu_lsu_rd_e => [:qctl2, :ifu_lsu_rd_e]
  port :lmq_ld_rd1 => [:qctl2, :lmq_ld_rd1]
  port :lmq_ldd_vld => [:qctl2, :lmq_ldd_vld]
  port :dfq_tid => [:qctl2, :dfq_tid]
  port :const_cpuid => [:qctl2, :const_cpuid]
  port :lmq_ld_addr_b3 => [:qctl2, :lmq_ld_addr_b3]
  port :ifu_lsu_ibuf_busy => [:qctl2, :ifu_lsu_ibuf_busy]
  port :ifu_lsu_inv_clear => [:qctl2, :ifu_lsu_inv_clear]
  port :lsu_byp_misc_sz_e => [:qctl2, :lsu_byp_misc_sz_e]
  port :lsu_dfq_byp_tid => [:qctl2, :lsu_dfq_byp_tid]
  port :lsu_cpx_pkt_atm_st_cmplt => [:qctl2, :lsu_cpx_pkt_atm_st_cmplt]
  port :lsu_cpx_pkt_l2miss => [:qctl2, :lsu_cpx_pkt_l2miss]
  port :lsu_cpx_pkt_tid => [:qctl2, :lsu_cpx_pkt_tid]
  port :lsu_cpx_pkt_invwy => [:qctl2, :lsu_cpx_pkt_invwy]
  port :lsu_dfq_byp_flush => [:qctl2, :lsu_dfq_byp_flush]
  port :lsu_dfq_byp_type => [:qctl2, :lsu_dfq_byp_type]
  port :lsu_dfq_byp_invwy_vld => [:qctl2, :lsu_dfq_byp_invwy_vld]
  port :lsu_cpu_inv_data_b13to9 => [:qctl2, :lsu_cpu_inv_data_b13to9]
  port :lsu_cpu_inv_data_b7to2 => [:qctl2, :lsu_cpu_inv_data_b7to2]
  port :lsu_cpu_inv_data_b0 => [:qctl2, :lsu_cpu_inv_data_b0]
  port :lsu_cpx_pkt_inv_pa => [:qctl2, :lsu_cpx_pkt_inv_pa]
  port :lsu_cpx_pkt_ifill_type => [:qctl2, :lsu_cpx_pkt_ifill_type]
  port :lsu_cpx_pkt_atomic => [:qctl2, :lsu_cpx_pkt_atomic]
  port :lsu_cpx_pkt_binit_st => [:qctl2, :lsu_cpx_pkt_binit_st]
  port :lsu_cpx_pkt_prefetch => [:qctl2, :lsu_cpx_pkt_prefetch]
  port :lsu_dfq_byp_binit_st => [:qctl2, :lsu_dfq_byp_binit_st]
  port :lsu_tlbop_force_swo => [:qctl2, :lsu_tlbop_force_swo]
  port :qctl2_lsu_iobrdge_tap_rq_type => [:qctl2, :lsu_iobrdge_tap_rq_type]
  port :lsu_dcache_tag_perror_g => [:qctl2, :lsu_dcache_tag_perror_g]
  port :lsu_dcache_data_perror_g => [:qctl2, :lsu_dcache_data_perror_g]
  port :lsu_cpx_pkt_perror_iinv => [:qctl2, :lsu_cpx_pkt_perror_iinv]
  port :lsu_cpx_pkt_perror_dinv => [:qctl2, :lsu_cpx_pkt_perror_dinv]
  port :lsu_cpx_pkt_perror_set => [:qctl2, :lsu_cpx_pkt_perror_set]
  port :lsu_l2fill_fpld_e => [:qctl2, :lsu_l2fill_fpld_e]
  port :lsu_cpx_pkt_strm_ack => [:qctl2, :lsu_cpx_pkt_strm_ack]
  port :ifu_lsu_memref_d => [:qctl2, :ifu_lsu_memref_d]
  port :lsu_fwdpkt_pcx_rq_sel => [:qctl2, :lsu_fwdpkt_pcx_rq_sel]
  port :lsu_imiss_pcx_rq_sel_d1 => [:qctl2, :lsu_imiss_pcx_rq_sel_d1]
  port :lsu_dfq_byp_cpx_inv => [:qctl2, :lsu_dfq_byp_cpx_inv]
  port :lsu_dfq_byp_stack_adr_b54 => [:qctl2, :lsu_dfq_byp_stack_adr_b54]
  port :lsu_dfq_byp_stack_wrway => [:qctl2, :lsu_dfq_byp_stack_wrway]
  port :qctl2_lsu_dfq_rdata_st_ack_type => [:qctl2, :lsu_dfq_rdata_st_ack_type]
  port :qctl2_lsu_dfq_rdata_stack_dcfill_vld => [:qctl2, :lsu_dfq_rdata_stack_dcfill_vld]
  port :qctl2_lsu_dfq_rdata_stack_iinv_vld => [:qctl2, :lsu_dfq_rdata_stack_iinv_vld]
  port :qctl2_lsu_dfq_rdata_cpuid => [:qctl2, :lsu_dfq_rdata_cpuid]
  port :lsu_dfq_byp_atm => [:qctl2, :lsu_dfq_byp_atm]
  port :lsu_ld_inst_vld_g => [:qctl2, :lsu_ld_inst_vld_g]
  port :qctl2_lsu_dfq_rdata_type => [:qctl2, :lsu_dfq_rdata_type]
  port :qctl2_lsu_dfq_rdata_invwy_vld => [:qctl2, :lsu_dfq_rdata_invwy_vld]
  port :ifu_lsu_fwd_data_vld => [:qctl2, :ifu_lsu_fwd_data_vld]
  port :ifu_lsu_fwd_wr_ack => [:qctl2, :ifu_lsu_fwd_wr_ack]
  port :qctl2_lsu_dfq_rdata_rq_type => [:qctl2, :lsu_dfq_rdata_rq_type]
  port :qctl2_lsu_dfq_rdata_b103 => [:qctl2, :lsu_dfq_rdata_b103]
  port :sehold => [:qctl2, :sehold]

  instance :dcdhdr, CmpSramRedhdr
  port [:dcdhdr, :fuse_ary_wren] => :fuse_dcd_wren
  port [:dcdhdr, :fuse_ary_rid] => :dcdhdr_fuse_ary_rid
  port [:dcdhdr, :fuse_ary_repair_value] => :dcdhdr_fuse_ary_repair_value
  port [:dcdhdr, :fuse_ary_repair_en] => :dcdhdr_fuse_ary_repair_en
  port [:dcdhdr, :spc_efc_xfuse_data] => :spc_efc_dfuse_data
  port [:dcdhdr, :scanout] => :scan0_1
  port :clk => [:dcdhdr, :rclk]
  port :se => [:dcdhdr, :se]
  port :si0 => [:dcdhdr, :scanin]
  port :arst_l => [:dcdhdr, :arst_l]
  port :testmode_l => [:dcdhdr, :testmode_l]
  port :efc_spc_fuse_clk1 => [:dcdhdr, :efc_spc_fuse_clk1]
  port :efc_spc_fuse_clk2 => [:dcdhdr, :efc_spc_fuse_clk2]
  port :efc_spc_dfuse_data => [:dcdhdr, :efc_spc_xfuse_data]
  port :efc_spc_dfuse_ashift => [:dcdhdr, :efc_spc_xfuse_ashift]
  port :efc_spc_dfuse_dshift => [:dcdhdr, :efc_spc_xfuse_dshift]
  port :dcd_fuse_repair_value => [:dcdhdr, :ary_fuse_repair_value]
  port :dcd_fuse_repair_en => [:dcdhdr, :ary_fuse_repair_en]

  instance :dcache, BwRDcd
  port [:dcache, :so] => :scan1_2
  port [:dcache, :dcache_rdata_wb] => :dcache_dcache_rdata_wb
  port [:dcache, :dcache_rparity_wb] => :dcache_dcache_rparity_wb
  port [:dcache, :dcache_rparity_err_wb] => :dcache_rparity_err_wb
  port [:dcache, :dcache_rdata_msb_w0_m] => :dcache_dcache_rdata_msb_w0_m
  port [:dcache, :dcache_rdata_msb_w1_m] => :dcache_dcache_rdata_msb_w1_m
  port [:dcache, :dcache_rdata_msb_w2_m] => :dcache_dcache_rdata_msb_w2_m
  port [:dcache, :dcache_rdata_msb_w3_m] => :dcache_dcache_rdata_msb_w3_m
  port [:dcache, :dcd_fuse_repair_value] => :dcache_dcd_fuse_repair_value
  port [:dcache, :dcd_fuse_repair_en] => :dcache_dcd_fuse_repair_en
  port :exu_lsu_early_va_e => [:dcache, :dcache_rd_addr_e]
  port :lsu_dcache_fill_addr_e => [:dcache, :dcache_alt_addr_e]
  port :dcache_rvld_e => [:dcache, :dcache_rvld_e]
  port :lsu_dcache_wr_vld_e => [:dcache, :dcache_wvld_e]
  port :lsu_dcache_fill_data_e => [:dcache, :dcache_wdata_e]
  port :lsu_dcache_fill_way_e => [:dcache, :dcache_wr_rway_e]
  port :dcache_byte_wr_en_e => [:dcache, :dcache_byte_wr_en_e]
  port :lsu_bist_rsel_way_e => [:dcache, :dcache_alt_rsel_way_e]
  port :cache_way_hit => [:dcache, :dcache_rsel_way_wb]
  port :dcache_alt_mx_sel_e => [:dcache, :dcache_alt_mx_sel_e]
  port :scan1_1 => [:dcache, :si]
  port :se => [:dcache, :se]
  port :sehold => [:dcache, :sehold]
  port :mem_write_disable => [:dcache, :rst_tri_en]
  port :arst_l => [:dcache, :arst_l]
  port :clk => [:dcache, :rclk]
  port :dcache_alt_data_w0_m => [:dcache, :dcache_alt_data_w0_m]
  port :dcache_arry_data_sel_m => [:dcache, :dcache_arry_data_sel_m]
  port :efc_spc_fuse_clk1 => [:dcache, :efc_spc_fuse_clk1]
  port :fuse_dcd_wren => [:dcache, :fuse_dcd_wren]
  port :dcache_fuse_dcd_rid => [:dcache, :fuse_dcd_rid]
  port :fuse_dcd_repair_value => [:dcache, :fuse_dcd_repair_value]
  port :fuse_dcd_repair_en => [:dcache, :fuse_dcd_repair_en]

  instance :dva, BwRRf16x32
  port [:dva, :dout] => :dva_dout
  port [:dva, :so] => :short_scan0_1
  port :clk => [:dva, :rclk]
  port :se => [:dva, :se]
  port :short_si0 => [:dva, :si]
  port :arst_l => [:dva, :reset_l]
  port :sehold => [:dva, :sehold]
  port :mem_write_disable => [:dva, :rst_tri_en]
  port :dva_rd_adr1 => [:dva, :rd_adr1]
  port :dva_rd_adr2 => [:dva, :rd_adr2]
  port :dva_rd_adr1_sel => [:dva, :rd_adr1_sel]
  port :ifu_lsu_ld_inst_e => [:dva, :rd_en]
  port :dva_wr_adr_e => [:dva, :wr_adr]
  port :lsu_dtagv_wr_vld_e => [:dva, :wr_en]
  port :dva_bit_wr_en_e => [:dva, :bit_wen]
  port :dva_din_e => [:dva, :din]

  instance :dtag, BwRIdct
  port [:dtag, :rdtag_w0_y] => :dtag_rdtag_w0_y
  port [:dtag, :rdtag_w1_y] => :dtag_rdtag_w1_y
  port [:dtag, :rdtag_w2_y] => :dtag_rdtag_w2_y
  port [:dtag, :rdtag_w3_y] => :dtag_rdtag_w3_y
  port [:dtag, :so] => :short_scan0_2
  port :clk => [:dtag, :rclk]
  port :se => [:dtag, :se]
  port :short_scan0_1 => [:dtag, :si]
  port :arst_l => [:dtag, :reset_l]
  port :sehold => [:dtag, :sehold]
  port :mem_write_disable => [:dtag, :rst_tri_en]
  port :dtag_index0_x => [:dtag, :index0_x]
  port :dtag_index1_x => [:dtag, :index1_x]
  port :lsu_dtag_index_sel_x_e => [:dtag, :index_sel_x]
  port :lsu_dcache_fill_way_e => [:dtag, :dec_wrway_x]
  port :lsu_ldst_inst_vld_e => [:dtag, :rdreq_x]
  port :lsu_dtag_wrreq_x_e => [:dtag, :wrreq_x]
  port :dtag_wrtag_w0_y => [:dtag, :wrtag_w0_y]
  port :dtag_wrtag_w1_y => [:dtag, :wrtag_w1_y]
  port :dtag_wrtag_w2_y => [:dtag, :wrtag_w2_y]
  port :dtag_wrtag_w3_y => [:dtag, :wrtag_w3_y]
  port :lsu_dctag_mrgn => [:dtag, :adj]

  instance :tlbdp, LsuTlbdp
  port [:tlbdp, :so] => :scan1_3
  port [:tlbdp, :lsu_tlb_rd_data] => :tlbdp_lsu_tlb_rd_data
  port [:tlbdp, :tlb_pgnum_buf] => :tlbdp_tlb_pgnum_buf
  port [:tlbdp, :tlb_pgnum_buf2] => :tlbdp_tlb_pgnum_buf2
  port [:tlbdp, :tlb_rd_tte_data_ie_buf] => :tlb_rd_tte_data_ie_buf
  port [:tlbdp, :stb_cam_vld] => :stb_cam_vld
  port [:tlbdp, :tte_data_parity_error] => :tte_data_parity_error
  port [:tlbdp, :tte_tag_parity_error] => :tte_tag_parity_error
  port [:tlbdp, :cache_way_hit_buf1] => :tlbdp_cache_way_hit_buf1
  port [:tlbdp, :cache_way_hit_buf2] => :tlbdp_cache_way_hit_buf2
  port [:tlbdp, :lsu_tlu_tte_pg_sz_g] => :tlbdp_lsu_tlu_tte_pg_sz_g
  port :clk => [:tlbdp, :rclk]
  port :scan1_2 => [:tlbdp, :si]
  port :se => [:tlbdp, :se]
  port :tlb_rd_tte_tag => [:tlbdp, :tlb_rd_tte_tag]
  port :tlb_rd_tte_data => [:tlbdp, :tlb_rd_tte_data]
  port :lsu_tlb_data_rd_vld_g => [:tlbdp, :lsu_tlb_data_rd_vld_g]
  port :tlb_pgnum => [:tlbdp, :tlb_pgnum]
  port :asi_internal_m => [:tlbdp, :asi_internal_m]
  port :lsu_alt_space_m => [:tlbdp, :lsu_alt_space_m]
  port :tlb_cam_hit => [:tlbdp, :tlb_cam_hit]
  port :ifu_lsu_ld_inst_e => [:tlbdp, :ifu_lsu_ld_inst_e]
  port :lsu_dtlb_bypass_e => [:tlbdp, :lsu_dtlb_bypass_e]
  port :tlbdp_tlb_rd_tte_data_parity => [:tlbdp, :tlb_rd_tte_data_parity]
  port :tlbdp_tlb_rd_tte_tag_parity => [:tlbdp, :tlb_rd_tte_tag_parity]
  port :cache_way_hit => [:tlbdp, :cache_way_hit]

  instance :tagdp, LsuTagdp
  port [:tagdp, :so] => :scan1_4
  port [:tagdp, :lsu_misc_rdata_w2] => :tagdp_lsu_misc_rdata_w2
  port [:tagdp, :lsu_rd_dtag_parity_g] => :tagdp_lsu_rd_dtag_parity_g
  port :clk => [:tagdp, :rclk]
  port :scan1_3 => [:tagdp, :si]
  port :se => [:tagdp, :se]
  port :lsu_va_wtchpt_addr => [:tagdp, :lsu_va_wtchpt_addr]
  port :lsu_va_wtchpt_sel_g => [:tagdp, :lsu_va_wtchpt_sel_g]
  port :dva_vld_m_bf => [:tagdp, :dva_vld_m]
  port :tagdp_dtag_rdata_w0_m => [:tagdp, :dtag_rdata_w0_m]
  port :tagdp_dtag_rdata_w1_m => [:tagdp, :dtag_rdata_w1_m]
  port :tagdp_dtag_rdata_w2_m => [:tagdp, :dtag_rdata_w2_m]
  port :tagdp_dtag_rdata_w3_m => [:tagdp, :dtag_rdata_w3_m]
  port :lsu_dtag_rsel_m => [:tagdp, :lsu_dtag_rsel_m]
  port :tagdp_lsu_local_ldxa_data_g => [:tagdp, :lsu_local_ldxa_data_g]
  port :lsu_local_ldxa_sel_g => [:tagdp, :lsu_local_ldxa_sel_g]
  port :lsu_tlb_rd_data => [:tagdp, :lsu_tlb_rd_data]
  port :lsu_local_ldxa_tlbrd_sel_g => [:tagdp, :lsu_local_ldxa_tlbrd_sel_g]
  port :lsu_local_diagnstc_tagrd_sel_g => [:tagdp, :lsu_local_diagnstc_tagrd_sel_g]

  instance :excpctl, LsuExcpctl
  port [:excpctl, :so] => :short_scan0_3
  port [:excpctl, :lsu_exu_st_dtlb_perr_g] => :lsu_exu_st_dtlb_perr_g
  port [:excpctl, :lsu_ffu_st_dtlb_perr_g] => :lsu_ffu_st_dtlb_perr_g
  port [:excpctl, :lsu_defr_trp_taken_g] => :lsu_defr_trp_taken_g
  port [:excpctl, :lsu_tlu_defr_trp_taken_g] => :lsu_tlu_defr_trp_taken_g
  port [:excpctl, :lsu_mmu_defr_trp_taken_g] => :lsu_mmu_defr_trp_taken_g
  port [:excpctl, :lsu_st_dtlb_perr_g] => :excpctl_lsu_st_dtlb_perr_g
  port [:excpctl, :lsu_dmmu_sfsr_trp_wr] => :excpctl_lsu_dmmu_sfsr_trp_wr
  port [:excpctl, :lsu_dsfsr_din_g] => :excpctl_lsu_dsfsr_din_g
  port [:excpctl, :lsu_tlb_perr_ld_rq_kill_w] => :lsu_tlb_perr_ld_rq_kill_w
  port [:excpctl, :lsu_spu_early_flush_g] => :lsu_spu_early_flush_g
  port [:excpctl, :lsu_local_early_flush_g] => :lsu_local_early_flush_g
  port [:excpctl, :lsu_tlu_early_flush_w] => :lsu_tlu_early_flush_w
  port [:excpctl, :lsu_tlu_early_flush2_w] => :lsu_tlu_early_flush2_w
  port [:excpctl, :lsu_ttype_vld_m2] => :lsu_ttype_vld_m2
  port [:excpctl, :lsu_ttype_vld_m2_bf1] => :lsu_ttype_vld_m2_bf1
  port [:excpctl, :lsu_ifu_flush_pipe_w] => :lsu_ifu_flush_pipe_w
  port [:excpctl, :lsu_exu_flush_pipe_w] => :lsu_exu_flush_pipe_w
  port [:excpctl, :lsu_mmu_flush_pipe_w] => :lsu_mmu_flush_pipe_w
  port [:excpctl, :lsu_ffu_flush_pipe_w] => :lsu_ffu_flush_pipe_w
  port [:excpctl, :lsu_tlu_wtchpt_trp_g] => :lsu_tlu_wtchpt_trp_g
  port [:excpctl, :lsu_tlu_dmmu_miss_g] => :lsu_tlu_dmmu_miss_g
  port [:excpctl, :lsu_tlu_misalign_addr_ldst_atm_m] => :lsu_tlu_misalign_addr_ldst_atm_m
  port [:excpctl, :lsu_tlu_daccess_excptn_g] => :lsu_tlu_daccess_excptn_g
  port [:excpctl, :lsu_tlu_daccess_prot_g] => :lsu_tlu_daccess_prot_g
  port [:excpctl, :lsu_tlu_priv_action_g] => :lsu_tlu_priv_action_g
  port [:excpctl, :lsu_ifu_tlb_data_su] => :lsu_ifu_tlb_data_su
  port [:excpctl, :lsu_ifu_tlb_data_ue] => :lsu_ifu_tlb_data_ue
  port [:excpctl, :lsu_ifu_tlb_tag_ue] => :lsu_ifu_tlb_tag_ue
  port [:excpctl, :lsu_tlu_ttype_m2] => :excpctl_lsu_tlu_ttype_m2
  port [:excpctl, :lsu_tlu_ttype_vld_m2] => :lsu_tlu_ttype_vld_m2
  port [:excpctl, :stb_cam_sqsh_msk] => :excpctl_stb_cam_sqsh_msk
  port [:excpctl, :stb_cam_hit_bf] => :stb_cam_hit_bf
  port [:excpctl, :stb_cam_hit_bf1] => :stb_cam_hit_bf1
  port [:excpctl, :tte_data_perror_unc] => :tte_data_perror_unc
  port [:excpctl, :asi_tte_data_perror] => :asi_tte_data_perror
  port [:excpctl, :asi_tte_tag_perror] => :asi_tte_tag_perror
  port :clk => [:excpctl, :rclk]
  port :short_scan0_2 => [:excpctl, :si]
  port :se => [:excpctl, :se]
  port :grst_l => [:excpctl, :grst_l]
  port :arst_l => [:excpctl, :arst_l]
  port :excpctl_tlb_rd_tte_data_ebit => [:excpctl, :tlb_rd_tte_data_ebit]
  port :excpctl_tlb_rd_tte_data_pbit => [:excpctl, :tlb_rd_tte_data_pbit]
  port :excpctl_tlb_rd_tte_data_nfobit => [:excpctl, :tlb_rd_tte_data_nfobit]
  port :excpctl_tlb_rd_tte_data_wbit => [:excpctl, :tlb_rd_tte_data_wbit]
  port :tlb_cam_hit => [:excpctl, :tlb_cam_hit]
  port :excpctl_tlb_pgnum_b39 => [:excpctl, :tlb_pgnum_b39]
  port :excpctl_lsu_ldst_va_b39_m => [:excpctl, :lsu_ldst_va_b39_m]
  port :excpctl_lsu_sun4r_va_m_l => [:excpctl, :lsu_sun4r_va_m_l]
  port :excpctl_lsu_sun4r_pgsz_b2t0_e => [:excpctl, :lsu_sun4r_pgsz_b2t0_e]
  port :excpctl_lsu_sun4v_pgsz_b2t0_e => [:excpctl, :lsu_sun4v_pgsz_b2t0_e]
  port :tlu_early_flush_pipe_w => [:excpctl, :tlu_early_flush_pipe_w]
  port :ifu_lsu_flush_w => [:excpctl, :ifu_lsu_flush_w]
  port :ifu_lsu_nceen => [:excpctl, :ifu_lsu_nceen]
  port :lsu_tlb_asi_data_perr_g => [:excpctl, :lsu_tlb_asi_data_perr_g]
  port :lsu_tlb_asi_tag_perr_g => [:excpctl, :lsu_tlb_asi_tag_perr_g]
  port :stb_state_vld0 => [:excpctl, :stb_state_vld0]
  port :stb_state_vld1 => [:excpctl, :stb_state_vld1]
  port :stb_state_vld2 => [:excpctl, :stb_state_vld2]
  port :stb_state_vld3 => [:excpctl, :stb_state_vld3]
  port :ifu_tlu_thrid_e => [:excpctl, :ifu_tlu_thrid_e]
  port :tlu_lsu_priv_trap_m => [:excpctl, :tlu_lsu_priv_trap_m]
  port :tlu_lsu_pstate_priv => [:excpctl, :tlu_lsu_pstate_priv]
  port :ifu_lsu_st_inst_e => [:excpctl, :st_inst_vld_e]
  port :ifu_lsu_ld_inst_e => [:excpctl, :ld_inst_vld_e]
  port :ifu_lsu_alt_space_e => [:excpctl, :ifu_lsu_alt_space_e]
  port :excpctl_lsu_ldst_va_m => [:excpctl, :lsu_ldst_va_m]
  port :hpv_priv_m => [:excpctl, :hpv_priv_m]
  port :hpstate_en_m => [:excpctl, :hpstate_en_m]
  port :stb_cam_hit => [:excpctl, :stb_cam_hit]
  port :dtlb_bypass_m => [:excpctl, :dtlb_bypass_m]
  port :lsu_alt_space_m => [:excpctl, :lsu_alt_space_m]
  port :atomic_m => [:excpctl, :atomic_m]
  port :ldst_dbl_m => [:excpctl, :ldst_dbl_m]
  port :fp_ldst_m => [:excpctl, :fp_ldst_m]
  port :lda_internal_m => [:excpctl, :lda_internal_m]
  port :sta_internal_m => [:excpctl, :sta_internal_m]
  port :cam_real_m => [:excpctl, :cam_real_m]
  port :data_rd_vld_g => [:excpctl, :data_rd_vld_g]
  port :tag_rd_vld_g => [:excpctl, :tag_rd_vld_g]
  port :ldst_sz_m => [:excpctl, :ldst_sz_m]
  port :asi_internal_m => [:excpctl, :asi_internal_m]
  port :rd_only_ltlb_asi_e => [:excpctl, :rd_only_ltlb_asi_e]
  port :wr_only_ltlb_asi_e => [:excpctl, :wr_only_ltlb_asi_e]
  port :dfill_tlb_asi_e => [:excpctl, :dfill_tlb_asi_e]
  port :ifill_tlb_asi_e => [:excpctl, :ifill_tlb_asi_e]
  port :nofault_asi_m => [:excpctl, :nofault_asi_m]
  port :as_if_user_asi_m => [:excpctl, :as_if_user_asi_m]
  port :atomic_asi_m => [:excpctl, :atomic_asi_m]
  port :phy_use_ec_asi_m => [:excpctl, :phy_use_ec_asi_m]
  port :phy_byp_ec_asi_m => [:excpctl, :phy_byp_ec_asi_m]
  port :quad_asi_m => [:excpctl, :quad_asi_m]
  port :binit_quad_asi_m => [:excpctl, :binit_quad_asi_m]
  port :blk_asi_m => [:excpctl, :blk_asi_m]
  port :recognized_asi_m => [:excpctl, :recognized_asi_m]
  port :strm_asi_m => [:excpctl, :strm_asi_m]
  port :mmu_rd_only_asi_m => [:excpctl, :mmu_rd_only_asi_m]
  port :rd_only_asi_m => [:excpctl, :rd_only_asi_m]
  port :wr_only_asi_m => [:excpctl, :wr_only_asi_m]
  port :unimp_asi_m => [:excpctl, :unimp_asi_m]
  port :lsu_nonalt_nucl_access_m => [:excpctl, :lsu_nonalt_nucl_access_m]
  port :va_wtchpt_cmp_en_m => [:excpctl, :va_wtchpt_cmp_en_m]
  port :lsu_va_match_b47_b32_m => [:excpctl, :lsu_va_match_b47_b32_m]
  port :lsu_va_match_b31_b3_m => [:excpctl, :lsu_va_match_b31_b3_m]
  port :va_wtchpt_msk_match_m => [:excpctl, :va_wtchpt_msk_match_m]
  port :ifu_tlu_inst_vld_m_bf2 => [:excpctl, :ifu_tlu_inst_vld_m]
  port :exu_tlu_misalign_addr_jmpl_rtn_m => [:excpctl, :exu_tlu_misalign_addr_jmpl_rtn_m]
  port :exu_tlu_va_oor_m => [:excpctl, :exu_tlu_va_oor_m]
  port :tlu_dsfsr_flt_vld => [:excpctl, :tlu_dsfsr_flt_vld]
  port :tlu_lsu_pstate_cle => [:excpctl, :tlu_lsu_pstate_cle]
  port :tlu_lsu_pstate_am => [:excpctl, :tlu_lsu_pstate_am]
  port :lsu_excpctl_asi_state_m => [:excpctl, :lsu_excpctl_asi_state_m]
  port :lsu_tlu_nonalt_ldst_m => [:excpctl, :lsu_tlu_nonalt_ldst_m]
  port :lsu_squash_va_oor_m => [:excpctl, :lsu_squash_va_oor_m]
  port :lsu_tlu_xslating_ldst_m => [:excpctl, :lsu_tlu_xslating_ldst_m]
  port :lsu_tlu_ctxt_sel_m => [:excpctl, :lsu_tlu_ctxt_sel_m]
  port :lsu_tlu_write_op_m => [:excpctl, :lsu_tlu_write_op_m]
  port :lsu_memref_m => [:excpctl, :lsu_memref_m]
  port :lsu_flsh_inst_m => [:excpctl, :lsu_flsh_inst_m]
  port :tte_data_parity_error => [:excpctl, :tte_data_parity_error]
  port :tte_tag_parity_error => [:excpctl, :tte_tag_parity_error]

  instance :dctldp, LsuDctldp
  port [:dctldp, :so] => :short_scan1_2
  port [:dctldp, :asi_d] => :dctldp_asi_d
  port [:dctldp, :lsu_excpctl_asi_state_m] => :dctldp_lsu_excpctl_asi_state_m
  port [:dctldp, :lsu_dctl_asi_state_m] => :dctldp_lsu_dctl_asi_state_m
  port [:dctldp, :lsu_spu_asi_state_e] => :dctldp_lsu_spu_asi_state_e
  port [:dctldp, :lsu_tlu_rsr_data_e] => :dctldp_lsu_tlu_rsr_data_e
  port [:dctldp, :lsu_asi_state] => :dctldp_lsu_asi_state
  port [:dctldp, :lsu_asi_reg0] => :dctldp_lsu_asi_reg0
  port [:dctldp, :lsu_asi_reg1] => :dctldp_lsu_asi_reg1
  port [:dctldp, :lsu_asi_reg2] => :dctldp_lsu_asi_reg2
  port [:dctldp, :lsu_asi_reg3] => :dctldp_lsu_asi_reg3
  port [:dctldp, :lsu_t0_pctxt_state] => :dctldp_lsu_t0_pctxt_state
  port [:dctldp, :lsu_t1_pctxt_state] => :dctldp_lsu_t1_pctxt_state
  port [:dctldp, :lsu_t2_pctxt_state] => :dctldp_lsu_t2_pctxt_state
  port [:dctldp, :lsu_t3_pctxt_state] => :dctldp_lsu_t3_pctxt_state
  port [:dctldp, :lsu_tlu_dside_ctxt_m] => :dctldp_lsu_tlu_dside_ctxt_m
  port [:dctldp, :lsu_tlu_pctxt_m] => :dctldp_lsu_tlu_pctxt_m
  port [:dctldp, :tlb_ctxt] => :dctldp_tlb_ctxt
  port [:dctldp, :lsu_pid_state0] => :dctldp_lsu_pid_state0
  port [:dctldp, :lsu_pid_state1] => :dctldp_lsu_pid_state1
  port [:dctldp, :lsu_pid_state2] => :dctldp_lsu_pid_state2
  port [:dctldp, :lsu_pid_state3] => :dctldp_lsu_pid_state3
  port [:dctldp, :lsu_dtlb_cam_pid_e] => :dctldp_lsu_dtlb_cam_pid_e
  port [:dctldp, :bist_ctl_reg_in] => :dctldp_bist_ctl_reg_in
  port [:dctldp, :lsu_ifu_direct_map_l1] => :lsu_ifu_direct_map_l1
  port [:dctldp, :dc_direct_map] => :dc_direct_map
  port [:dctldp, :lsu_iobrdge_rd_data] => :dctldp_lsu_iobrdge_rd_data
  port [:dctldp, :lsu_ictag_mrgn] => :dctldp_lsu_ictag_mrgn
  port [:dctldp, :lsu_dctag_mrgn] => :dctldp_lsu_dctag_mrgn
  port [:dctldp, :lsu_mamem_mrgn] => :dctldp_lsu_mamem_mrgn
  port [:dctldp, :lsu_dtlb_mrgn] => :dctldp_lsu_dtlb_mrgn
  port [:dctldp, :lsu_itlb_mrgn] => :dctldp_lsu_itlb_mrgn
  port [:dctldp, :lsu_local_ldxa_data_g] => :dctldp_lsu_local_ldxa_data_g
  port [:dctldp, :lsu_ldst_va_m] => :dctldp_lsu_ldst_va_m
  port [:dctldp, :lsu_ldst_va_m_buf] => :dctldp_lsu_ldst_va_m_buf
  port [:dctldp, :lsu_tlu_ldst_va_m] => :dctldp_lsu_tlu_ldst_va_m
  port [:dctldp, :lsu_tlu_tlb_asi_state_m] => :dctldp_lsu_tlu_tlb_asi_state_m
  port [:dctldp, :lsu_ifu_asi_state] => :dctldp_lsu_ifu_asi_state
  port [:dctldp, :lsu_tlu_tlb_ldst_va_m] => :dctldp_lsu_tlu_tlb_ldst_va_m
  port [:dctldp, :lsu_tlu_tlb_dmp_va_m] => :dctldp_lsu_tlu_tlb_dmp_va_m
  port [:dctldp, :lsu_ifu_asi_addr] => :dctldp_lsu_ifu_asi_addr
  port [:dctldp, :lsu_diagnstc_wr_addr_e] => :dctldp_lsu_diagnstc_wr_addr_e
  port [:dctldp, :lsu_diagnstc_dc_prty_invrt_e] => :dctldp_lsu_diagnstc_dc_prty_invrt_e
  port [:dctldp, :lsu_ifu_err_addr] => :dctldp_lsu_ifu_err_addr
  port [:dctldp, :va_wtchpt_msk_match_m] => :va_wtchpt_msk_match_m
  port [:dctldp, :lsu_ldst_va_g] => :dctldp_lsu_ldst_va_g
  port [:dctldp, :lsu_dp_ctl_reg0] => :dctldp_lsu_dp_ctl_reg0
  port [:dctldp, :lsu_dp_ctl_reg1] => :dctldp_lsu_dp_ctl_reg1
  port [:dctldp, :lsu_dp_ctl_reg2] => :dctldp_lsu_dp_ctl_reg2
  port [:dctldp, :lsu_dp_ctl_reg3] => :dctldp_lsu_dp_ctl_reg3
  port [:dctldp, :lsu_diagnstc_wr_way_e] => :dctldp_lsu_diagnstc_wr_way_e
  port [:dctldp, :lsu_diag_va_prty_invrt] => :lsu_diag_va_prty_invrt
  port :clk => [:dctldp, :rclk]
  port :dctl_rst_l => [:dctldp, :rst_l]
  port :short_scan1_1 => [:dctldp, :si]
  port :se => [:dctldp, :se]
  port :async_tlb_index => [:dctldp, :async_tlb_index]
  port :lsu_dtlb_dmp_vld_e => [:dctldp, :lsu_dtlb_dmp_vld_e]
  port :tlu_lsu_asi_m => [:dctldp, :tlu_lsu_asi_m]
  port :exu_tlu_wsr_data_m => [:dctldp, :exu_tlu_wsr_data_m]
  port :tlu_lsu_asi_update_g => [:dctldp, :tlu_lsu_asi_update_g]
  port :asi_state_wr_thrd => [:dctldp, :asi_state_wr_thrd]
  port :ifu_lsu_imm_asi_d => [:dctldp, :ifu_lsu_imm_asi_d]
  port :thread0_d => [:dctldp, :thread0_d]
  port :thread1_d => [:dctldp, :thread1_d]
  port :thread2_d => [:dctldp, :thread2_d]
  port :thread3_d => [:dctldp, :thread3_d]
  port :ifu_lsu_imm_asi_vld_d => [:dctldp, :ifu_lsu_imm_asi_vld_d]
  port :lsu_err_addr_sel => [:dctldp, :lsu_err_addr_sel]
  port :pctxt_state_wr_thrd => [:dctldp, :pctxt_state_wr_thrd]
  port :sctxt_state_wr_thrd => [:dctldp, :sctxt_state_wr_thrd]
  port :dctldp_st_rs3_data_g => [:dctldp, :st_rs3_data_g]
  port :thread0_ctxt => [:dctldp, :thread0_ctxt]
  port :thread1_ctxt => [:dctldp, :thread1_ctxt]
  port :thread2_ctxt => [:dctldp, :thread2_ctxt]
  port :thread3_ctxt => [:dctldp, :thread3_ctxt]
  port :thread_pctxt => [:dctldp, :thread_pctxt]
  port :thread_sctxt => [:dctldp, :thread_sctxt]
  port :thread_actxt => [:dctldp, :thread_actxt]
  port :thread_default => [:dctldp, :thread_default]
  port :dctldp_tlu_dtlb_tte_tag_w2 => [:dctldp, :tlu_dtlb_tte_tag_w2]
  port :dctldp_tlu_dtlb_tte_tag_b58t56 => [:dctldp, :tlu_dtlb_tte_tag_b58t56]
  port :thread0_g => [:dctldp, :thread0_g]
  port :thread1_g => [:dctldp, :thread1_g]
  port :thread2_g => [:dctldp, :thread2_g]
  port :thread3_g => [:dctldp, :thread3_g]
  port :pid_state_wr_en => [:dctldp, :pid_state_wr_en]
  port :thread0_e => [:dctldp, :thread0_e]
  port :thread1_e => [:dctldp, :thread1_e]
  port :thread2_e => [:dctldp, :thread2_e]
  port :thread3_e => [:dctldp, :thread3_e]
  port :lsu_dctldp_thread0_m => [:dctldp, :thread0_m]
  port :lsu_dctldp_thread1_m => [:dctldp, :thread1_m]
  port :lsu_dctldp_thread2_m => [:dctldp, :thread2_m]
  port :lsu_dctldp_thread3_m => [:dctldp, :thread3_m]
  port :dctldp_lsu_iobrdge_wr_data => [:dctldp, :lsu_iobrdge_wr_data]
  port :dfture_tap_wr_mx_sel => [:dctldp, :dfture_tap_wr_mx_sel]
  port :lctl_rst => [:dctldp, :lctl_rst]
  port :lsu_ctl_state_wr_en => [:dctldp, :lsu_ctl_state_wr_en]
  port :lsuctl_ctlbits_wr_en => [:dctldp, :lsuctl_ctlbits_wr_en]
  port :dfture_tap_rd_en => [:dctldp, :dfture_tap_rd_en]
  port :bist_tap_wr_en => [:dctldp, :bist_tap_wr_en]
  port :bist_ctl_reg_out => [:dctldp, :bist_ctl_reg_out]
  port :mrgn_tap_wr_en => [:dctldp, :mrgn_tap_wr_en]
  port :ldiagctl_wr_en => [:dctldp, :ldiagctl_wr_en]
  port :misc_ctl_sel_din => [:dctldp, :misc_ctl_sel_din]
  port :lsu_asi_sel_fmx1 => [:dctldp, :lsu_asi_sel_fmx1]
  port :lsu_asi_sel_fmx2 => [:dctldp, :lsu_asi_sel_fmx2]
  port :exu_lsu_ldst_va_e => [:dctldp, :exu_lsu_ldst_va_e]
  port :tlb_access_en0_g => [:dctldp, :tlb_access_en0_g]
  port :tlb_access_en1_g => [:dctldp, :tlb_access_en1_g]
  port :tlb_access_en2_g => [:dctldp, :tlb_access_en2_g]
  port :tlb_access_en3_g => [:dctldp, :tlb_access_en3_g]
  port :tlb_access_sel_thrd0 => [:dctldp, :tlb_access_sel_thrd0]
  port :tlb_access_sel_thrd1 => [:dctldp, :tlb_access_sel_thrd1]
  port :tlb_access_sel_thrd2 => [:dctldp, :tlb_access_sel_thrd2]
  port :tlb_access_sel_default => [:dctldp, :tlb_access_sel_default]
  port :mrgnctl_wr_en => [:dctldp, :mrgnctl_wr_en]
  port :lsu_dcache_fill_addr_e_err => [:dctldp, :lsu_dcfill_addr_e]
  port :lsu_error_pa_m => [:dctldp, :lsu_error_pa_m]
  port :stb_ldst_byte_msk => [:dctldp, :stb_ldst_byte_msk]
  port :lsu_diagnstc_va_sel => [:dctldp, :lsu_diagnstc_va_sel]
  port :mux_drive_disable => [:dctldp, :rst_tri_en]

  instance :dctl, LsuDctl
  port [:dctl, :lsu_tlu_nucleus_ctxt_m] => :lsu_tlu_nucleus_ctxt_m
  port [:dctl, :lsu_quad_word_access_g] => :lsu_quad_word_access_g
  port [:dctl, :so] => :short_scan1_3
  port [:dctl, :dctl_rst_l] => :dctl_rst_l
  port [:dctl, :lsu_tlu_wsr_inst_e] => :lsu_tlu_wsr_inst_e
  port [:dctl, :lsu_l2fill_fpld_e] => :lsu_l2fill_fpld_e
  port [:dctl, :dva_vld_m_bf] => :dctl_dva_vld_m_bf
  port [:dctl, :lsu_no_spc_pref] => :dctl_lsu_no_spc_pref
  port [:dctl, :ifu_tlu_flush_fd_w] => :ifu_tlu_flush_fd_w
  port [:dctl, :ifu_tlu_flush_fd2_w] => :ifu_tlu_flush_fd2_w
  port [:dctl, :ifu_tlu_flush_fd3_w] => :ifu_tlu_flush_fd3_w
  port [:dctl, :ifu_lsu_flush_w] => :ifu_lsu_flush_w
  port [:dctl, :lsu_tlu_thrid_d] => :dctl_lsu_tlu_thrid_d
  port [:dctl, :lsu_diagnstc_data_sel] => :dctl_lsu_diagnstc_data_sel
  port [:dctl, :lsu_diagnstc_va_sel] => :dctl_lsu_diagnstc_va_sel
  port [:dctl, :lsu_err_addr_sel] => :dctl_lsu_err_addr_sel
  port [:dctl, :dva_bit_wr_en_e] => :dctl_dva_bit_wr_en_e
  port [:dctl, :dva_wr_adr_e] => :dctl_dva_wr_adr_e
  port [:dctl, :lsu_exu_ldst_miss_w2] => :lsu_exu_ldst_miss_w2
  port [:dctl, :lsu_exu_dfill_vld_w2] => :lsu_exu_dfill_vld_w2
  port [:dctl, :lsu_ffu_ld_vld] => :lsu_ffu_ld_vld
  port [:dctl, :lsu_ld_miss_wb] => :lsu_ld_miss_wb
  port [:dctl, :lsu_dtlb_bypass_e] => :lsu_dtlb_bypass_e
  port [:dctl, :ld_pcx_pkt_g] => :dctl_ld_pcx_pkt_g
  port [:dctl, :tlb_ldst_cam_vld] => :tlb_ldst_cam_vld
  port [:dctl, :ldxa_internal] => :ldxa_internal
  port [:dctl, :lsu_ifu_ldsta_internal_e] => :lsu_ifu_ldsta_internal_e
  port [:dctl, :lsu_ifu_ldst_cmplt] => :dctl_lsu_ifu_ldst_cmplt
  port [:dctl, :lsu_ifu_itlb_en] => :dctl_lsu_ifu_itlb_en
  port [:dctl, :lsu_ifu_icache_en] => :dctl_lsu_ifu_icache_en
  port [:dctl, :lmq_byp_data_en_w2] => :dctl_lmq_byp_data_en_w2
  port [:dctl, :lmq_byp_data_fmx_sel] => :dctl_lmq_byp_data_fmx_sel
  port [:dctl, :lmq_byp_data_mxsel0] => :dctl_lmq_byp_data_mxsel0
  port [:dctl, :lmq_byp_data_mxsel1] => :dctl_lmq_byp_data_mxsel1
  port [:dctl, :lmq_byp_data_mxsel2] => :dctl_lmq_byp_data_mxsel2
  port [:dctl, :lmq_byp_data_mxsel3] => :dctl_lmq_byp_data_mxsel3
  port [:dctl, :lmq_byp_ldxa_mxsel0] => :dctl_lmq_byp_ldxa_mxsel0
  port [:dctl, :lmq_byp_ldxa_mxsel1] => :dctl_lmq_byp_ldxa_mxsel1
  port [:dctl, :lmq_byp_ldxa_mxsel2] => :dctl_lmq_byp_ldxa_mxsel2
  port [:dctl, :lmq_byp_ldxa_mxsel3] => :dctl_lmq_byp_ldxa_mxsel3
  port [:dctl, :lsu_ld_thrd_byp_sel_e] => :dctl_lsu_ld_thrd_byp_sel_e
  port [:dctl, :dcache_byte_wr_en_e] => :dctl_dcache_byte_wr_en_e
  port [:dctl, :lsu_dcache_wr_vld_e] => :lsu_dcache_wr_vld_e
  port [:dctl, :lsu_ldstub_g] => :lsu_ldstub_g
  port [:dctl, :lsu_swap_g] => :lsu_swap_g
  port [:dctl, :lsu_tlu_dtlb_done] => :lsu_tlu_dtlb_done
  port [:dctl, :lsu_exu_thr_m] => :dctl_lsu_exu_thr_m
  port [:dctl, :merge7_sel_byte0_m] => :merge7_sel_byte0_m
  port [:dctl, :merge7_sel_byte7_m] => :merge7_sel_byte7_m
  port [:dctl, :merge6_sel_byte1_m] => :merge6_sel_byte1_m
  port [:dctl, :merge6_sel_byte6_m] => :merge6_sel_byte6_m
  port [:dctl, :merge5_sel_byte2_m] => :merge5_sel_byte2_m
  port [:dctl, :merge5_sel_byte5_m] => :merge5_sel_byte5_m
  port [:dctl, :merge4_sel_byte3_m] => :merge4_sel_byte3_m
  port [:dctl, :merge4_sel_byte4_m] => :merge4_sel_byte4_m
  port [:dctl, :merge3_sel_byte0_m] => :merge3_sel_byte0_m
  port [:dctl, :merge3_sel_byte3_m] => :merge3_sel_byte3_m
  port [:dctl, :merge3_sel_byte4_m] => :merge3_sel_byte4_m
  port [:dctl, :merge3_sel_byte7_default_m] => :merge3_sel_byte7_default_m
  port [:dctl, :merge3_sel_byte_m] => :merge3_sel_byte_m
  port [:dctl, :merge2_sel_byte1_m] => :merge2_sel_byte1_m
  port [:dctl, :merge2_sel_byte2_m] => :merge2_sel_byte2_m
  port [:dctl, :merge2_sel_byte5_m] => :merge2_sel_byte5_m
  port [:dctl, :merge2_sel_byte6_default_m] => :merge2_sel_byte6_default_m
  port [:dctl, :merge2_sel_byte_m] => :merge2_sel_byte_m
  port [:dctl, :merge0_sel_byte0_m] => :merge0_sel_byte0_m
  port [:dctl, :merge0_sel_byte1_m] => :merge0_sel_byte1_m
  port [:dctl, :merge0_sel_byte2_m] => :merge0_sel_byte2_m
  port [:dctl, :merge0_sel_byte3_default_m] => :merge0_sel_byte3_default_m
  port [:dctl, :merge0_sel_byte4_m] => :merge0_sel_byte4_m
  port [:dctl, :merge0_sel_byte5_m] => :merge0_sel_byte5_m
  port [:dctl, :merge0_sel_byte6_m] => :merge0_sel_byte6_m
  port [:dctl, :merge0_sel_byte7_default_m] => :merge0_sel_byte7_default_m
  port [:dctl, :merge1_sel_byte0_m] => :merge1_sel_byte0_m
  port [:dctl, :merge1_sel_byte1_m] => :merge1_sel_byte1_m
  port [:dctl, :merge1_sel_byte2_m] => :merge1_sel_byte2_m
  port [:dctl, :merge1_sel_byte3_default_m] => :merge1_sel_byte3_default_m
  port [:dctl, :merge1_sel_byte4_m] => :merge1_sel_byte4_m
  port [:dctl, :merge1_sel_byte5_m] => :merge1_sel_byte5_m
  port [:dctl, :merge1_sel_byte6_m] => :merge1_sel_byte6_m
  port [:dctl, :merge1_sel_byte7_default_m] => :merge1_sel_byte7_default_m
  port [:dctl, :merge0_sel_byte_1h_m] => :merge0_sel_byte_1h_m
  port [:dctl, :merge1_sel_byte_1h_m] => :merge1_sel_byte_1h_m
  port [:dctl, :merge1_sel_byte_2h_m] => :merge1_sel_byte_2h_m
  port [:dctl, :lsu_dtlb_cam_real_e] => :lsu_dtlb_cam_real_e
  port [:dctl, :lsu_dtagv_wr_vld_e] => :lsu_dtagv_wr_vld_e
  port [:dctl, :lsu_dtag_wrreq_x_e] => :lsu_dtag_wrreq_x_e
  port [:dctl, :lsu_dtag_index_sel_x_e] => :lsu_dtag_index_sel_x_e
  port [:dctl, :lsu_dtlb_wr_vld_e] => :lsu_dtlb_wr_vld_e
  port [:dctl, :lsu_dtlb_tag_rd_e] => :lsu_dtlb_tag_rd_e
  port [:dctl, :lsu_dtlb_data_rd_e] => :lsu_dtlb_data_rd_e
  port [:dctl, :lsu_dtlb_dmp_vld_e] => :lsu_dtlb_dmp_vld_e
  port [:dctl, :lsu_dtlb_dmp_all_e] => :lsu_dtlb_dmp_all_e
  port [:dctl, :lsu_dtlb_rwindex_vld_e] => :lsu_dtlb_rwindex_vld_e
  port [:dctl, :lsu_dtlb_invalid_all_l_m] => :lsu_dtlb_invalid_all_l_m
  port [:dctl, :lsu_tlu_tlb_ld_inst_m] => :lsu_tlu_tlb_ld_inst_m
  port [:dctl, :lsu_tlu_tlb_st_inst_m] => :lsu_tlu_tlb_st_inst_m
  port [:dctl, :lsu_tlu_tlb_access_tid_m] => :dctl_lsu_tlu_tlb_access_tid_m
  port [:dctl, :lsu_tlb_data_rd_vld_g] => :lsu_tlb_data_rd_vld_g
  port [:dctl, :lsu_tlb_st_sel_m] => :dctl_lsu_tlb_st_sel_m
  port [:dctl, :lsu_va_wtchpt0_wr_en_l] => :lsu_va_wtchpt0_wr_en_l
  port [:dctl, :lsu_va_wtchpt1_wr_en_l] => :lsu_va_wtchpt1_wr_en_l
  port [:dctl, :lsu_va_wtchpt2_wr_en_l] => :lsu_va_wtchpt2_wr_en_l
  port [:dctl, :lsu_va_wtchpt3_wr_en_l] => :lsu_va_wtchpt3_wr_en_l
  port [:dctl, :thread0_m] => :thread0_m
  port [:dctl, :thread1_m] => :thread1_m
  port [:dctl, :thread2_m] => :thread2_m
  port [:dctl, :thread3_m] => :thread3_m
  port [:dctl, :lsu_dctldp_thread0_m] => :lsu_dctldp_thread0_m
  port [:dctl, :lsu_dctldp_thread1_m] => :lsu_dctldp_thread1_m
  port [:dctl, :lsu_dctldp_thread2_m] => :lsu_dctldp_thread2_m
  port [:dctl, :lsu_dctldp_thread3_m] => :lsu_dctldp_thread3_m
  port [:dctl, :thread0_g] => :thread0_g
  port [:dctl, :thread1_g] => :thread1_g
  port [:dctl, :thread2_g] => :thread2_g
  port [:dctl, :thread3_g] => :thread3_g
  port [:dctl, :lsu_tlu_nonalt_ldst_m] => :lsu_tlu_nonalt_ldst_m
  port [:dctl, :lsu_tlu_xslating_ldst_m] => :lsu_tlu_xslating_ldst_m
  port [:dctl, :lsu_tlu_ctxt_sel_m] => :dctl_lsu_tlu_ctxt_sel_m
  port [:dctl, :lsu_tlu_write_op_m] => :lsu_tlu_write_op_m
  port [:dctl, :lsu_dtlb_addr_mask_l_e] => :lsu_dtlb_addr_mask_l_e
  port [:dctl, :dva_din_e] => :dva_din_e
  port [:dctl, :lsu_diagnstc_dtagv_prty_invrt_e] => :lsu_diagnstc_dtagv_prty_invrt_e
  port [:dctl, :lsu_ifu_asi_load] => :lsu_ifu_asi_load
  port [:dctl, :lsu_ifu_asi_thrid] => :dctl_lsu_ifu_asi_thrid
  port [:dctl, :lsu_ifu_asi_vld] => :lsu_ifu_asi_vld
  port [:dctl, :lsu_quad_asi_e] => :lsu_quad_asi_e
  port [:dctl, :lsu_local_ldxa_sel_g] => :lsu_local_ldxa_sel_g
  port [:dctl, :lsu_dtag_rsel_m] => :dctl_lsu_dtag_rsel_m
  port [:dctl, :lsu_tlbop_force_swo] => :lsu_tlbop_force_swo
  port [:dctl, :lsu_atomic_pkt2_bsel_g] => :dctl_lsu_atomic_pkt2_bsel_g
  port [:dctl, :lsu_dcache_tag_perror_g] => :lsu_dcache_tag_perror_g
  port [:dctl, :lsu_dcache_data_perror_g] => :lsu_dcache_data_perror_g
  port [:dctl, :lsu_ifu_l2_unc_error] => :lsu_ifu_l2_unc_error
  port [:dctl, :lsu_ifu_l2_corr_error] => :lsu_ifu_l2_corr_error
  port [:dctl, :lsu_ifu_dcache_data_perror] => :lsu_ifu_dcache_data_perror
  port [:dctl, :lsu_ifu_dcache_tag_perror] => :lsu_ifu_dcache_tag_perror
  port [:dctl, :lsu_ifu_error_tid] => :dctl_lsu_ifu_error_tid
  port [:dctl, :lsu_ifu_io_error] => :lsu_ifu_io_error
  port [:dctl, :lsu_tlu_squash_va_oor_m] => :lsu_tlu_squash_va_oor_m
  port [:dctl, :lsu_squash_va_oor_m] => :lsu_squash_va_oor_m
  port [:dctl, :tlb_cam_hit_g] => :tlb_cam_hit_g
  port [:dctl, :lsu_st_hw_le_g] => :lsu_st_hw_le_g
  port [:dctl, :lsu_st_w_or_dbl_le_g] => :lsu_st_w_or_dbl_le_g
  port [:dctl, :lsu_st_x_le_g] => :lsu_st_x_le_g
  port [:dctl, :lsu_swap_sel_default_g] => :lsu_swap_sel_default_g
  port [:dctl, :lsu_swap_sel_default_byte_7_2_g] => :lsu_swap_sel_default_byte_7_2_g
  port [:dctl, :lsu_st_rmo_m] => :lsu_st_rmo_m
  port [:dctl, :lsu_bst_in_pipe_m] => :lsu_bst_in_pipe_m
  port [:dctl, :lsu_snap_blk_st_m] => :lsu_snap_blk_st_m
  port [:dctl, :lsu_blk_st_m] => :lsu_blk_st_m
  port [:dctl, :lsu_blkst_pgnum_m] => :dctl_lsu_blkst_pgnum_m
  port [:dctl, :lsu_ffu_blk_asi_e] => :lsu_ffu_blk_asi_e
  port [:dctl, :lsu_blk_asi_m] => :lsu_blk_asi_m
  port [:dctl, :lsu_nonalt_nucl_access_m] => :lsu_nonalt_nucl_access_m
  port [:dctl, :dcache_alt_mx_sel_e] => :dcache_alt_mx_sel_e
  port [:dctl, :dcache_alt_mx_sel_e_bf] => :dcache_alt_mx_sel_e_bf
  port [:dctl, :dcache_rvld_e] => :dcache_rvld_e
  port [:dctl, :lsu_dc_iob_access_e] => :lsu_dc_iob_access_e
  port [:dctl, :lsu_ifu_ldst_miss_w] => :lsu_ifu_ldst_miss_w
  port [:dctl, :lsu_ifu_dc_parity_error_w2] => :lsu_ifu_dc_parity_error_w2
  port [:dctl, :lsu_ldst_inst_vld_e] => :lsu_ldst_inst_vld_e
  port [:dctl, :lsu_local_ldxa_tlbrd_sel_g] => :lsu_local_ldxa_tlbrd_sel_g
  port [:dctl, :lsu_local_diagnstc_tagrd_sel_g] => :lsu_local_diagnstc_tagrd_sel_g
  port [:dctl, :lsu_va_wtchpt_sel_g] => :lsu_va_wtchpt_sel_g
  port [:dctl, :asi_state_wr_thrd] => :dctl_asi_state_wr_thrd
  port [:dctl, :thread0_d] => :thread0_d
  port [:dctl, :thread1_d] => :thread1_d
  port [:dctl, :thread2_d] => :thread2_d
  port [:dctl, :thread3_d] => :thread3_d
  port [:dctl, :tlu_lsu_asi_update_g] => :tlu_lsu_asi_update_g
  port [:dctl, :pctxt_state_wr_thrd] => :dctl_pctxt_state_wr_thrd
  port [:dctl, :sctxt_state_wr_thrd] => :dctl_sctxt_state_wr_thrd
  port [:dctl, :thread_pctxt] => :thread_pctxt
  port [:dctl, :thread_sctxt] => :thread_sctxt
  port [:dctl, :thread_actxt] => :thread_actxt
  port [:dctl, :thread_default] => :thread_default
  port [:dctl, :thread0_ctxt] => :thread0_ctxt
  port [:dctl, :thread1_ctxt] => :thread1_ctxt
  port [:dctl, :thread2_ctxt] => :thread2_ctxt
  port [:dctl, :thread3_ctxt] => :thread3_ctxt
  port [:dctl, :pid_state_wr_en] => :dctl_pid_state_wr_en
  port [:dctl, :thread0_e] => :thread0_e
  port [:dctl, :thread1_e] => :thread1_e
  port [:dctl, :thread2_e] => :thread2_e
  port [:dctl, :thread3_e] => :thread3_e
  port [:dctl, :dfture_tap_wr_mx_sel] => :dfture_tap_wr_mx_sel
  port [:dctl, :lctl_rst] => :dctl_lctl_rst
  port [:dctl, :lsu_ctl_state_wr_en] => :dctl_lsu_ctl_state_wr_en
  port [:dctl, :lsuctl_ctlbits_wr_en] => :dctl_lsuctl_ctlbits_wr_en
  port [:dctl, :dfture_tap_rd_en] => :dctl_dfture_tap_rd_en
  port [:dctl, :bist_tap_wr_en] => :bist_tap_wr_en
  port [:dctl, :bist_ctl_reg_wr_en] => :bist_ctl_reg_wr_en
  port [:dctl, :mrgn_tap_wr_en] => :mrgn_tap_wr_en
  port [:dctl, :ldiagctl_wr_en] => :ldiagctl_wr_en
  port [:dctl, :misc_ctl_sel_din] => :dctl_misc_ctl_sel_din
  port [:dctl, :lsu_asi_sel_fmx1] => :dctl_lsu_asi_sel_fmx1
  port [:dctl, :lsu_asi_sel_fmx2] => :dctl_lsu_asi_sel_fmx2
  port [:dctl, :tlb_access_en0_g] => :tlb_access_en0_g
  port [:dctl, :tlb_access_en1_g] => :tlb_access_en1_g
  port [:dctl, :tlb_access_en2_g] => :tlb_access_en2_g
  port [:dctl, :tlb_access_en3_g] => :tlb_access_en3_g
  port [:dctl, :tlb_access_sel_thrd0] => :tlb_access_sel_thrd0
  port [:dctl, :tlb_access_sel_thrd1] => :tlb_access_sel_thrd1
  port [:dctl, :tlb_access_sel_thrd2] => :tlb_access_sel_thrd2
  port [:dctl, :tlb_access_sel_default] => :tlb_access_sel_default
  port [:dctl, :mrgnctl_wr_en] => :mrgnctl_wr_en
  port [:dctl, :hpv_priv_m] => :hpv_priv_m
  port [:dctl, :hpstate_en_m] => :hpstate_en_m
  port [:dctl, :dcache_arry_data_sel_m] => :dcache_arry_data_sel_m
  port [:dctl, :dtlb_bypass_m] => :dtlb_bypass_m
  port [:dctl, :lsu_alt_space_m] => :lsu_alt_space_m
  port [:dctl, :atomic_m] => :atomic_m
  port [:dctl, :ldst_dbl_m] => :ldst_dbl_m
  port [:dctl, :fp_ldst_m] => :fp_ldst_m
  port [:dctl, :lda_internal_m] => :lda_internal_m
  port [:dctl, :sta_internal_m] => :sta_internal_m
  port [:dctl, :cam_real_m] => :cam_real_m
  port [:dctl, :data_rd_vld_g] => :data_rd_vld_g
  port [:dctl, :tag_rd_vld_g] => :tag_rd_vld_g
  port [:dctl, :ldst_sz_m] => :dctl_ldst_sz_m
  port [:dctl, :asi_internal_m] => :asi_internal_m
  port [:dctl, :rd_only_ltlb_asi_e] => :rd_only_ltlb_asi_e
  port [:dctl, :wr_only_ltlb_asi_e] => :wr_only_ltlb_asi_e
  port [:dctl, :dfill_tlb_asi_e] => :dfill_tlb_asi_e
  port [:dctl, :ifill_tlb_asi_e] => :ifill_tlb_asi_e
  port [:dctl, :nofault_asi_m] => :nofault_asi_m
  port [:dctl, :as_if_user_asi_m] => :as_if_user_asi_m
  port [:dctl, :atomic_asi_m] => :atomic_asi_m
  port [:dctl, :phy_use_ec_asi_m] => :phy_use_ec_asi_m
  port [:dctl, :phy_byp_ec_asi_m] => :phy_byp_ec_asi_m
  port [:dctl, :quad_asi_m] => :quad_asi_m
  port [:dctl, :binit_quad_asi_m] => :binit_quad_asi_m
  port [:dctl, :blk_asi_m] => :blk_asi_m
  port [:dctl, :recognized_asi_m] => :recognized_asi_m
  port [:dctl, :strm_asi_m] => :strm_asi_m
  port [:dctl, :mmu_rd_only_asi_m] => :mmu_rd_only_asi_m
  port [:dctl, :rd_only_asi_m] => :rd_only_asi_m
  port [:dctl, :wr_only_asi_m] => :wr_only_asi_m
  port [:dctl, :unimp_asi_m] => :unimp_asi_m
  port [:dctl, :va_wtchpt_cmp_en_m] => :va_wtchpt_cmp_en_m
  port [:dctl, :lsu_tlu_async_ttype_vld_w2] => :lsu_tlu_async_ttype_vld_w2
  port [:dctl, :lsu_tlu_async_ttype_w2] => :dctl_lsu_tlu_async_ttype_w2
  port [:dctl, :lsu_tlu_async_tid_w2] => :dctl_lsu_tlu_async_tid_w2
  port [:dctl, :async_tlb_index] => :dctl_async_tlb_index
  port [:dctl, :l2fill_vld_m] => :l2fill_vld_m
  port [:dctl, :ld_thrd_byp_mxsel_m] => :dctl_ld_thrd_byp_mxsel_m
  port [:dctl, :morphed_addr_m] => :dctl_morphed_addr_m
  port [:dctl, :signed_ldst_byte_m] => :signed_ldst_byte_m
  port [:dctl, :signed_ldst_hw_m] => :signed_ldst_hw_m
  port [:dctl, :signed_ldst_w_m] => :signed_ldst_w_m
  port [:dctl, :lsu_tlb_asi_data_perr_g] => :lsu_tlb_asi_data_perr_g
  port [:dctl, :lsu_tlb_asi_tag_perr_g] => :lsu_tlb_asi_tag_perr_g
  port [:dctl, :lsu_sscan_data] => :dctl_lsu_sscan_data
  port [:dctl, :lsu_ld_inst_vld_g] => :dctl_lsu_ld_inst_vld_g
  port [:dctl, :lsu_dcache_rand] => :dctl_lsu_dcache_rand
  port [:dctl, :lsu_encd_way_hit] => :dctl_lsu_encd_way_hit
  port [:dctl, :lsu_way_hit_or] => :lsu_way_hit_or
  port [:dctl, :lsu_memref_m] => :lsu_memref_m
  port [:dctl, :lsu_flsh_inst_m] => :lsu_flsh_inst_m
  port [:dctl, :lsu_ifu_asi_data_en_l] => :lsu_ifu_asi_data_en_l
  port [:dctl, :lsu_dcache_fill_addr_e] => :dctl_lsu_dcache_fill_addr_e
  port [:dctl, :lsu_dcache_fill_addr_e_err] => :dctl_lsu_dcache_fill_addr_e_err
  port [:dctl, :lsu_thread_g] => :dctl_lsu_thread_g
  port [:dctl, :lmq_ldd_vld] => :lmq_ldd_vld
  port [:dctl, :lsu_bist_rsel_way_e] => :dctl_lsu_bist_rsel_way_e
  port [:dctl, :lsu_dcache_fill_way_e] => :dctl_lsu_dcache_fill_way_e
  port [:dctl, :lmq_ld_addr_b3] => :lmq_ld_addr_b3
  port [:dctl, :lsu_outstanding_rmo_st_max] => :dctl_lsu_outstanding_rmo_st_max
  port [:dctl, :lsu_dcfill_data_mx_sel_e] => :lsu_dcfill_data_mx_sel_e
  port :short_scan1_2 => [:dctl, :si]
  port :se => [:dctl, :se]
  port :sehold => [:dctl, :sehold]
  port :mux_drive_disable => [:dctl, :rst_tri_en]
  port :clk => [:dctl, :rclk]
  port :grst_l => [:dctl, :grst_l]
  port :arst_l => [:dctl, :arst_l]
  port :lsu_diag_va_prty_invrt => [:dctl, :lsu_diag_va_prty_invrt]
  port :dva_svld_e => [:dctl, :dva_svld_e]
  port :dva_snp_bit_wr_en_e => [:dctl, :dva_snp_bit_wr_en_e]
  port :dva_snp_addr_e => [:dctl, :dva_snp_addr_e]
  port :dctl_lsu_tte_data_cp_g => [:dctl, :lsu_tte_data_cp_g]
  port :lsu_l2fill_vld => [:dctl, :lsu_l2fill_vld]
  port :ifu_lsu_ld_inst_e => [:dctl, :ld_inst_vld_e]
  port :ifu_lsu_st_inst_e => [:dctl, :st_inst_vld_e]
  port :ifu_lsu_ldst_fp_e => [:dctl, :ifu_lsu_ldst_fp_e]
  port :ifu_lsu_ldst_size_e => [:dctl, :ldst_sz_e]
  port :dctl_lsu_ldst_va_b12_b11_m => [:dctl, :lsu_ldst_va_b12_b11_m]
  port :dctl_lsu_ldst_va_b7_b0_m => [:dctl, :lsu_ldst_va_b7_b0_m]
  port :ifu_lsu_rd_e => [:dctl, :ifu_lsu_rd_e]
  port :tlb_cam_hit => [:dctl, :tlb_cam_hit]
  port :ifu_tlu_sraddr_d => [:dctl, :ifu_tlu_sraddr_d]
  port :ifu_tlu_wsr_inst_d => [:dctl, :ifu_tlu_wsr_inst_d]
  port :ifu_lsu_alt_space_d => [:dctl, :ifu_lsu_alt_space_d]
  port :tlu_lsu_int_ldxa_vld_w2 => [:dctl, :tlu_lsu_int_ldxa_vld_w2]
  port :tlu_lsu_int_ld_ill_va_w2 => [:dctl, :tlu_lsu_int_ld_ill_va_w2]
  port :tlu_lsu_ldxa_tid_w2 => [:dctl, :tlu_lsu_ldxa_tid_w2]
  port :ifu_lsu_ldxa_data_vld_w2 => [:dctl, :ifu_lsu_ldxa_data_vld_w2]
  port :ifu_lsu_ldxa_illgl_va_w2 => [:dctl, :ifu_lsu_ldxa_illgl_va_w2]
  port :ifu_lsu_ldxa_tid_w2 => [:dctl, :ifu_lsu_ldxa_tid_w2]
  port :ifu_lsu_asi_rd_unc => [:dctl, :ifu_lsu_asi_rd_unc]
  port :tlu_lsu_tl_zero => [:dctl, :tlu_lsu_tl_zero]
  port :ifu_lsu_thrid_s => [:dctl, :ifu_lsu_thrid_s]
  port :ifu_lsu_ldst_dbl_e => [:dctl, :ifu_lsu_ldst_dbl_e]
  port :ld_stb_full_raw_w2 => [:dctl, :ld_stb_full_raw_w2]
  port :ld_sec_active => [:dctl, :ld_sec_active]
  port :ifu_tlu_inst_vld_m_bf1 => [:dctl, :ifu_tlu_inst_vld_m]
  port :lsu_l2fill_bendian_m => [:dctl, :lsu_l2fill_bendian_m]
  port :lmq0_l2fill_fpld => [:dctl, :lmq0_l2fill_fpld]
  port :lmq1_l2fill_fpld => [:dctl, :lmq1_l2fill_fpld]
  port :lmq2_l2fill_fpld => [:dctl, :lmq2_l2fill_fpld]
  port :lmq3_l2fill_fpld => [:dctl, :lmq3_l2fill_fpld]
  port :cache_way_hit_buf1 => [:dctl, :cache_way_hit_buf1]
  port :cache_hit => [:dctl, :cache_hit]
  port :lmq0_byp_misc_sz => [:dctl, :lmq0_byp_misc_sz]
  port :lmq1_byp_misc_sz => [:dctl, :lmq1_byp_misc_sz]
  port :lmq2_byp_misc_sz => [:dctl, :lmq2_byp_misc_sz]
  port :lmq3_byp_misc_sz => [:dctl, :lmq3_byp_misc_sz]
  port :lsu_l2fill_sign_extend_m => [:dctl, :lsu_l2fill_sign_extend_m]
  port :ifu_lsu_sign_ext_e => [:dctl, :lsu_l1hit_sign_extend_e]
  port :tlu_lsu_pstate_cle => [:dctl, :tlu_lsu_pstate_cle]
  port :tlu_lsu_pstate_am => [:dctl, :tlu_lsu_pstate_am]
  port :tlb_pgnum_buf => [:dctl, :tlb_pgnum]
  port :tlu_dtlb_dmp_nctxt_g => [:dctl, :tlb_demap_nctxt]
  port :tlu_dtlb_dmp_pctxt_g => [:dctl, :tlb_demap_pctxt]
  port :tlu_dtlb_dmp_sctxt_g => [:dctl, :tlb_demap_sctxt]
  port :tlu_dtlb_dmp_actxt_g => [:dctl, :tlb_demap_actxt]
  port :tlu_idtlb_dmp_thrid_g => [:dctl, :tlb_demap_thrid]
  port :ifu_lsu_casa_e => [:dctl, :ifu_lsu_casa_e]
  port :ifu_lsu_ldstub_e => [:dctl, :ifu_lsu_ldstub_e]
  port :ifu_lsu_swap_e => [:dctl, :ifu_lsu_swap_e]
  port :lsu_atm_st_cmplt_e => [:dctl, :lsu_atm_st_cmplt_e]
  port :lsu_cpx_pkt_atm_st_cmplt => [:dctl, :lsu_cpx_pkt_atm_st_cmplt]
  port :spu_lsu_ldxa_data_vld_w2 => [:dctl, :spu_lsu_ldxa_data_vld_w2]
  port :spu_lsu_ldxa_illgl_va_w2 => [:dctl, :spu_lsu_ldxa_illgl_va_w2]
  port :spu_lsu_ldxa_tid_w2 => [:dctl, :spu_lsu_ldxa_tid_w2]
  port :spu_lsu_stxa_ack_tid => [:dctl, :spu_lsu_stxa_ack_tid]
  port :spu_lsu_stxa_ack => [:dctl, :spu_lsu_stxa_ack]
  port :spu_lsu_unc_error_w2 => [:dctl, :spu_lsu_unc_error_w2]
  port :spu_lsu_int_w2 => [:dctl, :spu_lsu_int_w2]
  port :tlu_lsu_stxa_ack => [:dctl, :tlu_lsu_stxa_ack]
  port :tlu_lsu_stxa_ack_tid => [:dctl, :tlu_lsu_stxa_ack_tid]
  port :tlb_rd_tte_data_ie_buf => [:dctl, :lsu_tlb_invert_endian_g]
  port :lmq0_ncache_ld => [:dctl, :lmq0_ncache_ld]
  port :lmq1_ncache_ld => [:dctl, :lmq1_ncache_ld]
  port :lmq2_ncache_ld => [:dctl, :lmq2_ncache_ld]
  port :lmq3_ncache_ld => [:dctl, :lmq3_ncache_ld]
  port :ifu_tlu_mb_inst_e => [:dctl, :ifu_tlu_mb_inst_e]
  port :ifu_tlu_flsh_inst_e => [:dctl, :ifu_tlu_flsh_inst_e]
  port :lsu_stb_empty => [:dctl, :lsu_stb_empty]
  port :tlu_dtlb_tag_rd_g => [:dctl, :tlu_dtlb_tag_rd_g]
  port :tlu_dtlb_data_rd_g => [:dctl, :tlu_dtlb_data_rd_g]
  port :tlu_dtlb_dmp_vld_g => [:dctl, :tlu_dtlb_dmp_vld_g]
  port :tlu_dtlb_dmp_all_g => [:dctl, :tlu_dtlb_dmp_all_g]
  port :tlu_dtlb_rw_index_vld_g => [:dctl, :tlu_dtlb_rw_index_vld_g]
  port :tlu_dtlb_invalidate_all_g => [:dctl, :tlu_dtlb_invalidate_all_g]
  port :lsu_st_wr_dcache => [:dctl, :lsu_st_wr_dcache]
  port :tlu_lsu_asi_update_m => [:dctl, :tlu_lsu_asi_update_m]
  port :tlu_lsu_tid_m => [:dctl, :tlu_lsu_tid_m]
  port :lsu_rd_dtag_parity_g => [:dctl, :lsu_rd_dtag_parity_g]
  port :dcache_rparity_err_wb => [:dctl, :dcache_rparity_err_wb]
  port :lsu_diagnstc_wr_data_b0 => [:dctl, :lsu_diagnstc_wr_data_b0]
  port :lsu_byp_ldd_oddrd_m => [:dctl, :lsu_byp_ldd_oddrd_m]
  port :tlu_lsu_redmode => [:dctl, :tlu_lsu_redmode]
  port :tlu_lsu_redmode_rst_d1 => [:dctl, :tlu_lsu_redmode_rst_d1]
  port :dva_vld_m => [:dctl, :dva_vld_m]
  port :dfq_tid => [:dctl, :lsu_dfill_tid_e]
  port :ifu_lsu_asi_ack => [:dctl, :ifu_lsu_asi_ack]
  port :lsu_intrpt_cmplt => [:dctl, :lsu_intrpt_cmplt]
  port :dctl_lsu_iobrdge_tap_rq_type_b8 => [:dctl, :lsu_iobrdge_tap_rq_type_b8]
  port :dctl_lsu_iobrdge_tap_rq_type_b6_b3 => [:dctl, :lsu_iobrdge_tap_rq_type_b6_b3]
  port :dctl_lsu_iobrdge_tap_rq_type_b1_b0 => [:dctl, :lsu_iobrdge_tap_rq_type_b1_b0]
  port :lsu_iobrdge_fwd_pkt_vld => [:dctl, :lsu_iobrdge_fwd_pkt_vld]
  port :lsu_cpx_ld_dtag_perror_e => [:dctl, :lsu_cpx_ld_dtag_perror_e]
  port :lsu_cpx_ld_dcache_perror_e => [:dctl, :lsu_cpx_ld_dcache_perror_e]
  port :lsu_cpx_pkt_ld_err => [:dctl, :lsu_cpx_pkt_ld_err]
  port :ifu_lsu_nceen => [:dctl, :ifu_lsu_nceen]
  port :tlu_lsu_ldxa_async_data_vld => [:dctl, :tlu_lsu_ldxa_async_data_vld]
  port :tlu_lsu_hpv_priv => [:dctl, :tlu_lsu_hpv_priv]
  port :tlu_lsu_hpstate_en => [:dctl, :tlu_lsu_hpstate_en]
  port :ifu_lsu_memref_d => [:dctl, :ifu_lsu_memref_d]
  port :ifu_lsu_pref_inst_e => [:dctl, :ifu_lsu_pref_inst_e]
  port :lsu_pref_pcx_req => [:dctl, :lsu_pref_pcx_req]
  port :lsu_cpx_pkt_prefetch2 => [:dctl, :lsu_cpx_pkt_prefetch2]
  port :lsu_ld_pcx_rq_sel_d2 => [:dctl, :lsu_ld_pcx_rq_sel_d2]
  port :lsu_pcx_req_squash_d1 => [:dctl, :lsu_pcx_req_squash_d1]
  port :lsu_bld_helper_cmplt_m => [:dctl, :lsu_bld_helper_cmplt_m]
  port :lsu_bld_cnt_m => [:dctl, :lsu_bld_cnt_m]
  port :lsu_bld_reset => [:dctl, :lsu_bld_reset]
  port :ffu_lsu_blk_st_e => [:dctl, :ffu_lsu_blk_st_e]
  port :lsu_stb_rmo_st_issue => [:dctl, :lsu_stb_rmo_st_issue]
  port :lsu_cpx_rmo_st_ack => [:dctl, :lsu_cpx_rmo_st_ack]
  port :lsu_dfq_flsh_cmplt => [:dctl, :lsu_dfq_flsh_cmplt]
  port :stb_cam_hit_bf1 => [:dctl, :stb_cam_hit]
  port :ifu_tlu_flush_m => [:dctl, :ifu_tlu_flush_m]
  port :ctu_sscan_tid => [:dctl, :ctu_sscan_tid]
  port :tte_data_perror_unc => [:dctl, :tte_data_perror_unc]
  port :asi_tte_data_perror => [:dctl, :asi_tte_data_perror]
  port :asi_tte_tag_perror => [:dctl, :asi_tte_tag_perror]
  port :tlu_dtlb_rw_index_g => [:dctl, :tlu_dtlb_rw_index_g]
  port :lsu_local_early_flush_g => [:dctl, :lsu_local_early_flush_g]
  port :lsu_dfq_vld => [:dctl, :lsu_dfq_vld]
  port :gdbginit_l => [:dctl, :gdbginit_l]
  port :dc_direct_map => [:dctl, :dc_direct_map]
  port :asi_d => [:dctl, :asi_d]
  port :lsu_dctl_asi_state_m => [:dctl, :lsu_dctl_asi_state_m]
  port :lsu_ldst_va_g => [:dctl, :lsu_ldst_va_g]
  port :dctl_lsu_ifu_err_addr_b39 => [:dctl, :lsu_ifu_err_addr_b39]
  port :lsu_dp_ctl_reg0 => [:dctl, :lsu_dp_ctl_reg0]
  port :lsu_dp_ctl_reg1 => [:dctl, :lsu_dp_ctl_reg1]
  port :lsu_dp_ctl_reg2 => [:dctl, :lsu_dp_ctl_reg2]
  port :lsu_dp_ctl_reg3 => [:dctl, :lsu_dp_ctl_reg3]
  port :ldd_in_dfq_out => [:dctl, :ldd_in_dfq_out]
  port :dcache_iob_addr_e => [:dctl, :dcache_iob_addr_e]
  port :mbist_dcache_index => [:dctl, :mbist_dcache_index]
  port :mbist_dcache_word => [:dctl, :mbist_dcache_word]
  port :lsu_diagnstc_wr_addr_e => [:dctl, :lsu_diagnstc_wr_addr_e]
  port :st_dcfill_addr => [:dctl, :st_dcfill_addr]
  port :lsu_dfq_ld_vld => [:dctl, :lsu_dfq_ld_vld]
  port :lsu_dfq_st_vld => [:dctl, :lsu_dfq_st_vld]
  port :lmq0_ldd_vld => [:dctl, :lmq0_ldd_vld]
  port :lmq1_ldd_vld => [:dctl, :lmq1_ldd_vld]
  port :lmq2_ldd_vld => [:dctl, :lmq2_ldd_vld]
  port :lmq3_ldd_vld => [:dctl, :lmq3_ldd_vld]
  port :lsu_dfq_byp_tid => [:dctl, :lsu_dfq_byp_tid]
  port :dfq_byp_ff_en => [:dctl, :dfq_byp_ff_en]
  port :lsu_dcache_iob_way_e => [:dctl, :lsu_dcache_iob_way_e]
  port :mbist_dcache_way => [:dctl, :mbist_dcache_way]
  port :lsu_diagnstc_wr_way_e => [:dctl, :lsu_diagnstc_wr_way_e]
  port :lsu_st_way_e => [:dctl, :lsu_st_way_e]
  port :lmq0_pcx_pkt_way => [:dctl, :lmq0_pcx_pkt_way]
  port :lmq1_pcx_pkt_way => [:dctl, :lmq1_pcx_pkt_way]
  port :lmq2_pcx_pkt_way => [:dctl, :lmq2_pcx_pkt_way]
  port :lmq3_pcx_pkt_way => [:dctl, :lmq3_pcx_pkt_way]
  port :lmq0_ld_rq_type => [:dctl, :lmq0_ld_rq_type]
  port :lmq1_ld_rq_type => [:dctl, :lmq1_ld_rq_type]
  port :lmq2_ld_rq_type => [:dctl, :lmq2_ld_rq_type]
  port :lmq3_ld_rq_type => [:dctl, :lmq3_ld_rq_type]
  port :lmq0_pcx_pkt_addr => [:dctl, :lmq0_pcx_pkt_addr]
  port :lmq1_pcx_pkt_addr => [:dctl, :lmq1_pcx_pkt_addr]
  port :lmq2_pcx_pkt_addr => [:dctl, :lmq2_pcx_pkt_addr]
  port :lmq3_pcx_pkt_addr => [:dctl, :lmq3_pcx_pkt_addr]
  port :lsu_ttype_vld_m2_bf1 => [:dctl, :lsu_ttype_vld_m2]
  port :tlu_early_flush_pipe2_w => [:dctl, :tlu_early_flush_pipe2_w]
  port :lsu_st_dcfill_size_e => [:dctl, :lsu_st_dcfill_size_e]
  port :mbist_dcache_write => [:dctl, :mbist_dcache_write]
  port :mbist_dcache_read => [:dctl, :mbist_dcache_read]

  instance :dcdp, LsuDcdp
  port [:dcdp, :so] => :scan0_2
  port [:dcdp, :dcache_rdata_wb_buf] => :dcdp_dcache_rdata_wb_buf
  port [:dcdp, :mbist_dcache_data_in] => :dcdp_mbist_dcache_data_in
  port [:dcdp, :lsu_exu_dfill_data_w2] => :dcdp_lsu_exu_dfill_data_w2
  port [:dcdp, :lsu_ffu_ld_data] => :dcdp_lsu_ffu_ld_data
  port [:dcdp, :stb_rdata_ramc_buf] => :dcdp_stb_rdata_ramc_buf
  port :clk => [:dcdp, :rclk]
  port :scan0_1 => [:dcdp, :si]
  port :se => [:dcdp, :se]
  port :mux_drive_disable => [:dcdp, :rst_tri_en]
  port :dcache_rdata_wb => [:dcdp, :dcache_rdata_wb]
  port :dcache_rparity_wb => [:dcdp, :dcache_rparity_wb]
  port :dcache_rdata_msb_w0_m => [:dcdp, :dcache_rdata_msb_w0_m]
  port :dcache_rdata_msb_w1_m => [:dcdp, :dcache_rdata_msb_w1_m]
  port :dcache_rdata_msb_w2_m => [:dcdp, :dcache_rdata_msb_w2_m]
  port :dcache_rdata_msb_w3_m => [:dcdp, :dcache_rdata_msb_w3_m]
  port :lsu_bist_rsel_way_e => [:dcdp, :lsu_bist_rsel_way_e]
  port :dcache_alt_mx_sel_e_bf => [:dcdp, :dcache_alt_mx_sel_e]
  port :cache_way_hit_buf2 => [:dcdp, :cache_way_hit_buf2]
  port :morphed_addr_m => [:dcdp, :morphed_addr_m]
  port :signed_ldst_byte_m => [:dcdp, :signed_ldst_byte_m]
  port :signed_ldst_hw_m => [:dcdp, :signed_ldst_hw_m]
  port :signed_ldst_w_m => [:dcdp, :signed_ldst_w_m]
  port :merge7_sel_byte0_m => [:dcdp, :merge7_sel_byte0_m]
  port :merge7_sel_byte7_m => [:dcdp, :merge7_sel_byte7_m]
  port :merge6_sel_byte1_m => [:dcdp, :merge6_sel_byte1_m]
  port :merge6_sel_byte6_m => [:dcdp, :merge6_sel_byte6_m]
  port :merge5_sel_byte2_m => [:dcdp, :merge5_sel_byte2_m]
  port :merge5_sel_byte5_m => [:dcdp, :merge5_sel_byte5_m]
  port :merge4_sel_byte3_m => [:dcdp, :merge4_sel_byte3_m]
  port :merge4_sel_byte4_m => [:dcdp, :merge4_sel_byte4_m]
  port :merge3_sel_byte0_m => [:dcdp, :merge3_sel_byte0_m]
  port :merge3_sel_byte3_m => [:dcdp, :merge3_sel_byte3_m]
  port :merge3_sel_byte4_m => [:dcdp, :merge3_sel_byte4_m]
  port :merge3_sel_byte7_default_m => [:dcdp, :merge3_sel_byte7_default_m]
  port :merge3_sel_byte_m => [:dcdp, :merge3_sel_byte_m]
  port :merge2_sel_byte1_m => [:dcdp, :merge2_sel_byte1_m]
  port :merge2_sel_byte2_m => [:dcdp, :merge2_sel_byte2_m]
  port :merge2_sel_byte5_m => [:dcdp, :merge2_sel_byte5_m]
  port :merge2_sel_byte6_default_m => [:dcdp, :merge2_sel_byte6_default_m]
  port :merge2_sel_byte_m => [:dcdp, :merge2_sel_byte_m]
  port :merge0_sel_byte0_m => [:dcdp, :merge0_sel_byte0_m]
  port :merge0_sel_byte1_m => [:dcdp, :merge0_sel_byte1_m]
  port :merge0_sel_byte2_m => [:dcdp, :merge0_sel_byte2_m]
  port :merge0_sel_byte3_default_m => [:dcdp, :merge0_sel_byte3_default_m]
  port :merge0_sel_byte4_m => [:dcdp, :merge0_sel_byte4_m]
  port :merge0_sel_byte5_m => [:dcdp, :merge0_sel_byte5_m]
  port :merge0_sel_byte6_m => [:dcdp, :merge0_sel_byte6_m]
  port :merge0_sel_byte7_default_m => [:dcdp, :merge0_sel_byte7_default_m]
  port :merge1_sel_byte0_m => [:dcdp, :merge1_sel_byte0_m]
  port :merge1_sel_byte1_m => [:dcdp, :merge1_sel_byte1_m]
  port :merge1_sel_byte2_m => [:dcdp, :merge1_sel_byte2_m]
  port :merge1_sel_byte3_default_m => [:dcdp, :merge1_sel_byte3_default_m]
  port :merge1_sel_byte4_m => [:dcdp, :merge1_sel_byte4_m]
  port :merge1_sel_byte5_m => [:dcdp, :merge1_sel_byte5_m]
  port :merge1_sel_byte6_m => [:dcdp, :merge1_sel_byte6_m]
  port :merge1_sel_byte7_default_m => [:dcdp, :merge1_sel_byte7_default_m]
  port :merge0_sel_byte_1h_m => [:dcdp, :merge0_sel_byte_1h_m]
  port :merge1_sel_byte_1h_m => [:dcdp, :merge1_sel_byte_1h_m]
  port :merge1_sel_byte_2h_m => [:dcdp, :merge1_sel_byte_2h_m]
  port :dcdp_stb_rdata_ramc => [:dcdp, :stb_rdata_ramc]

  instance :dtlb, BwRTlb
  port [:dtlb, :tlb_rd_tte_tag] => :dtlb_tlb_rd_tte_tag
  port [:dtlb, :tlb_rd_tte_data] => :dtlb_tlb_rd_tte_data
  port [:dtlb, :tlb_pgnum] => :dtlb_tlb_pgnum
  port [:dtlb, :tlb_pgnum_crit] => :dtlb_tlb_pgnum_crit
  port [:dtlb, :tlb_cam_hit] => :tlb_cam_hit
  port [:dtlb, :cache_way_hit] => :dtlb_cache_way_hit
  port [:dtlb, :cache_hit] => :cache_hit
  port [:dtlb, :so] => :short_scan0_4
  port :tlb_ldst_cam_vld => [:dtlb, :tlb_cam_vld]
  port :dtlb_tlb_cam_key => [:dtlb, :tlb_cam_key]
  port :lsu_dtlb_cam_pid_e => [:dtlb, :tlb_cam_pid]
  port :tlu_idtlb_dmp_key_g => [:dtlb, :tlb_demap_key]
  port :lsu_dtlb_addr_mask_l_e => [:dtlb, :tlb_addr_mask_l]
  port :tlb_ctxt => [:dtlb, :tlb_ctxt]
  port :lsu_dtlb_wr_vld_e => [:dtlb, :tlb_wr_vld]
  port :tlu_dtlb_tte_tag_w2 => [:dtlb, :tlb_wr_tte_tag]
  port :tlu_dtlb_tte_data_w2 => [:dtlb, :tlb_wr_tte_data]
  port :lsu_dtlb_tag_rd_e => [:dtlb, :tlb_rd_tag_vld]
  port :lsu_dtlb_data_rd_e => [:dtlb, :tlb_rd_data_vld]
  port :tlu_dtlb_rw_index_g => [:dtlb, :tlb_rw_index]
  port :lsu_dtlb_rwindex_vld_e => [:dtlb, :tlb_rw_index_vld]
  port :lsu_dtlb_dmp_vld_e => [:dtlb, :tlb_demap]
  port :tlu_dtlb_dmp_actxt_g => [:dtlb, :tlb_demap_auto]
  port :lsu_dtlb_dmp_all_e => [:dtlb, :tlb_demap_all]
  port :dtlb_cache_ptag_w0 => [:dtlb, :cache_ptag_w0]
  port :dtlb_cache_ptag_w1 => [:dtlb, :cache_ptag_w1]
  port :dtlb_cache_ptag_w2 => [:dtlb, :cache_ptag_w2]
  port :dtlb_cache_ptag_w3 => [:dtlb, :cache_ptag_w3]
  port :dva_vld_m => [:dtlb, :cache_set_vld]
  port :dtlb_tlb_bypass_va => [:dtlb, :tlb_bypass_va]
  port :lsu_dtlb_bypass_e => [:dtlb, :tlb_bypass]
  port :se => [:dtlb, :se]
  port :short_scan0_3 => [:dtlb, :si]
  port :sehold => [:dtlb, :hold]
  port :lsu_dtlb_mrgn => [:dtlb, :adj]
  port :arst_l => [:dtlb, :arst_l]
  port :lsu_dtlb_invalid_all_l_m => [:dtlb, :rst_soft_l]
  port :clk => [:dtlb, :rclk]
  port :mem_write_disable => [:dtlb, :rst_tri_en]

  instance :stb_rwctl, LsuStbRwctl
  port [:stb_rwctl, :so] => :short_scan1_4
  port [:stb_rwctl, :lsu_stbctl_flush_pipe_w] => :lsu_stbctl_flush_pipe_w
  port [:stb_rwctl, :stb_cam_wr_no_ivld_m] => :stb_cam_wr_no_ivld_m
  port [:stb_rwctl, :ld_rawp_st_ced_w2] => :ld_rawp_st_ced_w2
  port [:stb_rwctl, :stb_data_wr_ptr] => :stb_rwctl_stb_data_wr_ptr
  port [:stb_rwctl, :stb_data_wptr_vld] => :stb_data_wptr_vld
  port [:stb_rwctl, :stb_data_rd_ptr] => :stb_rwctl_stb_data_rd_ptr
  port [:stb_rwctl, :stb_data_rptr_vld] => :stb_data_rptr_vld
  port [:stb_rwctl, :stb_wdata_ramd_b75_b64] => :stb_rwctl_stb_wdata_ramd_b75_b64
  port [:stb_rwctl, :stb_cam_cm_tid] => :stb_rwctl_stb_cam_cm_tid
  port [:stb_rwctl, :stb_ldst_byte_msk] => :stb_rwctl_stb_ldst_byte_msk
  port [:stb_rwctl, :stb_ldst_byte_msk_min] => :stb_rwctl_stb_ldst_byte_msk_min
  port [:stb_rwctl, :stb_cam_rw_ptr] => :stb_rwctl_stb_cam_rw_ptr
  port [:stb_rwctl, :stb_cam_wptr_vld] => :stb_cam_wptr_vld
  port [:stb_rwctl, :stb_cam_rptr_vld] => :stb_cam_rptr_vld
  port [:stb_rwctl, :lsu_st_sz_bhww_m] => :lsu_st_sz_bhww_m
  port [:stb_rwctl, :lsu_st_sz_dw_m] => :lsu_st_sz_dw_m
  port [:stb_rwctl, :lsu_st_sz_bhw_m] => :lsu_st_sz_bhw_m
  port [:stb_rwctl, :lsu_st_sz_wdw_m] => :lsu_st_sz_wdw_m
  port [:stb_rwctl, :lsu_st_sz_b_m] => :lsu_st_sz_b_m
  port [:stb_rwctl, :lsu_st_sz_w_m] => :lsu_st_sz_w_m
  port [:stb_rwctl, :lsu_st_sz_hw_m] => :lsu_st_sz_hw_m
  port [:stb_rwctl, :lsu_st_sz_hww_m] => :lsu_st_sz_hww_m
  port [:stb_rwctl, :ld_rawp_st_ackid_w2] => :stb_rwctl_ld_rawp_st_ackid_w2
  port [:stb_rwctl, :stb_flush_st_g] => :stb_rwctl_stb_flush_st_g
  port [:stb_rwctl, :stb_cam_wvld_m] => :stb_rwctl_stb_cam_wvld_m
  port [:stb_rwctl, :lsu_st_rq_type_m] => :stb_rwctl_lsu_st_rq_type_m
  port [:stb_rwctl, :lsu_stb_data_early_sel_e] => :stb_rwctl_lsu_stb_data_early_sel_e
  port [:stb_rwctl, :lsu_stb_data_final_sel_m] => :lsu_stb_data_final_sel_m
  port [:stb_rwctl, :lsu_ldquad_inst_m] => :lsu_ldquad_inst_m
  port [:stb_rwctl, :stb_thrd_en_g] => :stb_rwctl_stb_thrd_en_g
  port [:stb_rwctl, :flsh_inst_m] => :flsh_inst_m
  port [:stb_rwctl, :lsu_stb_va_m] => :stb_rwctl_lsu_stb_va_m
  port [:stb_rwctl, :lsu_stb_empty_buf] => :stb_rwctl_lsu_stb_empty_buf
  port [:stb_rwctl, :lsu_spu_stb_empty] => :stb_rwctl_lsu_spu_stb_empty
  port [:stb_rwctl, :ifu_tlu_inst_vld_m_bf1] => :ifu_tlu_inst_vld_m_bf1
  port [:stb_rwctl, :ifu_tlu_inst_vld_m_bf2] => :ifu_tlu_inst_vld_m_bf2
  port [:stb_rwctl, :lsu_ifu_stbcnt0] => :stb_rwctl_lsu_ifu_stbcnt0
  port [:stb_rwctl, :lsu_ifu_stbcnt1] => :stb_rwctl_lsu_ifu_stbcnt1
  port [:stb_rwctl, :lsu_ifu_stbcnt2] => :stb_rwctl_lsu_ifu_stbcnt2
  port [:stb_rwctl, :lsu_ifu_stbcnt3] => :stb_rwctl_lsu_ifu_stbcnt3
  port [:stb_rwctl, :lsu_ffu_stb_full0] => :lsu_ffu_stb_full0
  port [:stb_rwctl, :lsu_ffu_stb_full1] => :lsu_ffu_stb_full1
  port [:stb_rwctl, :lsu_ffu_stb_full2] => :lsu_ffu_stb_full2
  port [:stb_rwctl, :lsu_ffu_stb_full3] => :lsu_ffu_stb_full3
  port :clk => [:stb_rwctl, :rclk]
  port :mux_drive_disable => [:stb_rwctl, :rst_tri_en]
  port :short_scan1_3 => [:stb_rwctl, :si]
  port :se => [:stb_rwctl, :se]
  port :ifu_lsu_ld_inst_e => [:stb_rwctl, :ld_inst_vld_e]
  port :ifu_lsu_ldst_size_e => [:stb_rwctl, :ldst_sz_e]
  port :ifu_lsu_st_inst_e => [:stb_rwctl, :st_inst_vld_e]
  port :stb_pcx_rptr0 => [:stb_rwctl, :stb_pcx_rptr0]
  port :stb_wrptr0 => [:stb_rwctl, :stb_wrptr0]
  port :stb_pcx_rptr1 => [:stb_rwctl, :stb_pcx_rptr1]
  port :stb_wrptr1 => [:stb_rwctl, :stb_wrptr1]
  port :stb_pcx_rptr2 => [:stb_rwctl, :stb_pcx_rptr2]
  port :stb_wrptr2 => [:stb_rwctl, :stb_wrptr2]
  port :stb_pcx_rptr3 => [:stb_rwctl, :stb_pcx_rptr3]
  port :stb_wrptr3 => [:stb_rwctl, :stb_wrptr3]
  port :stb_cam_hit_ptr => [:stb_rwctl, :stb_cam_hit_ptr]
  port :stb_cam_hit_bf1 => [:stb_rwctl, :stb_cam_hit]
  port :stb_rwctl_lsu_ldst_va_m => [:stb_rwctl, :lsu_ldst_va_m]
  port :sta_internal_m => [:stb_rwctl, :sta_internal_m]
  port :ifu_tlu_thrid_e => [:stb_rwctl, :ifu_tlu_thrid_e]
  port :tlu_exu_early_flush_pipe_w => [:stb_rwctl, :tlu_exu_early_flush_pipe_w]
  port :lsu_ttype_vld_m2 => [:stb_rwctl, :lsu_ttype_vld_m2]
  port :ifu_lsu_flush_w => [:stb_rwctl, :ifu_lsu_flush_w]
  port :lsu_defr_trp_taken_g => [:stb_rwctl, :lsu_defr_trp_taken_g]
  port :ifu_lsu_casa_e => [:stb_rwctl, :ifu_lsu_casa_e]
  port :ifu_lsu_ldstub_e => [:stb_rwctl, :ifu_lsu_ldstub_e]
  port :ifu_lsu_swap_e => [:stb_rwctl, :ifu_lsu_swap_e]
  port :ifu_lsu_ldst_dbl_e => [:stb_rwctl, :ifu_lsu_ldst_dbl_e]
  port :stb_state_ced0 => [:stb_rwctl, :stb_state_ced0]
  port :stb_state_ced1 => [:stb_rwctl, :stb_state_ced1]
  port :stb_state_ced2 => [:stb_rwctl, :stb_state_ced2]
  port :stb_state_ced3 => [:stb_rwctl, :stb_state_ced3]
  port :stb_ld_full_raw => [:stb_rwctl, :stb_ld_full_raw]
  port :stb_ld_partial_raw => [:stb_rwctl, :stb_ld_partial_raw]
  port :stb_wrptr0_prev => [:stb_rwctl, :stb_wrptr0_prev]
  port :stb_wrptr1_prev => [:stb_rwctl, :stb_wrptr1_prev]
  port :stb_wrptr2_prev => [:stb_rwctl, :stb_wrptr2_prev]
  port :stb_wrptr3_prev => [:stb_rwctl, :stb_wrptr3_prev]
  port :ifu_lsu_alt_space_e => [:stb_rwctl, :ifu_lsu_alt_space_e]
  port :ifu_lsu_ldst_fp_e => [:stb_rwctl, :ifu_lsu_ldst_fp_e]
  port :lsu_quad_asi_e => [:stb_rwctl, :lsu_quad_asi_e]
  port :lsu_st_rmo_m => [:stb_rwctl, :lsu_st_rmo_m]
  port :lsu_bst_in_pipe_m => [:stb_rwctl, :lsu_bst_in_pipe_m]
  port :ffu_lsu_kill_fst_w => [:stb_rwctl, :ffu_lsu_kill_fst_w]
  port :ffu_lsu_blk_st_e => [:stb_rwctl, :ffu_lsu_blk_st_e]
  port :stb_rwctl_ffu_lsu_blk_st_tid_m => [:stb_rwctl, :ffu_lsu_blk_st_tid_m]
  port :ffu_lsu_blk_st_va_e => [:stb_rwctl, :ffu_lsu_blk_st_va_e]
  port :lsu_snap_blk_st_m => [:stb_rwctl, :lsu_snap_blk_st_m]
  port :stb_rwctl_tlb_pgnum_b39_g => [:stb_rwctl, :tlb_pgnum_b39_g]
  port :lsu_stb_empty => [:stb_rwctl, :lsu_stb_empty]
  port :ifu_tlu_flsh_inst_e => [:stb_rwctl, :ifu_tlu_flsh_inst_e]
  port :stb_cam_mhit => [:stb_rwctl, :stb_cam_mhit]
  port :ifu_tlu_inst_vld_m => [:stb_rwctl, :ifu_tlu_inst_vld_m]
  port :lsu_st_pcx_rq_pick => [:stb_rwctl, :lsu_st_pcx_rq_pick]
  port :lsu_st_pcx_rq_vld => [:stb_rwctl, :lsu_st_pcx_rq_vld]
  port :stb_rwctl_stb_rdata_ramc_b8t0 => [:stb_rwctl, :stb_rdata_ramc_b8t0]
  port :lsu_stbcnt0 => [:stb_rwctl, :lsu_stbcnt0]
  port :lsu_stbcnt1 => [:stb_rwctl, :lsu_stbcnt1]
  port :lsu_stbcnt2 => [:stb_rwctl, :lsu_stbcnt2]
  port :lsu_stbcnt3 => [:stb_rwctl, :lsu_stbcnt3]

  instance :stb_rwdp, LsuStbRwdp
  port [:stb_rwdp, :so] => :so0
  port [:stb_rwdp, :stb_rdata_ramd_buf] => :stb_rwdp_stb_rdata_ramd_buf
  port [:stb_rwdp, :stb_rdata_ramd_b74_buf] => :stb_rdata_ramd_b74_buf
  port [:stb_rwdp, :lsu_stb_st_data_g] => :stb_rwdp_lsu_stb_st_data_g
  port :clk => [:stb_rwdp, :rclk]
  port :scan0_2 => [:stb_rwdp, :si]
  port :se => [:stb_rwdp, :se]
  port :mux_drive_disable => [:stb_rwdp, :rst_tri_en]
  port :exu_lsu_rs3_data_e => [:stb_rwdp, :exu_lsu_rs3_data_e]
  port :lsu_stb_data_early_sel_e => [:stb_rwdp, :lsu_stb_data_early_sel_e]
  port :lsu_stb_data_final_sel_m => [:stb_rwdp, :lsu_stb_data_final_sel_m]
  port :exu_lsu_rs2_data_e => [:stb_rwdp, :exu_lsu_rs2_data_e]
  port :lsu_st_sz_bhww_m => [:stb_rwdp, :lsu_st_sz_bhww_m]
  port :lsu_st_sz_dw_m => [:stb_rwdp, :lsu_st_sz_dw_m]
  port :lsu_st_sz_bhw_m => [:stb_rwdp, :lsu_st_sz_bhw_m]
  port :lsu_st_sz_wdw_m => [:stb_rwdp, :lsu_st_sz_wdw_m]
  port :lsu_st_sz_b_m => [:stb_rwdp, :lsu_st_sz_b_m]
  port :lsu_st_sz_w_m => [:stb_rwdp, :lsu_st_sz_w_m]
  port :lsu_st_sz_hw_m => [:stb_rwdp, :lsu_st_sz_hw_m]
  port :lsu_st_sz_hww_m => [:stb_rwdp, :lsu_st_sz_hww_m]
  port :stb_rwdp_ffu_lsu_data => [:stb_rwdp, :ffu_lsu_data]
  port :lsu_st_hw_le_g => [:stb_rwdp, :lsu_st_hw_le_g]
  port :lsu_st_w_or_dbl_le_g => [:stb_rwdp, :lsu_st_w_or_dbl_le_g]
  port :lsu_st_x_le_g => [:stb_rwdp, :lsu_st_x_le_g]
  port :lsu_swap_sel_default_g => [:stb_rwdp, :lsu_swap_sel_default_g]
  port :lsu_swap_sel_default_byte_7_2_g => [:stb_rwdp, :lsu_swap_sel_default_byte_7_2_g]
  port :stb_rwdp_stb_rdata_ramd => [:stb_rwdp, :stb_rdata_ramd]
  port :stb_rwdp_stb_rdata_ramd_b74 => [:stb_rwdp, :stb_rdata_ramd_b74]

  instance :stb_cam, BwRScm
  port [:stb_cam, :stb_rdata_ramc] => :stb_cam_stb_rdata_ramc
  port [:stb_cam, :stb_ld_full_raw] => :stb_cam_stb_ld_full_raw
  port [:stb_cam, :stb_ld_partial_raw] => :stb_cam_stb_ld_partial_raw
  port [:stb_cam, :stb_cam_hit_ptr] => :stb_cam_stb_cam_hit_ptr
  port [:stb_cam, :stb_cam_hit] => :stb_cam_hit
  port [:stb_cam, :stb_cam_mhit] => :stb_cam_mhit
  port :tlb_pgnum_crit => [:stb_cam, :stb_cam_data]
  port :lsu_blkst_pgnum_m => [:stb_cam, :stb_alt_wr_data]
  port :stb_cam_stb_camwr_data => [:stb_cam, :stb_camwr_data]
  port :lsu_blk_st_m => [:stb_cam, :stb_alt_wsel]
  port :stb_cam_vld => [:stb_cam, :stb_cam_vld]
  port :stb_cam_cm_tid => [:stb_cam, :stb_cam_cm_tid]
  port :stb_cam_sqsh_msk => [:stb_cam, :stb_cam_sqsh_msk]
  port :stb_cam_stb_cam_rw_ptr => [:stb_cam, :stb_cam_rw_ptr]
  port :stb_cam_wptr_vld => [:stb_cam, :stb_cam_wptr_vld]
  port :stb_cam_rptr_vld => [:stb_cam, :stb_cam_rptr_vld]
  port :stb_cam_stb_cam_rw_tid => [:stb_cam, :stb_cam_rw_tid]
  port :lsu_ldquad_inst_m => [:stb_cam, :stb_quad_ld_cam]
  port :clk => [:stb_cam, :rclk]
  port :mem_write_disable => [:stb_cam, :rst_tri_en]

  instance :stb_data, BwRRf32x80
  port [:stb_data, :dout] => :stb_data_dout
  port [:stb_data, :so] => :short_scan0_5
  port :stb_data_rptr_vld => [:stb_data, :rd_en]
  port :stb_data_rd_ptr => [:stb_data, :rd_adr]
  port :stb_data_wptr_vld => [:stb_data, :wr_en]
  port :stb_data_nib_wr_en => [:stb_data, :nib_wr_en]
  port :stb_data_wr_ptr => [:stb_data, :wr_adr]
  port :stb_data_din => [:stb_data, :din]
  port :short_scan0_4 => [:stb_data, :si]
  port :se => [:stb_data, :se]
  port :sehold => [:stb_data, :sehold]
  port :clk => [:stb_data, :rclk]
  port :mem_write_disable => [:stb_data, :rst_tri_en]
  port :arst_l => [:stb_data, :reset_l]

  instance :stb_ctl0, LsuStbCtl
  port [:stb_ctl0, :so] => :short_scan0_6
  port [:stb_ctl0, :stb_clk_en_l] => :stb_ctl0_stb_clk_en_l
  port [:stb_ctl0, :stb_crnt_ack_id] => :stb_ctl0_stb_crnt_ack_id
  port [:stb_ctl0, :lsu_stb_empty] => :stb_ctl0_lsu_stb_empty
  port [:stb_ctl0, :stb_l2bnk_addr] => :stb_ctl0_stb_l2bnk_addr
  port [:stb_ctl0, :stb_atm_rq_type] => :stb_ctl0_stb_atm_rq_type
  port [:stb_ctl0, :stb_wrptr] => :stb_ctl0_stb_wrptr
  port [:stb_ctl0, :stb_rd_for_pcx] => :stb_ctl0_stb_rd_for_pcx
  port [:stb_ctl0, :stb_pcx_rptr] => :stb_ctl0_stb_pcx_rptr
  port [:stb_ctl0, :stb_wrptr_prev] => :stb_ctl0_stb_wrptr_prev
  port [:stb_ctl0, :stb_state_ced_mod] => :stb_ctl0_stb_state_ced_mod
  port [:stb_ctl0, :stb_state_vld_out] => :stb_ctl0_stb_state_vld_out
  port [:stb_ctl0, :lsu_stbcnt] => :stb_ctl0_lsu_stbcnt
  port [:stb_ctl0, :stb_rmo_st_issue] => :stb_ctl0_stb_rmo_st_issue
  port [:stb_ctl0, :stb_full] => :stb_ctl0_stb_full
  port [:stb_ctl0, :st_pcx_rq_kill_w2] => :stb_ctl0_st_pcx_rq_kill_w2
  port :clk => [:stb_ctl0, :rclk]
  port :grst_l => [:stb_ctl0, :grst_l]
  port :arst_l => [:stb_ctl0, :arst_l]
  port :short_scan0_5 => [:stb_ctl0, :si]
  port :se => [:stb_ctl0, :se]
  port :stb_ctl0_thrd_en_g => [:stb_ctl0, :thrd_en_g]
  port :cpx_st_ack_tid0 => [:stb_ctl0, :cpx_st_ack_tid]
  port :stb_ctl0_pcx_rq_for_stb => [:stb_ctl0, :pcx_rq_for_stb]
  port :stb_ctl0_st_ack_dq_stb => [:stb_ctl0, :st_ack_dq_stb]
  port :stb_ctl0_stb_flush_st_g => [:stb_ctl0, :stb_flush_st_g]
  port :stb_ctl0_stb_cam_wvld_m => [:stb_ctl0, :stb_cam_wvld_m]
  port :lsu_blk_st_m => [:stb_ctl0, :lsu_blk_st_m]
  port :tlb_pgnum_buf2 => [:stb_ctl0, :tlb_pgnum_g]
  port :lsu_pcx_req_squash0 => [:stb_ctl0, :pcx_req_squash]
  port :stb_ctl0_flshinst_rst => [:stb_ctl0, :flshinst_rst]
  port :lsu_stbctl_flush_pipe_w => [:stb_ctl0, :lsu_stbctl_flush_pipe_w]
  port :flsh_inst_m => [:stb_ctl0, :flsh_inst_m]
  port :stb0_state_si_0 => [:stb_ctl0, :stb_state_si_0]
  port :stb0_state_si_1 => [:stb_ctl0, :stb_state_si_1]
  port :stb0_state_si_2 => [:stb_ctl0, :stb_state_si_2]
  port :stb0_state_si_3 => [:stb_ctl0, :stb_state_si_3]
  port :stb0_state_si_4 => [:stb_ctl0, :stb_state_si_4]
  port :stb0_state_si_5 => [:stb_ctl0, :stb_state_si_5]
  port :stb0_state_si_6 => [:stb_ctl0, :stb_state_si_6]
  port :stb0_state_si_7 => [:stb_ctl0, :stb_state_si_7]
  port :stb0_state_rtype_0 => [:stb_ctl0, :stb_state_rtype_0]
  port :stb0_state_rtype_1 => [:stb_ctl0, :stb_state_rtype_1]
  port :stb0_state_rtype_2 => [:stb_ctl0, :stb_state_rtype_2]
  port :stb0_state_rtype_3 => [:stb_ctl0, :stb_state_rtype_3]
  port :stb0_state_rtype_4 => [:stb_ctl0, :stb_state_rtype_4]
  port :stb0_state_rtype_5 => [:stb_ctl0, :stb_state_rtype_5]
  port :stb0_state_rtype_6 => [:stb_ctl0, :stb_state_rtype_6]
  port :stb0_state_rtype_7 => [:stb_ctl0, :stb_state_rtype_7]
  port :stb0_state_rmo => [:stb_ctl0, :stb_state_rmo]
  port :lsu_blk_st_m => [:stb_ctl0, :stb_alt_sel]
  port :stb_ctl0_stb_alt_addr => [:stb_ctl0, :stb_alt_addr]
  port :lsu_dtlb_bypass_e => [:stb_ctl0, :lsu_dtlb_bypass_e]
  port :tlb_cam_hit => [:stb_ctl0, :tlb_cam_hit]
  port :stb_ctl0_lsu_outstanding_rmo_st_max => [:stb_ctl0, :lsu_outstanding_rmo_st_max]
  port :stb_ctl0_st_dtlb_perr_g => [:stb_ctl0, :st_dtlb_perr_g]

  instance :stb_ctldp0, LsuStbCtldp
  port [:stb_ctldp0, :so] => :short_scan1_5
  port [:stb_ctldp0, :stb_state_si_0] => :stb_ctldp0_stb_state_si_0
  port [:stb_ctldp0, :stb_state_si_1] => :stb_ctldp0_stb_state_si_1
  port [:stb_ctldp0, :stb_state_si_2] => :stb_ctldp0_stb_state_si_2
  port [:stb_ctldp0, :stb_state_si_3] => :stb_ctldp0_stb_state_si_3
  port [:stb_ctldp0, :stb_state_si_4] => :stb_ctldp0_stb_state_si_4
  port [:stb_ctldp0, :stb_state_si_5] => :stb_ctldp0_stb_state_si_5
  port [:stb_ctldp0, :stb_state_si_6] => :stb_ctldp0_stb_state_si_6
  port [:stb_ctldp0, :stb_state_si_7] => :stb_ctldp0_stb_state_si_7
  port [:stb_ctldp0, :stb_state_rtype_0] => :stb_ctldp0_stb_state_rtype_0
  port [:stb_ctldp0, :stb_state_rtype_1] => :stb_ctldp0_stb_state_rtype_1
  port [:stb_ctldp0, :stb_state_rtype_2] => :stb_ctldp0_stb_state_rtype_2
  port [:stb_ctldp0, :stb_state_rtype_3] => :stb_ctldp0_stb_state_rtype_3
  port [:stb_ctldp0, :stb_state_rtype_4] => :stb_ctldp0_stb_state_rtype_4
  port [:stb_ctldp0, :stb_state_rtype_5] => :stb_ctldp0_stb_state_rtype_5
  port [:stb_ctldp0, :stb_state_rtype_6] => :stb_ctldp0_stb_state_rtype_6
  port [:stb_ctldp0, :stb_state_rtype_7] => :stb_ctldp0_stb_state_rtype_7
  port [:stb_ctldp0, :stb_state_rmo] => :stb_ctldp0_stb_state_rmo
  port :clk => [:stb_ctldp0, :rclk]
  port :short_scan1_4 => [:stb_ctldp0, :si]
  port :se => [:stb_ctldp0, :se]
  port :stb0_clk_en_l => [:stb_ctldp0, :stb_clk_en_l]
  port :stb_ctldp0_lsu_stb_va_m => [:stb_ctldp0, :lsu_stb_va_m]
  port :lsu_st_rq_type_m => [:stb_ctldp0, :lsu_st_rq_type_m]
  port :lsu_st_rmo_m => [:stb_ctldp0, :lsu_st_rmo_m]

  instance :stb_ctl1, LsuStbCtl
  port [:stb_ctl1, :so] => :short_scan1_6
  port [:stb_ctl1, :stb_clk_en_l] => :stb_ctl1_stb_clk_en_l
  port [:stb_ctl1, :stb_crnt_ack_id] => :stb_ctl1_stb_crnt_ack_id
  port [:stb_ctl1, :lsu_stb_empty] => :stb_ctl1_lsu_stb_empty
  port [:stb_ctl1, :stb_l2bnk_addr] => :stb_ctl1_stb_l2bnk_addr
  port [:stb_ctl1, :stb_atm_rq_type] => :stb_ctl1_stb_atm_rq_type
  port [:stb_ctl1, :stb_wrptr] => :stb_ctl1_stb_wrptr
  port [:stb_ctl1, :stb_rd_for_pcx] => :stb_ctl1_stb_rd_for_pcx
  port [:stb_ctl1, :stb_pcx_rptr] => :stb_ctl1_stb_pcx_rptr
  port [:stb_ctl1, :stb_wrptr_prev] => :stb_ctl1_stb_wrptr_prev
  port [:stb_ctl1, :stb_state_ced_mod] => :stb_ctl1_stb_state_ced_mod
  port [:stb_ctl1, :stb_state_vld_out] => :stb_ctl1_stb_state_vld_out
  port [:stb_ctl1, :lsu_stbcnt] => :stb_ctl1_lsu_stbcnt
  port [:stb_ctl1, :stb_rmo_st_issue] => :stb_ctl1_stb_rmo_st_issue
  port [:stb_ctl1, :stb_full] => :stb_ctl1_stb_full
  port [:stb_ctl1, :st_pcx_rq_kill_w2] => :stb_ctl1_st_pcx_rq_kill_w2
  port :clk => [:stb_ctl1, :rclk]
  port :grst_l => [:stb_ctl1, :grst_l]
  port :arst_l => [:stb_ctl1, :arst_l]
  port :short_scan1_5 => [:stb_ctl1, :si]
  port :se => [:stb_ctl1, :se]
  port :stb_ctl1_thrd_en_g => [:stb_ctl1, :thrd_en_g]
  port :cpx_st_ack_tid1 => [:stb_ctl1, :cpx_st_ack_tid]
  port :stb_ctl1_pcx_rq_for_stb => [:stb_ctl1, :pcx_rq_for_stb]
  port :stb_ctl1_st_ack_dq_stb => [:stb_ctl1, :st_ack_dq_stb]
  port :stb_ctl1_stb_flush_st_g => [:stb_ctl1, :stb_flush_st_g]
  port :stb_ctl1_stb_cam_wvld_m => [:stb_ctl1, :stb_cam_wvld_m]
  port :lsu_blk_st_m => [:stb_ctl1, :lsu_blk_st_m]
  port :tlb_pgnum_buf2 => [:stb_ctl1, :tlb_pgnum_g]
  port :lsu_pcx_req_squash1 => [:stb_ctl1, :pcx_req_squash]
  port :stb_ctl1_flshinst_rst => [:stb_ctl1, :flshinst_rst]
  port :lsu_stbctl_flush_pipe_w => [:stb_ctl1, :lsu_stbctl_flush_pipe_w]
  port :flsh_inst_m => [:stb_ctl1, :flsh_inst_m]
  port :stb1_state_si_0 => [:stb_ctl1, :stb_state_si_0]
  port :stb1_state_si_1 => [:stb_ctl1, :stb_state_si_1]
  port :stb1_state_si_2 => [:stb_ctl1, :stb_state_si_2]
  port :stb1_state_si_3 => [:stb_ctl1, :stb_state_si_3]
  port :stb1_state_si_4 => [:stb_ctl1, :stb_state_si_4]
  port :stb1_state_si_5 => [:stb_ctl1, :stb_state_si_5]
  port :stb1_state_si_6 => [:stb_ctl1, :stb_state_si_6]
  port :stb1_state_si_7 => [:stb_ctl1, :stb_state_si_7]
  port :stb1_state_rtype_0 => [:stb_ctl1, :stb_state_rtype_0]
  port :stb1_state_rtype_1 => [:stb_ctl1, :stb_state_rtype_1]
  port :stb1_state_rtype_2 => [:stb_ctl1, :stb_state_rtype_2]
  port :stb1_state_rtype_3 => [:stb_ctl1, :stb_state_rtype_3]
  port :stb1_state_rtype_4 => [:stb_ctl1, :stb_state_rtype_4]
  port :stb1_state_rtype_5 => [:stb_ctl1, :stb_state_rtype_5]
  port :stb1_state_rtype_6 => [:stb_ctl1, :stb_state_rtype_6]
  port :stb1_state_rtype_7 => [:stb_ctl1, :stb_state_rtype_7]
  port :stb1_state_rmo => [:stb_ctl1, :stb_state_rmo]
  port :lsu_blk_st_m => [:stb_ctl1, :stb_alt_sel]
  port :stb_ctl1_stb_alt_addr => [:stb_ctl1, :stb_alt_addr]
  port :lsu_dtlb_bypass_e => [:stb_ctl1, :lsu_dtlb_bypass_e]
  port :tlb_cam_hit => [:stb_ctl1, :tlb_cam_hit]
  port :stb_ctl1_lsu_outstanding_rmo_st_max => [:stb_ctl1, :lsu_outstanding_rmo_st_max]
  port :stb_ctl1_st_dtlb_perr_g => [:stb_ctl1, :st_dtlb_perr_g]

  instance :stb_ctldp1, LsuStbCtldp
  port [:stb_ctldp1, :so] => :short_scan0_7
  port [:stb_ctldp1, :stb_state_si_0] => :stb_ctldp1_stb_state_si_0
  port [:stb_ctldp1, :stb_state_si_1] => :stb_ctldp1_stb_state_si_1
  port [:stb_ctldp1, :stb_state_si_2] => :stb_ctldp1_stb_state_si_2
  port [:stb_ctldp1, :stb_state_si_3] => :stb_ctldp1_stb_state_si_3
  port [:stb_ctldp1, :stb_state_si_4] => :stb_ctldp1_stb_state_si_4
  port [:stb_ctldp1, :stb_state_si_5] => :stb_ctldp1_stb_state_si_5
  port [:stb_ctldp1, :stb_state_si_6] => :stb_ctldp1_stb_state_si_6
  port [:stb_ctldp1, :stb_state_si_7] => :stb_ctldp1_stb_state_si_7
  port [:stb_ctldp1, :stb_state_rtype_0] => :stb_ctldp1_stb_state_rtype_0
  port [:stb_ctldp1, :stb_state_rtype_1] => :stb_ctldp1_stb_state_rtype_1
  port [:stb_ctldp1, :stb_state_rtype_2] => :stb_ctldp1_stb_state_rtype_2
  port [:stb_ctldp1, :stb_state_rtype_3] => :stb_ctldp1_stb_state_rtype_3
  port [:stb_ctldp1, :stb_state_rtype_4] => :stb_ctldp1_stb_state_rtype_4
  port [:stb_ctldp1, :stb_state_rtype_5] => :stb_ctldp1_stb_state_rtype_5
  port [:stb_ctldp1, :stb_state_rtype_6] => :stb_ctldp1_stb_state_rtype_6
  port [:stb_ctldp1, :stb_state_rtype_7] => :stb_ctldp1_stb_state_rtype_7
  port [:stb_ctldp1, :stb_state_rmo] => :stb_ctldp1_stb_state_rmo
  port :clk => [:stb_ctldp1, :rclk]
  port :short_scan0_6 => [:stb_ctldp1, :si]
  port :se => [:stb_ctldp1, :se]
  port :stb1_clk_en_l => [:stb_ctldp1, :stb_clk_en_l]
  port :stb_ctldp1_lsu_stb_va_m => [:stb_ctldp1, :lsu_stb_va_m]
  port :lsu_st_rq_type_m => [:stb_ctldp1, :lsu_st_rq_type_m]
  port :lsu_st_rmo_m => [:stb_ctldp1, :lsu_st_rmo_m]

  instance :stb_ctl2, LsuStbCtl
  port [:stb_ctl2, :so] => :short_scan1_7
  port [:stb_ctl2, :stb_clk_en_l] => :stb_ctl2_stb_clk_en_l
  port [:stb_ctl2, :stb_crnt_ack_id] => :stb_ctl2_stb_crnt_ack_id
  port [:stb_ctl2, :lsu_stb_empty] => :stb_ctl2_lsu_stb_empty
  port [:stb_ctl2, :stb_l2bnk_addr] => :stb_ctl2_stb_l2bnk_addr
  port [:stb_ctl2, :stb_atm_rq_type] => :stb_ctl2_stb_atm_rq_type
  port [:stb_ctl2, :stb_wrptr] => :stb_ctl2_stb_wrptr
  port [:stb_ctl2, :stb_rd_for_pcx] => :stb_ctl2_stb_rd_for_pcx
  port [:stb_ctl2, :stb_pcx_rptr] => :stb_ctl2_stb_pcx_rptr
  port [:stb_ctl2, :stb_wrptr_prev] => :stb_ctl2_stb_wrptr_prev
  port [:stb_ctl2, :stb_state_ced_mod] => :stb_ctl2_stb_state_ced_mod
  port [:stb_ctl2, :stb_state_vld_out] => :stb_ctl2_stb_state_vld_out
  port [:stb_ctl2, :lsu_stbcnt] => :stb_ctl2_lsu_stbcnt
  port [:stb_ctl2, :stb_rmo_st_issue] => :stb_ctl2_stb_rmo_st_issue
  port [:stb_ctl2, :stb_full] => :stb_ctl2_stb_full
  port [:stb_ctl2, :st_pcx_rq_kill_w2] => :stb_ctl2_st_pcx_rq_kill_w2
  port :clk => [:stb_ctl2, :rclk]
  port :grst_l => [:stb_ctl2, :grst_l]
  port :arst_l => [:stb_ctl2, :arst_l]
  port :short_scan1_6 => [:stb_ctl2, :si]
  port :se => [:stb_ctl2, :se]
  port :stb_ctl2_thrd_en_g => [:stb_ctl2, :thrd_en_g]
  port :cpx_st_ack_tid2 => [:stb_ctl2, :cpx_st_ack_tid]
  port :stb_ctl2_pcx_rq_for_stb => [:stb_ctl2, :pcx_rq_for_stb]
  port :stb_ctl2_st_ack_dq_stb => [:stb_ctl2, :st_ack_dq_stb]
  port :stb_ctl2_stb_flush_st_g => [:stb_ctl2, :stb_flush_st_g]
  port :stb_ctl2_stb_cam_wvld_m => [:stb_ctl2, :stb_cam_wvld_m]
  port :lsu_blk_st_m => [:stb_ctl2, :lsu_blk_st_m]
  port :tlb_pgnum_buf2 => [:stb_ctl2, :tlb_pgnum_g]
  port :lsu_pcx_req_squash2 => [:stb_ctl2, :pcx_req_squash]
  port :stb_ctl2_flshinst_rst => [:stb_ctl2, :flshinst_rst]
  port :lsu_stbctl_flush_pipe_w => [:stb_ctl2, :lsu_stbctl_flush_pipe_w]
  port :flsh_inst_m => [:stb_ctl2, :flsh_inst_m]
  port :stb2_state_si_0 => [:stb_ctl2, :stb_state_si_0]
  port :stb2_state_si_1 => [:stb_ctl2, :stb_state_si_1]
  port :stb2_state_si_2 => [:stb_ctl2, :stb_state_si_2]
  port :stb2_state_si_3 => [:stb_ctl2, :stb_state_si_3]
  port :stb2_state_si_4 => [:stb_ctl2, :stb_state_si_4]
  port :stb2_state_si_5 => [:stb_ctl2, :stb_state_si_5]
  port :stb2_state_si_6 => [:stb_ctl2, :stb_state_si_6]
  port :stb2_state_si_7 => [:stb_ctl2, :stb_state_si_7]
  port :stb2_state_rtype_0 => [:stb_ctl2, :stb_state_rtype_0]
  port :stb2_state_rtype_1 => [:stb_ctl2, :stb_state_rtype_1]
  port :stb2_state_rtype_2 => [:stb_ctl2, :stb_state_rtype_2]
  port :stb2_state_rtype_3 => [:stb_ctl2, :stb_state_rtype_3]
  port :stb2_state_rtype_4 => [:stb_ctl2, :stb_state_rtype_4]
  port :stb2_state_rtype_5 => [:stb_ctl2, :stb_state_rtype_5]
  port :stb2_state_rtype_6 => [:stb_ctl2, :stb_state_rtype_6]
  port :stb2_state_rtype_7 => [:stb_ctl2, :stb_state_rtype_7]
  port :stb2_state_rmo => [:stb_ctl2, :stb_state_rmo]
  port :lsu_blk_st_m => [:stb_ctl2, :stb_alt_sel]
  port :stb_ctl2_stb_alt_addr => [:stb_ctl2, :stb_alt_addr]
  port :lsu_dtlb_bypass_e => [:stb_ctl2, :lsu_dtlb_bypass_e]
  port :tlb_cam_hit => [:stb_ctl2, :tlb_cam_hit]
  port :stb_ctl2_lsu_outstanding_rmo_st_max => [:stb_ctl2, :lsu_outstanding_rmo_st_max]
  port :stb_ctl2_st_dtlb_perr_g => [:stb_ctl2, :st_dtlb_perr_g]

  instance :stb_ctldp2, LsuStbCtldp
  port [:stb_ctldp2, :so] => :short_scan1_8
  port [:stb_ctldp2, :stb_state_si_0] => :stb_ctldp2_stb_state_si_0
  port [:stb_ctldp2, :stb_state_si_1] => :stb_ctldp2_stb_state_si_1
  port [:stb_ctldp2, :stb_state_si_2] => :stb_ctldp2_stb_state_si_2
  port [:stb_ctldp2, :stb_state_si_3] => :stb_ctldp2_stb_state_si_3
  port [:stb_ctldp2, :stb_state_si_4] => :stb_ctldp2_stb_state_si_4
  port [:stb_ctldp2, :stb_state_si_5] => :stb_ctldp2_stb_state_si_5
  port [:stb_ctldp2, :stb_state_si_6] => :stb_ctldp2_stb_state_si_6
  port [:stb_ctldp2, :stb_state_si_7] => :stb_ctldp2_stb_state_si_7
  port [:stb_ctldp2, :stb_state_rtype_0] => :stb_ctldp2_stb_state_rtype_0
  port [:stb_ctldp2, :stb_state_rtype_1] => :stb_ctldp2_stb_state_rtype_1
  port [:stb_ctldp2, :stb_state_rtype_2] => :stb_ctldp2_stb_state_rtype_2
  port [:stb_ctldp2, :stb_state_rtype_3] => :stb_ctldp2_stb_state_rtype_3
  port [:stb_ctldp2, :stb_state_rtype_4] => :stb_ctldp2_stb_state_rtype_4
  port [:stb_ctldp2, :stb_state_rtype_5] => :stb_ctldp2_stb_state_rtype_5
  port [:stb_ctldp2, :stb_state_rtype_6] => :stb_ctldp2_stb_state_rtype_6
  port [:stb_ctldp2, :stb_state_rtype_7] => :stb_ctldp2_stb_state_rtype_7
  port [:stb_ctldp2, :stb_state_rmo] => :stb_ctldp2_stb_state_rmo
  port :clk => [:stb_ctldp2, :rclk]
  port :short_scan1_7 => [:stb_ctldp2, :si]
  port :se => [:stb_ctldp2, :se]
  port :stb2_clk_en_l => [:stb_ctldp2, :stb_clk_en_l]
  port :stb_ctldp2_lsu_stb_va_m => [:stb_ctldp2, :lsu_stb_va_m]
  port :lsu_st_rq_type_m => [:stb_ctldp2, :lsu_st_rq_type_m]
  port :lsu_st_rmo_m => [:stb_ctldp2, :lsu_st_rmo_m]

  instance :stb_ctl3, LsuStbCtl
  port [:stb_ctl3, :so] => :short_scan0_8
  port [:stb_ctl3, :stb_clk_en_l] => :stb_ctl3_stb_clk_en_l
  port [:stb_ctl3, :stb_crnt_ack_id] => :stb_ctl3_stb_crnt_ack_id
  port [:stb_ctl3, :lsu_stb_empty] => :stb_ctl3_lsu_stb_empty
  port [:stb_ctl3, :stb_l2bnk_addr] => :stb_ctl3_stb_l2bnk_addr
  port [:stb_ctl3, :stb_atm_rq_type] => :stb_ctl3_stb_atm_rq_type
  port [:stb_ctl3, :stb_wrptr] => :stb_ctl3_stb_wrptr
  port [:stb_ctl3, :stb_rd_for_pcx] => :stb_ctl3_stb_rd_for_pcx
  port [:stb_ctl3, :stb_pcx_rptr] => :stb_ctl3_stb_pcx_rptr
  port [:stb_ctl3, :stb_wrptr_prev] => :stb_ctl3_stb_wrptr_prev
  port [:stb_ctl3, :stb_state_ced_mod] => :stb_ctl3_stb_state_ced_mod
  port [:stb_ctl3, :stb_state_vld_out] => :stb_ctl3_stb_state_vld_out
  port [:stb_ctl3, :lsu_stbcnt] => :stb_ctl3_lsu_stbcnt
  port [:stb_ctl3, :stb_rmo_st_issue] => :stb_ctl3_stb_rmo_st_issue
  port [:stb_ctl3, :stb_full] => :stb_ctl3_stb_full
  port [:stb_ctl3, :st_pcx_rq_kill_w2] => :stb_ctl3_st_pcx_rq_kill_w2
  port :clk => [:stb_ctl3, :rclk]
  port :grst_l => [:stb_ctl3, :grst_l]
  port :arst_l => [:stb_ctl3, :arst_l]
  port :short_scan0_7 => [:stb_ctl3, :si]
  port :se => [:stb_ctl3, :se]
  port :stb_ctl3_thrd_en_g => [:stb_ctl3, :thrd_en_g]
  port :cpx_st_ack_tid3 => [:stb_ctl3, :cpx_st_ack_tid]
  port :stb_ctl3_pcx_rq_for_stb => [:stb_ctl3, :pcx_rq_for_stb]
  port :stb_ctl3_st_ack_dq_stb => [:stb_ctl3, :st_ack_dq_stb]
  port :stb_ctl3_stb_flush_st_g => [:stb_ctl3, :stb_flush_st_g]
  port :stb_ctl3_stb_cam_wvld_m => [:stb_ctl3, :stb_cam_wvld_m]
  port :lsu_blk_st_m => [:stb_ctl3, :lsu_blk_st_m]
  port :tlb_pgnum_buf2 => [:stb_ctl3, :tlb_pgnum_g]
  port :lsu_pcx_req_squash3 => [:stb_ctl3, :pcx_req_squash]
  port :stb_ctl3_flshinst_rst => [:stb_ctl3, :flshinst_rst]
  port :lsu_stbctl_flush_pipe_w => [:stb_ctl3, :lsu_stbctl_flush_pipe_w]
  port :flsh_inst_m => [:stb_ctl3, :flsh_inst_m]
  port :stb3_state_si_0 => [:stb_ctl3, :stb_state_si_0]
  port :stb3_state_si_1 => [:stb_ctl3, :stb_state_si_1]
  port :stb3_state_si_2 => [:stb_ctl3, :stb_state_si_2]
  port :stb3_state_si_3 => [:stb_ctl3, :stb_state_si_3]
  port :stb3_state_si_4 => [:stb_ctl3, :stb_state_si_4]
  port :stb3_state_si_5 => [:stb_ctl3, :stb_state_si_5]
  port :stb3_state_si_6 => [:stb_ctl3, :stb_state_si_6]
  port :stb3_state_si_7 => [:stb_ctl3, :stb_state_si_7]
  port :stb3_state_rtype_0 => [:stb_ctl3, :stb_state_rtype_0]
  port :stb3_state_rtype_1 => [:stb_ctl3, :stb_state_rtype_1]
  port :stb3_state_rtype_2 => [:stb_ctl3, :stb_state_rtype_2]
  port :stb3_state_rtype_3 => [:stb_ctl3, :stb_state_rtype_3]
  port :stb3_state_rtype_4 => [:stb_ctl3, :stb_state_rtype_4]
  port :stb3_state_rtype_5 => [:stb_ctl3, :stb_state_rtype_5]
  port :stb3_state_rtype_6 => [:stb_ctl3, :stb_state_rtype_6]
  port :stb3_state_rtype_7 => [:stb_ctl3, :stb_state_rtype_7]
  port :stb3_state_rmo => [:stb_ctl3, :stb_state_rmo]
  port :lsu_blk_st_m => [:stb_ctl3, :stb_alt_sel]
  port :stb_ctl3_stb_alt_addr => [:stb_ctl3, :stb_alt_addr]
  port :lsu_dtlb_bypass_e => [:stb_ctl3, :lsu_dtlb_bypass_e]
  port :tlb_cam_hit => [:stb_ctl3, :tlb_cam_hit]
  port :stb_ctl3_lsu_outstanding_rmo_st_max => [:stb_ctl3, :lsu_outstanding_rmo_st_max]
  port :stb_ctl3_st_dtlb_perr_g => [:stb_ctl3, :st_dtlb_perr_g]

  instance :stb_ctldp3, LsuStbCtldp
  port [:stb_ctldp3, :so] => :short_so1
  port [:stb_ctldp3, :stb_state_si_0] => :stb_ctldp3_stb_state_si_0
  port [:stb_ctldp3, :stb_state_si_1] => :stb_ctldp3_stb_state_si_1
  port [:stb_ctldp3, :stb_state_si_2] => :stb_ctldp3_stb_state_si_2
  port [:stb_ctldp3, :stb_state_si_3] => :stb_ctldp3_stb_state_si_3
  port [:stb_ctldp3, :stb_state_si_4] => :stb_ctldp3_stb_state_si_4
  port [:stb_ctldp3, :stb_state_si_5] => :stb_ctldp3_stb_state_si_5
  port [:stb_ctldp3, :stb_state_si_6] => :stb_ctldp3_stb_state_si_6
  port [:stb_ctldp3, :stb_state_si_7] => :stb_ctldp3_stb_state_si_7
  port [:stb_ctldp3, :stb_state_rtype_0] => :stb_ctldp3_stb_state_rtype_0
  port [:stb_ctldp3, :stb_state_rtype_1] => :stb_ctldp3_stb_state_rtype_1
  port [:stb_ctldp3, :stb_state_rtype_2] => :stb_ctldp3_stb_state_rtype_2
  port [:stb_ctldp3, :stb_state_rtype_3] => :stb_ctldp3_stb_state_rtype_3
  port [:stb_ctldp3, :stb_state_rtype_4] => :stb_ctldp3_stb_state_rtype_4
  port [:stb_ctldp3, :stb_state_rtype_5] => :stb_ctldp3_stb_state_rtype_5
  port [:stb_ctldp3, :stb_state_rtype_6] => :stb_ctldp3_stb_state_rtype_6
  port [:stb_ctldp3, :stb_state_rtype_7] => :stb_ctldp3_stb_state_rtype_7
  port [:stb_ctldp3, :stb_state_rmo] => :stb_ctldp3_stb_state_rmo
  port :clk => [:stb_ctldp3, :rclk]
  port :short_scan1_8 => [:stb_ctldp3, :si]
  port :se => [:stb_ctldp3, :se]
  port :stb3_clk_en_l => [:stb_ctldp3, :stb_clk_en_l]
  port :stb_ctldp3_lsu_stb_va_m => [:stb_ctldp3, :lsu_stb_va_m]
  port :lsu_st_rq_type_m => [:stb_ctldp3, :lsu_st_rq_type_m]
  port :lsu_st_rmo_m => [:stb_ctldp3, :lsu_st_rmo_m]

  instance :qdp1, LsuQdp1
  port [:qdp1, :so] => :short_scan0_9
  port [:qdp1, :lsu_va_match_b47_b32_m] => :lsu_va_match_b47_b32_m
  port [:qdp1, :lsu_va_match_b31_b3_m] => :lsu_va_match_b31_b3_m
  port [:qdp1, :lsu_va_wtchpt_addr] => :qdp1_lsu_va_wtchpt_addr
  port [:qdp1, :spc_pcx_data_pa] => :qdp1_spc_pcx_data_pa
  port [:qdp1, :dtag_wdata_m] => :qdp1_dtag_wdata_m
  port [:qdp1, :lmq0_byp_misc_sz] => :qdp1_lmq0_byp_misc_sz
  port [:qdp1, :lmq1_byp_misc_sz] => :qdp1_lmq1_byp_misc_sz
  port [:qdp1, :lmq2_byp_misc_sz] => :qdp1_lmq2_byp_misc_sz
  port [:qdp1, :lmq3_byp_misc_sz] => :qdp1_lmq3_byp_misc_sz
  port [:qdp1, :lsu_byp_misc_sz_e] => :qdp1_lsu_byp_misc_sz_e
  port [:qdp1, :lsu_l2fill_sign_extend_m] => :lsu_l2fill_sign_extend_m
  port [:qdp1, :lsu_l2fill_bendian_m] => :lsu_l2fill_bendian_m
  port [:qdp1, :lmq0_l2fill_fpld] => :lmq0_l2fill_fpld
  port [:qdp1, :lmq1_l2fill_fpld] => :lmq1_l2fill_fpld
  port [:qdp1, :lmq2_l2fill_fpld] => :lmq2_l2fill_fpld
  port [:qdp1, :lmq3_l2fill_fpld] => :lmq3_l2fill_fpld
  port [:qdp1, :lmq_ld_rd1] => :qdp1_lmq_ld_rd1
  port [:qdp1, :lmq0_ncache_ld] => :lmq0_ncache_ld
  port [:qdp1, :lmq1_ncache_ld] => :lmq1_ncache_ld
  port [:qdp1, :lmq2_ncache_ld] => :lmq2_ncache_ld
  port [:qdp1, :lmq3_ncache_ld] => :lmq3_ncache_ld
  port [:qdp1, :lmq0_ld_rq_type] => :qdp1_lmq0_ld_rq_type
  port [:qdp1, :lmq1_ld_rq_type] => :qdp1_lmq1_ld_rq_type
  port [:qdp1, :lmq2_ld_rq_type] => :qdp1_lmq2_ld_rq_type
  port [:qdp1, :lmq3_ld_rq_type] => :qdp1_lmq3_ld_rq_type
  port [:qdp1, :lmq0_ldd_vld] => :lmq0_ldd_vld
  port [:qdp1, :lmq1_ldd_vld] => :lmq1_ldd_vld
  port [:qdp1, :lmq2_ldd_vld] => :lmq2_ldd_vld
  port [:qdp1, :lmq3_ldd_vld] => :lmq3_ldd_vld
  port [:qdp1, :ld_sec_hit_thrd0] => :ld_sec_hit_thrd0
  port [:qdp1, :ld_sec_hit_thrd1] => :ld_sec_hit_thrd1
  port [:qdp1, :ld_sec_hit_thrd2] => :ld_sec_hit_thrd2
  port [:qdp1, :ld_sec_hit_thrd3] => :ld_sec_hit_thrd3
  port [:qdp1, :lmq0_pcx_pkt_addr] => :qdp1_lmq0_pcx_pkt_addr
  port [:qdp1, :lmq1_pcx_pkt_addr] => :qdp1_lmq1_pcx_pkt_addr
  port [:qdp1, :lmq2_pcx_pkt_addr] => :qdp1_lmq2_pcx_pkt_addr
  port [:qdp1, :lmq3_pcx_pkt_addr] => :qdp1_lmq3_pcx_pkt_addr
  port [:qdp1, :lsu_mmu_rs3_data_g] => :qdp1_lsu_mmu_rs3_data_g
  port [:qdp1, :lsu_tlu_rs3_data_g] => :qdp1_lsu_tlu_rs3_data_g
  port [:qdp1, :lsu_diagnstc_wr_data_b0] => :lsu_diagnstc_wr_data_b0
  port [:qdp1, :lsu_diagnstc_wr_data_e] => :qdp1_lsu_diagnstc_wr_data_e
  port [:qdp1, :lsu_ifu_stxa_data] => :qdp1_lsu_ifu_stxa_data
  port [:qdp1, :lsu_ifu_ld_icache_index] => :qdp1_lsu_ifu_ld_icache_index
  port [:qdp1, :lsu_ifu_ld_pcxpkt_tid] => :qdp1_lsu_ifu_ld_pcxpkt_tid
  port [:qdp1, :lsu_error_pa_m] => :qdp1_lsu_error_pa_m
  port [:qdp1, :lsu_pref_pcx_req] => :lsu_pref_pcx_req
  port [:qdp1, :st_rs3_data_g] => :qdp1_st_rs3_data_g
  port [:qdp1, :lsu_ldst_va_way_g] => :qdp1_lsu_ldst_va_way_g
  port [:qdp1, :dcache_alt_data_w0_m] => :qdp1_dcache_alt_data_w0_m
  port :clk => [:qdp1, :rclk]
  port :short_scan0_8 => [:qdp1, :si]
  port :se => [:qdp1, :se]
  port :lsu_dcache_iob_rd_w => [:qdp1, :lsu_dcache_iob_rd_w]
  port :lsu_ramtest_rd_w => [:qdp1, :lsu_ramtest_rd_w]
  port :lsu_pcx_rq_sz_b3 => [:qdp1, :lsu_pcx_rq_sz_b3]
  port :lsu_diagnstc_data_sel => [:qdp1, :lsu_diagnstc_data_sel]
  port :pcx_pkt_src_sel => [:qdp1, :pcx_pkt_src_sel]
  port :lsu_stb_pcx_rvld_d1 => [:qdp1, :lsu_stb_pcx_rvld_d1]
  port :imiss_pcx_mx_sel => [:qdp1, :imiss_pcx_mx_sel]
  port :fwd_int_fp_pcx_mx_sel => [:qdp1, :fwd_int_fp_pcx_mx_sel]
  port :spu_lsu_ldst_pckt => [:qdp1, :spu_lsu_ldst_pckt]
  port :tlu_lsu_pcxpkt => [:qdp1, :tlu_lsu_pcxpkt]
  port :const_cpuid => [:qdp1, :const_cpuid]
  port :ifu_lsu_pcxpkt_e => [:qdp1, :ifu_pcx_pkt]
  port :lmq_byp_data_en_w2 => [:qdp1, :lmq_byp_data_en_w2]
  port :lmq_byp_data_mxsel0 => [:qdp1, :lmq_byp_data_sel0]
  port :lmq_byp_data_mxsel1 => [:qdp1, :lmq_byp_data_sel1]
  port :lmq_byp_data_mxsel2 => [:qdp1, :lmq_byp_data_sel2]
  port :lmq_byp_data_mxsel3 => [:qdp1, :lmq_byp_data_sel3]
  port :lmq_byp_ldxa_mxsel0 => [:qdp1, :lmq_byp_ldxa_sel0]
  port :lmq_byp_ldxa_mxsel1 => [:qdp1, :lmq_byp_ldxa_sel1]
  port :lmq_byp_ldxa_mxsel2 => [:qdp1, :lmq_byp_ldxa_sel2]
  port :lmq_byp_ldxa_mxsel3 => [:qdp1, :lmq_byp_ldxa_sel3]
  port :lmq_byp_data_fmx_sel => [:qdp1, :lmq_byp_data_fmx_sel]
  port :exu_lsu_rs3_data_e => [:qdp1, :exu_lsu_rs3_data_e]
  port :ifu_lsu_ldxa_data_w2 => [:qdp1, :ifu_lsu_ldxa_data_w2]
  port :tlu_lsu_int_ldxa_data_w2 => [:qdp1, :tlu_lsu_int_ldxa_data_w2]
  port :spu_lsu_ldxa_data_w2 => [:qdp1, :spu_lsu_ldxa_data_w2]
  port :qdp1_stb_rdata_ramd => [:qdp1, :stb_rdata_ramd]
  port :qdp1_stb_rdata_ramc => [:qdp1, :stb_rdata_ramc]
  port :lsu_lmq_byp_misc_sel => [:qdp1, :lmq_byp_misc_sel]
  port :lsu_dfq_byp_tid_d1_sel => [:qdp1, :dfq_byp_sel]
  port :lsu_ld_pcx_rq_mxsel => [:qdp1, :ld_pcx_rq_sel]
  port :ld_pcx_thrd => [:qdp1, :ld_pcx_thrd]
  port :lmq_enable => [:qdp1, :lmq_enable]
  port :ld_pcx_pkt_g => [:qdp1, :ld_pcx_pkt_g]
  port :ffu_lsu_data => [:qdp1, :ffu_lsu_data]
  port :lsu_tlb_st_sel_m => [:qdp1, :lsu_tlb_st_sel_m]
  port :lsu_pcx_fwd_pkt => [:qdp1, :lsu_pcx_fwd_pkt]
  port :lsu_pcx_fwd_reply => [:qdp1, :lsu_pcx_fwd_reply]
  port :lsu_diagnstc_dtagv_prty_invrt_e => [:qdp1, :lsu_diagnstc_dtagv_prty_invrt_e]
  port :lsu_misc_rdata_w2 => [:qdp1, :lsu_misc_rdata_w2]
  port :lsu_stb_rd_tid => [:qdp1, :lsu_stb_rd_tid]
  port :lsu_iobrdge_rply_data_sel => [:qdp1, :lsu_iobrdge_rply_data_sel]
  port :qdp1_lsu_iobrdge_rd_data => [:qdp1, :lsu_iobrdge_rd_data]
  port :lsu_atomic_pkt2_bsel_g => [:qdp1, :lsu_atomic_pkt2_bsel_g]
  port :lsu_pcx_ld_dtag_perror_w2 => [:qdp1, :lsu_pcx_ld_dtag_perror_w2]
  port :dcache_rdata_wb_buf => [:qdp1, :lsu_dcache_rdata_w]
  port :lsu_va_wtchpt0_wr_en_l => [:qdp1, :lsu_va_wtchpt0_wr_en_l]
  port :lsu_va_wtchpt1_wr_en_l => [:qdp1, :lsu_va_wtchpt1_wr_en_l]
  port :lsu_va_wtchpt2_wr_en_l => [:qdp1, :lsu_va_wtchpt2_wr_en_l]
  port :lsu_va_wtchpt3_wr_en_l => [:qdp1, :lsu_va_wtchpt3_wr_en_l]
  port :thread0_m => [:qdp1, :thread0_m]
  port :thread1_m => [:qdp1, :thread1_m]
  port :thread2_m => [:qdp1, :thread2_m]
  port :thread3_m => [:qdp1, :thread3_m]
  port :lsu_thread_g => [:qdp1, :lsu_thread_g]
  port :lsu_ldst_va_m_buf => [:qdp1, :lsu_ldst_va_m]
  port :qdp1_tlb_pgnum => [:qdp1, :tlb_pgnum]
  port :lsu_bld_pcx_rq => [:qdp1, :lsu_bld_pcx_rq]
  port :lsu_bld_rq_addr => [:qdp1, :lsu_bld_rq_addr]
  port :lmq0_pcx_pkt_way => [:qdp1, :lmq0_pcx_pkt_way]
  port :lmq1_pcx_pkt_way => [:qdp1, :lmq1_pcx_pkt_way]
  port :lmq2_pcx_pkt_way => [:qdp1, :lmq2_pcx_pkt_way]
  port :lmq3_pcx_pkt_way => [:qdp1, :lmq3_pcx_pkt_way]
  port :lsu_dfq_ld_vld => [:qdp1, :lsu_dfq_ld_vld]
  port :lsu_ifu_asi_data_en_l => [:qdp1, :lsu_ifu_asi_data_en_l]
  port :lsu_ld0_spec_vld_kill_w2 => [:qdp1, :lsu_ld0_spec_vld_kill_w2]
  port :lsu_ld1_spec_vld_kill_w2 => [:qdp1, :lsu_ld1_spec_vld_kill_w2]
  port :lsu_ld2_spec_vld_kill_w2 => [:qdp1, :lsu_ld2_spec_vld_kill_w2]
  port :lsu_ld3_spec_vld_kill_w2 => [:qdp1, :lsu_ld3_spec_vld_kill_w2]
  port :lsu_fwd_rply_sz1_unc => [:qdp1, :lsu_fwd_rply_sz1_unc]
  port :mux_drive_disable => [:qdp1, :rst_tri_en]
  port :lsu_l2fill_data => [:qdp1, :lsu_l2fill_data]
  port :l2fill_vld_m => [:qdp1, :l2fill_vld_m]
  port :ld_thrd_byp_mxsel_m => [:qdp1, :ld_thrd_byp_sel_m]
  port :sehold => [:qdp1, :sehold]

  instance :qdp2, LsuQdp2
  port [:qdp2, :so] => :so1
  port [:qdp2, :lsu_l2fill_data] => :qdp2_lsu_l2fill_data
  port [:qdp2, :dfq_wdata] => :qdp2_dfq_wdata
  port [:qdp2, :dfq_tid] => :qdp2_dfq_tid
  port [:qdp2, :lsu_dcache_fill_data_e] => :qdp2_lsu_dcache_fill_data_e
  port [:qdp2, :lsu_ifill_pkt] => :qdp2_lsu_ifill_pkt
  port [:qdp2, :lsu_pcx_fwd_pkt] => :qdp2_lsu_pcx_fwd_pkt
  port [:qdp2, :lsu_cpx_pkt_strm_ack] => :lsu_cpx_pkt_strm_ack
  port [:qdp2, :lsu_cpx_pkt_atm_st_cmplt] => :lsu_cpx_pkt_atm_st_cmplt
  port [:qdp2, :lsu_cpx_pkt_tid] => :qdp2_lsu_cpx_pkt_tid
  port [:qdp2, :lsu_cpx_pkt_invwy] => :qdp2_lsu_cpx_pkt_invwy
  port [:qdp2, :lsu_cpx_pkt_inv_pa] => :qdp2_lsu_cpx_pkt_inv_pa
  port [:qdp2, :lsu_cpx_pkt_l2miss] => :lsu_cpx_pkt_l2miss
  port [:qdp2, :lsu_dfq_byp_invwy_vld] => :lsu_dfq_byp_invwy_vld
  port [:qdp2, :lsu_dfq_byp_type] => :qdp2_lsu_dfq_byp_type
  port [:qdp2, :lsu_dfq_byp_flush] => :lsu_dfq_byp_flush
  port [:qdp2, :lsu_dfq_byp_tid] => :qdp2_lsu_dfq_byp_tid
  port [:qdp2, :lsu_cpu_inv_data_b13to9] => :qdp2_lsu_cpu_inv_data_b13to9
  port [:qdp2, :lsu_cpu_inv_data_b7to2] => :qdp2_lsu_cpu_inv_data_b7to2
  port [:qdp2, :lsu_cpu_inv_data_b0] => :lsu_cpu_inv_data_b0
  port [:qdp2, :lsu_iobrdge_wr_data] => :qdp2_lsu_iobrdge_wr_data
  port [:qdp2, :lsu_iobrdge_tap_rq_type] => :qdp2_lsu_iobrdge_tap_rq_type
  port [:qdp2, :lsu_cpx_pkt_perror_dinv] => :lsu_cpx_pkt_perror_dinv
  port [:qdp2, :lsu_cpx_pkt_perror_iinv] => :lsu_cpx_pkt_perror_iinv
  port [:qdp2, :lsu_cpx_pkt_perror_set] => :qdp2_lsu_cpx_pkt_perror_set
  port [:qdp2, :lsu_cpx_pkt_ld_err] => :qdp2_lsu_cpx_pkt_ld_err
  port [:qdp2, :lsu_dfq_byp_binit_st] => :lsu_dfq_byp_binit_st
  port [:qdp2, :lsu_cpx_pkt_binit_st] => :lsu_cpx_pkt_binit_st
  port [:qdp2, :lsu_cpx_pkt_prefetch] => :lsu_cpx_pkt_prefetch
  port [:qdp2, :lsu_cpx_pkt_prefetch2] => :lsu_cpx_pkt_prefetch2
  port [:qdp2, :lsu_dfq_byp_cpx_inv] => :lsu_dfq_byp_cpx_inv
  port [:qdp2, :lsu_dfq_byp_stack_adr_b54] => :qdp2_lsu_dfq_byp_stack_adr_b54
  port [:qdp2, :lsu_dfq_byp_stack_wrway] => :qdp2_lsu_dfq_byp_stack_wrway
  port [:qdp2, :lsu_dfq_byp_atm] => :lsu_dfq_byp_atm
  port [:qdp2, :dcache_iob_addr_e] => :qdp2_dcache_iob_addr_e
  port [:qdp2, :st_dcfill_addr] => :qdp2_st_dcfill_addr
  port [:qdp2, :lsu_st_way_e] => :qdp2_lsu_st_way_e
  port [:qdp2, :lsu_dcache_iob_way_e] => :qdp2_lsu_dcache_iob_way_e
  port [:qdp2, :lsu_st_dcfill_size_e] => :qdp2_lsu_st_dcfill_size_e
  port [:qdp2, :lsu_cpx_pkt_ifill_type] => :lsu_cpx_pkt_ifill_type
  port [:qdp2, :lsu_cpx_pkt_atomic] => :lsu_cpx_pkt_atomic
  port :mux_drive_disable => [:qdp2, :rst_tri_en]
  port :clk => [:qdp2, :rclk]
  port :scan1_4 => [:qdp2, :si]
  port :se => [:qdp2, :se]
  port :lsu_dfill_data_sel_hi => [:qdp2, :lsu_dfill_data_sel_hi]
  port :lsu_dfq_byp_ff_en => [:qdp2, :dfq_byp_ff_en]
  port :lsu_dfq_rd_vld_d1 => [:qdp2, :dfq_rd_vld_d1]
  port :dfq_rdata => [:qdp2, :dfq_rdata]
  port :cpx_spc_data_cx => [:qdp2, :cpx_spc_data_cx]
  port :stb_rdata_ramd_buf => [:qdp2, :stb_rdata_ramd_buf]
  port :stb_rdata_ramd_b74_buf => [:qdp2, :stb_rdata_ramd_b74_buf]
  port :stb_rdata_ramc_buf => [:qdp2, :stb_rdata_ramc_buf]
  port :lsu_stb_pcx_rvld_d1 => [:qdp2, :lsu_stb_pcx_rvld_d1]
  port :lsu_diagnstc_wr_data_e => [:qdp2, :lsu_diagnstc_wr_data_e]
  port :lsu_diagnstc_dc_prty_invrt_e => [:qdp2, :lsu_diagnstc_dc_prty_invrt_e]
  port :mbist_write_data => [:qdp2, :mbist_write_data]
  port :cpx_fwd_pkt_en_cx => [:qdp2, :cpx_fwd_pkt_en_cx]
  port :lsu_cpu_dcd_sel => [:qdp2, :lsu_cpu_dcd_sel]
  port :lsu_cpu_uhlf_sel => [:qdp2, :lsu_cpu_uhlf_sel]
  port :lsu_cpxpkt_type_dcd_cx => [:qdp2, :lsu_cpxpkt_type_dcd_cx]
  port :lsu_dc_iob_access_e => [:qdp2, :lsu_dc_iob_access_e]
  port :lsu_dcfill_data_mx_sel_e => [:qdp2, :lsu_dcfill_data_mx_sel_e]
  port :lsu_cpx_spc_inv_vld => [:qdp2, :lsu_cpx_spc_inv_vld]
  port :lsu_cpx_thrdid => [:qdp2, :lsu_cpx_thrdid]
  port :lsu_cpx_stack_dcfill_vld => [:qdp2, :lsu_cpx_stack_dcfill_vld]
  port :pcx_rq_for_stb_d1 => [:qdp2, :pcx_rq_for_stb_d1]
  port :lsu_qdp2_dfq_ld_vld => [:qdp2, :lsu_dfq_ld_vld]
  port :lsu_qdp2_dfq_st_vld => [:qdp2, :lsu_dfq_st_vld]
  port :lsu_dfq_ldst_vld => [:qdp2, :lsu_dfq_ldst_vld]

  instance :dfq, BwRRf32x152b
  port [:dfq, :dout] => :dfq_dout
  port [:dfq, :so] => :short_so0
  port :dfq_rptr_vld => [:dfq, :rd_en]
  port :dfq_rptr => [:dfq, :rd_adr]
  port :dfq_wptr_vld => [:dfq, :wr_en]
  port :dfq_wptr => [:dfq, :wr_adr]
  port :dfq_din => [:dfq, :din]
  port :short_scan0_9 => [:dfq, :si]
  port :se => [:dfq, :se]
  port :sehold => [:dfq, :sehold]
  port :clk => [:dfq, :rclk]
  port :mem_write_disable => [:dfq, :rst_tri_en]
  port :arst_l => [:dfq, :reset_l]

  behavior do
    lsu_tlu_stb_full_w2 <= lsu_tlu_stb_full_w2_t
    lsu_asi_reg0 <= lsu_asi_reg0_t
    lsu_asi_reg1 <= lsu_asi_reg1_t
    lsu_asi_reg2 <= lsu_asi_reg2_t
    lsu_asi_reg3 <= lsu_asi_reg3_t
    lsu_t0_pctxt_state <= lsu_t0_pctxt_state_t
    lsu_t1_pctxt_state <= lsu_t1_pctxt_state_t
    lsu_t2_pctxt_state <= lsu_t2_pctxt_state_t
    lsu_t3_pctxt_state <= lsu_t3_pctxt_state_t
    lsu_pid_state0 <= lsu_pid_state0_t
    lsu_pid_state1 <= lsu_pid_state1_t
    lsu_pid_state2 <= lsu_pid_state2_t
    lsu_pid_state3 <= lsu_pid_state3_t
    lsu_bld_cnt_m <= qctl1_lsu_bld_cnt_m
    lsu_ld_pcx_rq_sel_d2 <= qctl1_lsu_ld_pcx_rq_sel_d2
    spc_pcx_req_pq <= qctl1_spc_pcx_req_pq
    pcx_pkt_src_sel <= qctl1_pcx_pkt_src_sel
    lmq_enable <= qctl1_lmq_enable
    fwd_int_fp_pcx_mx_sel <= qctl1_fwd_int_fp_pcx_mx_sel
    lsu_ffu_bld_cnt_w <= qctl1_lsu_ffu_bld_cnt_w
    lsu_ld_pcx_rq_mxsel <= qctl1_lsu_ld_pcx_rq_mxsel
    ld_pcx_thrd <= qctl1_ld_pcx_thrd
    pcx_rq_for_stb <= qctl1_pcx_rq_for_stb
    pcx_rq_for_stb_d1 <= qctl1_pcx_rq_for_stb_d1
    lsu_tlu_dcache_miss_w2 <= qctl1_lsu_tlu_dcache_miss_w2
    lsu_bld_rq_addr <= qctl1_lsu_bld_rq_addr
    lsu_intrpt_cmplt <= qctl1_lsu_intrpt_cmplt
    lsu_lmq_byp_misc_sel <= qctl1_lsu_lmq_byp_misc_sel
    lsu_dfq_byp_tid_d1_sel <= qctl1_lsu_dfq_byp_tid_d1_sel
    lmq0_pcx_pkt_way <= qctl1_lmq0_pcx_pkt_way
    lmq1_pcx_pkt_way <= qctl1_lmq1_pcx_pkt_way
    lmq2_pcx_pkt_way <= qctl1_lmq2_pcx_pkt_way
    lmq3_pcx_pkt_way <= qctl1_lmq3_pcx_pkt_way
    lsu_st_pcx_rq_pick <= qctl1_lsu_st_pcx_rq_pick
    lsu_stb_rd_tid <= qctl1_lsu_stb_rd_tid
    qctl1_lsu_ldst_va_m <= lsu_ldst_va_m_buf[7..6]
    qctl1_spu_lsu_ldst_pckt <= spu_lsu_ldst_pckt[71..70]
    qctl1_spu_lsu_ldst_pckt_vld <= spu_lsu_ldst_pckt[123]
    qctl1_tlb_pgnum_g <= tlb_pgnum_buf[29..27]
    qctl1_ffu_lsu_data <= ffu_lsu_data[80..79]
    qctl1_tlu_lsu_pcxpkt_tid <= tlu_lsu_pcxpkt[19..18]
    qctl1_tlu_lsu_pcxpkt_vld <= tlu_lsu_pcxpkt[25]
    qctl1_tlu_lsu_pcxpkt_l2baddr <= tlu_lsu_pcxpkt[11..10]
    qctl1_ifu_lsu_pcxpkt_e_b50 <= ifu_lsu_pcxpkt_e[50]
    lsu_cpxpkt_type_dcd_cx <= qctl2_lsu_cpxpkt_type_dcd_cx
    lsu_cpu_dcd_sel <= qctl2_lsu_cpu_dcd_sel
    lsu_iobrdge_rply_data_sel <= qctl2_lsu_iobrdge_rply_data_sel
    lsu_tlu_cpx_req <= qctl2_lsu_tlu_cpx_req
    lsu_tlu_intpkt <= qctl2_lsu_tlu_intpkt
    dfq_byp_sel <= qctl2_dfq_byp_sel
    lsu_exu_rd_m <= qctl2_lsu_exu_rd_m
    lsu_spu_strm_ack_cmplt <= qctl2_lsu_spu_strm_ack_cmplt
    dfq_wptr <= qctl2_dfq_wptr
    lsu_dfq_flsh_cmplt <= qctl2_lsu_dfq_flsh_cmplt
    dfq_rptr <= qctl2_dfq_rptr
    dva_snp_addr_e <= qctl2_dva_snp_addr_e
    lsu_st_ack_dq_stb <= qctl2_lsu_st_ack_dq_stb
    lsu_cpx_rmo_st_ack <= qctl2_lsu_cpx_rmo_st_ack
    lsu_tlu_l2_dmiss <= qctl2_lsu_tlu_l2_dmiss
    lsu_dfill_dcd_thrd <= qctl2_lsu_dfill_dcd_thrd
    lsu_fwdpkt_dest <= qctl2_lsu_fwdpkt_dest
    dva_snp_bit_wr_en_e <= qctl2_dva_snp_bit_wr_en_e
    lsu_cpx_thrdid <= qctl2_lsu_cpx_thrdid
    qctl2_ifu_pcx_pkt_b51 <= ifu_lsu_pcxpkt_e[51]
    qctl2_ifu_pcx_pkt_b41t40 <= ifu_lsu_pcxpkt_e[41..40]
    qctl2_ifu_pcx_pkt_b10t5 <= ifu_lsu_pcxpkt_e[10..5]
    qctl2_lsu_dfq_rdata_flush_bit <= dfq_rdata[136]
    qctl2_lsu_dfq_rdata_b17_b0 <= dfq_rdata[17..0]
    qctl2_cpx_spc_data_cx_b144to140 <= cpx_spc_data_cx[144..140]
    qctl2_cpx_spc_data_cx_b138 <= cpx_spc_data_cx[138]
    qctl2_cpx_spc_data_cx_b135to134 <= cpx_spc_data_cx[135..134]
    qctl2_cpx_spc_data_cx_b133 <= cpx_spc_data_cx[133]
    qctl2_cpx_spc_data_cx_b130 <= cpx_spc_data_cx[130]
    qctl2_cpx_spc_data_cx_b129 <= cpx_spc_data_cx[129]
    qctl2_cpx_spc_data_cx_b128 <= cpx_spc_data_cx[128]
    qctl2_cpx_spc_data_cx_b125 <= cpx_spc_data_cx[125]
    qctl2_cpx_spc_data_cx_b124to123 <= cpx_spc_data_cx[124..123]
    qctl2_cpx_spc_data_cx_b120to118 <= cpx_spc_data_cx[120..118]
    qctl2_cpx_spc_data_cx_b71to70 <= cpx_spc_data_cx[71..70]
    qctl2_cpx_spc_data_cx_b0 <= cpx_spc_data_cx[0]
    qctl2_cpx_spc_data_cx_b4 <= cpx_spc_data_cx[4]
    qctl2_cpx_spc_data_cx_b8 <= cpx_spc_data_cx[8]
    qctl2_cpx_spc_data_cx_b12 <= cpx_spc_data_cx[12]
    qctl2_cpx_spc_data_cx_b16 <= cpx_spc_data_cx[16]
    qctl2_cpx_spc_data_cx_b20 <= cpx_spc_data_cx[20]
    qctl2_cpx_spc_data_cx_b24 <= cpx_spc_data_cx[24]
    qctl2_cpx_spc_data_cx_b28 <= cpx_spc_data_cx[28]
    qctl2_cpx_spc_data_cx_b32 <= cpx_spc_data_cx[32]
    qctl2_cpx_spc_data_cx_b35 <= cpx_spc_data_cx[35]
    qctl2_cpx_spc_data_cx_b38 <= cpx_spc_data_cx[38]
    qctl2_cpx_spc_data_cx_b41 <= cpx_spc_data_cx[41]
    qctl2_cpx_spc_data_cx_b44 <= cpx_spc_data_cx[44]
    qctl2_cpx_spc_data_cx_b47 <= cpx_spc_data_cx[47]
    qctl2_cpx_spc_data_cx_b50 <= cpx_spc_data_cx[50]
    qctl2_cpx_spc_data_cx_b53 <= cpx_spc_data_cx[53]
    qctl2_cpx_spc_data_cx_b56 <= cpx_spc_data_cx[56]
    qctl2_cpx_spc_data_cx_b60 <= cpx_spc_data_cx[60]
    qctl2_cpx_spc_data_cx_b64 <= cpx_spc_data_cx[64]
    qctl2_cpx_spc_data_cx_b68 <= cpx_spc_data_cx[68]
    qctl2_cpx_spc_data_cx_b72 <= cpx_spc_data_cx[72]
    qctl2_cpx_spc_data_cx_b76 <= cpx_spc_data_cx[76]
    qctl2_cpx_spc_data_cx_b80 <= cpx_spc_data_cx[80]
    qctl2_cpx_spc_data_cx_b84 <= cpx_spc_data_cx[84]
    qctl2_cpx_spc_data_cx_b88 <= cpx_spc_data_cx[88]
    qctl2_cpx_spc_data_cx_b91 <= cpx_spc_data_cx[91]
    qctl2_cpx_spc_data_cx_b94 <= cpx_spc_data_cx[94]
    qctl2_cpx_spc_data_cx_b97 <= cpx_spc_data_cx[97]
    qctl2_cpx_spc_data_cx_b100 <= cpx_spc_data_cx[100]
    qctl2_cpx_spc_data_cx_b103 <= cpx_spc_data_cx[103]
    qctl2_cpx_spc_data_cx_b106 <= cpx_spc_data_cx[106]
    qctl2_cpx_spc_data_cx_b109 <= cpx_spc_data_cx[109]
    qctl2_cpx_spc_data_cx_b1 <= cpx_spc_data_cx[1]
    qctl2_cpx_spc_data_cx_b5 <= cpx_spc_data_cx[5]
    qctl2_cpx_spc_data_cx_b9 <= cpx_spc_data_cx[9]
    qctl2_cpx_spc_data_cx_b13 <= cpx_spc_data_cx[13]
    qctl2_cpx_spc_data_cx_b17 <= cpx_spc_data_cx[17]
    qctl2_cpx_spc_data_cx_b21 <= cpx_spc_data_cx[21]
    qctl2_cpx_spc_data_cx_b25 <= cpx_spc_data_cx[25]
    qctl2_cpx_spc_data_cx_b29 <= cpx_spc_data_cx[29]
    qctl2_cpx_spc_data_cx_b57 <= cpx_spc_data_cx[57]
    qctl2_cpx_spc_data_cx_b61 <= cpx_spc_data_cx[61]
    qctl2_cpx_spc_data_cx_b65 <= cpx_spc_data_cx[65]
    qctl2_cpx_spc_data_cx_b69 <= cpx_spc_data_cx[69]
    qctl2_cpx_spc_data_cx_b73 <= cpx_spc_data_cx[73]
    qctl2_cpx_spc_data_cx_b77 <= cpx_spc_data_cx[77]
    qctl2_cpx_spc_data_cx_b81 <= cpx_spc_data_cx[81]
    qctl2_cpx_spc_data_cx_b85 <= cpx_spc_data_cx[85]
    qctl2_lsu_iobrdge_tap_rq_type <= lsu_iobrdge_tap_rq_type[7..3]
    qctl2_lsu_dfq_rdata_st_ack_type <= dfq_rdata[147]
    qctl2_lsu_dfq_rdata_stack_dcfill_vld <= dfq_rdata[130]
    qctl2_lsu_dfq_rdata_stack_iinv_vld <= dfq_rdata[128]
    qctl2_lsu_dfq_rdata_cpuid <= dfq_rdata[120..118]
    qctl2_lsu_dfq_rdata_type <= dfq_rdata[150..145]
    qctl2_lsu_dfq_rdata_invwy_vld <= dfq_rdata[133]
    qctl2_lsu_dfq_rdata_rq_type <= dfq_rdata[143..140]
    qctl2_lsu_dfq_rdata_b103 <= dfq_rdata[103]
    fuse_dcd_rid <= dcdhdr_fuse_ary_rid
    fuse_dcd_repair_value <= dcdhdr_fuse_ary_repair_value
    fuse_dcd_repair_en <= dcdhdr_fuse_ary_repair_en
    dcache_rdata_wb <= dcache_dcache_rdata_wb
    dcache_rparity_wb <= dcache_dcache_rparity_wb
    dcache_rdata_msb_w0_m <= dcache_dcache_rdata_msb_w0_m
    dcache_rdata_msb_w1_m <= dcache_dcache_rdata_msb_w1_m
    dcache_rdata_msb_w2_m <= dcache_dcache_rdata_msb_w2_m
    dcache_rdata_msb_w3_m <= dcache_dcache_rdata_msb_w3_m
    dcd_fuse_repair_value <= dcache_dcd_fuse_repair_value
    dcd_fuse_repair_en <= dcache_dcd_fuse_repair_en
    dcache_fuse_dcd_rid <= fuse_dcd_rid[2..0]
    dva_vld_m <= dva_dout
    dva_rd_adr1 <= exu_lsu_early_va_e[7..1]
    dva_rd_adr2 <= lit(0, width: 7)
    dva_rd_adr1_sel <= lit(1, width: 1)
    dtag_rdata_w0_m <= dtag_rdtag_w0_y
    dtag_rdata_w1_m <= dtag_rdtag_w1_y
    dtag_rdata_w2_m <= dtag_rdtag_w2_y
    dtag_rdata_w3_m <= dtag_rdtag_w3_y
    dtag_index0_x <= exu_lsu_early_va_e[7..1]
    dtag_index1_x <= lsu_dcache_fill_addr_e[7..1]
    dtag_wrtag_w0_y <= cat(lit(0, width: 3), dtag_wdata_m)
    dtag_wrtag_w1_y <= cat(lit(0, width: 3), dtag_wdata_m)
    dtag_wrtag_w2_y <= cat(lit(0, width: 3), dtag_wdata_m)
    dtag_wrtag_w3_y <= cat(lit(0, width: 3), dtag_wdata_m)
    lsu_tlb_rd_data <= tlbdp_lsu_tlb_rd_data
    tlb_pgnum_buf <= tlbdp_tlb_pgnum_buf
    tlb_pgnum_buf2 <= tlbdp_tlb_pgnum_buf2
    cache_way_hit_buf1 <= tlbdp_cache_way_hit_buf1
    cache_way_hit_buf2 <= tlbdp_cache_way_hit_buf2
    lsu_tlu_tte_pg_sz_g <= tlbdp_lsu_tlu_tte_pg_sz_g
    tlbdp_tlb_rd_tte_data_parity <= tlb_rd_tte_data[42]
    tlbdp_tlb_rd_tte_tag_parity <= tlb_rd_tte_tag[54]
    lsu_misc_rdata_w2 <= tagdp_lsu_misc_rdata_w2
    lsu_rd_dtag_parity_g <= tagdp_lsu_rd_dtag_parity_g
    tagdp_dtag_rdata_w0_m <= dtag_rdata_w0_m[29..0]
    tagdp_dtag_rdata_w1_m <= dtag_rdata_w1_m[29..0]
    tagdp_dtag_rdata_w2_m <= dtag_rdata_w2_m[29..0]
    tagdp_dtag_rdata_w3_m <= dtag_rdata_w3_m[29..0]
    tagdp_lsu_local_ldxa_data_g <= cat(lit(0, width: 15), lsu_local_ldxa_data_g[32..0])
    lsu_st_dtlb_perr_g <= excpctl_lsu_st_dtlb_perr_g
    lsu_dmmu_sfsr_trp_wr <= excpctl_lsu_dmmu_sfsr_trp_wr
    lsu_dsfsr_din_g <= excpctl_lsu_dsfsr_din_g
    lsu_tlu_ttype_m2 <= excpctl_lsu_tlu_ttype_m2
    stb_cam_sqsh_msk <= excpctl_stb_cam_sqsh_msk
    excpctl_tlb_rd_tte_data_ebit <= tlb_rd_tte_data[5]
    excpctl_tlb_rd_tte_data_pbit <= tlb_rd_tte_data[4]
    excpctl_tlb_rd_tte_data_nfobit <= tlb_rd_tte_data[10]
    excpctl_tlb_rd_tte_data_wbit <= tlb_rd_tte_data[3]
    excpctl_tlb_pgnum_b39 <= tlb_pgnum[29]
    excpctl_lsu_ldst_va_b39_m <= lsu_ldst_va_m_buf[39]
    excpctl_lsu_sun4r_va_m_l <= lsu_ldst_va_m[10]
    excpctl_lsu_sun4r_pgsz_b2t0_e <= cat(exu_lsu_rs3_data_e[48], exu_lsu_rs3_data_e[62..61])
    excpctl_lsu_sun4v_pgsz_b2t0_e <= exu_lsu_rs3_data_e[2..0]
    excpctl_lsu_ldst_va_m <= lsu_ldst_va_m[7..0]
    asi_d <= dctldp_asi_d
    lsu_excpctl_asi_state_m <= dctldp_lsu_excpctl_asi_state_m
    lsu_dctl_asi_state_m <= dctldp_lsu_dctl_asi_state_m
    lsu_spu_asi_state_e <= dctldp_lsu_spu_asi_state_e
    lsu_tlu_rsr_data_e <= dctldp_lsu_tlu_rsr_data_e
    lsu_asi_state <= dctldp_lsu_asi_state
    lsu_asi_reg0_t <= dctldp_lsu_asi_reg0
    lsu_asi_reg1_t <= dctldp_lsu_asi_reg1
    lsu_asi_reg2_t <= dctldp_lsu_asi_reg2
    lsu_asi_reg3_t <= dctldp_lsu_asi_reg3
    lsu_t0_pctxt_state_t <= dctldp_lsu_t0_pctxt_state
    lsu_t1_pctxt_state_t <= dctldp_lsu_t1_pctxt_state
    lsu_t2_pctxt_state_t <= dctldp_lsu_t2_pctxt_state
    lsu_t3_pctxt_state_t <= dctldp_lsu_t3_pctxt_state
    lsu_tlu_dside_ctxt_m <= dctldp_lsu_tlu_dside_ctxt_m
    lsu_tlu_pctxt_m <= dctldp_lsu_tlu_pctxt_m
    tlb_ctxt <= dctldp_tlb_ctxt
    lsu_pid_state0_t <= dctldp_lsu_pid_state0
    lsu_pid_state1_t <= dctldp_lsu_pid_state1
    lsu_pid_state2_t <= dctldp_lsu_pid_state2
    lsu_pid_state3_t <= dctldp_lsu_pid_state3
    lsu_dtlb_cam_pid_e <= dctldp_lsu_dtlb_cam_pid_e
    bist_ctl_reg_in <= dctldp_bist_ctl_reg_in
    lsu_iobrdge_rd_data <= dctldp_lsu_iobrdge_rd_data
    lsu_ictag_mrgn <= dctldp_lsu_ictag_mrgn
    lsu_dctag_mrgn <= dctldp_lsu_dctag_mrgn
    lsu_mamem_mrgn <= dctldp_lsu_mamem_mrgn
    lsu_dtlb_mrgn <= dctldp_lsu_dtlb_mrgn
    lsu_itlb_mrgn <= dctldp_lsu_itlb_mrgn
    lsu_local_ldxa_data_g <= dctldp_lsu_local_ldxa_data_g
    lsu_ldst_va_m <= dctldp_lsu_ldst_va_m
    lsu_ldst_va_m_buf <= dctldp_lsu_ldst_va_m_buf
    lsu_tlu_ldst_va_m <= dctldp_lsu_tlu_ldst_va_m
    lsu_tlu_tlb_asi_state_m <= dctldp_lsu_tlu_tlb_asi_state_m
    lsu_ifu_asi_state <= dctldp_lsu_ifu_asi_state
    lsu_tlu_tlb_ldst_va_m <= dctldp_lsu_tlu_tlb_ldst_va_m
    lsu_tlu_tlb_dmp_va_m <= dctldp_lsu_tlu_tlb_dmp_va_m
    lsu_ifu_asi_addr <= dctldp_lsu_ifu_asi_addr
    lsu_diagnstc_wr_addr_e <= dctldp_lsu_diagnstc_wr_addr_e
    lsu_diagnstc_dc_prty_invrt_e <= dctldp_lsu_diagnstc_dc_prty_invrt_e
    lsu_ifu_err_addr <= dctldp_lsu_ifu_err_addr
    lsu_ldst_va_g <= dctldp_lsu_ldst_va_g
    lsu_dp_ctl_reg0 <= dctldp_lsu_dp_ctl_reg0
    lsu_dp_ctl_reg1 <= dctldp_lsu_dp_ctl_reg1
    lsu_dp_ctl_reg2 <= dctldp_lsu_dp_ctl_reg2
    lsu_dp_ctl_reg3 <= dctldp_lsu_dp_ctl_reg3
    lsu_diagnstc_wr_way_e <= dctldp_lsu_diagnstc_wr_way_e
    dctldp_st_rs3_data_g <= st_rs3_data_g[32..0]
    dctldp_tlu_dtlb_tte_tag_w2 <= tlu_dtlb_tte_tag_w2[12..0]
    dctldp_tlu_dtlb_tte_tag_b58t56 <= tlu_dtlb_tte_tag_w2[58..56]
    dctldp_lsu_iobrdge_wr_data <= lsu_iobrdge_wr_data[27..0]
    dva_vld_m_bf <= dctl_dva_vld_m_bf
    lsu_no_spc_pref <= dctl_lsu_no_spc_pref
    lsu_tlu_thrid_d <= dctl_lsu_tlu_thrid_d
    lsu_diagnstc_data_sel <= dctl_lsu_diagnstc_data_sel
    lsu_diagnstc_va_sel <= dctl_lsu_diagnstc_va_sel
    lsu_err_addr_sel <= dctl_lsu_err_addr_sel
    dva_bit_wr_en_e <= dctl_dva_bit_wr_en_e
    dva_wr_adr_e <= dctl_dva_wr_adr_e
    ld_pcx_pkt_g <= dctl_ld_pcx_pkt_g
    lsu_ifu_ldst_cmplt <= dctl_lsu_ifu_ldst_cmplt
    lsu_ifu_itlb_en <= dctl_lsu_ifu_itlb_en
    lsu_ifu_icache_en <= dctl_lsu_ifu_icache_en
    lmq_byp_data_en_w2 <= dctl_lmq_byp_data_en_w2
    lmq_byp_data_fmx_sel <= dctl_lmq_byp_data_fmx_sel
    lmq_byp_data_mxsel0 <= dctl_lmq_byp_data_mxsel0
    lmq_byp_data_mxsel1 <= dctl_lmq_byp_data_mxsel1
    lmq_byp_data_mxsel2 <= dctl_lmq_byp_data_mxsel2
    lmq_byp_data_mxsel3 <= dctl_lmq_byp_data_mxsel3
    lmq_byp_ldxa_mxsel0 <= dctl_lmq_byp_ldxa_mxsel0
    lmq_byp_ldxa_mxsel1 <= dctl_lmq_byp_ldxa_mxsel1
    lmq_byp_ldxa_mxsel2 <= dctl_lmq_byp_ldxa_mxsel2
    lmq_byp_ldxa_mxsel3 <= dctl_lmq_byp_ldxa_mxsel3
    lsu_ld_thrd_byp_sel_e <= dctl_lsu_ld_thrd_byp_sel_e
    dcache_byte_wr_en_e <= dctl_dcache_byte_wr_en_e
    lsu_exu_thr_m <= dctl_lsu_exu_thr_m
    lsu_tlu_tlb_access_tid_m <= dctl_lsu_tlu_tlb_access_tid_m
    lsu_tlb_st_sel_m <= dctl_lsu_tlb_st_sel_m
    lsu_tlu_ctxt_sel_m <= dctl_lsu_tlu_ctxt_sel_m
    lsu_ifu_asi_thrid <= dctl_lsu_ifu_asi_thrid
    lsu_dtag_rsel_m <= dctl_lsu_dtag_rsel_m
    lsu_atomic_pkt2_bsel_g <= dctl_lsu_atomic_pkt2_bsel_g
    lsu_ifu_error_tid <= dctl_lsu_ifu_error_tid
    lsu_blkst_pgnum_m <= dctl_lsu_blkst_pgnum_m
    asi_state_wr_thrd <= dctl_asi_state_wr_thrd
    pctxt_state_wr_thrd <= dctl_pctxt_state_wr_thrd
    sctxt_state_wr_thrd <= dctl_sctxt_state_wr_thrd
    pid_state_wr_en <= dctl_pid_state_wr_en
    lctl_rst <= dctl_lctl_rst
    lsu_ctl_state_wr_en <= dctl_lsu_ctl_state_wr_en
    lsuctl_ctlbits_wr_en <= dctl_lsuctl_ctlbits_wr_en
    dfture_tap_rd_en <= dctl_dfture_tap_rd_en
    misc_ctl_sel_din <= dctl_misc_ctl_sel_din
    lsu_asi_sel_fmx1 <= dctl_lsu_asi_sel_fmx1
    lsu_asi_sel_fmx2 <= dctl_lsu_asi_sel_fmx2
    ldst_sz_m <= dctl_ldst_sz_m
    lsu_tlu_async_ttype_w2 <= dctl_lsu_tlu_async_ttype_w2
    lsu_tlu_async_tid_w2 <= dctl_lsu_tlu_async_tid_w2
    async_tlb_index <= dctl_async_tlb_index
    ld_thrd_byp_mxsel_m <= dctl_ld_thrd_byp_mxsel_m
    morphed_addr_m <= dctl_morphed_addr_m
    lsu_ld_inst_vld_g <= dctl_lsu_ld_inst_vld_g
    lsu_dcache_rand <= dctl_lsu_dcache_rand
    lsu_encd_way_hit <= dctl_lsu_encd_way_hit
    lsu_dcache_fill_addr_e <= dctl_lsu_dcache_fill_addr_e
    lsu_dcache_fill_addr_e_err <= dctl_lsu_dcache_fill_addr_e_err
    lsu_thread_g <= dctl_lsu_thread_g
    lsu_bist_rsel_way_e <= dctl_lsu_bist_rsel_way_e
    lsu_dcache_fill_way_e <= dctl_lsu_dcache_fill_way_e
    lsu_outstanding_rmo_st_max <= dctl_lsu_outstanding_rmo_st_max
    dctl_lsu_tte_data_cp_g <= tlb_rd_tte_data[7]
    dctl_lsu_ldst_va_b12_b11_m <= lsu_ldst_va_m[12..11]
    dctl_lsu_ldst_va_b7_b0_m <= lsu_ldst_va_m[7..0]
    dctl_lsu_iobrdge_tap_rq_type_b8 <= lsu_iobrdge_tap_rq_type[8]
    dctl_lsu_iobrdge_tap_rq_type_b6_b3 <= lsu_iobrdge_tap_rq_type[6..3]
    dctl_lsu_iobrdge_tap_rq_type_b1_b0 <= lsu_iobrdge_tap_rq_type[1..0]
    dctl_lsu_ifu_err_addr_b39 <= lsu_ifu_err_addr[35]
    dcache_rdata_wb_buf <= dcdp_dcache_rdata_wb_buf
    mbist_dcache_data_in <= dcdp_mbist_dcache_data_in
    lsu_exu_dfill_data_w2 <= dcdp_lsu_exu_dfill_data_w2
    lsu_ffu_ld_data <= dcdp_lsu_ffu_ld_data
    stb_rdata_ramc_buf <= dcdp_stb_rdata_ramc_buf
    dcdp_stb_rdata_ramc <= stb_rdata_ramc[14..9]
    tlb_rd_tte_tag <= dtlb_tlb_rd_tte_tag
    tlb_rd_tte_data <= dtlb_tlb_rd_tte_data
    tlb_pgnum <= dtlb_tlb_pgnum
    tlb_pgnum_crit <= dtlb_tlb_pgnum_crit
    cache_way_hit <= dtlb_cache_way_hit
    dtlb_tlb_cam_key <= cat(
      exu_lsu_ldst_va_e[47..28], lit(1, width: 1), exu_lsu_ldst_va_e[27..22], lit(1, width: 1),
      exu_lsu_ldst_va_e[21..16], lit(1, width: 1), exu_lsu_ldst_va_e[15..13], lit(1, width: 1),
      lsu_dtlb_cam_real_e, lsu_dtlb_cam_real_e
    )
    dtlb_cache_ptag_w0 <= cat(dtag_rdata_w0_m[28..0], lsu_ldst_va_m[10])
    dtlb_cache_ptag_w1 <= cat(dtag_rdata_w1_m[28..0], lsu_ldst_va_m[10])
    dtlb_cache_ptag_w2 <= cat(dtag_rdata_w2_m[28..0], lsu_ldst_va_m[10])
    dtlb_cache_ptag_w3 <= cat(dtag_rdata_w3_m[28..0], lsu_ldst_va_m[10])
    dtlb_tlb_bypass_va <= exu_lsu_ldst_va_e[12..10]
    stb_data_wr_ptr <= stb_rwctl_stb_data_wr_ptr
    stb_data_rd_ptr <= stb_rwctl_stb_data_rd_ptr
    stb_wdata_ramd_b75_b64 <= stb_rwctl_stb_wdata_ramd_b75_b64
    stb_cam_cm_tid <= stb_rwctl_stb_cam_cm_tid
    stb_ldst_byte_msk <= stb_rwctl_stb_ldst_byte_msk
    stb_ldst_byte_msk_min <= stb_rwctl_stb_ldst_byte_msk_min
    stb_cam_rw_ptr <= stb_rwctl_stb_cam_rw_ptr
    ld_rawp_st_ackid_w2 <= stb_rwctl_ld_rawp_st_ackid_w2
    stb_flush_st_g <= stb_rwctl_stb_flush_st_g
    stb_cam_wvld_m <= stb_rwctl_stb_cam_wvld_m
    lsu_st_rq_type_m <= stb_rwctl_lsu_st_rq_type_m
    lsu_stb_data_early_sel_e <= stb_rwctl_lsu_stb_data_early_sel_e
    stb_thrd_en_g <= stb_rwctl_stb_thrd_en_g
    lsu_stb_va_m <= stb_rwctl_lsu_stb_va_m
    lsu_stb_empty_buf <= stb_rwctl_lsu_stb_empty_buf
    lsu_spu_stb_empty <= stb_rwctl_lsu_spu_stb_empty
    lsu_ifu_stbcnt0 <= stb_rwctl_lsu_ifu_stbcnt0
    lsu_ifu_stbcnt1 <= stb_rwctl_lsu_ifu_stbcnt1
    lsu_ifu_stbcnt2 <= stb_rwctl_lsu_ifu_stbcnt2
    lsu_ifu_stbcnt3 <= stb_rwctl_lsu_ifu_stbcnt3
    stb_rwctl_lsu_ldst_va_m <= lsu_ldst_va_m[9..0]
    stb_rwctl_ffu_lsu_blk_st_tid_m <= ffu_lsu_data[77..76]
    stb_rwctl_tlb_pgnum_b39_g <= tlb_pgnum_buf[29]
    stb_rwctl_stb_rdata_ramc_b8t0 <= stb_rdata_ramc[8..0]
    stb_rdata_ramd_buf <= stb_rwdp_stb_rdata_ramd_buf
    lsu_stb_st_data_g <= stb_rwdp_lsu_stb_st_data_g
    stb_rwdp_ffu_lsu_data <= ffu_lsu_data[63..0]
    stb_rwdp_stb_rdata_ramd <= stb_rdata_ramd[69..0]
    stb_rwdp_stb_rdata_ramd_b74 <= stb_rdata_ramd[74]
    stb_rdata_ramc <= stb_cam_stb_rdata_ramc
    stb_ld_full_raw <= stb_cam_stb_ld_full_raw
    stb_ld_partial_raw <= stb_cam_stb_ld_partial_raw
    stb_cam_hit_ptr <= stb_cam_stb_cam_hit_ptr
    stb_cam_stb_camwr_data <= cat(lsu_stb_va_m, stb_ldst_byte_msk_min)
    stb_cam_stb_cam_rw_ptr <= stb_cam_rw_ptr[2..0]
    stb_cam_stb_cam_rw_tid <= stb_cam_rw_ptr[4..3]
    stb_rdata_ramd <= stb_data_dout
    stb_data_nib_wr_en <= lit(0xfffff, width: 20)
    stb_data_din <= cat(lit(0, width: 4), stb_wdata_ramd_b75_b64, lsu_stb_st_data_g)
    stb0_clk_en_l <= stb_ctl0_stb_clk_en_l
    stb0_crnt_ack_id <= stb_ctl0_stb_crnt_ack_id
    stb0_l2b_addr <= stb_ctl0_stb_l2bnk_addr
    stb0_atm_rq_type <= stb_ctl0_stb_atm_rq_type
    stb_wrptr0 <= stb_ctl0_stb_wrptr
    stb_pcx_rptr0 <= stb_ctl0_stb_pcx_rptr
    stb_wrptr0_prev <= stb_ctl0_stb_wrptr_prev
    stb_state_ced0 <= stb_ctl0_stb_state_ced_mod
    stb_state_vld0 <= stb_ctl0_stb_state_vld_out
    lsu_stbcnt0 <= stb_ctl0_lsu_stbcnt
    stb_ctl0_thrd_en_g <= stb_thrd_en_g[0]
    stb_ctl0_pcx_rq_for_stb <= pcx_rq_for_stb[0]
    stb_ctl0_st_ack_dq_stb <= lsu_st_ack_dq_stb[0]
    stb_ctl0_stb_flush_st_g <= stb_flush_st_g[0]
    stb_ctl0_stb_cam_wvld_m <= stb_cam_wvld_m[0]
    stb_ctl0_flshinst_rst <= lsu_dfq_flsh_cmplt[0]
    stb_ctl0_stb_alt_addr <= lsu_blkst_pgnum_m[29..27]
    stb_ctl0_lsu_outstanding_rmo_st_max <= lsu_outstanding_rmo_st_max[0]
    stb_ctl0_st_dtlb_perr_g <= lsu_st_dtlb_perr_g[0]
    stb0_state_si_0 <= stb_ctldp0_stb_state_si_0
    stb0_state_si_1 <= stb_ctldp0_stb_state_si_1
    stb0_state_si_2 <= stb_ctldp0_stb_state_si_2
    stb0_state_si_3 <= stb_ctldp0_stb_state_si_3
    stb0_state_si_4 <= stb_ctldp0_stb_state_si_4
    stb0_state_si_5 <= stb_ctldp0_stb_state_si_5
    stb0_state_si_6 <= stb_ctldp0_stb_state_si_6
    stb0_state_si_7 <= stb_ctldp0_stb_state_si_7
    stb0_state_rtype_0 <= stb_ctldp0_stb_state_rtype_0
    stb0_state_rtype_1 <= stb_ctldp0_stb_state_rtype_1
    stb0_state_rtype_2 <= stb_ctldp0_stb_state_rtype_2
    stb0_state_rtype_3 <= stb_ctldp0_stb_state_rtype_3
    stb0_state_rtype_4 <= stb_ctldp0_stb_state_rtype_4
    stb0_state_rtype_5 <= stb_ctldp0_stb_state_rtype_5
    stb0_state_rtype_6 <= stb_ctldp0_stb_state_rtype_6
    stb0_state_rtype_7 <= stb_ctldp0_stb_state_rtype_7
    stb0_state_rmo <= stb_ctldp0_stb_state_rmo
    stb_ctldp0_lsu_stb_va_m <= lsu_stb_va_m[4..3]
    stb1_clk_en_l <= stb_ctl1_stb_clk_en_l
    stb1_crnt_ack_id <= stb_ctl1_stb_crnt_ack_id
    stb1_l2b_addr <= stb_ctl1_stb_l2bnk_addr
    stb1_atm_rq_type <= stb_ctl1_stb_atm_rq_type
    stb_wrptr1 <= stb_ctl1_stb_wrptr
    stb_pcx_rptr1 <= stb_ctl1_stb_pcx_rptr
    stb_wrptr1_prev <= stb_ctl1_stb_wrptr_prev
    stb_state_ced1 <= stb_ctl1_stb_state_ced_mod
    stb_state_vld1 <= stb_ctl1_stb_state_vld_out
    lsu_stbcnt1 <= stb_ctl1_lsu_stbcnt
    stb_ctl1_thrd_en_g <= stb_thrd_en_g[1]
    stb_ctl1_pcx_rq_for_stb <= pcx_rq_for_stb[1]
    stb_ctl1_st_ack_dq_stb <= lsu_st_ack_dq_stb[1]
    stb_ctl1_stb_flush_st_g <= stb_flush_st_g[1]
    stb_ctl1_stb_cam_wvld_m <= stb_cam_wvld_m[1]
    stb_ctl1_flshinst_rst <= lsu_dfq_flsh_cmplt[1]
    stb_ctl1_stb_alt_addr <= lsu_blkst_pgnum_m[29..27]
    stb_ctl1_lsu_outstanding_rmo_st_max <= lsu_outstanding_rmo_st_max[1]
    stb_ctl1_st_dtlb_perr_g <= lsu_st_dtlb_perr_g[1]
    stb1_state_si_0 <= stb_ctldp1_stb_state_si_0
    stb1_state_si_1 <= stb_ctldp1_stb_state_si_1
    stb1_state_si_2 <= stb_ctldp1_stb_state_si_2
    stb1_state_si_3 <= stb_ctldp1_stb_state_si_3
    stb1_state_si_4 <= stb_ctldp1_stb_state_si_4
    stb1_state_si_5 <= stb_ctldp1_stb_state_si_5
    stb1_state_si_6 <= stb_ctldp1_stb_state_si_6
    stb1_state_si_7 <= stb_ctldp1_stb_state_si_7
    stb1_state_rtype_0 <= stb_ctldp1_stb_state_rtype_0
    stb1_state_rtype_1 <= stb_ctldp1_stb_state_rtype_1
    stb1_state_rtype_2 <= stb_ctldp1_stb_state_rtype_2
    stb1_state_rtype_3 <= stb_ctldp1_stb_state_rtype_3
    stb1_state_rtype_4 <= stb_ctldp1_stb_state_rtype_4
    stb1_state_rtype_5 <= stb_ctldp1_stb_state_rtype_5
    stb1_state_rtype_6 <= stb_ctldp1_stb_state_rtype_6
    stb1_state_rtype_7 <= stb_ctldp1_stb_state_rtype_7
    stb1_state_rmo <= stb_ctldp1_stb_state_rmo
    stb_ctldp1_lsu_stb_va_m <= lsu_stb_va_m[4..3]
    stb2_clk_en_l <= stb_ctl2_stb_clk_en_l
    stb2_crnt_ack_id <= stb_ctl2_stb_crnt_ack_id
    stb2_l2b_addr <= stb_ctl2_stb_l2bnk_addr
    stb2_atm_rq_type <= stb_ctl2_stb_atm_rq_type
    stb_wrptr2 <= stb_ctl2_stb_wrptr
    stb_pcx_rptr2 <= stb_ctl2_stb_pcx_rptr
    stb_wrptr2_prev <= stb_ctl2_stb_wrptr_prev
    stb_state_ced2 <= stb_ctl2_stb_state_ced_mod
    stb_state_vld2 <= stb_ctl2_stb_state_vld_out
    lsu_stbcnt2 <= stb_ctl2_lsu_stbcnt
    stb_ctl2_thrd_en_g <= stb_thrd_en_g[2]
    stb_ctl2_pcx_rq_for_stb <= pcx_rq_for_stb[2]
    stb_ctl2_st_ack_dq_stb <= lsu_st_ack_dq_stb[2]
    stb_ctl2_stb_flush_st_g <= stb_flush_st_g[2]
    stb_ctl2_stb_cam_wvld_m <= stb_cam_wvld_m[2]
    stb_ctl2_flshinst_rst <= lsu_dfq_flsh_cmplt[2]
    stb_ctl2_stb_alt_addr <= lsu_blkst_pgnum_m[29..27]
    stb_ctl2_lsu_outstanding_rmo_st_max <= lsu_outstanding_rmo_st_max[2]
    stb_ctl2_st_dtlb_perr_g <= lsu_st_dtlb_perr_g[2]
    stb2_state_si_0 <= stb_ctldp2_stb_state_si_0
    stb2_state_si_1 <= stb_ctldp2_stb_state_si_1
    stb2_state_si_2 <= stb_ctldp2_stb_state_si_2
    stb2_state_si_3 <= stb_ctldp2_stb_state_si_3
    stb2_state_si_4 <= stb_ctldp2_stb_state_si_4
    stb2_state_si_5 <= stb_ctldp2_stb_state_si_5
    stb2_state_si_6 <= stb_ctldp2_stb_state_si_6
    stb2_state_si_7 <= stb_ctldp2_stb_state_si_7
    stb2_state_rtype_0 <= stb_ctldp2_stb_state_rtype_0
    stb2_state_rtype_1 <= stb_ctldp2_stb_state_rtype_1
    stb2_state_rtype_2 <= stb_ctldp2_stb_state_rtype_2
    stb2_state_rtype_3 <= stb_ctldp2_stb_state_rtype_3
    stb2_state_rtype_4 <= stb_ctldp2_stb_state_rtype_4
    stb2_state_rtype_5 <= stb_ctldp2_stb_state_rtype_5
    stb2_state_rtype_6 <= stb_ctldp2_stb_state_rtype_6
    stb2_state_rtype_7 <= stb_ctldp2_stb_state_rtype_7
    stb2_state_rmo <= stb_ctldp2_stb_state_rmo
    stb_ctldp2_lsu_stb_va_m <= lsu_stb_va_m[4..3]
    stb3_clk_en_l <= stb_ctl3_stb_clk_en_l
    stb3_crnt_ack_id <= stb_ctl3_stb_crnt_ack_id
    stb3_l2b_addr <= stb_ctl3_stb_l2bnk_addr
    stb3_atm_rq_type <= stb_ctl3_stb_atm_rq_type
    stb_wrptr3 <= stb_ctl3_stb_wrptr
    stb_pcx_rptr3 <= stb_ctl3_stb_pcx_rptr
    stb_wrptr3_prev <= stb_ctl3_stb_wrptr_prev
    stb_state_ced3 <= stb_ctl3_stb_state_ced_mod
    stb_state_vld3 <= stb_ctl3_stb_state_vld_out
    lsu_stbcnt3 <= stb_ctl3_lsu_stbcnt
    stb_ctl3_thrd_en_g <= stb_thrd_en_g[3]
    stb_ctl3_pcx_rq_for_stb <= pcx_rq_for_stb[3]
    stb_ctl3_st_ack_dq_stb <= lsu_st_ack_dq_stb[3]
    stb_ctl3_stb_flush_st_g <= stb_flush_st_g[3]
    stb_ctl3_stb_cam_wvld_m <= stb_cam_wvld_m[3]
    stb_ctl3_flshinst_rst <= lsu_dfq_flsh_cmplt[3]
    stb_ctl3_stb_alt_addr <= lsu_blkst_pgnum_m[29..27]
    stb_ctl3_lsu_outstanding_rmo_st_max <= lsu_outstanding_rmo_st_max[3]
    stb_ctl3_st_dtlb_perr_g <= lsu_st_dtlb_perr_g[3]
    stb3_state_si_0 <= stb_ctldp3_stb_state_si_0
    stb3_state_si_1 <= stb_ctldp3_stb_state_si_1
    stb3_state_si_2 <= stb_ctldp3_stb_state_si_2
    stb3_state_si_3 <= stb_ctldp3_stb_state_si_3
    stb3_state_si_4 <= stb_ctldp3_stb_state_si_4
    stb3_state_si_5 <= stb_ctldp3_stb_state_si_5
    stb3_state_si_6 <= stb_ctldp3_stb_state_si_6
    stb3_state_si_7 <= stb_ctldp3_stb_state_si_7
    stb3_state_rtype_0 <= stb_ctldp3_stb_state_rtype_0
    stb3_state_rtype_1 <= stb_ctldp3_stb_state_rtype_1
    stb3_state_rtype_2 <= stb_ctldp3_stb_state_rtype_2
    stb3_state_rtype_3 <= stb_ctldp3_stb_state_rtype_3
    stb3_state_rtype_4 <= stb_ctldp3_stb_state_rtype_4
    stb3_state_rtype_5 <= stb_ctldp3_stb_state_rtype_5
    stb3_state_rtype_6 <= stb_ctldp3_stb_state_rtype_6
    stb3_state_rtype_7 <= stb_ctldp3_stb_state_rtype_7
    stb3_state_rmo <= stb_ctldp3_stb_state_rmo
    stb_ctldp3_lsu_stb_va_m <= lsu_stb_va_m[4..3]
    lsu_va_wtchpt_addr <= qdp1_lsu_va_wtchpt_addr
    spc_pcx_data_pa <= qdp1_spc_pcx_data_pa
    dtag_wdata_m <= qdp1_dtag_wdata_m
    lmq0_byp_misc_sz <= qdp1_lmq0_byp_misc_sz
    lmq1_byp_misc_sz <= qdp1_lmq1_byp_misc_sz
    lmq2_byp_misc_sz <= qdp1_lmq2_byp_misc_sz
    lmq3_byp_misc_sz <= qdp1_lmq3_byp_misc_sz
    lsu_byp_misc_sz_e <= qdp1_lsu_byp_misc_sz_e
    lmq_ld_rd1 <= qdp1_lmq_ld_rd1
    lmq0_ld_rq_type <= qdp1_lmq0_ld_rq_type
    lmq1_ld_rq_type <= qdp1_lmq1_ld_rq_type
    lmq2_ld_rq_type <= qdp1_lmq2_ld_rq_type
    lmq3_ld_rq_type <= qdp1_lmq3_ld_rq_type
    lmq0_pcx_pkt_addr <= qdp1_lmq0_pcx_pkt_addr
    lmq1_pcx_pkt_addr <= qdp1_lmq1_pcx_pkt_addr
    lmq2_pcx_pkt_addr <= qdp1_lmq2_pcx_pkt_addr
    lmq3_pcx_pkt_addr <= qdp1_lmq3_pcx_pkt_addr
    lsu_mmu_rs3_data_g <= qdp1_lsu_mmu_rs3_data_g
    lsu_tlu_rs3_data_g <= qdp1_lsu_tlu_rs3_data_g
    lsu_diagnstc_wr_data_e <= qdp1_lsu_diagnstc_wr_data_e
    lsu_ifu_stxa_data <= qdp1_lsu_ifu_stxa_data
    lsu_ifu_ld_icache_index <= qdp1_lsu_ifu_ld_icache_index
    lsu_ifu_ld_pcxpkt_tid <= qdp1_lsu_ifu_ld_pcxpkt_tid
    lsu_error_pa_m <= qdp1_lsu_error_pa_m
    st_rs3_data_g <= qdp1_st_rs3_data_g
    lsu_ldst_va_way_g <= qdp1_lsu_ldst_va_way_g
    dcache_alt_data_w0_m <= qdp1_dcache_alt_data_w0_m
    qdp1_stb_rdata_ramd <= stb_rdata_ramd[75..0]
    qdp1_stb_rdata_ramc <= stb_rdata_ramc[44..9]
    qdp1_lsu_iobrdge_rd_data <= cat(lit(0, width: 16), lsu_iobrdge_rd_data[27..0])
    qdp1_tlb_pgnum <= tlb_pgnum_buf[29..3]
    lsu_l2fill_data <= qdp2_lsu_l2fill_data
    dfq_wdata <= qdp2_dfq_wdata
    dfq_tid <= qdp2_dfq_tid
    lsu_dcache_fill_data_e <= qdp2_lsu_dcache_fill_data_e
    lsu_ifu_cpxpkt_i1 <= qdp2_lsu_ifill_pkt
    lsu_pcx_fwd_pkt <= qdp2_lsu_pcx_fwd_pkt
    lsu_cpx_pkt_tid <= qdp2_lsu_cpx_pkt_tid
    lsu_cpx_pkt_invwy <= qdp2_lsu_cpx_pkt_invwy
    lsu_cpx_pkt_inv_pa <= qdp2_lsu_cpx_pkt_inv_pa
    lsu_dfq_byp_type <= qdp2_lsu_dfq_byp_type
    lsu_dfq_byp_tid <= qdp2_lsu_dfq_byp_tid
    lsu_cpu_inv_data_b13to9 <= qdp2_lsu_cpu_inv_data_b13to9
    lsu_cpu_inv_data_b7to2 <= qdp2_lsu_cpu_inv_data_b7to2
    lsu_iobrdge_wr_data <= qdp2_lsu_iobrdge_wr_data
    lsu_iobrdge_tap_rq_type <= qdp2_lsu_iobrdge_tap_rq_type
    lsu_cpx_pkt_perror_set <= qdp2_lsu_cpx_pkt_perror_set
    lsu_cpx_pkt_ld_err <= qdp2_lsu_cpx_pkt_ld_err
    lsu_dfq_byp_stack_adr_b54 <= qdp2_lsu_dfq_byp_stack_adr_b54
    lsu_dfq_byp_stack_wrway <= qdp2_lsu_dfq_byp_stack_wrway
    dcache_iob_addr_e <= qdp2_dcache_iob_addr_e
    st_dcfill_addr <= qdp2_st_dcfill_addr
    lsu_st_way_e <= qdp2_lsu_st_way_e
    lsu_dcache_iob_way_e <= qdp2_lsu_dcache_iob_way_e
    lsu_st_dcfill_size_e <= qdp2_lsu_st_dcfill_size_e
    dfq_rdata <= dfq_dout
    dfq_din <= cat(
      dfq_wdata[151..131], lsu_cpx_stack_dcfill_vld_b130, dfq_wdata[129], lsu_cpx_stack_icfill_vld,
      dfq_wdata[127..0]
    )
    lsu_sscan_data <= cat(qctl2_lsu_dfq_vld_entry_w, dctl_lsu_sscan_data, qctl1_lsu_sscan_data)
    lsu_stb_empty <= cat(
      stb_ctl3_lsu_stb_empty, stb_ctl2_lsu_stb_empty, stb_ctl1_lsu_stb_empty, stb_ctl0_lsu_stb_empty
    )
    stb_rd_for_pcx <= cat(
      stb_ctl3_stb_rd_for_pcx, stb_ctl2_stb_rd_for_pcx, stb_ctl1_stb_rd_for_pcx,
      stb_ctl0_stb_rd_for_pcx
    )
    lsu_stb_rmo_st_issue <= cat(
      stb_ctl3_stb_rmo_st_issue, stb_ctl2_stb_rmo_st_issue, stb_ctl1_stb_rmo_st_issue,
      stb_ctl0_stb_rmo_st_issue
    )
    lsu_tlu_stb_full_w2_t <= cat(stb_ctl3_stb_full, stb_ctl2_stb_full, stb_ctl1_stb_full, stb_ctl0_stb_full)
    lsu_st_pcx_rq_kill_w2 <= cat(
      stb_ctl3_st_pcx_rq_kill_w2, stb_ctl2_st_pcx_rq_kill_w2, stb_ctl1_st_pcx_rq_kill_w2,
      stb_ctl0_st_pcx_rq_kill_w2
    )
  end
end
