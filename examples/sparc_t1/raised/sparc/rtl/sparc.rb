# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc.v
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

# design/sys/iop/sparc/rtl/sparc.v:28 (fixed configuration)
class Sparc < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc"
  end

  input :phase_10ps
  output :retire_valid
  output :retire_strand, width: 2
  output :retire_pc, width: 48
  output :retire_pa, width: 40
  input :fast_boot
  output :spc_pcx_req_pq, width: 5
  output :spc_pcx_atom_pq
  output :spc_pcx_data_pa, width: 124
  output :spc_sscan_so
  output :spc_scanout0
  output :spc_scanout1
  output :tst_ctu_mbist_done
  output :tst_ctu_mbist_fail
  output :spc_efc_ifuse_data
  output :spc_efc_dfuse_data
  input :pcx_spc_grant_px, width: 5
  input :cpx_spc_data_rdy_cx2
  input :cpx_spc_data_cx2, width: 145
  input :const_cpuid, width: 4
  input :const_maskid, width: 8
  input :ctu_tck
  input :ctu_sscan_se
  input :ctu_sscan_snap
  input :ctu_sscan_tid, width: 4
  input :ctu_tst_mbist_enable
  input :efc_spc_fuse_clk1
  input :efc_spc_fuse_clk2
  input :efc_spc_ifuse_ashift
  input :efc_spc_ifuse_dshift
  input :efc_spc_ifuse_data
  input :efc_spc_dfuse_ashift
  input :efc_spc_dfuse_dshift
  input :efc_spc_dfuse_data
  input :ctu_tst_macrotest
  input :ctu_tst_scan_disable
  input :ctu_tst_short_chain
  input :global_shift_enable
  input :ctu_tst_scanmode
  input :spc_scanin0
  input :spc_scanin1
  input :cluster_cken
  input :gclk
  input :cmp_grst_l
  input :cmp_arst_l
  input :ctu_tst_pre_grst_l
  input :adbginit_l
  input :gdbginit_l

  wire :tlu_dsfsr_flt_vld, width: 4
  wire :tlu_lsu_int_ld_ill_va_w2
  wire :lsu_tlu_ldst_va_m, width: 10
  wire :lsu_ifu_stxa_data, width: 48
  wire :lsu_tlu_misalign_addr_ldst_atm_m
  wire :tlu_ifu_sftint_vld, width: 4
  wire :tlu_hintp_vld, width: 4
  wire :tlu_rerr_vld, width: 4
  wire :lsu_exu_ldst_miss_g2
  wire :lsu_ifu_ldst_miss_w
  wire :lsu_exu_dfill_vld_g
  wire :lsu_exu_dfill_data_g, width: 64
  wire :tlu_sscan_test_data, width: 63
  wire :lsu_ifu_tlb_data_ue
  wire :lsu_ifu_tlb_tag_ue
  wire :ifu_tlu_imm_asi_d, width: 9
  wire :ifu_lsu_wsr_inst_d
  wire :ifu_exu_wsr_inst_d
  wire :tlu_hpstate_enb, width: 4
  wire :tlu_hpstate_priv, width: 4
  wire :tlu_hpstate_ibe, width: 4
  wire :short_scan0_1
  wire :short_scan0_2
  wire :short_scan0_3
  wire :short_scan0_4
  wire :short_scan0_5
  wire :short_scan0_6
  wire :scan0_1
  wire :scan0_2
  wire :scan0_3
  wire :scan0_4
  wire :scan0_5
  wire :scan0_6
  wire :scan0_7
  wire :short_scan1_1
  wire :short_scan1_2
  wire :short_scan1_3
  wire :short_scan1_4
  wire :short_scan1_5
  wire :scan1_1
  wire :scan1_2
  wire :scan1_3
  wire :scan1_4
  wire :scan1_5
  wire :lsu_t0_pctxt_state, width: 13
  wire :lsu_t1_pctxt_state, width: 13
  wire :lsu_t2_pctxt_state, width: 13
  wire :lsu_t3_pctxt_state, width: 13
  wire :bist_ctl_reg_in, width: 7
  wire :bist_ctl_reg_out, width: 11
  wire :bist_ctl_reg_wr_en
  wire :cpx_spc_data_cx2_buf, width: 145
  wire :cpx_spc_data_cx3, width: 145
  wire :cpx_spc_data_rdy_cx2_buf
  wire :cpx_spc_data_rdy_cx3
  wire :exu_ffu_wsr_inst_e
  wire :exu_ifu_brpc_e, width: 48
  wire :exu_ifu_cc_d, width: 8
  wire :exu_ifu_ecc_ce_m
  wire :exu_ifu_ecc_ue_m
  wire :exu_ifu_err_reg_m, width: 8
  wire :exu_ifu_err_synd_m, width: 8
  wire :exu_ifu_inj_ack
  wire :exu_ifu_longop_done_g, width: 4
  wire :exu_ifu_oddwin_s, width: 4
  wire :exu_ifu_regn_e
  wire :exu_ifu_regz_e
  wire :exu_ifu_spill_e
  wire :exu_ifu_va_oor_m
  wire :exu_lsu_early_va_e, width: 8
  wire :exu_lsu_ldst_va_e, width: 48
  wire :exu_lsu_priority_trap_m
  wire :exu_lsu_rs2_data_e, width: 64
  wire :exu_lsu_rs3_data_e, width: 64
  wire :exu_mmu_early_va_e, width: 8
  wire :exu_mul_input_vld
  wire :exu_mul_rs1_data, width: 64
  wire :exu_mul_rs2_data, width: 64
  wire :exu_spu_rs3_data_e, width: 64
  wire :exu_tlu_ccr0_w, width: 8
  wire :exu_tlu_ccr1_w, width: 8
  wire :exu_tlu_ccr2_w, width: 8
  wire :exu_tlu_ccr3_w, width: 8
  wire :exu_tlu_cwp0_w, width: 3
  wire :exu_tlu_cwp1_w, width: 3
  wire :exu_tlu_cwp2_w, width: 3
  wire :exu_tlu_cwp3_w, width: 3
  wire :exu_tlu_cwp_cmplt
  wire :exu_tlu_cwp_cmplt_tid, width: 2
  wire :exu_tlu_cwp_retry
  wire :exu_tlu_misalign_addr_jmpl_rtn_m
  wire :exu_tlu_spill
  wire :exu_tlu_spill_other
  wire :exu_tlu_spill_tid, width: 2
  wire :exu_tlu_spill_wtype, width: 3
  wire :exu_tlu_ttype_m, width: 9
  wire :exu_tlu_ttype_vld_m
  wire :exu_tlu_va_oor_jl_ret_m
  wire :exu_tlu_va_oor_m
  wire :exu_tlu_wsr_data_m, width: 64
  wire :ffu_exu_rsr_data_m, width: 64
  wire :ffu_ifu_cc_vld_w2, width: 4
  wire :ffu_ifu_cc_w2, width: 8
  wire :ffu_ifu_ecc_ce_w2
  wire :ffu_ifu_ecc_ue_w2
  wire :ffu_ifu_err_reg_w2, width: 6
  wire :ffu_ifu_err_synd_w2, width: 14
  wire :ffu_ifu_fpop_done_w2
  wire :ffu_ifu_fst_ce_w
  wire :ffu_ifu_inj_ack
  wire :ffu_ifu_stallreq
  wire :ffu_ifu_tid_w2, width: 2
  wire :ffu_lsu_blk_st_e
  wire :ffu_lsu_blk_st_va_e, width: 3
  wire :ffu_lsu_data, width: 81
  wire :ffu_lsu_fpop_rq_vld
  wire :ffu_lsu_kill_fst_w
  wire :ffu_tlu_fpu_cmplt
  wire :ffu_tlu_fpu_tid, width: 2
  wire :ffu_tlu_ill_inst_m
  wire :ffu_tlu_trap_ieee754
  wire :ffu_tlu_trap_other
  wire :ffu_tlu_trap_ue
  wire :ifu_exu_addr_mask_d
  wire :ifu_exu_aluop_d, width: 3
  wire :ifu_exu_casa_d
  wire :ifu_exu_dbrinst_d
  wire :ifu_exu_disable_ce_e
  wire :ifu_exu_dontmv_regz0_e
  wire :ifu_exu_dontmv_regz1_e
  wire :ifu_exu_ecc_mask, width: 8
  wire :ifu_exu_enshift_d
  wire :ifu_exu_flushw_e
  wire :ifu_exu_ialign_d
  wire :ifu_exu_imm_data_d, width: 32
  wire :ifu_exu_inj_irferr
  wire :ifu_exu_inst_vld_e
  wire :ifu_exu_inst_vld_w
  wire :ifu_exu_invert_d
  wire :ifu_exu_kill_e
  wire :ifu_exu_muldivop_d, width: 5
  wire :ifu_exu_muls_d
  wire :ifu_exu_nceen_e
  wire :ifu_exu_pc_d, width: 48
  wire :ifu_exu_pcver_e, width: 64
  wire :ifu_exu_range_check_jlret_d
  wire :ifu_exu_range_check_other_d
  wire :ifu_exu_rd_d, width: 5
  wire :ifu_exu_rd_exusr_e
  wire :ifu_exu_rd_ffusr_e
  wire :ifu_exu_rd_ifusr_e
  wire :ifu_exu_ren1_s
  wire :ifu_exu_ren2_s
  wire :ifu_exu_ren3_s
  wire :ifu_exu_restore_d
  wire :ifu_exu_restored_e
  wire :ifu_exu_return_d
  wire :ifu_exu_rs1_s, width: 5
  wire :ifu_exu_rs1_vld_d
  wire :ifu_exu_rs2_s, width: 5
  wire :ifu_exu_rs2_vld_d
  wire :ifu_exu_rs3_s, width: 5
  wire :ifu_exu_rs3e_vld_d
  wire :ifu_exu_rs3o_vld_d
  wire :ifu_exu_save_d
  wire :ifu_exu_saved_e
  wire :ifu_exu_setcc_d
  wire :ifu_exu_sethi_inst_d
  wire :ifu_exu_shiftop_d, width: 3
  wire :ifu_exu_tagop_d
  wire :ifu_exu_tcc_e
  wire :ifu_exu_tid_s2, width: 2
  wire :ifu_exu_ttype_vld_m
  wire :ifu_exu_tv_d
  wire :ifu_exu_use_rsr_e_l
  wire :ifu_exu_usecin_d
  wire :ifu_exu_useimm_d
  wire :ifu_exu_wen_d
  wire :ifu_ffu_fcc_num_d, width: 2
  wire :ifu_ffu_fld_d
  wire :ifu_ffu_fpop1_d
  wire :ifu_ffu_fpop2_d
  wire :ifu_ffu_fpopcode_d, width: 9
  wire :ifu_ffu_frd_d, width: 5
  wire :ifu_ffu_frs1_d, width: 5
  wire :ifu_ffu_frs2_d, width: 5
  wire :ifu_ffu_fst_d
  wire :ifu_ffu_inj_frferr
  wire :ifu_ffu_ldfsr_d
  wire :ifu_ffu_ldst_size_d
  wire :ifu_ffu_ldxfsr_d
  wire :ifu_ffu_mvcnd_m
  wire :ifu_ffu_quad_op_e
  wire :ifu_ffu_stfsr_d
  wire :ifu_ffu_visop_d
  wire :ifu_lsu_alt_space_d
  wire :ifu_lsu_alt_space_e
  wire :ifu_lsu_asi_ack
  wire :ifu_lsu_asi_rd_unc
  wire :ifu_lsu_casa_e
  wire :ifu_lsu_destid_s, width: 3
  wire :ifu_lsu_error_inj, width: 4
  wire :ifu_lsu_fwd_data_vld
  wire :ifu_lsu_fwd_wr_ack
  wire :ifu_lsu_ibuf_busy
  wire :ifu_lsu_imm_asi_d, width: 8
  wire :ifu_lsu_imm_asi_vld_d
  wire :ifu_lsu_inv_clear
  wire :ifu_lsu_ld_inst_e
  wire :ifu_lsu_ldst_dbl_e
  wire :ifu_lsu_ldst_fp_e
  wire :ifu_lsu_ldst_size_e, width: 2
  wire :ifu_lsu_ldstub_e
  wire :ifu_lsu_ldxa_data_vld_w2
  wire :ifu_lsu_ldxa_data_w2, width: 64
  wire :ifu_lsu_ldxa_illgl_va_w2
  wire :ifu_lsu_ldxa_tid_w2, width: 2
  wire :ifu_lsu_memref_d
  wire :ifu_lsu_nceen, width: 4
  wire :ifu_lsu_pcxpkt_e, width: 52
  wire :ifu_lsu_pcxreq_d
  wire :ifu_lsu_pref_inst_e
  wire :ifu_lsu_rd_e, width: 5
  wire :ifu_lsu_sign_ext_e
  wire :ifu_lsu_st_inst_e
  wire :ifu_lsu_swap_e
  wire :ifu_lsu_thrid_s, width: 2
  wire :ifu_mmu_trap_m
  wire :ifu_spu_inst_vld_w
  wire :ifu_spu_nceen, width: 4
  wire :ifu_spu_trap_ack
  wire :ifu_tlu_alt_space_d
  wire :ifu_tlu_done_inst_d
  wire :ifu_tlu_flsh_inst_e
  wire :ifu_tlu_flush_fd2_w
  wire :ifu_tlu_flush_fd3_w
  wire :ifu_tlu_flush_fd_w
  wire :ifu_tlu_flush_m
  wire :ifu_tlu_flush_w
  wire :ifu_tlu_hwint_m
  wire :ifu_tlu_icmiss_e
  wire :ifu_tlu_immu_miss_m
  wire :ifu_tlu_inst_vld_m
  wire :ifu_tlu_inst_vld_m_bf1
  wire :ifu_tlu_inst_vld_w
  wire :ifu_tlu_itlb_done
  wire :ifu_tlu_l2imiss, width: 4
  wire :ifu_tlu_mb_inst_e
  wire :ifu_tlu_npc_m, width: 49
  wire :ifu_tlu_pc_m, width: 49
  wire :ifu_tlu_pc_oor_e
  wire :ifu_tlu_priv_violtn_m
  wire :ifu_tlu_retry_inst_d
  wire :ifu_tlu_rsr_inst_d
  wire :ifu_tlu_rstint_m
  wire :ifu_tlu_sftint_m
  wire :ifu_tlu_sir_inst_m
  wire :ifu_tlu_sraddr_d, width: 7
  wire :ifu_tlu_sraddr_d_v2, width: 7
  wire :ifu_tlu_thrid_d, width: 2
  wire :ifu_tlu_thrid_e, width: 2
  wire :ifu_tlu_trap_m
  wire :ifu_tlu_ttype_m, width: 9
  wire :ifu_tlu_ttype_vld_m
  wire :lsu_asi_reg0, width: 8
  wire :lsu_asi_reg1, width: 8
  wire :lsu_asi_reg2, width: 8
  wire :lsu_asi_reg3, width: 8
  wire :lsu_asi_state, width: 8
  wire :lsu_dmmu_sfsr_trp_wr, width: 4
  wire :lsu_dsfsr_din_g, width: 24
  wire :lsu_exu_flush_pipe_w
  wire :lsu_exu_ldxa_data_g, width: 64
  wire :lsu_exu_ldxa_m
  wire :lsu_exu_rd_m, width: 5
  wire :lsu_exu_st_dtlb_perr_g
  wire :lsu_exu_thr_m, width: 2
  wire :lsu_ffu_ack
  wire :lsu_ffu_bld_cnt_w, width: 3
  wire :lsu_ffu_blk_asi_e
  wire :lsu_ffu_flush_pipe_w
  wire :lsu_ffu_ld_data, width: 64
  wire :lsu_ffu_ld_vld
  wire :lsu_ffu_stb_full0
  wire :lsu_ffu_stb_full1
  wire :lsu_ffu_stb_full2
  wire :lsu_ffu_stb_full3
  wire :lsu_ictag_mrgn, width: 4
  wire :lsu_ifu_asi_addr, width: 18
  wire :lsu_ifu_asi_load
  wire :lsu_ifu_asi_state, width: 8
  wire :lsu_ifu_asi_thrid, width: 2
  wire :lsu_ifu_asi_vld
  wire :lsu_ifu_cpxpkt_i1, width: 144
  wire :lsu_ifu_cpxpkt_vld_i1
  wire :lsu_ifu_dc_parity_error_w2
  wire :lsu_ifu_dcache_data_perror
  wire :lsu_ifu_dcache_tag_perror
  wire :lsu_ifu_direct_map_l1
  wire :lsu_ifu_err_addr, width: 44
  wire :lsu_ifu_error_tid, width: 2
  wire :lsu_ifu_flush_pipe_w
  wire :lsu_ifu_icache_en, width: 4
  wire :lsu_ifu_inj_ack, width: 4
  wire :lsu_ifu_io_error
  wire :lsu_ifu_itlb_en, width: 4
  wire :lsu_ifu_l2_corr_error
  wire :lsu_ifu_l2_unc_error
  wire :lsu_ifu_ld_icache_index, width: 7
  wire :lsu_ifu_ld_pcxpkt_tid, width: 2
  wire :lsu_ifu_ld_pcxpkt_vld
  wire :lsu_ifu_ldst_cmplt, width: 4
  wire :lsu_ifu_ldsta_internal_e
  wire :lsu_ifu_pcxpkt_ack_d
  wire :lsu_ifu_stallreq
  wire :lsu_ifu_stbcnt0, width: 4
  wire :lsu_ifu_stbcnt1, width: 4
  wire :lsu_ifu_stbcnt2, width: 4
  wire :lsu_ifu_stbcnt3, width: 4
  wire :lsu_ifu_tlb_data_su
  wire :lsu_itlb_mrgn, width: 8
  wire :lsu_mamem_mrgn, width: 4
  wire :lsu_mmu_defr_trp_taken_g
  wire :lsu_mmu_flush_pipe_w
  wire :lsu_mmu_rs3_data_g, width: 64
  wire :lsu_pid_state0, width: 3
  wire :lsu_pid_state1, width: 3
  wire :lsu_pid_state2, width: 3
  wire :lsu_pid_state3, width: 3
  wire :lsu_spu_asi_state_e, width: 8
  wire :lsu_spu_early_flush_g
  wire :lsu_spu_ldst_ack
  wire :lsu_spu_stb_empty, width: 4
  wire :lsu_spu_strm_ack_cmplt, width: 2
  wire :lsu_sscan_data, width: 16
  wire :lsu_tlu_async_tid_w2, width: 2
  wire :lsu_tlu_async_ttype_vld_w2
  wire :lsu_tlu_async_ttype_w2, width: 7
  wire :lsu_tlu_cpx_req, width: 4
  wire :lsu_tlu_cpx_vld
  wire :lsu_tlu_daccess_excptn_g
  wire :lsu_tlu_daccess_prot_g
  wire :lsu_tlu_dcache_miss_w2, width: 4
  wire :lsu_tlu_defr_trp_taken_g
  wire :lsu_tlu_dmmu_miss_g
  wire :lsu_tlu_dside_ctxt_m, width: 13
  wire :lsu_tlu_dtlb_done
  wire :lsu_tlu_early_flush2_w
  wire :lsu_tlu_early_flush_w
  wire :lsu_tlu_intpkt, width: 18
  wire :lsu_tlu_l2_dmiss, width: 4
  wire :lsu_tlu_nucleus_ctxt_m
  wire :lsu_tlu_pctxt_m, width: 13
  wire :lsu_tlu_pcxpkt_ack
  wire :lsu_tlu_priv_action_g
  wire :lsu_tlu_rs3_data_g, width: 64
  wire :lsu_tlu_rsr_data_e, width: 8
  wire :lsu_tlu_squash_va_oor_m
  wire :lsu_tlu_stb_full_w2, width: 4
  wire :lsu_tlu_thrid_d, width: 2
  wire :lsu_tlu_tlb_access_tid_m, width: 2
  wire :lsu_tlu_tlb_asi_state_m, width: 8
  wire :lsu_tlu_tlb_dmp_va_m, width: 35
  wire :lsu_tlu_tlb_ld_inst_m
  wire :lsu_tlu_tlb_ldst_va_m, width: 11
  wire :lsu_tlu_tlb_st_inst_m
  wire :lsu_tlu_tte_pg_sz_g, width: 3
  wire :lsu_tlu_ttype_m2, width: 9
  wire :lsu_tlu_ttype_vld_m2
  wire :lsu_tlu_wsr_inst_e
  wire :lsu_tlu_wtchpt_trp_g
  wire :mbist_bisi_mode
  wire :mbist_dcache_data_in, width: 72
  wire :mbist_dcache_fail
  wire :mbist_dcache_index, width: 7
  wire :mbist_dcache_read
  wire :mbist_dcache_way, width: 2
  wire :mbist_dcache_word
  wire :mbist_dcache_write
  wire :mbist_done
  wire :mbist_icache_fail
  wire :mbist_loop_mode
  wire :mbist_loop_on_addr
  wire :mbist_start
  wire :mbist_stop_on_fail
  wire :mbist_stop_on_next_fail
  wire :mbist_userdata_mode
  wire :mbist_write_data, width: 8
  wire :mem_bypass
  wire :mem_write_disable
  wire :mul_data_out, width: 64
  wire :mul_exu_ack
  wire :mul_spu_ack
  wire :mul_spu_shf_ack
  wire :mux_drive_disable
  wire :rclk
  wire :se
  wire :sehold
  wire :spc_dbginit_l
  wire :spc_grst_l
  wire :spu_ifu_corr_err_w2
  wire :spu_ifu_err_addr_w2, width: 36
  wire :spu_ifu_int_w2
  wire :spu_ifu_mamem_err_w1
  wire :spu_ifu_ttype_tid_w2, width: 2
  wire :spu_ifu_ttype_vld_w2
  wire :spu_ifu_ttype_w2
  wire :spu_ifu_unc_err_w1
  wire :spu_lsu_ldst_pckt, width: 124
  wire :spu_lsu_ldxa_data_vld_w2
  wire :spu_lsu_ldxa_data_w2, width: 64
  wire :spu_lsu_ldxa_illgl_va_w2
  wire :spu_lsu_ldxa_tid_w2, width: 2
  wire :spu_lsu_stxa_ack
  wire :spu_lsu_stxa_ack_tid, width: 2
  wire :spu_lsu_unc_error_w2
  wire :spu_mul_acc
  wire :spu_mul_areg_rst
  wire :spu_mul_areg_shf
  wire :spu_mul_mulres_lshft
  wire :spu_mul_op1_data, width: 64
  wire :spu_mul_op2_data, width: 64
  wire :spu_mul_req_vld
  wire :testmode_l
  wire :tlu_dtlb_data_rd_g
  wire :tlu_dtlb_dmp_actxt_g
  wire :tlu_dtlb_dmp_all_g
  wire :tlu_dtlb_dmp_nctxt_g
  wire :tlu_dtlb_dmp_pctxt_g
  wire :tlu_dtlb_dmp_sctxt_g
  wire :tlu_dtlb_dmp_vld_g
  wire :tlu_dtlb_invalidate_all_g
  wire :tlu_dtlb_rw_index_g, width: 6
  wire :tlu_dtlb_rw_index_vld_g
  wire :tlu_dtlb_tag_rd_g
  wire :tlu_dtlb_tte_data_w2, width: 43
  wire :tlu_dtlb_tte_tag_w2, width: 59
  wire :tlu_early_flush_pipe2_w
  wire :tlu_early_flush_pipe_w
  wire :tlu_exu_agp, width: 2
  wire :tlu_exu_agp_swap
  wire :tlu_exu_agp_tid, width: 2
  wire :tlu_exu_ccr_m, width: 8
  wire :tlu_exu_cwp_m, width: 3
  wire :tlu_exu_cwp_retry_m
  wire :tlu_exu_cwpccr_update_m
  wire :tlu_exu_early_flush_pipe_w
  wire :tlu_exu_pic_onebelow_m
  wire :tlu_exu_pic_twobelow_m
  wire :tlu_exu_priv_trap_m
  wire :tlu_exu_rsr_data_m, width: 64
  wire :tlu_idtlb_dmp_key_g, width: 41
  wire :tlu_idtlb_dmp_thrid_g, width: 2
  wire :tlu_ifu_hwint_i3, width: 4
  wire :tlu_ifu_nukeint_i2
  wire :tlu_ifu_pstate_ie, width: 4
  wire :tlu_ifu_pstate_pef, width: 4
  wire :tlu_ifu_resumint_i2
  wire :tlu_ifu_rstint_i2
  wire :tlu_ifu_rstthr_i2, width: 4
  wire :tlu_ifu_trap_tid_w1, width: 2
  wire :tlu_ifu_trapnpc_vld_w1
  wire :tlu_ifu_trapnpc_w2, width: 49
  wire :tlu_ifu_trappc_vld_w1
  wire :tlu_ifu_trappc_w2, width: 49
  wire :tlu_itlb_data_rd_g
  wire :tlu_itlb_dmp_actxt_g
  wire :tlu_itlb_dmp_all_g
  wire :tlu_itlb_dmp_nctxt_g
  wire :tlu_itlb_dmp_vld_g
  wire :tlu_itlb_invalidate_all_g
  wire :tlu_itlb_rw_index_g, width: 6
  wire :tlu_itlb_rw_index_vld_g
  wire :tlu_itlb_tag_rd_g
  wire :tlu_itlb_tte_data_w2, width: 43
  wire :tlu_itlb_tte_tag_w2, width: 59
  wire :tlu_itlb_wr_vld_g
  wire :tlu_lsu_asi_m, width: 8
  wire :tlu_lsu_asi_update_m
  wire :tlu_lsu_int_ldxa_data_w2, width: 64
  wire :tlu_lsu_int_ldxa_vld_w2
  wire :tlu_lsu_ldxa_async_data_vld
  wire :tlu_lsu_ldxa_tid_w2, width: 2
  wire :tlu_lsu_pcxpkt, width: 26
  wire :tlu_lsu_priv_trap_m
  wire :tlu_lsu_pstate_am, width: 4
  wire :tlu_lsu_pstate_cle, width: 4
  wire :tlu_lsu_pstate_priv, width: 4
  wire :tlu_lsu_redmode, width: 4
  wire :tlu_lsu_redmode_rst_d1, width: 4
  wire :tlu_lsu_stxa_ack
  wire :tlu_lsu_stxa_ack_tid, width: 2
  wire :tlu_lsu_tid_m, width: 2
  wire :tlu_lsu_tl_zero, width: 4
  wire :cpx_spc_data_cx3_b0
  wire :cpx_spc_data_cx3_b100
  wire :cpx_spc_data_cx3_b103
  wire :cpx_spc_data_cx3_b106
  wire :cpx_spc_data_cx3_b109
  wire :cpx_spc_data_cx3_b12
  wire :cpx_spc_data_cx3_b120to118, width: 3
  wire :cpx_spc_data_cx3_b144to140, width: 5
  wire :cpx_spc_data_cx3_b16
  wire :cpx_spc_data_cx3_b20
  wire :cpx_spc_data_cx3_b24
  wire :cpx_spc_data_cx3_b28
  wire :cpx_spc_data_cx3_b32
  wire :cpx_spc_data_cx3_b35
  wire :cpx_spc_data_cx3_b38
  wire :cpx_spc_data_cx3_b4
  wire :cpx_spc_data_cx3_b41
  wire :cpx_spc_data_cx3_b44
  wire :cpx_spc_data_cx3_b47
  wire :cpx_spc_data_cx3_b50
  wire :cpx_spc_data_cx3_b53
  wire :cpx_spc_data_cx3_b56
  wire :cpx_spc_data_cx3_b60
  wire :cpx_spc_data_cx3_b64
  wire :cpx_spc_data_cx3_b68
  wire :cpx_spc_data_cx3_b72
  wire :cpx_spc_data_cx3_b76
  wire :cpx_spc_data_cx3_b8
  wire :cpx_spc_data_cx3_b80
  wire :cpx_spc_data_cx3_b84
  wire :cpx_spc_data_cx3_b88
  wire :cpx_spc_data_cx3_b91
  wire :cpx_spc_data_cx3_b94
  wire :cpx_spc_data_cx3_b97
  wire :lsu_ffu_st_dtlb_perr_g
  wire :spu_tlu_rsrv_illgl_m
  wire :buf_cpx_cpx_spc_data_cx2_buf, width: 145
  wire :ff_cpx_cpx_spc_data_cx3, width: 145
  wire :ff_cpx_cpx_spc_data_cx3_b144to140, width: 5
  wire :ff_cpx_cpx_spc_data_cx3_b120to118, width: 3
  wire :ifu_mbist_dcache_way, width: 2
  wire :ifu_mbist_dcache_index, width: 7
  wire :ifu_ifu_tlu_ttype_m, width: 9
  wire :ifu_ifu_tlu_thrid_e, width: 2
  wire :ifu_ifu_tlu_thrid_d, width: 2
  wire :ifu_ifu_tlu_sraddr_d_v2, width: 7
  wire :ifu_ifu_tlu_sraddr_d, width: 7
  wire :ifu_ifu_tlu_pc_m, width: 49
  wire :ifu_ifu_tlu_npc_m, width: 49
  wire :ifu_ifu_tlu_l2imiss, width: 4
  wire :ifu_ifu_tlu_imm_asi_d, width: 9
  wire :ifu_ifu_spu_nceen, width: 4
  wire :ifu_ifu_lsu_rd_e, width: 5
  wire :ifu_ifu_lsu_pcxpkt_e, width: 52
  wire :ifu_ifu_lsu_nceen, width: 4
  wire :ifu_ifu_lsu_ldxa_tid_w2, width: 2
  wire :ifu_ifu_lsu_ldxa_data_w2, width: 64
  wire :ifu_ifu_lsu_ldst_size_e, width: 2
  wire :ifu_ifu_lsu_imm_asi_d, width: 8
  wire :ifu_ifu_lsu_error_inj, width: 4
  wire :ifu_ifu_lsu_destid_s, width: 3
  wire :ifu_ifu_ffu_frs2_d, width: 5
  wire :ifu_ifu_ffu_frs1_d, width: 5
  wire :ifu_ifu_ffu_frd_d, width: 5
  wire :ifu_ifu_ffu_fpopcode_d, width: 9
  wire :ifu_ifu_ffu_fcc_num_d, width: 2
  wire :ifu_ifu_exu_tid_s2, width: 2
  wire :ifu_ifu_exu_shiftop_d, width: 3
  wire :ifu_ifu_exu_rs3_s, width: 5
  wire :ifu_ifu_exu_rs2_s, width: 5
  wire :ifu_ifu_exu_rs1_s, width: 5
  wire :ifu_ifu_exu_rd_d, width: 5
  wire :ifu_ifu_exu_pcver_e, width: 64
  wire :ifu_ifu_exu_pc_d, width: 48
  wire :ifu_ifu_exu_imm_data_d, width: 32
  wire :ifu_ifu_exu_ecc_mask, width: 8
  wire :ifu_ifu_exu_aluop_d, width: 3
  wire :ifu_ifu_exu_muldivop_d, width: 5
  wire :ifu_ifu_lsu_thrid_s, width: 2
  wire :ifu_mbist_write_data, width: 8
  wire :ifu_lsu_ifu_t3_tlz
  wire :ifu_lsu_ifu_t2_tlz
  wire :ifu_lsu_ifu_t1_tlz
  wire :ifu_lsu_ifu_t0_tlz
  wire :ifu_lsu_ifu_quad_asi_e
  wire :ifu_lsu_ifu_cpxpkt_i1, width: 145
  wire :ifu_exu_tlu_wsr_data_m, width: 3
  wire :lsu_spc_pcx_req_pq, width: 5
  wire :lsu_spc_pcx_data_pa, width: 124
  wire :lsu_mbist_dcache_data_in, width: 72
  wire :lsu_lsu_tlu_ttype_m2, width: 9
  wire :lsu_lsu_tlu_tlb_ldst_va_m, width: 11
  wire :lsu_lsu_tlu_tlb_dmp_va_m, width: 35
  wire :lsu_lsu_tlu_tlb_asi_state_m, width: 8
  wire :lsu_lsu_tlu_tlb_access_tid_m, width: 2
  wire :lsu_lsu_tlu_thrid_d, width: 2
  wire :lsu_lsu_tlu_stb_full_w2, width: 4
  wire :lsu_lsu_tlu_rsr_data_e, width: 8
  wire :lsu_lsu_tlu_rs3_data_g, width: 64
  wire :lsu_lsu_tlu_pctxt_m, width: 13
  wire :lsu_lsu_tlu_ldst_va_m, width: 10
  wire :lsu_lsu_tlu_l2_dmiss, width: 4
  wire :lsu_lsu_tlu_intpkt, width: 18
  wire :lsu_lsu_tlu_dside_ctxt_m, width: 13
  wire :lsu_lsu_tlu_dcache_miss_w2, width: 4
  wire :lsu_lsu_tlu_cpx_req, width: 4
  wire :lsu_lsu_tlu_async_ttype_w2, width: 7
  wire :lsu_lsu_tlu_async_tid_w2, width: 2
  wire :lsu_lsu_t3_pctxt_state, width: 13
  wire :lsu_lsu_t2_pctxt_state, width: 13
  wire :lsu_lsu_t1_pctxt_state, width: 13
  wire :lsu_lsu_t0_pctxt_state, width: 13
  wire :lsu_lsu_spu_strm_ack_cmplt, width: 2
  wire :lsu_lsu_spu_stb_empty, width: 4
  wire :lsu_lsu_spu_asi_state_e, width: 8
  wire :lsu_lsu_pid_state3, width: 3
  wire :lsu_lsu_pid_state2, width: 3
  wire :lsu_lsu_pid_state1, width: 3
  wire :lsu_lsu_pid_state0, width: 3
  wire :lsu_lsu_mmu_rs3_data_g, width: 64
  wire :lsu_lsu_mamem_mrgn, width: 4
  wire :lsu_lsu_itlb_mrgn, width: 8
  wire :lsu_lsu_ifu_stxa_data, width: 48
  wire :lsu_lsu_ifu_stbcnt3, width: 4
  wire :lsu_lsu_ifu_stbcnt2, width: 4
  wire :lsu_lsu_ifu_stbcnt1, width: 4
  wire :lsu_lsu_ifu_stbcnt0, width: 4
  wire :lsu_lsu_ifu_ldst_cmplt, width: 4
  wire :lsu_lsu_ifu_ld_pcxpkt_tid, width: 2
  wire :lsu_lsu_ifu_ld_icache_index, width: 7
  wire :lsu_lsu_ifu_itlb_en, width: 4
  wire :lsu_lsu_ifu_icache_en, width: 4
  wire :lsu_lsu_ifu_error_tid, width: 2
  wire :lsu_lsu_ifu_cpxpkt_i1, width: 144
  wire :lsu_lsu_ifu_asi_thrid, width: 2
  wire :lsu_lsu_ifu_asi_state, width: 8
  wire :lsu_lsu_ifu_asi_addr, width: 18
  wire :lsu_lsu_ictag_mrgn, width: 4
  wire :lsu_lsu_ffu_ld_data, width: 64
  wire :lsu_lsu_exu_thr_m, width: 2
  wire :lsu_lsu_exu_rd_m, width: 5
  wire :lsu_lsu_exu_dfill_data_w2, width: 64
  wire :lsu_lsu_dsfsr_din_g, width: 24
  wire :lsu_lsu_dmmu_sfsr_trp_wr, width: 4
  wire :lsu_lsu_asi_reg3, width: 8
  wire :lsu_lsu_asi_reg2, width: 8
  wire :lsu_lsu_asi_reg1, width: 8
  wire :lsu_lsu_asi_reg0, width: 8
  wire :lsu_bist_ctl_reg_in, width: 7
  wire :lsu_lsu_asi_state, width: 8
  wire :lsu_lsu_ifu_err_addr, width: 44
  wire :lsu_lsu_sscan_data, width: 16
  wire :lsu_lsu_ffu_bld_cnt_w, width: 3
  wire :lsu_lsu_tlu_tte_pg_sz_g, width: 3
  wire :lsu_spu_lsu_int_w2
  wire :lsu_const_cpuid, width: 3
  wire :lsu_cpx_spc_data_cx, width: 145
  wire :lsu_exu_tlu_wsr_data_m, width: 8
  wire :exu_exu_tlu_wsr_data_m, width: 64
  wire :exu_exu_tlu_ttype_m, width: 9
  wire :exu_exu_tlu_spill_wtype, width: 3
  wire :exu_exu_tlu_spill_tid, width: 2
  wire :exu_exu_tlu_cwp_cmplt_tid, width: 2
  wire :exu_exu_tlu_cwp3_w, width: 3
  wire :exu_exu_tlu_cwp2_w, width: 3
  wire :exu_exu_tlu_cwp1_w, width: 3
  wire :exu_exu_tlu_cwp0_w, width: 3
  wire :exu_exu_tlu_ccr3_w, width: 8
  wire :exu_exu_tlu_ccr2_w, width: 8
  wire :exu_exu_tlu_ccr1_w, width: 8
  wire :exu_exu_tlu_ccr0_w, width: 8
  wire :exu_exu_spu_rs3_data_e, width: 64
  wire :exu_exu_mul_rs2_data, width: 64
  wire :exu_exu_mul_rs1_data, width: 64
  wire :exu_exu_mmu_early_va_e, width: 8
  wire :exu_exu_lsu_rs3_data_e, width: 64
  wire :exu_exu_lsu_rs2_data_e, width: 64
  wire :exu_exu_lsu_ldst_va_e, width: 48
  wire :exu_exu_lsu_early_va_e, width: 8
  wire :exu_exu_ifu_oddwin_s, width: 4
  wire :exu_exu_ifu_longop_done_g, width: 4
  wire :exu_exu_ifu_err_reg_m, width: 8
  wire :exu_exu_ifu_cc_d, width: 8
  wire :exu_exu_ifu_brpc_e, width: 48
  wire :exu_exu_ifu_err_synd_m, width: 8
  wire :tlu_tlu_sftint_vld, width: 4
  wire :tlu_tlu_hintp_vld, width: 4
  wire :tlu_tlu_rerr_vld, width: 4
  wire :tlu_tlu_lsu_tl_zero, width: 4
  wire :tlu_tlu_lsu_redmode_rst_d1, width: 4
  wire :tlu_tlu_lsu_pstate_priv, width: 4
  wire :tlu_tlu_lsu_pstate_cle, width: 4
  wire :tlu_tlu_lsu_pstate_am, width: 4
  wire :tlu_tlu_lsu_tid_m, width: 2
  wire :tlu_tlu_lsu_pcxpkt, width: 26
  wire :tlu_tlu_lsu_ldxa_tid_w2, width: 2
  wire :tlu_tlu_lsu_stxa_ack_tid, width: 2
  wire :tlu_tlu_lsu_redmode, width: 4
  wire :tlu_tlu_lsu_asi_m, width: 8
  wire :tlu_tlu_itlb_tte_tag_w2, width: 59
  wire :tlu_tlu_itlb_tte_data_w2, width: 43
  wire :tlu_tlu_itlb_rw_index_g, width: 6
  wire :tlu_tlu_ifu_trapnpc_w2, width: 49
  wire :tlu_tlu_sscan_test_data, width: 63
  wire :tlu_tlu_ifu_trappc_w2, width: 49
  wire :tlu_tlu_ifu_trap_tid_w1, width: 2
  wire :tlu_tlu_ifu_rstthr_i2, width: 4
  wire :tlu_tlu_ifu_pstate_pef, width: 4
  wire :tlu_tlu_ifu_pstate_ie, width: 4
  wire :tlu_tlu_ifu_hwint_i3, width: 4
  wire :tlu_tlu_idtlb_dmp_thrid_g, width: 2
  wire :tlu_tlu_idtlb_dmp_key_g, width: 41
  wire :tlu_tlu_exu_cwp_m, width: 3
  wire :tlu_tlu_exu_ccr_m, width: 8
  wire :tlu_tlu_exu_agp, width: 2
  wire :tlu_tlu_dtlb_tte_tag_w2, width: 59
  wire :tlu_tlu_dtlb_tte_data_w2, width: 43
  wire :tlu_tlu_dtlb_rw_index_g, width: 6
  wire :tlu_tlu_exu_rsr_data_m, width: 64
  wire :tlu_tlu_exu_agp_tid, width: 2
  wire :tlu_tlu_hpstate_priv, width: 4
  wire :tlu_tlu_hpstate_ibe, width: 4
  wire :tlu_tlu_hpstate_enb, width: 4
  wire :tlu_tlu_lsu_int_ldxa_data_w2, width: 64
  wire :tlu_lsu_exu_ldxa_data_g, width: 64
  wire :tlu_tlu_dsfsr_flt_vld, width: 4
  wire :tlu_exu_tlu_ue_trap_m
  wire :tlu_lsu_ifu_inj_ack, width: 4
  wire :spu_spu_ifu_err_addr_w2, width: 36
  wire :spu_spu_ifu_ttype_tid_w2, width: 2
  wire :spu_spu_lsu_ldst_pckt, width: 124
  wire :spu_spu_mul_op1_data, width: 64
  wire :spu_spu_mul_op2_data, width: 64
  wire :spu_spu_lsu_ldxa_data_w2, width: 64
  wire :spu_spu_lsu_ldxa_tid_w2, width: 2
  wire :spu_spu_lsu_stxa_ack_tid, width: 2
  wire :spu_const_cpuid, width: 3
  wire :spu_cpx_spu_data_cx, width: 135
  wire :spu_exu_lsu_ldst_va_e, width: 8
  wire :spu_exu_spu_rsrv_data_e, width: 3
  wire :mul_mul_data_out, width: 64
  wire :ffu_ffu_tlu_fpu_tid, width: 2
  wire :ffu_ffu_lsu_blk_st_va_e, width: 3
  wire :ffu_ffu_ifu_tid_w2, width: 2
  wire :ffu_ffu_ifu_err_synd_w2, width: 14
  wire :ffu_ffu_ifu_err_reg_w2, width: 6
  wire :ffu_ffu_ifu_cc_w2, width: 8
  wire :ffu_ffu_ifu_cc_vld_w2, width: 4
  wire :ffu_ffu_lsu_data, width: 81
  wire :ffu_ffu_exu_rsr_data_m, width: 64
  wire :ffu_ifu_exu_ecc_mask, width: 7
  wire :ffu_exu_ffu_gsr_scale_m, width: 5
  wire :ffu_exu_ffu_gsr_rnd_m, width: 3
  wire :ffu_exu_ffu_gsr_mask_m, width: 32
  wire :ffu_exu_ffu_gsr_align_m, width: 3
  wire :ffu_cpx_vld
  wire :ffu_cpx_req, width: 4
  wire :ffu_cpx_fpu_data, width: 64
  wire :ffu_cpx_fpexc, width: 5
  wire :ffu_cpx_fcmp
  wire :ffu_cpx_fccval, width: 2
  wire :test_stub_bist_ctl_reg_out, width: 11
  wire :test_stub_long_chain_so_2
  wire :test_stub_short_chain_so_2
  wire :test_stub_mbist_err, width: 3

  instance :buf_cpx, CpxSpcBuf
  port [:buf_cpx, :cpx_spc_data_cx2_buf] => :buf_cpx_cpx_spc_data_cx2_buf
  port [:buf_cpx, :cpx_spc_data_rdy_cx2_buf] => :cpx_spc_data_rdy_cx2_buf
  port :cpx_spc_data_cx2 => [:buf_cpx, :cpx_spc_data_cx2]
  port :cpx_spc_data_rdy_cx2 => [:buf_cpx, :cpx_spc_data_rdy_cx2]

  instance :ff_cpx, CpxSpcRpt
  port [:ff_cpx, :so] => :scan0_1
  port [:ff_cpx, :cpx_spc_data_cx3] => :ff_cpx_cpx_spc_data_cx3
  port [:ff_cpx, :cpx_spc_data_rdy_cx3] => :cpx_spc_data_rdy_cx3
  port [:ff_cpx, :cpx_spc_data_cx3_b144to140] => :ff_cpx_cpx_spc_data_cx3_b144to140
  port [:ff_cpx, :cpx_spc_data_cx3_b120to118] => :ff_cpx_cpx_spc_data_cx3_b120to118
  port [:ff_cpx, :cpx_spc_data_cx3_b0] => :cpx_spc_data_cx3_b0
  port [:ff_cpx, :cpx_spc_data_cx3_b4] => :cpx_spc_data_cx3_b4
  port [:ff_cpx, :cpx_spc_data_cx3_b8] => :cpx_spc_data_cx3_b8
  port [:ff_cpx, :cpx_spc_data_cx3_b12] => :cpx_spc_data_cx3_b12
  port [:ff_cpx, :cpx_spc_data_cx3_b16] => :cpx_spc_data_cx3_b16
  port [:ff_cpx, :cpx_spc_data_cx3_b20] => :cpx_spc_data_cx3_b20
  port [:ff_cpx, :cpx_spc_data_cx3_b24] => :cpx_spc_data_cx3_b24
  port [:ff_cpx, :cpx_spc_data_cx3_b28] => :cpx_spc_data_cx3_b28
  port [:ff_cpx, :cpx_spc_data_cx3_b32] => :cpx_spc_data_cx3_b32
  port [:ff_cpx, :cpx_spc_data_cx3_b35] => :cpx_spc_data_cx3_b35
  port [:ff_cpx, :cpx_spc_data_cx3_b38] => :cpx_spc_data_cx3_b38
  port [:ff_cpx, :cpx_spc_data_cx3_b41] => :cpx_spc_data_cx3_b41
  port [:ff_cpx, :cpx_spc_data_cx3_b44] => :cpx_spc_data_cx3_b44
  port [:ff_cpx, :cpx_spc_data_cx3_b47] => :cpx_spc_data_cx3_b47
  port [:ff_cpx, :cpx_spc_data_cx3_b50] => :cpx_spc_data_cx3_b50
  port [:ff_cpx, :cpx_spc_data_cx3_b53] => :cpx_spc_data_cx3_b53
  port [:ff_cpx, :cpx_spc_data_cx3_b56] => :cpx_spc_data_cx3_b56
  port [:ff_cpx, :cpx_spc_data_cx3_b60] => :cpx_spc_data_cx3_b60
  port [:ff_cpx, :cpx_spc_data_cx3_b64] => :cpx_spc_data_cx3_b64
  port [:ff_cpx, :cpx_spc_data_cx3_b68] => :cpx_spc_data_cx3_b68
  port [:ff_cpx, :cpx_spc_data_cx3_b72] => :cpx_spc_data_cx3_b72
  port [:ff_cpx, :cpx_spc_data_cx3_b76] => :cpx_spc_data_cx3_b76
  port [:ff_cpx, :cpx_spc_data_cx3_b80] => :cpx_spc_data_cx3_b80
  port [:ff_cpx, :cpx_spc_data_cx3_b84] => :cpx_spc_data_cx3_b84
  port [:ff_cpx, :cpx_spc_data_cx3_b88] => :cpx_spc_data_cx3_b88
  port [:ff_cpx, :cpx_spc_data_cx3_b91] => :cpx_spc_data_cx3_b91
  port [:ff_cpx, :cpx_spc_data_cx3_b94] => :cpx_spc_data_cx3_b94
  port [:ff_cpx, :cpx_spc_data_cx3_b97] => :cpx_spc_data_cx3_b97
  port [:ff_cpx, :cpx_spc_data_cx3_b100] => :cpx_spc_data_cx3_b100
  port [:ff_cpx, :cpx_spc_data_cx3_b103] => :cpx_spc_data_cx3_b103
  port [:ff_cpx, :cpx_spc_data_cx3_b106] => :cpx_spc_data_cx3_b106
  port [:ff_cpx, :cpx_spc_data_cx3_b109] => :cpx_spc_data_cx3_b109
  port :rclk => [:ff_cpx, :rclk]
  port :short_scan0_6 => [:ff_cpx, :si]
  port :se => [:ff_cpx, :se]
  port :cpx_spc_data_cx2_buf => [:ff_cpx, :cpx_spc_data_cx2]
  port :cpx_spc_data_rdy_cx2_buf => [:ff_cpx, :cpx_spc_data_rdy_cx2]

  instance :ifu, SparcIfu
  port [:ifu, :retire_valid] => :retire_valid
  port [:ifu, :retire_strand] => :retire_strand
  port [:ifu, :retire_pc] => :retire_pc
  port [:ifu, :retire_pa] => :retire_pa
  port [:ifu, :spc_efc_ifuse_data] => :spc_efc_ifuse_data
  port [:ifu, :sparc_sscan_so] => :spc_sscan_so
  port [:ifu, :mbist_icache_fail] => :mbist_icache_fail
  port [:ifu, :mbist_done] => :mbist_done
  port [:ifu, :mbist_dcache_write] => :mbist_dcache_write
  port [:ifu, :mbist_dcache_word] => :mbist_dcache_word
  port [:ifu, :mbist_dcache_way] => :ifu_mbist_dcache_way
  port [:ifu, :mbist_dcache_read] => :mbist_dcache_read
  port [:ifu, :mbist_dcache_index] => :ifu_mbist_dcache_index
  port [:ifu, :mbist_dcache_fail] => :mbist_dcache_fail
  port [:ifu, :ifu_tlu_ttype_m] => :ifu_ifu_tlu_ttype_m
  port [:ifu, :ifu_tlu_trap_m] => :ifu_tlu_trap_m
  port [:ifu, :ifu_tlu_thrid_e] => :ifu_ifu_tlu_thrid_e
  port [:ifu, :ifu_tlu_thrid_d] => :ifu_ifu_tlu_thrid_d
  port [:ifu, :ifu_tlu_sraddr_d_v2] => :ifu_ifu_tlu_sraddr_d_v2
  port [:ifu, :ifu_tlu_sraddr_d] => :ifu_ifu_tlu_sraddr_d
  port [:ifu, :ifu_tlu_sir_inst_m] => :ifu_tlu_sir_inst_m
  port [:ifu, :ifu_tlu_sftint_m] => :ifu_tlu_sftint_m
  port [:ifu, :ifu_tlu_rstint_m] => :ifu_tlu_rstint_m
  port [:ifu, :ifu_tlu_rsr_inst_d] => :ifu_tlu_rsr_inst_d
  port [:ifu, :ifu_tlu_retry_inst_d] => :ifu_tlu_retry_inst_d
  port [:ifu, :ifu_tlu_priv_violtn_m] => :ifu_tlu_priv_violtn_m
  port [:ifu, :ifu_tlu_pc_oor_e] => :ifu_tlu_pc_oor_e
  port [:ifu, :ifu_tlu_pc_m] => :ifu_ifu_tlu_pc_m
  port [:ifu, :ifu_tlu_npc_m] => :ifu_ifu_tlu_npc_m
  port [:ifu, :ifu_tlu_mb_inst_e] => :ifu_tlu_mb_inst_e
  port [:ifu, :ifu_tlu_l2imiss] => :ifu_ifu_tlu_l2imiss
  port [:ifu, :ifu_tlu_itlb_done] => :ifu_tlu_itlb_done
  port [:ifu, :ifu_tlu_inst_vld_m] => :ifu_tlu_inst_vld_m
  port [:ifu, :ifu_tlu_immu_miss_m] => :ifu_tlu_immu_miss_m
  port [:ifu, :ifu_tlu_imm_asi_d] => :ifu_ifu_tlu_imm_asi_d
  port [:ifu, :ifu_tlu_icmiss_e] => :ifu_tlu_icmiss_e
  port [:ifu, :ifu_tlu_hwint_m] => :ifu_tlu_hwint_m
  port [:ifu, :ifu_tlu_flush_m] => :ifu_tlu_flush_m
  port [:ifu, :ifu_tlu_flsh_inst_e] => :ifu_tlu_flsh_inst_e
  port [:ifu, :ifu_tlu_done_inst_d] => :ifu_tlu_done_inst_d
  port [:ifu, :ifu_tlu_alt_space_d] => :ifu_tlu_alt_space_d
  port [:ifu, :ifu_spu_trap_ack] => :ifu_spu_trap_ack
  port [:ifu, :ifu_spu_nceen] => :ifu_ifu_spu_nceen
  port [:ifu, :ifu_spu_inst_vld_w] => :ifu_spu_inst_vld_w
  port [:ifu, :ifu_mmu_trap_m] => :ifu_mmu_trap_m
  port [:ifu, :ifu_lsu_wsr_inst_d] => :ifu_lsu_wsr_inst_d
  port [:ifu, :ifu_lsu_swap_e] => :ifu_lsu_swap_e
  port [:ifu, :ifu_lsu_st_inst_e] => :ifu_lsu_st_inst_e
  port [:ifu, :ifu_lsu_sign_ext_e] => :ifu_lsu_sign_ext_e
  port [:ifu, :ifu_lsu_rd_e] => :ifu_ifu_lsu_rd_e
  port [:ifu, :ifu_lsu_pref_inst_e] => :ifu_lsu_pref_inst_e
  port [:ifu, :ifu_lsu_pcxreq_d] => :ifu_lsu_pcxreq_d
  port [:ifu, :ifu_lsu_pcxpkt_e] => :ifu_ifu_lsu_pcxpkt_e
  port [:ifu, :ifu_lsu_nceen] => :ifu_ifu_lsu_nceen
  port [:ifu, :ifu_lsu_memref_d] => :ifu_lsu_memref_d
  port [:ifu, :ifu_lsu_ldxa_tid_w2] => :ifu_ifu_lsu_ldxa_tid_w2
  port [:ifu, :ifu_lsu_ldxa_illgl_va_w2] => :ifu_lsu_ldxa_illgl_va_w2
  port [:ifu, :ifu_lsu_ldxa_data_w2] => :ifu_ifu_lsu_ldxa_data_w2
  port [:ifu, :ifu_lsu_ldxa_data_vld_w2] => :ifu_lsu_ldxa_data_vld_w2
  port [:ifu, :ifu_lsu_ldstub_e] => :ifu_lsu_ldstub_e
  port [:ifu, :ifu_lsu_ldst_size_e] => :ifu_ifu_lsu_ldst_size_e
  port [:ifu, :ifu_lsu_ldst_fp_e] => :ifu_lsu_ldst_fp_e
  port [:ifu, :ifu_lsu_ldst_dbl_e] => :ifu_lsu_ldst_dbl_e
  port [:ifu, :ifu_lsu_ld_inst_e] => :ifu_lsu_ld_inst_e
  port [:ifu, :ifu_lsu_inv_clear] => :ifu_lsu_inv_clear
  port [:ifu, :ifu_lsu_imm_asi_vld_d] => :ifu_lsu_imm_asi_vld_d
  port [:ifu, :ifu_lsu_imm_asi_d] => :ifu_ifu_lsu_imm_asi_d
  port [:ifu, :ifu_lsu_ibuf_busy] => :ifu_lsu_ibuf_busy
  port [:ifu, :ifu_lsu_fwd_wr_ack] => :ifu_lsu_fwd_wr_ack
  port [:ifu, :ifu_lsu_fwd_data_vld] => :ifu_lsu_fwd_data_vld
  port [:ifu, :ifu_lsu_error_inj] => :ifu_ifu_lsu_error_inj
  port [:ifu, :ifu_lsu_destid_s] => :ifu_ifu_lsu_destid_s
  port [:ifu, :ifu_lsu_casa_e] => :ifu_lsu_casa_e
  port [:ifu, :ifu_lsu_asi_rd_unc] => :ifu_lsu_asi_rd_unc
  port [:ifu, :ifu_lsu_asi_ack] => :ifu_lsu_asi_ack
  port [:ifu, :ifu_lsu_alt_space_d] => :ifu_lsu_alt_space_d
  port [:ifu, :ifu_ffu_visop_d] => :ifu_ffu_visop_d
  port [:ifu, :ifu_ffu_stfsr_d] => :ifu_ffu_stfsr_d
  port [:ifu, :ifu_ffu_quad_op_e] => :ifu_ffu_quad_op_e
  port [:ifu, :ifu_ffu_mvcnd_m] => :ifu_ffu_mvcnd_m
  port [:ifu, :ifu_ffu_ldxfsr_d] => :ifu_ffu_ldxfsr_d
  port [:ifu, :ifu_ffu_ldst_size_d] => :ifu_ffu_ldst_size_d
  port [:ifu, :ifu_ffu_ldfsr_d] => :ifu_ffu_ldfsr_d
  port [:ifu, :ifu_ffu_inj_frferr] => :ifu_ffu_inj_frferr
  port [:ifu, :ifu_ffu_fst_d] => :ifu_ffu_fst_d
  port [:ifu, :ifu_ffu_frs2_d] => :ifu_ifu_ffu_frs2_d
  port [:ifu, :ifu_ffu_frs1_d] => :ifu_ifu_ffu_frs1_d
  port [:ifu, :ifu_ffu_frd_d] => :ifu_ifu_ffu_frd_d
  port [:ifu, :ifu_ffu_fpopcode_d] => :ifu_ifu_ffu_fpopcode_d
  port [:ifu, :ifu_ffu_fpop2_d] => :ifu_ffu_fpop2_d
  port [:ifu, :ifu_ffu_fpop1_d] => :ifu_ffu_fpop1_d
  port [:ifu, :ifu_ffu_fld_d] => :ifu_ffu_fld_d
  port [:ifu, :ifu_ffu_fcc_num_d] => :ifu_ifu_ffu_fcc_num_d
  port [:ifu, :ifu_exu_wsr_inst_d] => :ifu_exu_wsr_inst_d
  port [:ifu, :ifu_exu_wen_d] => :ifu_exu_wen_d
  port [:ifu, :ifu_exu_useimm_d] => :ifu_exu_useimm_d
  port [:ifu, :ifu_exu_usecin_d] => :ifu_exu_usecin_d
  port [:ifu, :ifu_exu_use_rsr_e_l] => :ifu_exu_use_rsr_e_l
  port [:ifu, :ifu_exu_tv_d] => :ifu_exu_tv_d
  port [:ifu, :ifu_exu_ttype_vld_m] => :ifu_exu_ttype_vld_m
  port [:ifu, :ifu_exu_tid_s2] => :ifu_ifu_exu_tid_s2
  port [:ifu, :ifu_exu_tcc_e] => :ifu_exu_tcc_e
  port [:ifu, :ifu_exu_tagop_d] => :ifu_exu_tagop_d
  port [:ifu, :ifu_exu_shiftop_d] => :ifu_ifu_exu_shiftop_d
  port [:ifu, :ifu_exu_sethi_inst_d] => :ifu_exu_sethi_inst_d
  port [:ifu, :ifu_exu_setcc_d] => :ifu_exu_setcc_d
  port [:ifu, :ifu_exu_saved_e] => :ifu_exu_saved_e
  port [:ifu, :ifu_exu_save_d] => :ifu_exu_save_d
  port [:ifu, :ifu_exu_rs3o_vld_d] => :ifu_exu_rs3o_vld_d
  port [:ifu, :ifu_exu_rs3e_vld_d] => :ifu_exu_rs3e_vld_d
  port [:ifu, :ifu_exu_rs3_s] => :ifu_ifu_exu_rs3_s
  port [:ifu, :ifu_exu_rs2_vld_d] => :ifu_exu_rs2_vld_d
  port [:ifu, :ifu_exu_rs2_s] => :ifu_ifu_exu_rs2_s
  port [:ifu, :ifu_exu_rs1_vld_d] => :ifu_exu_rs1_vld_d
  port [:ifu, :ifu_exu_rs1_s] => :ifu_ifu_exu_rs1_s
  port [:ifu, :ifu_exu_return_d] => :ifu_exu_return_d
  port [:ifu, :ifu_exu_restored_e] => :ifu_exu_restored_e
  port [:ifu, :ifu_exu_restore_d] => :ifu_exu_restore_d
  port [:ifu, :ifu_exu_ren3_s] => :ifu_exu_ren3_s
  port [:ifu, :ifu_exu_ren2_s] => :ifu_exu_ren2_s
  port [:ifu, :ifu_exu_ren1_s] => :ifu_exu_ren1_s
  port [:ifu, :ifu_exu_rd_ifusr_e] => :ifu_exu_rd_ifusr_e
  port [:ifu, :ifu_exu_rd_ffusr_e] => :ifu_exu_rd_ffusr_e
  port [:ifu, :ifu_exu_rd_exusr_e] => :ifu_exu_rd_exusr_e
  port [:ifu, :ifu_exu_rd_d] => :ifu_ifu_exu_rd_d
  port [:ifu, :ifu_exu_range_check_other_d] => :ifu_exu_range_check_other_d
  port [:ifu, :ifu_exu_range_check_jlret_d] => :ifu_exu_range_check_jlret_d
  port [:ifu, :ifu_exu_pcver_e] => :ifu_ifu_exu_pcver_e
  port [:ifu, :ifu_exu_pc_d] => :ifu_ifu_exu_pc_d
  port [:ifu, :ifu_exu_nceen_e] => :ifu_exu_nceen_e
  port [:ifu, :ifu_exu_muls_d] => :ifu_exu_muls_d
  port [:ifu, :ifu_exu_kill_e] => :ifu_exu_kill_e
  port [:ifu, :ifu_exu_invert_d] => :ifu_exu_invert_d
  port [:ifu, :ifu_exu_inst_vld_w] => :ifu_exu_inst_vld_w
  port [:ifu, :ifu_exu_inst_vld_e] => :ifu_exu_inst_vld_e
  port [:ifu, :ifu_exu_inj_irferr] => :ifu_exu_inj_irferr
  port [:ifu, :ifu_exu_imm_data_d] => :ifu_ifu_exu_imm_data_d
  port [:ifu, :ifu_exu_ialign_d] => :ifu_exu_ialign_d
  port [:ifu, :ifu_exu_flushw_e] => :ifu_exu_flushw_e
  port [:ifu, :ifu_exu_enshift_d] => :ifu_exu_enshift_d
  port [:ifu, :ifu_exu_ecc_mask] => :ifu_ifu_exu_ecc_mask
  port [:ifu, :ifu_exu_dontmv_regz1_e] => :ifu_exu_dontmv_regz1_e
  port [:ifu, :ifu_exu_dontmv_regz0_e] => :ifu_exu_dontmv_regz0_e
  port [:ifu, :ifu_exu_disable_ce_e] => :ifu_exu_disable_ce_e
  port [:ifu, :ifu_exu_dbrinst_d] => :ifu_exu_dbrinst_d
  port [:ifu, :ifu_exu_casa_d] => :ifu_exu_casa_d
  port [:ifu, :ifu_exu_aluop_d] => :ifu_ifu_exu_aluop_d
  port [:ifu, :ifu_exu_addr_mask_d] => :ifu_exu_addr_mask_d
  port [:ifu, :so0] => :scan0_2
  port [:ifu, :short_so0] => :short_scan0_1
  port [:ifu, :short_so1] => :short_scan1_1
  port [:ifu, :ifu_tlu_inst_vld_w] => :ifu_tlu_inst_vld_w
  port [:ifu, :ifu_tlu_flush_w] => :ifu_tlu_flush_w
  port [:ifu, :ifu_lsu_alt_space_e] => :ifu_lsu_alt_space_e
  port [:ifu, :ifu_tlu_ttype_vld_m] => :ifu_tlu_ttype_vld_m
  port [:ifu, :ifu_exu_muldivop_d] => :ifu_ifu_exu_muldivop_d
  port [:ifu, :ifu_lsu_thrid_s] => :ifu_ifu_lsu_thrid_s
  port [:ifu, :mbist_write_data] => :ifu_mbist_write_data
  port :tlu_lsu_redmode => [:ifu, :tlu_lsu_redmode]
  port :tlu_lsu_pstate_priv => [:ifu, :tlu_lsu_pstate_priv]
  port :tlu_lsu_pstate_am => [:ifu, :tlu_lsu_pstate_am]
  port :tlu_itlb_wr_vld_g => [:ifu, :tlu_itlb_wr_vld_g]
  port :tlu_itlb_tag_rd_g => [:ifu, :tlu_itlb_tag_rd_g]
  port :tlu_itlb_invalidate_all_g => [:ifu, :tlu_itlb_invalidate_all_g]
  port :tlu_itlb_dmp_vld_g => [:ifu, :tlu_itlb_dmp_vld_g]
  port :tlu_itlb_dmp_nctxt_g => [:ifu, :tlu_itlb_dmp_nctxt_g]
  port :tlu_itlb_dmp_actxt_g => [:ifu, :tlu_itlb_dmp_actxt_g]
  port :tlu_itlb_data_rd_g => [:ifu, :tlu_itlb_data_rd_g]
  port :tlu_ifu_trappc_w2 => [:ifu, :tlu_ifu_trappc_w2]
  port :tlu_ifu_trappc_vld_w1 => [:ifu, :tlu_ifu_trappc_vld_w1]
  port :tlu_ifu_trapnpc_w2 => [:ifu, :tlu_ifu_trapnpc_w2]
  port :tlu_ifu_trapnpc_vld_w1 => [:ifu, :tlu_ifu_trapnpc_vld_w1]
  port :tlu_ifu_trap_tid_w1 => [:ifu, :tlu_ifu_trap_tid_w1]
  port :tlu_ifu_sftint_vld => [:ifu, :tlu_ifu_sftint_vld]
  port :tlu_ifu_rstthr_i2 => [:ifu, :tlu_ifu_rstthr_i2]
  port :tlu_ifu_rstint_i2 => [:ifu, :tlu_ifu_rstint_i2]
  port :tlu_ifu_resumint_i2 => [:ifu, :tlu_ifu_resumint_i2]
  port :tlu_rerr_vld => [:ifu, :tlu_ifu_rerr_vld]
  port :tlu_ifu_pstate_pef => [:ifu, :tlu_ifu_pstate_pef]
  port :tlu_ifu_pstate_ie => [:ifu, :tlu_ifu_pstate_ie]
  port :tlu_ifu_nukeint_i2 => [:ifu, :tlu_ifu_nukeint_i2]
  port :tlu_ifu_hwint_i3 => [:ifu, :tlu_ifu_hwint_i3]
  port :tlu_hintp_vld => [:ifu, :tlu_ifu_hintp_vld]
  port :lsu_ifu_flush_pipe_w => [:ifu, :tlu_ifu_flush_pipe_w]
  port :tlu_idtlb_dmp_thrid_g => [:ifu, :tlu_idtlb_dmp_thrid_g]
  port :tlu_hpstate_priv => [:ifu, :tlu_hpstate_priv]
  port :tlu_hpstate_ibe => [:ifu, :tlu_hpstate_ibe]
  port :tlu_hpstate_enb => [:ifu, :tlu_hpstate_enb]
  port :testmode_l => [:ifu, :testmode_l]
  port :spu_ifu_unc_err_w1 => [:ifu, :spu_ifu_unc_err_w1]
  port :spu_ifu_ttype_w2 => [:ifu, :spu_ifu_ttype_w2]
  port :spu_ifu_ttype_vld_w2 => [:ifu, :spu_ifu_ttype_vld_w2]
  port :spu_ifu_ttype_tid_w2 => [:ifu, :spu_ifu_ttype_tid_w2]
  port :spu_ifu_mamem_err_w1 => [:ifu, :spu_ifu_mamem_err_w1]
  port :spu_ifu_int_w2 => [:ifu, :spu_ifu_int_w2]
  port :spu_ifu_err_addr_w2 => [:ifu, :spu_ifu_err_addr_w2]
  port :spu_ifu_corr_err_w2 => [:ifu, :spu_ifu_corr_err_w2]
  port :sehold => [:ifu, :sehold]
  port :se => [:ifu, :se]
  port :rclk => [:ifu, :rclk]
  port :mbist_userdata_mode => [:ifu, :mbist_userdata_mode]
  port :mbist_stop_on_next_fail => [:ifu, :mbist_stop_on_next_fail]
  port :mbist_stop_on_fail => [:ifu, :mbist_stop_on_fail]
  port :mbist_start => [:ifu, :mbist_start]
  port :mbist_loop_on_addr => [:ifu, :mbist_loop_on_address]
  port :mbist_loop_mode => [:ifu, :mbist_loop_mode]
  port :mbist_dcache_data_in => [:ifu, :mbist_dcache_data_in]
  port :mbist_bisi_mode => [:ifu, :mbist_bisi_mode]
  port :lsu_t3_pctxt_state => [:ifu, :lsu_t3_pctxt_state]
  port :lsu_t2_pctxt_state => [:ifu, :lsu_t2_pctxt_state]
  port :lsu_t1_pctxt_state => [:ifu, :lsu_t1_pctxt_state]
  port :lsu_t0_pctxt_state => [:ifu, :lsu_t0_pctxt_state]
  port :lsu_pid_state3 => [:ifu, :lsu_pid_state3]
  port :lsu_pid_state2 => [:ifu, :lsu_pid_state2]
  port :lsu_pid_state1 => [:ifu, :lsu_pid_state1]
  port :lsu_pid_state0 => [:ifu, :lsu_pid_state0]
  port :ifu_lsu_ifu_t3_tlz => [:ifu, :lsu_ifu_t3_tlz]
  port :ifu_lsu_ifu_t2_tlz => [:ifu, :lsu_ifu_t2_tlz]
  port :ifu_lsu_ifu_t1_tlz => [:ifu, :lsu_ifu_t1_tlz]
  port :ifu_lsu_ifu_t0_tlz => [:ifu, :lsu_ifu_t0_tlz]
  port :lsu_ifu_stxa_data => [:ifu, :lsu_ifu_stxa_data]
  port :lsu_ifu_stbcnt3 => [:ifu, :lsu_ifu_stbcnt3]
  port :lsu_ifu_stbcnt2 => [:ifu, :lsu_ifu_stbcnt2]
  port :lsu_ifu_stbcnt1 => [:ifu, :lsu_ifu_stbcnt1]
  port :lsu_ifu_stbcnt0 => [:ifu, :lsu_ifu_stbcnt0]
  port :lsu_ifu_stallreq => [:ifu, :lsu_ifu_stallreq]
  port :ifu_lsu_ifu_quad_asi_e => [:ifu, :lsu_ifu_quad_asi_e]
  port :lsu_ifu_pcxpkt_ack_d => [:ifu, :lsu_ifu_pcxpkt_ack_d]
  port :lsu_ifu_ldsta_internal_e => [:ifu, :lsu_ifu_ldsta_internal_e]
  port :lsu_ifu_ldst_miss_w => [:ifu, :lsu_ifu_ldst_miss_g]
  port :lsu_ifu_ldst_cmplt => [:ifu, :lsu_ifu_ldst_cmplt]
  port :lsu_ifu_ld_pcxpkt_vld => [:ifu, :lsu_ifu_ld_pcxpkt_vld]
  port :lsu_ifu_ld_pcxpkt_tid => [:ifu, :lsu_ifu_ld_pcxpkt_tid]
  port :lsu_ifu_ld_icache_index => [:ifu, :lsu_ifu_ld_icache_index]
  port :lsu_ifu_l2_unc_error => [:ifu, :lsu_ifu_l2_unc_error]
  port :lsu_ifu_l2_corr_error => [:ifu, :lsu_ifu_l2_corr_error]
  port :lsu_ifu_io_error => [:ifu, :lsu_ifu_io_error]
  port :lsu_ifu_inj_ack => [:ifu, :lsu_ifu_inj_ack]
  port :lsu_ifu_icache_en => [:ifu, :lsu_ifu_icache_en]
  port :lsu_ifu_error_tid => [:ifu, :lsu_ifu_error_tid]
  port :lsu_ifu_err_addr => [:ifu, :lsu_ifu_err_addr]
  port :lsu_ifu_tlb_tag_ue => [:ifu, :lsu_ifu_dtlb_tag_ue]
  port :lsu_ifu_tlb_data_ue => [:ifu, :lsu_ifu_dtlb_data_ue]
  port :lsu_ifu_tlb_data_su => [:ifu, :lsu_ifu_dtlb_data_su]
  port :lsu_ifu_direct_map_l1 => [:ifu, :lsu_ifu_direct_map_l1]
  port :lsu_ifu_dcache_tag_perror => [:ifu, :lsu_ifu_dcache_tag_perror]
  port :lsu_ifu_dcache_data_perror => [:ifu, :lsu_ifu_dcache_data_perror]
  port :lsu_ifu_dc_parity_error_w2 => [:ifu, :lsu_ifu_dc_parity_error_w2]
  port :ifu_lsu_ifu_cpxpkt_i1 => [:ifu, :lsu_ifu_cpxpkt_i1]
  port :lsu_ifu_asi_vld => [:ifu, :lsu_ifu_asi_vld]
  port :lsu_ifu_asi_thrid => [:ifu, :lsu_ifu_asi_thrid]
  port :lsu_ifu_asi_state => [:ifu, :lsu_ifu_asi_state]
  port :lsu_ifu_asi_load => [:ifu, :lsu_ifu_asi_load]
  port :lsu_ifu_asi_addr => [:ifu, :lsu_ifu_asi_addr]
  port :lsu_ifu_itlb_en => [:ifu, :lsu_ifu_addr_real_l]
  port :spc_grst_l => [:ifu, :grst_l]
  port :spc_dbginit_l => [:ifu, :gdbginit_l]
  port :ffu_ifu_tid_w2 => [:ifu, :ffu_ifu_tid_w2]
  port :ffu_ifu_stallreq => [:ifu, :ffu_ifu_stallreq]
  port :ffu_ifu_inj_ack => [:ifu, :ffu_ifu_inj_ack]
  port :ffu_ifu_fst_ce_w => [:ifu, :ffu_ifu_fst_ce_w]
  port :ffu_ifu_fpop_done_w2 => [:ifu, :ffu_ifu_fpop_done_w2]
  port :ffu_ifu_err_synd_w2 => [:ifu, :ffu_ifu_err_synd_w2]
  port :ffu_ifu_err_reg_w2 => [:ifu, :ffu_ifu_err_reg_w2]
  port :ffu_ifu_ecc_ue_w2 => [:ifu, :ffu_ifu_ecc_ue_w2]
  port :ffu_ifu_ecc_ce_w2 => [:ifu, :ffu_ifu_ecc_ce_w2]
  port :ffu_ifu_cc_w2 => [:ifu, :ffu_ifu_cc_w2]
  port :ffu_ifu_cc_vld_w2 => [:ifu, :ffu_ifu_cc_vld_w2]
  port :exu_ifu_va_oor_m => [:ifu, :exu_ifu_va_oor_m]
  port :exu_ifu_spill_e => [:ifu, :exu_ifu_spill_e]
  port :exu_ifu_regz_e => [:ifu, :exu_ifu_regz_e]
  port :exu_ifu_regn_e => [:ifu, :exu_ifu_regn_e]
  port :exu_ifu_oddwin_s => [:ifu, :exu_ifu_oddwin_s]
  port :exu_ifu_longop_done_g => [:ifu, :exu_ifu_longop_done_g]
  port :exu_ifu_inj_ack => [:ifu, :exu_ifu_inj_ack]
  port :exu_ifu_err_synd_m => [:ifu, :exu_ifu_err_synd_m]
  port :exu_ifu_err_reg_m => [:ifu, :exu_ifu_err_reg_m]
  port :exu_ifu_ecc_ue_m => [:ifu, :exu_ifu_ecc_ue_m]
  port :exu_ifu_ecc_ce_m => [:ifu, :exu_ifu_ecc_ce_m]
  port :exu_ifu_cc_d => [:ifu, :exu_ifu_cc_d]
  port :exu_ifu_brpc_e => [:ifu, :exu_ifu_brpc_e]
  port :efc_spc_ifuse_dshift => [:ifu, :efc_spc_ifuse_dshift]
  port :efc_spc_ifuse_data => [:ifu, :efc_spc_ifuse_data]
  port :efc_spc_ifuse_ashift => [:ifu, :efc_spc_ifuse_ashift]
  port :efc_spc_fuse_clk2 => [:ifu, :efc_spc_fuse_clk2]
  port :efc_spc_fuse_clk1 => [:ifu, :efc_spc_fuse_clk1]
  port :ctu_tck => [:ifu, :ctu_tck]
  port :ctu_sscan_tid => [:ifu, :ctu_sscan_tid]
  port :ctu_sscan_snap => [:ifu, :ctu_sscan_snap]
  port :ctu_sscan_se => [:ifu, :ctu_sscan_se]
  port :const_maskid => [:ifu, :const_maskid]
  port :const_cpuid => [:ifu, :const_cpuid]
  port :cmp_arst_l => [:ifu, :arst_l]
  port :mem_write_disable => [:ifu, :mem_write_disable]
  port :mux_drive_disable => [:ifu, :mux_drive_disable]
  port :ifu_exu_tlu_wsr_data_m => [:ifu, :exu_tlu_wsr_data_m]
  port :lsu_ictag_mrgn => [:ifu, :lsu_ictag_mrgn]
  port :lsu_itlb_mrgn => [:ifu, :lsu_idtlb_mrgn]
  port :scan0_1 => [:ifu, :si0]
  port :spc_scanin0 => [:ifu, :short_si0]
  port :spc_scanin1 => [:ifu, :short_si1]
  port :tlu_itlb_tte_tag_w2 => [:ifu, :tlu_itlb_tte_tag_w2]
  port :tlu_itlb_tte_data_w2 => [:ifu, :tlu_itlb_tte_data_w2]
  port :tlu_itlb_rw_index_vld_g => [:ifu, :tlu_itlb_rw_index_vld_g]
  port :tlu_itlb_rw_index_g => [:ifu, :tlu_itlb_rw_index_g]
  port :tlu_idtlb_dmp_key_g => [:ifu, :tlu_idtlb_dmp_key_g]
  port :tlu_itlb_dmp_all_g => [:ifu, :tlu_itlb_dmp_all_g]
  port :lsu_sscan_data => [:ifu, :lsu_sscan_data]
  port :tlu_sscan_test_data => [:ifu, :tlu_sscan_data]

  instance :lsu, Lsu
  port [:lsu, :spc_pcx_req_pq] => :lsu_spc_pcx_req_pq
  port [:lsu, :spc_pcx_data_pa] => :lsu_spc_pcx_data_pa
  port [:lsu, :spc_pcx_atom_pq] => :spc_pcx_atom_pq
  port [:lsu, :spc_efc_dfuse_data] => :spc_efc_dfuse_data
  port [:lsu, :mbist_dcache_data_in] => :lsu_mbist_dcache_data_in
  port [:lsu, :lsu_tlu_wsr_inst_e] => :lsu_tlu_wsr_inst_e
  port [:lsu, :lsu_tlu_ttype_vld_m2] => :lsu_tlu_ttype_vld_m2
  port [:lsu, :lsu_tlu_ttype_m2] => :lsu_lsu_tlu_ttype_m2
  port [:lsu, :lsu_tlu_tlb_st_inst_m] => :lsu_tlu_tlb_st_inst_m
  port [:lsu, :lsu_tlu_tlb_ldst_va_m] => :lsu_lsu_tlu_tlb_ldst_va_m
  port [:lsu, :lsu_tlu_tlb_ld_inst_m] => :lsu_tlu_tlb_ld_inst_m
  port [:lsu, :lsu_tlu_tlb_dmp_va_m] => :lsu_lsu_tlu_tlb_dmp_va_m
  port [:lsu, :lsu_tlu_tlb_asi_state_m] => :lsu_lsu_tlu_tlb_asi_state_m
  port [:lsu, :lsu_tlu_tlb_access_tid_m] => :lsu_lsu_tlu_tlb_access_tid_m
  port [:lsu, :lsu_tlu_thrid_d] => :lsu_lsu_tlu_thrid_d
  port [:lsu, :lsu_tlu_stb_full_w2] => :lsu_lsu_tlu_stb_full_w2
  port [:lsu, :lsu_tlu_rsr_data_e] => :lsu_lsu_tlu_rsr_data_e
  port [:lsu, :lsu_tlu_rs3_data_g] => :lsu_lsu_tlu_rs3_data_g
  port [:lsu, :lsu_tlu_pcxpkt_ack] => :lsu_tlu_pcxpkt_ack
  port [:lsu, :lsu_tlu_pctxt_m] => :lsu_lsu_tlu_pctxt_m
  port [:lsu, :lsu_tlu_misalign_addr_ldst_atm_m] => :lsu_tlu_misalign_addr_ldst_atm_m
  port [:lsu, :lsu_tlu_ldst_va_m] => :lsu_lsu_tlu_ldst_va_m
  port [:lsu, :lsu_tlu_l2_dmiss] => :lsu_lsu_tlu_l2_dmiss
  port [:lsu, :lsu_tlu_intpkt] => :lsu_lsu_tlu_intpkt
  port [:lsu, :lsu_tlu_early_flush_w] => :lsu_tlu_early_flush_w
  port [:lsu, :lsu_tlu_early_flush2_w] => :lsu_tlu_early_flush2_w
  port [:lsu, :lsu_tlu_dtlb_done] => :lsu_tlu_dtlb_done
  port [:lsu, :lsu_tlu_dside_ctxt_m] => :lsu_lsu_tlu_dside_ctxt_m
  port [:lsu, :lsu_tlu_dmmu_miss_g] => :lsu_tlu_dmmu_miss_g
  port [:lsu, :lsu_tlu_defr_trp_taken_g] => :lsu_tlu_defr_trp_taken_g
  port [:lsu, :lsu_tlu_dcache_miss_w2] => :lsu_lsu_tlu_dcache_miss_w2
  port [:lsu, :lsu_tlu_daccess_excptn_g] => :lsu_tlu_daccess_excptn_g
  port [:lsu, :lsu_tlu_cpx_vld] => :lsu_tlu_cpx_vld
  port [:lsu, :lsu_tlu_cpx_req] => :lsu_lsu_tlu_cpx_req
  port [:lsu, :lsu_tlu_async_ttype_w2] => :lsu_lsu_tlu_async_ttype_w2
  port [:lsu, :lsu_tlu_async_ttype_vld_w2] => :lsu_tlu_async_ttype_vld_w2
  port [:lsu, :lsu_tlu_async_tid_w2] => :lsu_lsu_tlu_async_tid_w2
  port [:lsu, :lsu_t3_pctxt_state] => :lsu_lsu_t3_pctxt_state
  port [:lsu, :lsu_t2_pctxt_state] => :lsu_lsu_t2_pctxt_state
  port [:lsu, :lsu_t1_pctxt_state] => :lsu_lsu_t1_pctxt_state
  port [:lsu, :lsu_t0_pctxt_state] => :lsu_lsu_t0_pctxt_state
  port [:lsu, :lsu_spu_strm_ack_cmplt] => :lsu_lsu_spu_strm_ack_cmplt
  port [:lsu, :lsu_spu_stb_empty] => :lsu_lsu_spu_stb_empty
  port [:lsu, :lsu_spu_ldst_ack] => :lsu_spu_ldst_ack
  port [:lsu, :lsu_spu_early_flush_g] => :lsu_spu_early_flush_g
  port [:lsu, :lsu_spu_asi_state_e] => :lsu_lsu_spu_asi_state_e
  port [:lsu, :lsu_pid_state3] => :lsu_lsu_pid_state3
  port [:lsu, :lsu_pid_state2] => :lsu_lsu_pid_state2
  port [:lsu, :lsu_pid_state1] => :lsu_lsu_pid_state1
  port [:lsu, :lsu_pid_state0] => :lsu_lsu_pid_state0
  port [:lsu, :lsu_mmu_rs3_data_g] => :lsu_lsu_mmu_rs3_data_g
  port [:lsu, :lsu_mmu_flush_pipe_w] => :lsu_mmu_flush_pipe_w
  port [:lsu, :lsu_mmu_defr_trp_taken_g] => :lsu_mmu_defr_trp_taken_g
  port [:lsu, :lsu_mamem_mrgn] => :lsu_lsu_mamem_mrgn
  port [:lsu, :lsu_itlb_mrgn] => :lsu_lsu_itlb_mrgn
  port [:lsu, :lsu_ifu_tlb_tag_ue] => :lsu_ifu_tlb_tag_ue
  port [:lsu, :lsu_ifu_tlb_data_ue] => :lsu_ifu_tlb_data_ue
  port [:lsu, :lsu_ifu_tlb_data_su] => :lsu_ifu_tlb_data_su
  port [:lsu, :lsu_ifu_stxa_data] => :lsu_lsu_ifu_stxa_data
  port [:lsu, :lsu_ifu_stbcnt3] => :lsu_lsu_ifu_stbcnt3
  port [:lsu, :lsu_ifu_stbcnt2] => :lsu_lsu_ifu_stbcnt2
  port [:lsu, :lsu_ifu_stbcnt1] => :lsu_lsu_ifu_stbcnt1
  port [:lsu, :lsu_ifu_stbcnt0] => :lsu_lsu_ifu_stbcnt0
  port [:lsu, :lsu_ifu_stallreq] => :lsu_ifu_stallreq
  port [:lsu, :lsu_ifu_pcxpkt_ack_d] => :lsu_ifu_pcxpkt_ack_d
  port [:lsu, :lsu_ifu_ldsta_internal_e] => :lsu_ifu_ldsta_internal_e
  port [:lsu, :lsu_ifu_ldst_miss_w] => :lsu_ifu_ldst_miss_w
  port [:lsu, :lsu_ifu_ldst_cmplt] => :lsu_lsu_ifu_ldst_cmplt
  port [:lsu, :lsu_ifu_ld_pcxpkt_vld] => :lsu_ifu_ld_pcxpkt_vld
  port [:lsu, :lsu_ifu_ld_pcxpkt_tid] => :lsu_lsu_ifu_ld_pcxpkt_tid
  port [:lsu, :lsu_ifu_ld_icache_index] => :lsu_lsu_ifu_ld_icache_index
  port [:lsu, :lsu_ifu_l2_unc_error] => :lsu_ifu_l2_unc_error
  port [:lsu, :lsu_ifu_l2_corr_error] => :lsu_ifu_l2_corr_error
  port [:lsu, :lsu_ifu_itlb_en] => :lsu_lsu_ifu_itlb_en
  port [:lsu, :lsu_ifu_io_error] => :lsu_ifu_io_error
  port [:lsu, :lsu_ifu_icache_en] => :lsu_lsu_ifu_icache_en
  port [:lsu, :lsu_ifu_flush_pipe_w] => :lsu_ifu_flush_pipe_w
  port [:lsu, :lsu_ifu_error_tid] => :lsu_lsu_ifu_error_tid
  port [:lsu, :lsu_ifu_direct_map_l1] => :lsu_ifu_direct_map_l1
  port [:lsu, :lsu_ifu_dcache_tag_perror] => :lsu_ifu_dcache_tag_perror
  port [:lsu, :lsu_ifu_dcache_data_perror] => :lsu_ifu_dcache_data_perror
  port [:lsu, :lsu_ifu_dc_parity_error_w2] => :lsu_ifu_dc_parity_error_w2
  port [:lsu, :lsu_ifu_cpxpkt_vld_i1] => :lsu_ifu_cpxpkt_vld_i1
  port [:lsu, :lsu_ifu_cpxpkt_i1] => :lsu_lsu_ifu_cpxpkt_i1
  port [:lsu, :lsu_ifu_asi_vld] => :lsu_ifu_asi_vld
  port [:lsu, :lsu_ifu_asi_thrid] => :lsu_lsu_ifu_asi_thrid
  port [:lsu, :lsu_ifu_asi_state] => :lsu_lsu_ifu_asi_state
  port [:lsu, :lsu_ifu_asi_load] => :lsu_ifu_asi_load
  port [:lsu, :lsu_ifu_asi_addr] => :lsu_lsu_ifu_asi_addr
  port [:lsu, :lsu_ictag_mrgn] => :lsu_lsu_ictag_mrgn
  port [:lsu, :lsu_ffu_stb_full3] => :lsu_ffu_stb_full3
  port [:lsu, :lsu_ffu_stb_full2] => :lsu_ffu_stb_full2
  port [:lsu, :lsu_ffu_stb_full1] => :lsu_ffu_stb_full1
  port [:lsu, :lsu_ffu_stb_full0] => :lsu_ffu_stb_full0
  port [:lsu, :lsu_ffu_st_dtlb_perr_g] => :lsu_ffu_st_dtlb_perr_g
  port [:lsu, :lsu_ffu_ld_vld] => :lsu_ffu_ld_vld
  port [:lsu, :lsu_ffu_ld_data] => :lsu_lsu_ffu_ld_data
  port [:lsu, :lsu_ffu_flush_pipe_w] => :lsu_ffu_flush_pipe_w
  port [:lsu, :lsu_ffu_blk_asi_e] => :lsu_ffu_blk_asi_e
  port [:lsu, :lsu_ffu_ack] => :lsu_ffu_ack
  port [:lsu, :lsu_exu_thr_m] => :lsu_lsu_exu_thr_m
  port [:lsu, :lsu_exu_st_dtlb_perr_g] => :lsu_exu_st_dtlb_perr_g
  port [:lsu, :lsu_exu_rd_m] => :lsu_lsu_exu_rd_m
  port [:lsu, :lsu_exu_ldst_miss_w2] => :lsu_exu_ldst_miss_g2
  port [:lsu, :lsu_exu_flush_pipe_w] => :lsu_exu_flush_pipe_w
  port [:lsu, :lsu_exu_dfill_vld_w2] => :lsu_exu_dfill_vld_g
  port [:lsu, :lsu_exu_dfill_data_w2] => :lsu_lsu_exu_dfill_data_w2
  port [:lsu, :lsu_dsfsr_din_g] => :lsu_lsu_dsfsr_din_g
  port [:lsu, :lsu_dmmu_sfsr_trp_wr] => :lsu_lsu_dmmu_sfsr_trp_wr
  port [:lsu, :lsu_asi_reg3] => :lsu_lsu_asi_reg3
  port [:lsu, :lsu_asi_reg2] => :lsu_lsu_asi_reg2
  port [:lsu, :lsu_asi_reg1] => :lsu_lsu_asi_reg1
  port [:lsu, :lsu_asi_reg0] => :lsu_lsu_asi_reg0
  port [:lsu, :ifu_tlu_flush_fd_w] => :ifu_tlu_flush_fd_w
  port [:lsu, :ifu_tlu_flush_fd3_w] => :ifu_tlu_flush_fd3_w
  port [:lsu, :ifu_tlu_flush_fd2_w] => :ifu_tlu_flush_fd2_w
  port [:lsu, :bist_ctl_reg_wr_en] => :bist_ctl_reg_wr_en
  port [:lsu, :bist_ctl_reg_in] => :lsu_bist_ctl_reg_in
  port [:lsu, :lsu_asi_state] => :lsu_lsu_asi_state
  port [:lsu, :lsu_ifu_err_addr] => :lsu_lsu_ifu_err_addr
  port [:lsu, :lsu_sscan_data] => :lsu_lsu_sscan_data
  port [:lsu, :ifu_tlu_inst_vld_m_bf1] => :ifu_tlu_inst_vld_m_bf1
  port [:lsu, :lsu_ffu_bld_cnt_w] => :lsu_lsu_ffu_bld_cnt_w
  port [:lsu, :so0] => :scan0_4
  port [:lsu, :so1] => :scan1_1
  port [:lsu, :short_so0] => :short_scan0_2
  port [:lsu, :short_so1] => :short_scan1_2
  port [:lsu, :lsu_tlu_nucleus_ctxt_m] => :lsu_tlu_nucleus_ctxt_m
  port [:lsu, :lsu_tlu_tte_pg_sz_g] => :lsu_lsu_tlu_tte_pg_sz_g
  port [:lsu, :lsu_tlu_squash_va_oor_m] => :lsu_tlu_squash_va_oor_m
  port [:lsu, :lsu_tlu_wtchpt_trp_g] => :lsu_tlu_wtchpt_trp_g
  port [:lsu, :lsu_tlu_daccess_prot_g] => :lsu_tlu_daccess_prot_g
  port [:lsu, :lsu_tlu_priv_action_g] => :lsu_tlu_priv_action_g
  port :tlu_lsu_tl_zero => [:lsu, :tlu_lsu_tl_zero]
  port :tlu_lsu_tid_m => [:lsu, :tlu_lsu_tid_m]
  port :tlu_lsu_stxa_ack_tid => [:lsu, :tlu_lsu_stxa_ack_tid]
  port :tlu_lsu_stxa_ack => [:lsu, :tlu_lsu_stxa_ack]
  port :tlu_lsu_redmode_rst_d1 => [:lsu, :tlu_lsu_redmode_rst_d1]
  port :tlu_lsu_redmode => [:lsu, :tlu_lsu_redmode]
  port :tlu_lsu_pstate_priv => [:lsu, :tlu_lsu_pstate_priv]
  port :tlu_lsu_pstate_cle => [:lsu, :tlu_lsu_pstate_cle]
  port :tlu_lsu_pstate_am => [:lsu, :tlu_lsu_pstate_am]
  port :tlu_lsu_priv_trap_m => [:lsu, :tlu_lsu_priv_trap_m]
  port :tlu_lsu_pcxpkt => [:lsu, :tlu_lsu_pcxpkt]
  port :tlu_lsu_ldxa_tid_w2 => [:lsu, :tlu_lsu_ldxa_tid_w2]
  port :tlu_lsu_ldxa_async_data_vld => [:lsu, :tlu_lsu_ldxa_async_data_vld]
  port :tlu_lsu_int_ldxa_vld_w2 => [:lsu, :tlu_lsu_int_ldxa_vld_w2]
  port :tlu_lsu_int_ldxa_data_w2 => [:lsu, :tlu_lsu_int_ldxa_data_w2]
  port :tlu_lsu_int_ld_ill_va_w2 => [:lsu, :tlu_lsu_int_ld_ill_va_w2]
  port :tlu_hpstate_priv => [:lsu, :tlu_lsu_hpv_priv]
  port :tlu_hpstate_enb => [:lsu, :tlu_lsu_hpstate_en]
  port :tlu_lsu_asi_update_m => [:lsu, :tlu_lsu_asi_update_m]
  port :tlu_lsu_asi_m => [:lsu, :tlu_lsu_asi_m]
  port :tlu_idtlb_dmp_thrid_g => [:lsu, :tlu_idtlb_dmp_thrid_g]
  port :tlu_idtlb_dmp_key_g => [:lsu, :tlu_idtlb_dmp_key_g]
  port :tlu_exu_early_flush_pipe_w => [:lsu, :tlu_exu_early_flush_pipe_w]
  port :tlu_early_flush_pipe_w => [:lsu, :tlu_early_flush_pipe_w]
  port :tlu_early_flush_pipe2_w => [:lsu, :tlu_early_flush_pipe2_w]
  port :tlu_dtlb_tte_tag_w2 => [:lsu, :tlu_dtlb_tte_tag_w2]
  port :tlu_dtlb_tte_data_w2 => [:lsu, :tlu_dtlb_tte_data_w2]
  port :tlu_dtlb_tag_rd_g => [:lsu, :tlu_dtlb_tag_rd_g]
  port :tlu_dtlb_rw_index_vld_g => [:lsu, :tlu_dtlb_rw_index_vld_g]
  port :tlu_dtlb_rw_index_g => [:lsu, :tlu_dtlb_rw_index_g]
  port :tlu_dtlb_invalidate_all_g => [:lsu, :tlu_dtlb_invalidate_all_g]
  port :tlu_dtlb_dmp_vld_g => [:lsu, :tlu_dtlb_dmp_vld_g]
  port :tlu_dtlb_dmp_sctxt_g => [:lsu, :tlu_dtlb_dmp_sctxt_g]
  port :tlu_dtlb_dmp_pctxt_g => [:lsu, :tlu_dtlb_dmp_pctxt_g]
  port :tlu_dtlb_dmp_nctxt_g => [:lsu, :tlu_dtlb_dmp_nctxt_g]
  port :tlu_dtlb_dmp_all_g => [:lsu, :tlu_dtlb_dmp_all_g]
  port :tlu_dtlb_dmp_actxt_g => [:lsu, :tlu_dtlb_dmp_actxt_g]
  port :tlu_dtlb_data_rd_g => [:lsu, :tlu_dtlb_data_rd_g]
  port :tlu_dsfsr_flt_vld => [:lsu, :tlu_dsfsr_flt_vld]
  port :testmode_l => [:lsu, :testmode_l]
  port :spu_lsu_unc_error_w2 => [:lsu, :spu_lsu_unc_error_w2]
  port :spu_lsu_stxa_ack_tid => [:lsu, :spu_lsu_stxa_ack_tid]
  port :spu_lsu_stxa_ack => [:lsu, :spu_lsu_stxa_ack]
  port :spu_lsu_ldxa_tid_w2 => [:lsu, :spu_lsu_ldxa_tid_w2]
  port :spu_lsu_ldxa_illgl_va_w2 => [:lsu, :spu_lsu_ldxa_illgl_va_w2]
  port :spu_lsu_ldxa_data_w2 => [:lsu, :spu_lsu_ldxa_data_w2]
  port :spu_lsu_ldxa_data_vld_w2 => [:lsu, :spu_lsu_ldxa_data_vld_w2]
  port :lsu_spu_lsu_int_w2 => [:lsu, :spu_lsu_int_w2]
  port :sehold => [:lsu, :sehold]
  port :se => [:lsu, :se]
  port :pcx_spc_grant_px => [:lsu, :pcx_spc_grant_px]
  port :mux_drive_disable => [:lsu, :mux_drive_disable]
  port :mem_write_disable => [:lsu, :mem_write_disable]
  port :mbist_write_data => [:lsu, :mbist_write_data]
  port :mbist_dcache_write => [:lsu, :mbist_dcache_write]
  port :mbist_dcache_word => [:lsu, :mbist_dcache_word]
  port :mbist_dcache_way => [:lsu, :mbist_dcache_way]
  port :mbist_dcache_read => [:lsu, :mbist_dcache_read]
  port :mbist_dcache_index => [:lsu, :mbist_dcache_index]
  port :ifu_lsu_wsr_inst_d => [:lsu, :ifu_tlu_wsr_inst_d]
  port :ifu_tlu_thrid_e => [:lsu, :ifu_tlu_thrid_e]
  port :ifu_tlu_sraddr_d => [:lsu, :ifu_tlu_sraddr_d]
  port :ifu_tlu_mb_inst_e => [:lsu, :ifu_tlu_mb_inst_e]
  port :ifu_tlu_inst_vld_m => [:lsu, :ifu_tlu_inst_vld_m]
  port :ifu_tlu_flush_m => [:lsu, :ifu_tlu_flush_m]
  port :ifu_tlu_flsh_inst_e => [:lsu, :ifu_tlu_flsh_inst_e]
  port :ifu_lsu_thrid_s => [:lsu, :ifu_lsu_thrid_s]
  port :ifu_lsu_swap_e => [:lsu, :ifu_lsu_swap_e]
  port :ifu_lsu_st_inst_e => [:lsu, :ifu_lsu_st_inst_e]
  port :ifu_lsu_sign_ext_e => [:lsu, :ifu_lsu_sign_ext_e]
  port :ifu_lsu_rd_e => [:lsu, :ifu_lsu_rd_e]
  port :ifu_lsu_pref_inst_e => [:lsu, :ifu_lsu_pref_inst_e]
  port :ifu_lsu_pcxreq_d => [:lsu, :ifu_lsu_pcxreq_d]
  port :ifu_lsu_pcxpkt_e => [:lsu, :ifu_lsu_pcxpkt_e]
  port :ifu_lsu_nceen => [:lsu, :ifu_lsu_nceen]
  port :ifu_lsu_memref_d => [:lsu, :ifu_lsu_memref_d]
  port :ifu_lsu_ldxa_tid_w2 => [:lsu, :ifu_lsu_ldxa_tid_w2]
  port :ifu_lsu_ldxa_illgl_va_w2 => [:lsu, :ifu_lsu_ldxa_illgl_va_w2]
  port :ifu_lsu_ldxa_data_w2 => [:lsu, :ifu_lsu_ldxa_data_w2]
  port :ifu_lsu_ldxa_data_vld_w2 => [:lsu, :ifu_lsu_ldxa_data_vld_w2]
  port :ifu_lsu_ldstub_e => [:lsu, :ifu_lsu_ldstub_e]
  port :ifu_lsu_ldst_size_e => [:lsu, :ifu_lsu_ldst_size_e]
  port :ifu_lsu_ldst_fp_e => [:lsu, :ifu_lsu_ldst_fp_e]
  port :ifu_lsu_ldst_dbl_e => [:lsu, :ifu_lsu_ldst_dbl_e]
  port :ifu_lsu_ld_inst_e => [:lsu, :ifu_lsu_ld_inst_e]
  port :ifu_lsu_inv_clear => [:lsu, :ifu_lsu_inv_clear]
  port :ifu_lsu_imm_asi_vld_d => [:lsu, :ifu_lsu_imm_asi_vld_d]
  port :ifu_lsu_imm_asi_d => [:lsu, :ifu_lsu_imm_asi_d]
  port :ifu_lsu_ibuf_busy => [:lsu, :ifu_lsu_ibuf_busy]
  port :ifu_lsu_fwd_wr_ack => [:lsu, :ifu_lsu_fwd_wr_ack]
  port :ifu_lsu_fwd_data_vld => [:lsu, :ifu_lsu_fwd_data_vld]
  port :ifu_lsu_destid_s => [:lsu, :ifu_lsu_destid_s]
  port :ifu_lsu_casa_e => [:lsu, :ifu_lsu_casa_e]
  port :ifu_lsu_asi_rd_unc => [:lsu, :ifu_lsu_asi_rd_unc]
  port :ifu_lsu_asi_ack => [:lsu, :ifu_lsu_asi_ack]
  port :ifu_lsu_alt_space_e => [:lsu, :ifu_lsu_alt_space_e]
  port :ifu_lsu_alt_space_d => [:lsu, :ifu_lsu_alt_space_d]
  port :spc_grst_l => [:lsu, :grst_l]
  port :spc_dbginit_l => [:lsu, :gdbginit_l]
  port :ffu_lsu_kill_fst_w => [:lsu, :ffu_lsu_kill_fst_w]
  port :ffu_lsu_fpop_rq_vld => [:lsu, :ffu_lsu_fpop_rq_vld]
  port :ffu_lsu_blk_st_va_e => [:lsu, :ffu_lsu_blk_st_va_e]
  port :ffu_lsu_blk_st_e => [:lsu, :ffu_lsu_blk_st_e]
  port :exu_tlu_va_oor_m => [:lsu, :exu_tlu_va_oor_m]
  port :exu_tlu_misalign_addr_jmpl_rtn_m => [:lsu, :exu_tlu_misalign_addr_jmpl_rtn_m]
  port :exu_lsu_rs3_data_e => [:lsu, :exu_lsu_rs3_data_e]
  port :exu_lsu_rs2_data_e => [:lsu, :exu_lsu_rs2_data_e]
  port :efc_spc_fuse_clk2 => [:lsu, :efc_spc_fuse_clk2]
  port :efc_spc_fuse_clk1 => [:lsu, :efc_spc_fuse_clk1]
  port :efc_spc_dfuse_dshift => [:lsu, :efc_spc_dfuse_dshift]
  port :efc_spc_dfuse_data => [:lsu, :efc_spc_dfuse_data]
  port :efc_spc_dfuse_ashift => [:lsu, :efc_spc_dfuse_ashift]
  port :ctu_sscan_tid => [:lsu, :ctu_sscan_tid]
  port :lsu_const_cpuid => [:lsu, :const_cpuid]
  port :rclk => [:lsu, :clk]
  port :bist_ctl_reg_out => [:lsu, :bist_ctl_reg_out]
  port :cmp_arst_l => [:lsu, :arst_l]
  port :lsu_cpx_spc_data_cx => [:lsu, :cpx_spc_data_cx]
  port :spu_lsu_ldst_pckt => [:lsu, :spu_lsu_ldst_pckt]
  port :exu_lsu_ldst_va_e => [:lsu, :exu_lsu_ldst_va_e]
  port :exu_lsu_early_va_e => [:lsu, :exu_lsu_early_va_e]
  port :ffu_lsu_data => [:lsu, :ffu_lsu_data]
  port :scan0_3 => [:lsu, :si0]
  port :short_scan1_5 => [:lsu, :si1]
  port :short_scan1_1 => [:lsu, :short_si1]
  port :short_scan0_1 => [:lsu, :short_si0]
  port :lsu_exu_tlu_wsr_data_m => [:lsu, :exu_tlu_wsr_data_m]

  instance :exu, SparcExu
  port [:exu, :exu_tlu_wsr_data_m] => :exu_exu_tlu_wsr_data_m
  port [:exu, :exu_tlu_va_oor_m] => :exu_tlu_va_oor_m
  port [:exu, :exu_tlu_va_oor_jl_ret_m] => :exu_tlu_va_oor_jl_ret_m
  port [:exu, :exu_tlu_ttype_vld_m] => :exu_tlu_ttype_vld_m
  port [:exu, :exu_tlu_ttype_m] => :exu_exu_tlu_ttype_m
  port [:exu, :exu_tlu_spill_wtype] => :exu_exu_tlu_spill_wtype
  port [:exu, :exu_tlu_spill_tid] => :exu_exu_tlu_spill_tid
  port [:exu, :exu_tlu_spill_other] => :exu_tlu_spill_other
  port [:exu, :exu_tlu_spill] => :exu_tlu_spill
  port [:exu, :exu_tlu_misalign_addr_jmpl_rtn_m] => :exu_tlu_misalign_addr_jmpl_rtn_m
  port [:exu, :exu_tlu_cwp_retry] => :exu_tlu_cwp_retry
  port [:exu, :exu_tlu_cwp_cmplt_tid] => :exu_exu_tlu_cwp_cmplt_tid
  port [:exu, :exu_tlu_cwp_cmplt] => :exu_tlu_cwp_cmplt
  port [:exu, :exu_tlu_cwp3_w] => :exu_exu_tlu_cwp3_w
  port [:exu, :exu_tlu_cwp2_w] => :exu_exu_tlu_cwp2_w
  port [:exu, :exu_tlu_cwp1_w] => :exu_exu_tlu_cwp1_w
  port [:exu, :exu_tlu_cwp0_w] => :exu_exu_tlu_cwp0_w
  port [:exu, :exu_tlu_ccr3_w] => :exu_exu_tlu_ccr3_w
  port [:exu, :exu_tlu_ccr2_w] => :exu_exu_tlu_ccr2_w
  port [:exu, :exu_tlu_ccr1_w] => :exu_exu_tlu_ccr1_w
  port [:exu, :exu_tlu_ccr0_w] => :exu_exu_tlu_ccr0_w
  port [:exu, :exu_spu_rs3_data_e] => :exu_exu_spu_rs3_data_e
  port [:exu, :exu_mul_rs2_data] => :exu_exu_mul_rs2_data
  port [:exu, :exu_mul_rs1_data] => :exu_exu_mul_rs1_data
  port [:exu, :exu_mul_input_vld] => :exu_mul_input_vld
  port [:exu, :exu_mmu_early_va_e] => :exu_exu_mmu_early_va_e
  port [:exu, :exu_lsu_rs3_data_e] => :exu_exu_lsu_rs3_data_e
  port [:exu, :exu_lsu_rs2_data_e] => :exu_exu_lsu_rs2_data_e
  port [:exu, :exu_lsu_priority_trap_m] => :exu_lsu_priority_trap_m
  port [:exu, :exu_lsu_ldst_va_e] => :exu_exu_lsu_ldst_va_e
  port [:exu, :exu_lsu_early_va_e] => :exu_exu_lsu_early_va_e
  port [:exu, :exu_ifu_va_oor_m] => :exu_ifu_va_oor_m
  port [:exu, :exu_ifu_spill_e] => :exu_ifu_spill_e
  port [:exu, :exu_ifu_regz_e] => :exu_ifu_regz_e
  port [:exu, :exu_ifu_regn_e] => :exu_ifu_regn_e
  port [:exu, :exu_ifu_oddwin_s] => :exu_exu_ifu_oddwin_s
  port [:exu, :exu_ifu_longop_done_g] => :exu_exu_ifu_longop_done_g
  port [:exu, :exu_ifu_inj_ack] => :exu_ifu_inj_ack
  port [:exu, :exu_ifu_err_reg_m] => :exu_exu_ifu_err_reg_m
  port [:exu, :exu_ifu_ecc_ue_m] => :exu_ifu_ecc_ue_m
  port [:exu, :exu_ifu_ecc_ce_m] => :exu_ifu_ecc_ce_m
  port [:exu, :exu_ifu_cc_d] => :exu_exu_ifu_cc_d
  port [:exu, :exu_ifu_brpc_e] => :exu_exu_ifu_brpc_e
  port [:exu, :exu_ffu_wsr_inst_e] => :exu_ffu_wsr_inst_e
  port [:exu, :short_so0] => :short_scan0_3
  port [:exu, :short_so1] => :short_scan1_3
  port [:exu, :so0] => :scan0_3
  port [:exu, :exu_ifu_err_synd_m] => :exu_exu_ifu_err_synd_m
  port :tlu_exu_rsr_data_m => [:exu, :tlu_exu_rsr_data_m]
  port :tlu_exu_priv_trap_m => [:exu, :tlu_exu_priv_trap_m]
  port :tlu_exu_pic_twobelow_m => [:exu, :tlu_exu_pic_twobelow_m]
  port :tlu_exu_pic_onebelow_m => [:exu, :tlu_exu_pic_onebelow_m]
  port :tlu_exu_cwpccr_update_m => [:exu, :tlu_exu_cwpccr_update_m]
  port :tlu_exu_cwp_retry_m => [:exu, :tlu_exu_cwp_retry_m]
  port :tlu_exu_cwp_m => [:exu, :tlu_exu_cwp_m]
  port :tlu_exu_ccr_m => [:exu, :tlu_exu_ccr_m]
  port :tlu_exu_agp_tid => [:exu, :tlu_exu_agp_tid]
  port :tlu_exu_agp_swap => [:exu, :tlu_exu_agp_swap]
  port :tlu_exu_agp => [:exu, :tlu_exu_agp]
  port :sehold => [:exu, :sehold]
  port :se => [:exu, :se]
  port :rclk => [:exu, :rclk]
  port :mul_data_out => [:exu, :mul_exu_data_g]
  port :mul_exu_ack => [:exu, :mul_exu_ack]
  port :lsu_exu_thr_m => [:exu, :lsu_exu_thr_m]
  port :lsu_exu_st_dtlb_perr_g => [:exu, :lsu_exu_st_dtlb_perr_g]
  port :lsu_exu_rd_m => [:exu, :lsu_exu_rd_m]
  port :lsu_exu_ldxa_m => [:exu, :lsu_exu_ldxa_m]
  port :lsu_exu_ldxa_data_g => [:exu, :lsu_exu_ldxa_data_g]
  port :lsu_exu_ldst_miss_g2 => [:exu, :lsu_exu_ldst_miss_g2]
  port :lsu_exu_flush_pipe_w => [:exu, :lsu_exu_flush_pipe_w]
  port :lsu_exu_dfill_vld_g => [:exu, :lsu_exu_dfill_vld_g]
  port :lsu_exu_dfill_data_g => [:exu, :lsu_exu_dfill_data_g]
  port :ifu_exu_wsr_inst_d => [:exu, :ifu_tlu_wsr_inst_d]
  port :ifu_tlu_sraddr_d => [:exu, :ifu_tlu_sraddr_d]
  port :ifu_tlu_flush_m => [:exu, :ifu_tlu_flush_m]
  port :ifu_exu_wen_d => [:exu, :ifu_exu_wen_d]
  port :ifu_exu_useimm_d => [:exu, :ifu_exu_useimm_d]
  port :ifu_exu_usecin_d => [:exu, :ifu_exu_usecin_d]
  port :ifu_exu_use_rsr_e_l => [:exu, :ifu_exu_use_rsr_e_l]
  port :ifu_exu_tv_d => [:exu, :ifu_exu_tv_d]
  port :ifu_exu_ttype_vld_m => [:exu, :ifu_exu_ttype_vld_m]
  port :ifu_exu_tid_s2 => [:exu, :ifu_exu_tid_s2]
  port :ifu_exu_tcc_e => [:exu, :ifu_exu_tcc_e]
  port :ifu_exu_tagop_d => [:exu, :ifu_exu_tagop_d]
  port :ifu_exu_shiftop_d => [:exu, :ifu_exu_shiftop_d]
  port :ifu_exu_sethi_inst_d => [:exu, :ifu_exu_sethi_inst_d]
  port :ifu_exu_setcc_d => [:exu, :ifu_exu_setcc_d]
  port :ifu_exu_saved_e => [:exu, :ifu_exu_saved_e]
  port :ifu_exu_save_d => [:exu, :ifu_exu_save_d]
  port :ifu_exu_rs3o_vld_d => [:exu, :ifu_exu_rs3o_vld_d]
  port :ifu_exu_rs3e_vld_d => [:exu, :ifu_exu_rs3e_vld_d]
  port :ifu_exu_rs3_s => [:exu, :ifu_exu_rs3_s]
  port :ifu_exu_rs2_vld_d => [:exu, :ifu_exu_rs2_vld_d]
  port :ifu_exu_rs2_s => [:exu, :ifu_exu_rs2_s]
  port :ifu_exu_rs1_vld_d => [:exu, :ifu_exu_rs1_vld_d]
  port :ifu_exu_rs1_s => [:exu, :ifu_exu_rs1_s]
  port :ifu_exu_return_d => [:exu, :ifu_exu_return_d]
  port :ifu_exu_restored_e => [:exu, :ifu_exu_restored_e]
  port :ifu_exu_restore_d => [:exu, :ifu_exu_restore_d]
  port :ifu_exu_ren3_s => [:exu, :ifu_exu_ren3_s]
  port :ifu_exu_ren2_s => [:exu, :ifu_exu_ren2_s]
  port :ifu_exu_ren1_s => [:exu, :ifu_exu_ren1_s]
  port :ifu_exu_rd_ifusr_e => [:exu, :ifu_exu_rd_ifusr_e]
  port :ifu_exu_rd_ffusr_e => [:exu, :ifu_exu_rd_ffusr_e]
  port :ifu_exu_rd_exusr_e => [:exu, :ifu_exu_rd_exusr_e]
  port :ifu_exu_rd_d => [:exu, :ifu_exu_rd_d]
  port :ifu_exu_range_check_other_d => [:exu, :ifu_exu_range_check_other_d]
  port :ifu_exu_range_check_jlret_d => [:exu, :ifu_exu_range_check_jlret_d]
  port :ifu_exu_pcver_e => [:exu, :ifu_exu_pcver_e]
  port :ifu_exu_pc_d => [:exu, :ifu_exu_pc_d]
  port :ifu_exu_nceen_e => [:exu, :ifu_exu_nceen_e]
  port :ifu_exu_muls_d => [:exu, :ifu_exu_muls_d]
  port :ifu_exu_muldivop_d => [:exu, :ifu_exu_muldivop_d]
  port :ifu_exu_kill_e => [:exu, :ifu_exu_kill_e]
  port :ifu_exu_invert_d => [:exu, :ifu_exu_invert_d]
  port :ifu_exu_inst_vld_w => [:exu, :ifu_exu_inst_vld_w]
  port :ifu_exu_inst_vld_e => [:exu, :ifu_exu_inst_vld_e]
  port :ifu_exu_inj_irferr => [:exu, :ifu_exu_inj_irferr]
  port :ifu_exu_imm_data_d => [:exu, :ifu_exu_imm_data_d]
  port :ifu_exu_ialign_d => [:exu, :ifu_exu_ialign_d]
  port :ifu_exu_flushw_e => [:exu, :ifu_exu_flushw_e]
  port :ifu_exu_enshift_d => [:exu, :ifu_exu_enshift_d]
  port :ifu_exu_ecc_mask => [:exu, :ifu_exu_ecc_mask]
  port :ifu_exu_dontmv_regz1_e => [:exu, :ifu_exu_dontmv_regz1_e]
  port :ifu_exu_dontmv_regz0_e => [:exu, :ifu_exu_dontmv_regz0_e]
  port :ifu_exu_disable_ce_e => [:exu, :ifu_exu_disable_ce_e]
  port :ifu_exu_dbrinst_d => [:exu, :ifu_exu_dbrinst_d]
  port :ifu_exu_casa_d => [:exu, :ifu_exu_casa_d]
  port :ifu_exu_aluop_d => [:exu, :ifu_exu_aluop_d]
  port :ifu_exu_addr_mask_d => [:exu, :ifu_exu_addr_mask_d]
  port :spc_grst_l => [:exu, :grst_l]
  port :ffu_exu_rsr_data_m => [:exu, :ffu_exu_rsr_data_m]
  port :cmp_arst_l => [:exu, :arst_l]
  port :mux_drive_disable => [:exu, :mux_drive_disable]
  port :mem_write_disable => [:exu, :mem_write_disable]
  port :short_scan0_2 => [:exu, :short_si0]
  port :short_scan1_2 => [:exu, :short_si1]
  port :scan0_2 => [:exu, :si0]

  instance :tlu, Tlu
  port :fast_boot => [:tlu, :fast_boot]
  port :short_scan0_3 => [:tlu, :short_si0]
  port :short_scan1_3 => [:tlu, :short_si1]
  port [:tlu, :short_so0] => :short_scan0_4
  port [:tlu, :short_so1] => :short_scan1_4
  port :scan0_4 => [:tlu, :si0]
  port :scan1_1 => [:tlu, :si1]
  port [:tlu, :so0] => :scan0_5
  port [:tlu, :so1] => :scan1_2
  port [:tlu, :tlu_sftint_vld] => :tlu_tlu_sftint_vld
  port [:tlu, :tlu_hintp_vld] => :tlu_tlu_hintp_vld
  port [:tlu, :tlu_rerr_vld] => :tlu_tlu_rerr_vld
  port [:tlu, :tlu_lsu_tl_zero] => :tlu_tlu_lsu_tl_zero
  port [:tlu, :tlu_lsu_stxa_ack] => :tlu_lsu_stxa_ack
  port [:tlu, :tlu_lsu_redmode_rst_d1] => :tlu_tlu_lsu_redmode_rst_d1
  port [:tlu, :tlu_lsu_pstate_priv] => :tlu_tlu_lsu_pstate_priv
  port [:tlu, :tlu_lsu_pstate_cle] => :tlu_tlu_lsu_pstate_cle
  port [:tlu, :tlu_lsu_pstate_am] => :tlu_tlu_lsu_pstate_am
  port [:tlu, :tlu_lsu_tid_m] => :tlu_tlu_lsu_tid_m
  port [:tlu, :tlu_lsu_pcxpkt] => :tlu_tlu_lsu_pcxpkt
  port [:tlu, :tlu_lsu_ldxa_tid_w2] => :tlu_tlu_lsu_ldxa_tid_w2
  port [:tlu, :tlu_lsu_stxa_ack_tid] => :tlu_tlu_lsu_stxa_ack_tid
  port [:tlu, :tlu_lsu_redmode] => :tlu_tlu_lsu_redmode
  port [:tlu, :tlu_lsu_asi_update_m] => :tlu_lsu_asi_update_m
  port [:tlu, :tlu_lsu_asi_m] => :tlu_tlu_lsu_asi_m
  port [:tlu, :tlu_itlb_wr_vld_g] => :tlu_itlb_wr_vld_g
  port [:tlu, :tlu_itlb_tte_tag_w2] => :tlu_tlu_itlb_tte_tag_w2
  port [:tlu, :tlu_itlb_tte_data_w2] => :tlu_tlu_itlb_tte_data_w2
  port [:tlu, :tlu_itlb_tag_rd_g] => :tlu_itlb_tag_rd_g
  port [:tlu, :tlu_itlb_rw_index_vld_g] => :tlu_itlb_rw_index_vld_g
  port [:tlu, :tlu_itlb_rw_index_g] => :tlu_tlu_itlb_rw_index_g
  port [:tlu, :tlu_itlb_dmp_actxt_g] => :tlu_itlb_dmp_actxt_g
  port [:tlu, :tlu_itlb_invalidate_all_g] => :tlu_itlb_invalidate_all_g
  port [:tlu, :tlu_itlb_dmp_vld_g] => :tlu_itlb_dmp_vld_g
  port [:tlu, :tlu_itlb_dmp_all_g] => :tlu_itlb_dmp_all_g
  port [:tlu, :tlu_itlb_dmp_nctxt_g] => :tlu_itlb_dmp_nctxt_g
  port [:tlu, :tlu_ifu_trapnpc_w2] => :tlu_tlu_ifu_trapnpc_w2
  port [:tlu, :tlu_sscan_test_data] => :tlu_tlu_sscan_test_data
  port [:tlu, :tlu_itlb_data_rd_g] => :tlu_itlb_data_rd_g
  port [:tlu, :tlu_ifu_trappc_vld_w1] => :tlu_ifu_trappc_vld_w1
  port [:tlu, :tlu_ifu_trappc_w2] => :tlu_tlu_ifu_trappc_w2
  port [:tlu, :tlu_ifu_trapnpc_vld_w1] => :tlu_ifu_trapnpc_vld_w1
  port [:tlu, :tlu_ifu_trap_tid_w1] => :tlu_tlu_ifu_trap_tid_w1
  port [:tlu, :tlu_ifu_rstthr_i2] => :tlu_tlu_ifu_rstthr_i2
  port [:tlu, :tlu_ifu_rstint_i2] => :tlu_ifu_rstint_i2
  port [:tlu, :tlu_ifu_resumint_i2] => :tlu_ifu_resumint_i2
  port [:tlu, :tlu_ifu_pstate_pef] => :tlu_tlu_ifu_pstate_pef
  port [:tlu, :tlu_ifu_pstate_ie] => :tlu_tlu_ifu_pstate_ie
  port [:tlu, :tlu_ifu_nukeint_i2] => :tlu_ifu_nukeint_i2
  port [:tlu, :tlu_ifu_hwint_i3] => :tlu_tlu_ifu_hwint_i3
  port [:tlu, :tlu_idtlb_dmp_thrid_g] => :tlu_tlu_idtlb_dmp_thrid_g
  port [:tlu, :tlu_idtlb_dmp_key_g] => :tlu_tlu_idtlb_dmp_key_g
  port [:tlu, :tlu_exu_cwpccr_update_m] => :tlu_exu_cwpccr_update_m
  port [:tlu, :tlu_exu_cwp_retry_m] => :tlu_exu_cwp_retry_m
  port [:tlu, :tlu_exu_cwp_m] => :tlu_tlu_exu_cwp_m
  port [:tlu, :tlu_exu_ccr_m] => :tlu_tlu_exu_ccr_m
  port [:tlu, :tlu_exu_agp_swap] => :tlu_exu_agp_swap
  port [:tlu, :tlu_exu_agp] => :tlu_tlu_exu_agp
  port [:tlu, :tlu_dtlb_tte_tag_w2] => :tlu_tlu_dtlb_tte_tag_w2
  port [:tlu, :tlu_dtlb_tte_data_w2] => :tlu_tlu_dtlb_tte_data_w2
  port [:tlu, :tlu_dtlb_tag_rd_g] => :tlu_dtlb_tag_rd_g
  port [:tlu, :tlu_dtlb_rw_index_vld_g] => :tlu_dtlb_rw_index_vld_g
  port [:tlu, :tlu_dtlb_rw_index_g] => :tlu_tlu_dtlb_rw_index_g
  port [:tlu, :tlu_dtlb_invalidate_all_g] => :tlu_dtlb_invalidate_all_g
  port [:tlu, :tlu_dtlb_dmp_vld_g] => :tlu_dtlb_dmp_vld_g
  port [:tlu, :tlu_exu_rsr_data_m] => :tlu_tlu_exu_rsr_data_m
  port [:tlu, :tlu_dtlb_dmp_sctxt_g] => :tlu_dtlb_dmp_sctxt_g
  port [:tlu, :tlu_dtlb_dmp_pctxt_g] => :tlu_dtlb_dmp_pctxt_g
  port [:tlu, :tlu_dtlb_dmp_nctxt_g] => :tlu_dtlb_dmp_nctxt_g
  port [:tlu, :tlu_dtlb_dmp_all_g] => :tlu_dtlb_dmp_all_g
  port [:tlu, :tlu_dtlb_dmp_actxt_g] => :tlu_dtlb_dmp_actxt_g
  port [:tlu, :tlu_dtlb_data_rd_g] => :tlu_dtlb_data_rd_g
  port [:tlu, :tlu_lsu_int_ldxa_vld_w2] => :tlu_lsu_int_ldxa_vld_w2
  port [:tlu, :tlu_lsu_ldxa_async_data_vld] => :tlu_lsu_ldxa_async_data_vld
  port :ifu_lsu_error_inj => [:tlu, :ifu_lsu_error_inj]
  port [:tlu, :tlu_exu_agp_tid] => :tlu_tlu_exu_agp_tid
  port [:tlu, :tlu_hpstate_priv] => :tlu_tlu_hpstate_priv
  port [:tlu, :tlu_hpstate_ibe] => :tlu_tlu_hpstate_ibe
  port [:tlu, :tlu_hpstate_enb] => :tlu_tlu_hpstate_enb
  port [:tlu, :tlu_early_flush_pipe_w] => :tlu_early_flush_pipe_w
  port [:tlu, :tlu_exu_early_flush_pipe_w] => :tlu_exu_early_flush_pipe_w
  port [:tlu, :tlu_early_flush_pipe2_w] => :tlu_early_flush_pipe2_w
  port [:tlu, :tlu_lsu_int_ldxa_data_w2] => :tlu_tlu_lsu_int_ldxa_data_w2
  port [:tlu, :tlu_lsu_int_ld_ill_va_w2] => :tlu_lsu_int_ld_ill_va_w2
  port [:tlu, :tlu_exu_priv_trap_m] => :tlu_exu_priv_trap_m
  port [:tlu, :tlu_exu_pic_onebelow_m] => :tlu_exu_pic_onebelow_m
  port [:tlu, :tlu_exu_pic_twobelow_m] => :tlu_exu_pic_twobelow_m
  port [:tlu, :lsu_exu_ldxa_m] => :lsu_exu_ldxa_m
  port [:tlu, :lsu_exu_ldxa_data_g] => :tlu_lsu_exu_ldxa_data_g
  port [:tlu, :tlu_dsfsr_flt_vld] => :tlu_tlu_dsfsr_flt_vld
  port [:tlu, :tlu_lsu_priv_trap_m] => :tlu_lsu_priv_trap_m
  port :se => [:tlu, :se]
  port :cmp_arst_l => [:tlu, :arst_l]
  port :spc_grst_l => [:tlu, :grst_l]
  port :sehold => [:tlu, :sehold]
  port :mem_write_disable => [:tlu, :mem_write_disable]
  port :mux_drive_disable => [:tlu, :mux_drive_disable]
  port :lsu_tlu_wtchpt_trp_g => [:tlu, :lsu_tlu_wtchpt_trp_g]
  port :ifu_tlu_flush_fd3_w => [:tlu, :ifu_tlu_flush_fd3_w]
  port :lsu_tlu_ttype_vld_m2 => [:tlu, :lsu_tlu_ttype_vld_m2]
  port :ifu_tlu_flush_fd_w => [:tlu, :ifu_tlu_flush_fd_w]
  port :ifu_tlu_flush_fd2_w => [:tlu, :ifu_tlu_flush_fd2_w]
  port :lsu_tlu_ttype_m2 => [:tlu, :lsu_tlu_ttype_m2]
  port :lsu_tlu_tlb_st_inst_m => [:tlu, :lsu_tlu_tlb_st_inst_m]
  port :lsu_tlu_tlb_ldst_va_m => [:tlu, :lsu_tlu_tlb_ldst_va_m]
  port :lsu_tlu_tlb_ld_inst_m => [:tlu, :lsu_tlu_tlb_ld_inst_m]
  port :lsu_tlu_tlb_dmp_va_m => [:tlu, :lsu_tlu_tlb_dmp_va_m]
  port :lsu_tlu_tlb_asi_state_m => [:tlu, :lsu_tlu_tlb_asi_state_m]
  port :lsu_tlu_tlb_access_tid_m => [:tlu, :lsu_tlu_tlb_access_tid_m]
  port :ifu_tlu_flush_m => [:tlu, :ifu_tlu_flush_m]
  port :lsu_mmu_rs3_data_g => [:tlu, :lsu_tlu_st_rs3_data_g]
  port :lsu_tlu_early_flush_w => [:tlu, :lsu_tlu_early_flush_w]
  port :lsu_tlu_early_flush2_w => [:tlu, :lsu_tlu_early_flush2_w]
  port :lsu_tlu_priv_action_g => [:tlu, :lsu_tlu_priv_action_g]
  port :lsu_tlu_pcxpkt_ack => [:tlu, :lsu_tlu_pcxpkt_ack]
  port :lsu_tlu_pctxt_m => [:tlu, :lsu_tlu_pctxt_m]
  port :lsu_tlu_async_ttype_vld_w2 => [:tlu, :lsu_tlu_async_ttype_vld_g]
  port :lsu_tlu_misalign_addr_ldst_atm_m => [:tlu, :lsu_tlu_misalign_addr_ldst_atm_m]
  port :ctu_sscan_tid => [:tlu, :ctu_sscan_tid]
  port :lsu_tlu_intpkt => [:tlu, :lsu_tlu_intpkt]
  port :lsu_tlu_async_ttype_w2 => [:tlu, :lsu_tlu_async_ttype_g]
  port :lsu_tlu_rs3_data_g => [:tlu, :lsu_tlu_rs3_data_g]
  port :lsu_tlu_defr_trp_taken_g => [:tlu, :lsu_tlu_defr_trp_taken_g]
  port :lsu_tlu_dtlb_done => [:tlu, :lsu_tlu_dtlb_done]
  port :lsu_tlu_dside_ctxt_m => [:tlu, :lsu_tlu_dside_ctxt_m]
  port :lsu_tlu_dmmu_miss_g => [:tlu, :lsu_tlu_dmmu_miss_g]
  port :lsu_tlu_daccess_prot_g => [:tlu, :lsu_tlu_daccess_prot_g]
  port :lsu_tlu_daccess_excptn_g => [:tlu, :lsu_tlu_daccess_excptn_g]
  port :lsu_tlu_cpx_vld => [:tlu, :lsu_tlu_cpx_vld]
  port :ifu_tlu_pc_oor_e => [:tlu, :ifu_tlu_pc_oor_e]
  port :lsu_tlu_cpx_req => [:tlu, :lsu_tlu_cpx_req]
  port :ifu_tlu_inst_vld_m_bf1 => [:tlu, :ifu_tlu_inst_vld_m_bf1]
  port :ifu_mmu_trap_m => [:tlu, :ifu_mmu_trap_m]
  port :ifu_tlu_trap_m => [:tlu, :ifu_tlu_trap_m]
  port :lsu_asi_state => [:tlu, :lsu_asi_state]
  port :lsu_asi_reg3 => [:tlu, :lsu_asi_reg3]
  port :lsu_asi_reg2 => [:tlu, :lsu_asi_reg2]
  port :lsu_tlu_async_tid_w2 => [:tlu, :lsu_tlu_async_tid_g]
  port :lsu_asi_reg1 => [:tlu, :lsu_asi_reg1]
  port :lsu_asi_reg0 => [:tlu, :lsu_asi_reg0]
  port :ifu_tlu_ttype_vld_m => [:tlu, :ifu_tlu_ttype_vld_m]
  port :ifu_tlu_ttype_m => [:tlu, :ifu_tlu_ttype_m]
  port :lsu_tlu_thrid_d => [:tlu, :ifu_tlu_thrid_d]
  port :ifu_tlu_sftint_m => [:tlu, :ifu_tlu_swint_m]
  port :ifu_tlu_sir_inst_m => [:tlu, :ifu_tlu_sir_inst_m]
  port :ifu_tlu_l2imiss => [:tlu, :ifu_tlu_l2imiss]
  port :ifu_tlu_rstint_m => [:tlu, :ifu_tlu_rstint_m]
  port :ifu_tlu_retry_inst_d => [:tlu, :ifu_tlu_retry_inst_d]
  port :ifu_tlu_priv_violtn_m => [:tlu, :ifu_tlu_priv_violtn_m]
  port :ifu_tlu_pc_m => [:tlu, :ifu_tlu_pc_m]
  port :ifu_tlu_npc_m => [:tlu, :ifu_tlu_npc_m]
  port :ifu_tlu_immu_miss_m => [:tlu, :ifu_tlu_immu_miss_m]
  port :ifu_tlu_itlb_done => [:tlu, :ifu_tlu_itlb_done]
  port :ifu_tlu_inst_vld_m => [:tlu, :ifu_tlu_inst_vld_m]
  port :ifu_tlu_hwint_m => [:tlu, :ifu_tlu_hwint_m]
  port :ifu_tlu_imm_asi_d => [:tlu, :ifu_lsu_imm_asi_d]
  port :ifu_lsu_imm_asi_vld_d => [:tlu, :ifu_lsu_imm_asi_vld_d]
  port :ifu_tlu_done_inst_d => [:tlu, :ifu_tlu_done_inst_d]
  port :ifu_lsu_st_inst_e => [:tlu, :ifu_lsu_st_inst_e]
  port :ifu_lsu_memref_d => [:tlu, :ifu_lsu_memref_d]
  port :ifu_lsu_ld_inst_e => [:tlu, :ifu_lsu_ld_inst_e]
  port :ffu_tlu_trap_ue => [:tlu, :ffu_tlu_trap_ue]
  port :ffu_tlu_trap_other => [:tlu, :ffu_tlu_trap_other]
  port :ffu_tlu_trap_ieee754 => [:tlu, :ffu_tlu_trap_ieee754]
  port :ffu_tlu_ill_inst_m => [:tlu, :ffu_tlu_ill_inst_m]
  port :ffu_ifu_tid_w2 => [:tlu, :ffu_ifu_tid_w2]
  port :exu_tlu_va_oor_jl_ret_m => [:tlu, :exu_tlu_va_oor_jl_ret_m]
  port :exu_tlu_ttype_vld_m => [:tlu, :exu_tlu_ttype_vld_m]
  port :exu_tlu_ttype_m => [:tlu, :exu_tlu_ttype_m]
  port :exu_tlu_va_oor_m => [:tlu, :exu_tlu_va_oor_m]
  port :exu_tlu_spill_tid => [:tlu, :exu_tlu_spill_tid]
  port :exu_tlu_spill => [:tlu, :exu_tlu_spill]
  port :exu_tlu_spill_other => [:tlu, :exu_tlu_spill_other]
  port :exu_tlu_spill_wtype => [:tlu, :exu_tlu_spill_wtype]
  port :exu_tlu_misalign_addr_jmpl_rtn_m => [:tlu, :exu_tlu_misalign_addr_jmpl_rtn_m]
  port :exu_tlu_cwp_retry => [:tlu, :exu_tlu_cwp_retry]
  port :exu_mmu_early_va_e => [:tlu, :exu_mmu_early_va_e]
  port :exu_tlu_cwp_cmplt_tid => [:tlu, :exu_tlu_cwp_cmplt_tid]
  port :exu_tlu_cwp_cmplt => [:tlu, :exu_tlu_cwp_cmplt]
  port :exu_tlu_cwp3_w => [:tlu, :exu_tlu_cwp3]
  port :exu_tlu_cwp2_w => [:tlu, :exu_tlu_cwp2]
  port :exu_tlu_cwp1_w => [:tlu, :exu_tlu_cwp1]
  port :exu_tlu_cwp0_w => [:tlu, :exu_tlu_cwp0]
  port :exu_tlu_ccr3_w => [:tlu, :exu_tlu_ccr3_w]
  port :exu_tlu_ccr2_w => [:tlu, :exu_tlu_ccr2_w]
  port :lsu_tlu_ldst_va_m => [:tlu, :lsu_tlu_ldst_va_m]
  port :exu_tlu_ccr1_w => [:tlu, :exu_tlu_ccr1_w]
  port :exu_tlu_ccr0_w => [:tlu, :exu_tlu_ccr0_w]
  port :exu_lsu_ldst_va_e => [:tlu, :exu_lsu_ldst_va_e]
  port :const_cpuid => [:tlu, :const_cpuid]
  port :rclk => [:tlu, :rclk]
  port :ifu_tlu_sraddr_d => [:tlu, :ifu_tlu_sraddr_d]
  port :ifu_tlu_rsr_inst_d => [:tlu, :ifu_tlu_rsr_inst_d]
  port :exu_tlu_wsr_data_m => [:tlu, :exu_tlu_wsr_data_m]
  port :lsu_tlu_rsr_data_e => [:tlu, :lsu_tlu_rsr_data_e]
  port :ifu_tlu_sraddr_d_v2 => [:tlu, :ifu_tlu_sraddr_d_v2]
  port :ifu_lsu_alt_space_e => [:tlu, :ifu_lsu_alt_space_e]
  port :lsu_tlu_squash_va_oor_m => [:tlu, :lsu_tlu_squash_va_oor_m]
  port :ifu_tlu_icmiss_e => [:tlu, :ifu_tlu_imiss_e]
  port :lsu_tlu_dcache_miss_w2 => [:tlu, :lsu_tlu_dcache_miss_w2]
  port :lsu_tlu_l2_dmiss => [:tlu, :lsu_tlu_l2_dmiss]
  port :lsu_tlu_stb_full_w2 => [:tlu, :lsu_tlu_stb_full_w2]
  port :ffu_tlu_fpu_tid => [:tlu, :ffu_tlu_fpu_tid]
  port :ffu_tlu_fpu_cmplt => [:tlu, :ffu_tlu_fpu_cmplt]
  port :spu_tlu_rsrv_illgl_m => [:tlu, :spu_tlu_rsrv_illgl_m]
  port :lsu_pid_state0 => [:tlu, :lsu_pid_state0]
  port :lsu_pid_state1 => [:tlu, :lsu_pid_state1]
  port :lsu_pid_state2 => [:tlu, :lsu_pid_state2]
  port :lsu_pid_state3 => [:tlu, :lsu_pid_state3]
  port :lsu_tlu_nucleus_ctxt_m => [:tlu, :lsu_tlu_nucleus_ctxt_m]
  port :lsu_tlu_tte_pg_sz_g => [:tlu, :lsu_tlu_tte_pg_sz_g]
  port :tlu_exu_tlu_ue_trap_m => [:tlu, :exu_tlu_ue_trap_m]
  port [:tlu, :lsu_ifu_inj_ack] => :tlu_lsu_ifu_inj_ack
  port :ifu_tlu_alt_space_d => [:tlu, :ifu_tlu_alt_space_d]
  port :ifu_lsu_thrid_s => [:tlu, :ifu_lsu_thrid_s]
  port :lsu_dsfsr_din_g => [:tlu, :lsu_dsfsr_din_g]
  port :lsu_dmmu_sfsr_trp_wr => [:tlu, :lsu_dmmu_sfsr_trp_wr]
  port :lsu_mmu_flush_pipe_w => [:tlu, :lsu_mmu_flush_pipe_w]
  port :exu_lsu_priority_trap_m => [:tlu, :exu_lsu_priority_trap_m]
  port :lsu_tlu_wsr_inst_e => [:tlu, :lsu_tlu_wsr_inst_e]
  port :lsu_mmu_defr_trp_taken_g => [:tlu, :lsu_mmu_defr_trp_taken_g]

  instance :spu, Spu
  port :short_scan0_4 => [:spu, :short_si0]
  port [:spu, :short_so0] => :short_scan0_5
  port :short_scan1_4 => [:spu, :short_si1]
  port [:spu, :short_so1] => :short_scan1_5
  port :scan1_2 => [:spu, :si1]
  port [:spu, :so1] => :scan1_3
  port [:spu, :spu_ifu_err_addr_w2] => :spu_spu_ifu_err_addr_w2
  port [:spu, :spu_ifu_mamem_err_w1] => :spu_ifu_mamem_err_w1
  port [:spu, :spu_ifu_int_w2] => :spu_ifu_int_w2
  port [:spu, :spu_lsu_ldxa_illgl_va_w2] => :spu_lsu_ldxa_illgl_va_w2
  port [:spu, :spu_ifu_ttype_w2] => :spu_ifu_ttype_w2
  port [:spu, :spu_ifu_ttype_vld_w2] => :spu_ifu_ttype_vld_w2
  port [:spu, :spu_ifu_ttype_tid_w2] => :spu_spu_ifu_ttype_tid_w2
  port [:spu, :spu_lsu_ldst_pckt] => :spu_spu_lsu_ldst_pckt
  port [:spu, :spu_mul_req_vld] => :spu_mul_req_vld
  port [:spu, :spu_mul_areg_shf] => :spu_mul_areg_shf
  port [:spu, :spu_mul_areg_rst] => :spu_mul_areg_rst
  port [:spu, :spu_mul_acc] => :spu_mul_acc
  port [:spu, :spu_mul_op1_data] => :spu_spu_mul_op1_data
  port [:spu, :spu_mul_op2_data] => :spu_spu_mul_op2_data
  port [:spu, :spu_lsu_ldxa_data_w2] => :spu_spu_lsu_ldxa_data_w2
  port [:spu, :spu_lsu_ldxa_data_vld_w2] => :spu_lsu_ldxa_data_vld_w2
  port [:spu, :spu_lsu_ldxa_tid_w2] => :spu_spu_lsu_ldxa_tid_w2
  port [:spu, :spu_lsu_stxa_ack] => :spu_lsu_stxa_ack
  port [:spu, :spu_lsu_stxa_ack_tid] => :spu_spu_lsu_stxa_ack_tid
  port [:spu, :spu_mul_mulres_lshft] => :spu_mul_mulres_lshft
  port [:spu, :spu_tlu_rsrv_illgl_m] => :spu_tlu_rsrv_illgl_m
  port [:spu, :spu_ifu_corr_err_w2] => :spu_ifu_corr_err_w2
  port [:spu, :spu_ifu_unc_err_w1] => :spu_ifu_unc_err_w1
  port [:spu, :spu_lsu_unc_error_w2] => :spu_lsu_unc_error_w2
  port :spu_const_cpuid => [:spu, :const_cpuid]
  port :spu_cpx_spu_data_cx => [:spu, :cpx_spu_data_cx]
  port :lsu_spu_ldst_ack => [:spu, :lsu_spu_ldst_ack]
  port :mul_spu_ack => [:spu, :mul_spu_ack]
  port :mul_spu_shf_ack => [:spu, :mul_spu_shf_ack]
  port :mul_data_out => [:spu, :mul_data_out]
  port :lsu_spu_asi_state_e => [:spu, :lsu_spu_asi_state_e]
  port :ifu_spu_inst_vld_w => [:spu, :ifu_spu_inst_vld_w]
  port :ifu_lsu_ld_inst_e => [:spu, :ifu_lsu_ld_inst_e]
  port :ifu_lsu_st_inst_e => [:spu, :ifu_lsu_st_inst_e]
  port :ifu_lsu_alt_space_e => [:spu, :ifu_lsu_alt_space_e]
  port :ifu_tlu_thrid_e => [:spu, :ifu_tlu_thrid_e]
  port :spu_exu_lsu_ldst_va_e => [:spu, :exu_lsu_ldst_va_e]
  port :exu_spu_rs3_data_e => [:spu, :exu_lsu_rs3_data_e]
  port :ifu_spu_trap_ack => [:spu, :ifu_spu_trap_ack]
  port :lsu_spu_stb_empty => [:spu, :lsu_spu_stb_empty]
  port :lsu_spu_strm_ack_cmplt => [:spu, :lsu_spu_strm_ack_cmplt]
  port :lsu_spu_early_flush_g => [:spu, :lsu_spu_early_flush_g]
  port :tlu_exu_early_flush_pipe_w => [:spu, :tlu_spu_flush_w]
  port :ifu_tlu_flush_w => [:spu, :ifu_spu_flush_w]
  port :spu_exu_spu_rsrv_data_e => [:spu, :exu_spu_rsrv_data_e]
  port :ifu_spu_nceen => [:spu, :ifu_spu_nceen]
  port :lsu_mamem_mrgn => [:spu, :lsu_mamem_mrgn]
  port :mem_write_disable => [:spu, :mem_write_disable]
  port :mux_drive_disable => [:spu, :mux_drive_disable]
  port :mem_bypass => [:spu, :mem_bypass]
  port :se => [:spu, :se]
  port :sehold => [:spu, :sehold]
  port :spc_grst_l => [:spu, :grst_l]
  port :cmp_arst_l => [:spu, :arst_l]
  port :rclk => [:spu, :rclk]

  instance :mul, SparcMulTop
  port [:mul, :mul_exu_ack] => :mul_exu_ack
  port [:mul, :mul_spu_ack] => :mul_spu_ack
  port [:mul, :mul_spu_shf_ack] => :mul_spu_shf_ack
  port [:mul, :mul_data_out] => :mul_mul_data_out
  port [:mul, :so] => :scan1_4
  port :rclk => [:mul, :rclk]
  port :spc_grst_l => [:mul, :grst_l]
  port :cmp_arst_l => [:mul, :arst_l]
  port :exu_mul_input_vld => [:mul, :exu_mul_input_vld]
  port :exu_mul_rs1_data => [:mul, :exu_mul_rs1_data]
  port :exu_mul_rs2_data => [:mul, :exu_mul_rs2_data]
  port :spu_mul_req_vld => [:mul, :spu_mul_req_vld]
  port :spu_mul_acc => [:mul, :spu_mul_acc]
  port :spu_mul_areg_shf => [:mul, :spu_mul_areg_shf]
  port :spu_mul_areg_rst => [:mul, :spu_mul_areg_rst]
  port :spu_mul_op1_data => [:mul, :spu_mul_op1_data]
  port :spu_mul_op2_data => [:mul, :spu_mul_op2_data]
  port :spu_mul_mulres_lshft => [:mul, :spu_mul_mulres_lshft]
  port :scan1_3 => [:mul, :si]
  port :se => [:mul, :se]

  instance :ffu, SparcFfu
  port [:ffu, :so] => :scan0_6
  port [:ffu, :ffu_tlu_trap_ue] => :ffu_tlu_trap_ue
  port [:ffu, :ffu_tlu_trap_other] => :ffu_tlu_trap_other
  port [:ffu, :ffu_tlu_trap_ieee754] => :ffu_tlu_trap_ieee754
  port [:ffu, :ffu_tlu_ill_inst_m] => :ffu_tlu_ill_inst_m
  port [:ffu, :ffu_tlu_fpu_tid] => :ffu_ffu_tlu_fpu_tid
  port [:ffu, :ffu_tlu_fpu_cmplt] => :ffu_tlu_fpu_cmplt
  port [:ffu, :ffu_lsu_kill_fst_w] => :ffu_lsu_kill_fst_w
  port [:ffu, :ffu_lsu_fpop_rq_vld] => :ffu_lsu_fpop_rq_vld
  port [:ffu, :ffu_lsu_blk_st_va_e] => :ffu_ffu_lsu_blk_st_va_e
  port [:ffu, :ffu_lsu_blk_st_e] => :ffu_lsu_blk_st_e
  port [:ffu, :ffu_ifu_tid_w2] => :ffu_ffu_ifu_tid_w2
  port [:ffu, :ffu_ifu_stallreq] => :ffu_ifu_stallreq
  port [:ffu, :ffu_ifu_inj_ack] => :ffu_ifu_inj_ack
  port [:ffu, :ffu_ifu_fst_ce_w] => :ffu_ifu_fst_ce_w
  port [:ffu, :ffu_ifu_fpop_done_w2] => :ffu_ifu_fpop_done_w2
  port [:ffu, :ffu_ifu_err_synd_w2] => :ffu_ffu_ifu_err_synd_w2
  port [:ffu, :ffu_ifu_err_reg_w2] => :ffu_ffu_ifu_err_reg_w2
  port [:ffu, :ffu_ifu_ecc_ue_w2] => :ffu_ifu_ecc_ue_w2
  port [:ffu, :ffu_ifu_ecc_ce_w2] => :ffu_ifu_ecc_ce_w2
  port [:ffu, :ffu_ifu_cc_w2] => :ffu_ffu_ifu_cc_w2
  port [:ffu, :ffu_ifu_cc_vld_w2] => :ffu_ffu_ifu_cc_vld_w2
  port [:ffu, :ffu_lsu_data] => :ffu_ffu_lsu_data
  port [:ffu, :short_so0] => :short_scan0_6
  port [:ffu, :ffu_exu_rsr_data_m] => :ffu_ffu_exu_rsr_data_m
  port :scan0_5 => [:ffu, :si]
  port :sehold => [:ffu, :sehold]
  port :se => [:ffu, :se]
  port :rclk => [:ffu, :rclk]
  port :lsu_ffu_stb_full3 => [:ffu, :lsu_ffu_stb_full3]
  port :lsu_ffu_stb_full2 => [:ffu, :lsu_ffu_stb_full2]
  port :lsu_ffu_stb_full1 => [:ffu, :lsu_ffu_stb_full1]
  port :lsu_ffu_stb_full0 => [:ffu, :lsu_ffu_stb_full0]
  port :lsu_ffu_ld_vld => [:ffu, :lsu_ffu_ld_vld]
  port :lsu_ffu_ld_data => [:ffu, :lsu_ffu_ld_data]
  port :lsu_ffu_flush_pipe_w => [:ffu, :lsu_ffu_flush_pipe_w]
  port :lsu_ffu_blk_asi_e => [:ffu, :lsu_ffu_blk_asi_e]
  port :lsu_ffu_bld_cnt_w => [:ffu, :lsu_ffu_bld_cnt_w]
  port :lsu_ffu_ack => [:ffu, :lsu_ffu_ack]
  port :ifu_tlu_sraddr_d => [:ffu, :ifu_tlu_sraddr_d]
  port :ifu_tlu_inst_vld_w => [:ffu, :ifu_tlu_inst_vld_w]
  port :ifu_tlu_flush_w => [:ffu, :ifu_tlu_flush_w]
  port :ifu_tlu_flsh_inst_e => [:ffu, :ifu_tlu_flsh_inst_e]
  port :ifu_lsu_ld_inst_e => [:ffu, :ifu_lsu_ld_inst_e]
  port :ifu_ffu_visop_d => [:ffu, :ifu_ffu_visop_d]
  port :ifu_tlu_thrid_d => [:ffu, :ifu_ffu_tid_d]
  port :ifu_ffu_stfsr_d => [:ffu, :ifu_ffu_stfsr_d]
  port :ifu_ffu_quad_op_e => [:ffu, :ifu_ffu_quad_op_e]
  port :ifu_ffu_mvcnd_m => [:ffu, :ifu_ffu_mvcnd_m]
  port :ifu_ffu_ldxfsr_d => [:ffu, :ifu_ffu_ldxfsr_d]
  port :ifu_ffu_ldst_size_d => [:ffu, :ifu_ffu_ldst_single_d]
  port :ifu_ffu_ldfsr_d => [:ffu, :ifu_ffu_ldfsr_d]
  port :ifu_ffu_inj_frferr => [:ffu, :ifu_ffu_inj_frferr]
  port :ifu_ffu_fst_d => [:ffu, :ifu_ffu_fst_d]
  port :ifu_ffu_frs2_d => [:ffu, :ifu_ffu_frs2_d]
  port :ifu_ffu_frs1_d => [:ffu, :ifu_ffu_frs1_d]
  port :ifu_ffu_frd_d => [:ffu, :ifu_ffu_frd_d]
  port :ifu_ffu_fpopcode_d => [:ffu, :ifu_ffu_fpopcode_d]
  port :ifu_ffu_fpop2_d => [:ffu, :ifu_ffu_fpop2_d]
  port :ifu_ffu_fpop1_d => [:ffu, :ifu_ffu_fpop1_d]
  port :ifu_ffu_fld_d => [:ffu, :ifu_ffu_fld_d]
  port :ifu_ffu_fcc_num_d => [:ffu, :ifu_ffu_fcc_num_d]
  port :ifu_exu_nceen_e => [:ffu, :ifu_exu_nceen_e]
  port :ffu_ifu_exu_ecc_mask => [:ffu, :ifu_exu_ecc_mask]
  port :ifu_exu_disable_ce_e => [:ffu, :ifu_exu_disable_ce_e]
  port :spc_grst_l => [:ffu, :grst_l]
  port :exu_ffu_wsr_inst_e => [:ffu, :exu_ffu_wsr_inst_e]
  port :ifu_lsu_st_inst_e => [:ffu, :exu_ffu_ist_e]
  port :ffu_exu_ffu_gsr_scale_m => [:ffu, :exu_ffu_gsr_scale_m]
  port :ffu_exu_ffu_gsr_rnd_m => [:ffu, :exu_ffu_gsr_rnd_m]
  port :ffu_exu_ffu_gsr_mask_m => [:ffu, :exu_ffu_gsr_mask_m]
  port :ffu_exu_ffu_gsr_align_m => [:ffu, :exu_ffu_gsr_align_m]
  port :ffu_cpx_vld => [:ffu, :cpx_vld]
  port :ffu_cpx_req => [:ffu, :cpx_req]
  port :ffu_cpx_fpu_data => [:ffu, :cpx_fpu_data]
  port :ffu_cpx_fpexc => [:ffu, :cpx_fpexc]
  port :ffu_cpx_fcmp => [:ffu, :cpx_fcmp]
  port :ffu_cpx_fccval => [:ffu, :cpx_fccval]
  port :cmp_arst_l => [:ffu, :arst_l]
  port :mux_drive_disable => [:ffu, :mux_drive_disable]
  port :mem_write_disable => [:ffu, :mem_write_disable]
  port :short_scan0_5 => [:ffu, :short_si0]
  port :lsu_ffu_st_dtlb_perr_g => [:ffu, :lsu_ffu_st_dtlb_perr_g]

  instance :test_stub, TestStubBist
  port [:test_stub, :mux_drive_disable] => :mux_drive_disable
  port [:test_stub, :mem_write_disable] => :mem_write_disable
  port [:test_stub, :sehold] => :sehold
  port [:test_stub, :se] => :se
  port [:test_stub, :testmode_l] => :testmode_l
  port [:test_stub, :mem_bypass] => :mem_bypass
  port [:test_stub, :so_0] => :spc_scanout0
  port [:test_stub, :so_1] => :spc_scanout1
  port [:test_stub, :so] => :scan1_5
  port [:test_stub, :tst_ctu_mbist_done] => :tst_ctu_mbist_done
  port [:test_stub, :tst_ctu_mbist_fail] => :tst_ctu_mbist_fail
  port [:test_stub, :bist_ctl_reg_out] => :test_stub_bist_ctl_reg_out
  port [:test_stub, :mbist_bisi_mode] => :mbist_bisi_mode
  port [:test_stub, :mbist_stop_on_next_fail] => :mbist_stop_on_next_fail
  port [:test_stub, :mbist_stop_on_fail] => :mbist_stop_on_fail
  port [:test_stub, :mbist_loop_mode] => :mbist_loop_mode
  port [:test_stub, :mbist_loop_on_addr] => :mbist_loop_on_addr
  port [:test_stub, :mbist_data_mode] => :mbist_userdata_mode
  port [:test_stub, :mbist_start] => :mbist_start
  port :ctu_tst_pre_grst_l => [:test_stub, :ctu_tst_pre_grst_l]
  port :cmp_arst_l => [:test_stub, :arst_l]
  port :spc_grst_l => [:test_stub, :cluster_grst_l]
  port :global_shift_enable => [:test_stub, :global_shift_enable]
  port :ctu_tst_scan_disable => [:test_stub, :ctu_tst_scan_disable]
  port :ctu_tst_scanmode => [:test_stub, :ctu_tst_scanmode]
  port :ctu_tst_macrotest => [:test_stub, :ctu_tst_macrotest]
  port :ctu_tst_short_chain => [:test_stub, :ctu_tst_short_chain]
  port :scan0_7 => [:test_stub, :long_chain_so_0]
  port :short_scan0_6 => [:test_stub, :short_chain_so_0]
  port :scan1_5 => [:test_stub, :long_chain_so_1]
  port :short_scan1_5 => [:test_stub, :short_chain_so_1]
  port :test_stub_long_chain_so_2 => [:test_stub, :long_chain_so_2]
  port :test_stub_short_chain_so_2 => [:test_stub, :short_chain_so_2]
  port :scan1_4 => [:test_stub, :si]
  port :ctu_tst_mbist_enable => [:test_stub, :ctu_tst_mbist_enable]
  port :rclk => [:test_stub, :rclk]
  port :bist_ctl_reg_in => [:test_stub, :bist_ctl_reg_in]
  port :bist_ctl_reg_wr_en => [:test_stub, :bist_ctl_reg_wr_en]
  port :mbist_done => [:test_stub, :mbist_done]
  port :test_stub_mbist_err => [:test_stub, :mbist_err]

  instance :spc_hdr, BwClkClSparcCmp
  port :phase_10ps => [:spc_hdr, :phase_10ps]
  port [:spc_hdr, :so] => :scan0_7
  port [:spc_hdr, :rclk] => :rclk
  port [:spc_hdr, :dbginit_l] => :spc_dbginit_l
  port [:spc_hdr, :cluster_grst_l] => :spc_grst_l
  port :scan0_6 => [:spc_hdr, :si]
  port :se => [:spc_hdr, :se]
  port :cmp_grst_l => [:spc_hdr, :grst_l]
  port :gdbginit_l => [:spc_hdr, :gdbginit_l]
  port :gclk => [:spc_hdr, :gclk]
  port :cluster_cken => [:spc_hdr, :cluster_cken]
  port :cmp_arst_l => [:spc_hdr, :arst_l]
  port :adbginit_l => [:spc_hdr, :adbginit_l]

  behavior do
    cpx_spc_data_cx2_buf <= buf_cpx_cpx_spc_data_cx2_buf
    cpx_spc_data_cx3 <= ff_cpx_cpx_spc_data_cx3
    cpx_spc_data_cx3_b144to140 <= ff_cpx_cpx_spc_data_cx3_b144to140
    cpx_spc_data_cx3_b120to118 <= ff_cpx_cpx_spc_data_cx3_b120to118
    mbist_dcache_way <= ifu_mbist_dcache_way
    mbist_dcache_index <= ifu_mbist_dcache_index
    ifu_tlu_ttype_m <= ifu_ifu_tlu_ttype_m
    ifu_tlu_thrid_e <= ifu_ifu_tlu_thrid_e
    ifu_tlu_thrid_d <= ifu_ifu_tlu_thrid_d
    ifu_tlu_sraddr_d_v2 <= ifu_ifu_tlu_sraddr_d_v2
    ifu_tlu_sraddr_d <= ifu_ifu_tlu_sraddr_d
    ifu_tlu_pc_m <= ifu_ifu_tlu_pc_m
    ifu_tlu_npc_m <= ifu_ifu_tlu_npc_m
    ifu_tlu_l2imiss <= ifu_ifu_tlu_l2imiss
    ifu_tlu_imm_asi_d <= ifu_ifu_tlu_imm_asi_d
    ifu_spu_nceen <= ifu_ifu_spu_nceen
    ifu_lsu_rd_e <= ifu_ifu_lsu_rd_e
    ifu_lsu_pcxpkt_e <= ifu_ifu_lsu_pcxpkt_e
    ifu_lsu_nceen <= ifu_ifu_lsu_nceen
    ifu_lsu_ldxa_tid_w2 <= ifu_ifu_lsu_ldxa_tid_w2
    ifu_lsu_ldxa_data_w2 <= ifu_ifu_lsu_ldxa_data_w2
    ifu_lsu_ldst_size_e <= ifu_ifu_lsu_ldst_size_e
    ifu_lsu_imm_asi_d <= ifu_ifu_lsu_imm_asi_d
    ifu_lsu_error_inj <= ifu_ifu_lsu_error_inj
    ifu_lsu_destid_s <= ifu_ifu_lsu_destid_s
    ifu_ffu_frs2_d <= ifu_ifu_ffu_frs2_d
    ifu_ffu_frs1_d <= ifu_ifu_ffu_frs1_d
    ifu_ffu_frd_d <= ifu_ifu_ffu_frd_d
    ifu_ffu_fpopcode_d <= ifu_ifu_ffu_fpopcode_d
    ifu_ffu_fcc_num_d <= ifu_ifu_ffu_fcc_num_d
    ifu_exu_tid_s2 <= ifu_ifu_exu_tid_s2
    ifu_exu_shiftop_d <= ifu_ifu_exu_shiftop_d
    ifu_exu_rs3_s <= ifu_ifu_exu_rs3_s
    ifu_exu_rs2_s <= ifu_ifu_exu_rs2_s
    ifu_exu_rs1_s <= ifu_ifu_exu_rs1_s
    ifu_exu_rd_d <= ifu_ifu_exu_rd_d
    ifu_exu_pcver_e <= ifu_ifu_exu_pcver_e
    ifu_exu_pc_d <= ifu_ifu_exu_pc_d
    ifu_exu_imm_data_d <= ifu_ifu_exu_imm_data_d
    ifu_exu_ecc_mask <= ifu_ifu_exu_ecc_mask
    ifu_exu_aluop_d <= ifu_ifu_exu_aluop_d
    ifu_exu_muldivop_d <= ifu_ifu_exu_muldivop_d
    ifu_lsu_thrid_s <= ifu_ifu_lsu_thrid_s
    mbist_write_data <= ifu_mbist_write_data
    ifu_lsu_ifu_t3_tlz <= tlu_lsu_tl_zero[3]
    ifu_lsu_ifu_t2_tlz <= tlu_lsu_tl_zero[2]
    ifu_lsu_ifu_t1_tlz <= tlu_lsu_tl_zero[1]
    ifu_lsu_ifu_t0_tlz <= tlu_lsu_tl_zero[0]
    ifu_lsu_ifu_quad_asi_e <= lit(0, width: 1)
    ifu_lsu_ifu_cpxpkt_i1 <= cat(lsu_ifu_cpxpkt_vld_i1, lsu_ifu_cpxpkt_i1)
    ifu_exu_tlu_wsr_data_m <= exu_tlu_wsr_data_m[2..0]
    spc_pcx_req_pq <= lsu_spc_pcx_req_pq
    spc_pcx_data_pa <= lsu_spc_pcx_data_pa
    mbist_dcache_data_in <= lsu_mbist_dcache_data_in
    lsu_tlu_ttype_m2 <= lsu_lsu_tlu_ttype_m2
    lsu_tlu_tlb_ldst_va_m <= lsu_lsu_tlu_tlb_ldst_va_m
    lsu_tlu_tlb_dmp_va_m <= lsu_lsu_tlu_tlb_dmp_va_m
    lsu_tlu_tlb_asi_state_m <= lsu_lsu_tlu_tlb_asi_state_m
    lsu_tlu_tlb_access_tid_m <= lsu_lsu_tlu_tlb_access_tid_m
    lsu_tlu_thrid_d <= lsu_lsu_tlu_thrid_d
    lsu_tlu_stb_full_w2 <= lsu_lsu_tlu_stb_full_w2
    lsu_tlu_rsr_data_e <= lsu_lsu_tlu_rsr_data_e
    lsu_tlu_rs3_data_g <= lsu_lsu_tlu_rs3_data_g
    lsu_tlu_pctxt_m <= lsu_lsu_tlu_pctxt_m
    lsu_tlu_ldst_va_m <= lsu_lsu_tlu_ldst_va_m
    lsu_tlu_l2_dmiss <= lsu_lsu_tlu_l2_dmiss
    lsu_tlu_intpkt <= lsu_lsu_tlu_intpkt
    lsu_tlu_dside_ctxt_m <= lsu_lsu_tlu_dside_ctxt_m
    lsu_tlu_dcache_miss_w2 <= lsu_lsu_tlu_dcache_miss_w2
    lsu_tlu_cpx_req <= lsu_lsu_tlu_cpx_req
    lsu_tlu_async_ttype_w2 <= lsu_lsu_tlu_async_ttype_w2
    lsu_tlu_async_tid_w2 <= lsu_lsu_tlu_async_tid_w2
    lsu_t3_pctxt_state <= lsu_lsu_t3_pctxt_state
    lsu_t2_pctxt_state <= lsu_lsu_t2_pctxt_state
    lsu_t1_pctxt_state <= lsu_lsu_t1_pctxt_state
    lsu_t0_pctxt_state <= lsu_lsu_t0_pctxt_state
    lsu_spu_strm_ack_cmplt <= lsu_lsu_spu_strm_ack_cmplt
    lsu_spu_stb_empty <= lsu_lsu_spu_stb_empty
    lsu_spu_asi_state_e <= lsu_lsu_spu_asi_state_e
    lsu_pid_state3 <= lsu_lsu_pid_state3
    lsu_pid_state2 <= lsu_lsu_pid_state2
    lsu_pid_state1 <= lsu_lsu_pid_state1
    lsu_pid_state0 <= lsu_lsu_pid_state0
    lsu_mmu_rs3_data_g <= lsu_lsu_mmu_rs3_data_g
    lsu_mamem_mrgn <= lsu_lsu_mamem_mrgn
    lsu_itlb_mrgn <= lsu_lsu_itlb_mrgn
    lsu_ifu_stxa_data <= lsu_lsu_ifu_stxa_data
    lsu_ifu_stbcnt3 <= lsu_lsu_ifu_stbcnt3
    lsu_ifu_stbcnt2 <= lsu_lsu_ifu_stbcnt2
    lsu_ifu_stbcnt1 <= lsu_lsu_ifu_stbcnt1
    lsu_ifu_stbcnt0 <= lsu_lsu_ifu_stbcnt0
    lsu_ifu_ldst_cmplt <= lsu_lsu_ifu_ldst_cmplt
    lsu_ifu_ld_pcxpkt_tid <= lsu_lsu_ifu_ld_pcxpkt_tid
    lsu_ifu_ld_icache_index <= lsu_lsu_ifu_ld_icache_index
    lsu_ifu_itlb_en <= lsu_lsu_ifu_itlb_en
    lsu_ifu_icache_en <= lsu_lsu_ifu_icache_en
    lsu_ifu_error_tid <= lsu_lsu_ifu_error_tid
    lsu_ifu_cpxpkt_i1 <= lsu_lsu_ifu_cpxpkt_i1
    lsu_ifu_asi_thrid <= lsu_lsu_ifu_asi_thrid
    lsu_ifu_asi_state <= lsu_lsu_ifu_asi_state
    lsu_ifu_asi_addr <= lsu_lsu_ifu_asi_addr
    lsu_ictag_mrgn <= lsu_lsu_ictag_mrgn
    lsu_ffu_ld_data <= lsu_lsu_ffu_ld_data
    lsu_exu_thr_m <= lsu_lsu_exu_thr_m
    lsu_exu_rd_m <= lsu_lsu_exu_rd_m
    lsu_exu_dfill_data_g <= lsu_lsu_exu_dfill_data_w2
    lsu_dsfsr_din_g <= lsu_lsu_dsfsr_din_g
    lsu_dmmu_sfsr_trp_wr <= lsu_lsu_dmmu_sfsr_trp_wr
    lsu_asi_reg3 <= lsu_lsu_asi_reg3
    lsu_asi_reg2 <= lsu_lsu_asi_reg2
    lsu_asi_reg1 <= lsu_lsu_asi_reg1
    lsu_asi_reg0 <= lsu_lsu_asi_reg0
    bist_ctl_reg_in <= lsu_bist_ctl_reg_in
    lsu_asi_state <= lsu_lsu_asi_state
    lsu_ifu_err_addr <= lsu_lsu_ifu_err_addr
    lsu_sscan_data <= lsu_lsu_sscan_data
    lsu_ffu_bld_cnt_w <= lsu_lsu_ffu_bld_cnt_w
    lsu_tlu_tte_pg_sz_g <= lsu_lsu_tlu_tte_pg_sz_g
    lsu_spu_lsu_int_w2 <= lit(0, width: 1)
    lsu_const_cpuid <= const_cpuid[2..0]
    lsu_cpx_spc_data_cx <= cat(
      cpx_spc_data_cx3_b144to140, cpx_spc_data_cx3[139..121], cpx_spc_data_cx3_b120to118,
      cpx_spc_data_cx3[117..110], cpx_spc_data_cx3_b109, cpx_spc_data_cx3[108..107],
      cpx_spc_data_cx3_b106, cpx_spc_data_cx3[105..104], cpx_spc_data_cx3_b103,
      cpx_spc_data_cx3[102..101], cpx_spc_data_cx3_b100, cpx_spc_data_cx3[99..98],
      cpx_spc_data_cx3_b97, cpx_spc_data_cx3[96..95], cpx_spc_data_cx3_b94, cpx_spc_data_cx3[93..92],
      cpx_spc_data_cx3_b91, cpx_spc_data_cx3[90..89], cpx_spc_data_cx3_b88, cpx_spc_data_cx3[87..85],
      cpx_spc_data_cx3_b84, cpx_spc_data_cx3[83..81], cpx_spc_data_cx3_b80, cpx_spc_data_cx3[79..77],
      cpx_spc_data_cx3_b76, cpx_spc_data_cx3[75..73], cpx_spc_data_cx3_b72, cpx_spc_data_cx3[71..69],
      cpx_spc_data_cx3_b68, cpx_spc_data_cx3[67..65], cpx_spc_data_cx3_b64, cpx_spc_data_cx3[63..61],
      cpx_spc_data_cx3_b60, cpx_spc_data_cx3[59..57], cpx_spc_data_cx3_b56, cpx_spc_data_cx3[55..54],
      cpx_spc_data_cx3_b53, cpx_spc_data_cx3[52..51], cpx_spc_data_cx3_b50, cpx_spc_data_cx3[49..48],
      cpx_spc_data_cx3_b47, cpx_spc_data_cx3[46..45], cpx_spc_data_cx3_b44, cpx_spc_data_cx3[43..42],
      cpx_spc_data_cx3_b41, cpx_spc_data_cx3[40..39], cpx_spc_data_cx3_b38, cpx_spc_data_cx3[37..36],
      cpx_spc_data_cx3_b35, cpx_spc_data_cx3[34..33], cpx_spc_data_cx3_b32, cpx_spc_data_cx3[31..29],
      cpx_spc_data_cx3_b28, cpx_spc_data_cx3[27..25], cpx_spc_data_cx3_b24, cpx_spc_data_cx3[23..21],
      cpx_spc_data_cx3_b20, cpx_spc_data_cx3[19..17], cpx_spc_data_cx3_b16, cpx_spc_data_cx3[15..13],
      cpx_spc_data_cx3_b12, cpx_spc_data_cx3[11..9], cpx_spc_data_cx3_b8, cpx_spc_data_cx3[7..5],
      cpx_spc_data_cx3_b4, cpx_spc_data_cx3[3..1], cpx_spc_data_cx3_b0
    )
    lsu_exu_tlu_wsr_data_m <= exu_tlu_wsr_data_m[7..0]
    exu_tlu_wsr_data_m <= exu_exu_tlu_wsr_data_m
    exu_tlu_ttype_m <= exu_exu_tlu_ttype_m
    exu_tlu_spill_wtype <= exu_exu_tlu_spill_wtype
    exu_tlu_spill_tid <= exu_exu_tlu_spill_tid
    exu_tlu_cwp_cmplt_tid <= exu_exu_tlu_cwp_cmplt_tid
    exu_tlu_cwp3_w <= exu_exu_tlu_cwp3_w
    exu_tlu_cwp2_w <= exu_exu_tlu_cwp2_w
    exu_tlu_cwp1_w <= exu_exu_tlu_cwp1_w
    exu_tlu_cwp0_w <= exu_exu_tlu_cwp0_w
    exu_tlu_ccr3_w <= exu_exu_tlu_ccr3_w
    exu_tlu_ccr2_w <= exu_exu_tlu_ccr2_w
    exu_tlu_ccr1_w <= exu_exu_tlu_ccr1_w
    exu_tlu_ccr0_w <= exu_exu_tlu_ccr0_w
    exu_spu_rs3_data_e <= exu_exu_spu_rs3_data_e
    exu_mul_rs2_data <= exu_exu_mul_rs2_data
    exu_mul_rs1_data <= exu_exu_mul_rs1_data
    exu_mmu_early_va_e <= exu_exu_mmu_early_va_e
    exu_lsu_rs3_data_e <= exu_exu_lsu_rs3_data_e
    exu_lsu_rs2_data_e <= exu_exu_lsu_rs2_data_e
    exu_lsu_ldst_va_e <= exu_exu_lsu_ldst_va_e
    exu_lsu_early_va_e <= exu_exu_lsu_early_va_e
    exu_ifu_oddwin_s <= exu_exu_ifu_oddwin_s
    exu_ifu_longop_done_g <= exu_exu_ifu_longop_done_g
    exu_ifu_err_reg_m <= exu_exu_ifu_err_reg_m
    exu_ifu_cc_d <= exu_exu_ifu_cc_d
    exu_ifu_brpc_e <= exu_exu_ifu_brpc_e
    exu_ifu_err_synd_m <= exu_exu_ifu_err_synd_m
    tlu_ifu_sftint_vld <= tlu_tlu_sftint_vld
    tlu_hintp_vld <= tlu_tlu_hintp_vld
    tlu_rerr_vld <= tlu_tlu_rerr_vld
    tlu_lsu_tl_zero <= tlu_tlu_lsu_tl_zero
    tlu_lsu_redmode_rst_d1 <= tlu_tlu_lsu_redmode_rst_d1
    tlu_lsu_pstate_priv <= tlu_tlu_lsu_pstate_priv
    tlu_lsu_pstate_cle <= tlu_tlu_lsu_pstate_cle
    tlu_lsu_pstate_am <= tlu_tlu_lsu_pstate_am
    tlu_lsu_tid_m <= tlu_tlu_lsu_tid_m
    tlu_lsu_pcxpkt <= tlu_tlu_lsu_pcxpkt
    tlu_lsu_ldxa_tid_w2 <= tlu_tlu_lsu_ldxa_tid_w2
    tlu_lsu_stxa_ack_tid <= tlu_tlu_lsu_stxa_ack_tid
    tlu_lsu_redmode <= tlu_tlu_lsu_redmode
    tlu_lsu_asi_m <= tlu_tlu_lsu_asi_m
    tlu_itlb_tte_tag_w2 <= tlu_tlu_itlb_tte_tag_w2
    tlu_itlb_tte_data_w2 <= tlu_tlu_itlb_tte_data_w2
    tlu_itlb_rw_index_g <= tlu_tlu_itlb_rw_index_g
    tlu_ifu_trapnpc_w2 <= tlu_tlu_ifu_trapnpc_w2
    tlu_sscan_test_data <= tlu_tlu_sscan_test_data
    tlu_ifu_trappc_w2 <= tlu_tlu_ifu_trappc_w2
    tlu_ifu_trap_tid_w1 <= tlu_tlu_ifu_trap_tid_w1
    tlu_ifu_rstthr_i2 <= tlu_tlu_ifu_rstthr_i2
    tlu_ifu_pstate_pef <= tlu_tlu_ifu_pstate_pef
    tlu_ifu_pstate_ie <= tlu_tlu_ifu_pstate_ie
    tlu_ifu_hwint_i3 <= tlu_tlu_ifu_hwint_i3
    tlu_idtlb_dmp_thrid_g <= tlu_tlu_idtlb_dmp_thrid_g
    tlu_idtlb_dmp_key_g <= tlu_tlu_idtlb_dmp_key_g
    tlu_exu_cwp_m <= tlu_tlu_exu_cwp_m
    tlu_exu_ccr_m <= tlu_tlu_exu_ccr_m
    tlu_exu_agp <= tlu_tlu_exu_agp
    tlu_dtlb_tte_tag_w2 <= tlu_tlu_dtlb_tte_tag_w2
    tlu_dtlb_tte_data_w2 <= tlu_tlu_dtlb_tte_data_w2
    tlu_dtlb_rw_index_g <= tlu_tlu_dtlb_rw_index_g
    tlu_exu_rsr_data_m <= tlu_tlu_exu_rsr_data_m
    tlu_exu_agp_tid <= tlu_tlu_exu_agp_tid
    tlu_hpstate_priv <= tlu_tlu_hpstate_priv
    tlu_hpstate_ibe <= tlu_tlu_hpstate_ibe
    tlu_hpstate_enb <= tlu_tlu_hpstate_enb
    tlu_lsu_int_ldxa_data_w2 <= tlu_tlu_lsu_int_ldxa_data_w2
    lsu_exu_ldxa_data_g <= tlu_lsu_exu_ldxa_data_g
    tlu_dsfsr_flt_vld <= tlu_tlu_dsfsr_flt_vld
    tlu_exu_tlu_ue_trap_m <= lit(0, width: 1)
    lsu_ifu_inj_ack <= tlu_lsu_ifu_inj_ack
    spu_ifu_err_addr_w2 <= spu_spu_ifu_err_addr_w2
    spu_ifu_ttype_tid_w2 <= spu_spu_ifu_ttype_tid_w2
    spu_lsu_ldst_pckt <= spu_spu_lsu_ldst_pckt
    spu_mul_op1_data <= spu_spu_mul_op1_data
    spu_mul_op2_data <= spu_spu_mul_op2_data
    spu_lsu_ldxa_data_w2 <= spu_spu_lsu_ldxa_data_w2
    spu_lsu_ldxa_tid_w2 <= spu_spu_lsu_ldxa_tid_w2
    spu_lsu_stxa_ack_tid <= spu_spu_lsu_stxa_ack_tid
    spu_const_cpuid <= const_cpuid[2..0]
    spu_cpx_spu_data_cx <= cat(cpx_spc_data_cx3[144..140], cpx_spc_data_cx3[138..137], cpx_spc_data_cx3[127..0])
    spu_exu_lsu_ldst_va_e <= exu_lsu_ldst_va_e[7..0]
    spu_exu_spu_rsrv_data_e <= exu_spu_rs3_data_e[8..6]
    mul_data_out <= mul_mul_data_out
    ffu_tlu_fpu_tid <= ffu_ffu_tlu_fpu_tid
    ffu_lsu_blk_st_va_e <= ffu_ffu_lsu_blk_st_va_e
    ffu_ifu_tid_w2 <= ffu_ffu_ifu_tid_w2
    ffu_ifu_err_synd_w2 <= ffu_ffu_ifu_err_synd_w2
    ffu_ifu_err_reg_w2 <= ffu_ffu_ifu_err_reg_w2
    ffu_ifu_cc_w2 <= ffu_ffu_ifu_cc_w2
    ffu_ifu_cc_vld_w2 <= ffu_ffu_ifu_cc_vld_w2
    ffu_lsu_data <= ffu_ffu_lsu_data
    ffu_exu_rsr_data_m <= ffu_ffu_exu_rsr_data_m
    ffu_ifu_exu_ecc_mask <= ifu_exu_ecc_mask[6..0]
    ffu_exu_ffu_gsr_scale_m <= exu_tlu_wsr_data_m[7..3]
    ffu_exu_ffu_gsr_rnd_m <= exu_tlu_wsr_data_m[27..25]
    ffu_exu_ffu_gsr_mask_m <= exu_tlu_wsr_data_m[63..32]
    ffu_exu_ffu_gsr_align_m <= exu_tlu_wsr_data_m[2..0]
    ffu_cpx_vld <= cpx_spc_data_cx2_buf[144]
    ffu_cpx_req <= cpx_spc_data_cx2_buf[143..140]
    ffu_cpx_fpu_data <= cpx_spc_data_cx2_buf[63..0]
    ffu_cpx_fpexc <= cpx_spc_data_cx2_buf[76..72]
    ffu_cpx_fcmp <= cpx_spc_data_cx2_buf[69]
    ffu_cpx_fccval <= cpx_spc_data_cx2_buf[68..67]
    bist_ctl_reg_out <= test_stub_bist_ctl_reg_out
    test_stub_long_chain_so_2 <= lit(0, width: 1)
    test_stub_short_chain_so_2 <= lit(0, width: 1)
    test_stub_mbist_err <= cat(lit(0, width: 1), mbist_dcache_fail, mbist_icache_fail)
  end
end
