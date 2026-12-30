# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ifu.v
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

# design/sys/iop/sparc/ifu/rtl/sparc_ifu.v:41 (fixed configuration)
class SparcIfu < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "sparc_ifu"
  end

  output :retire_valid
  output :retire_strand, width: 2
  output :retire_pc, width: 48
  output :retire_pa, width: 40
  output :spc_efc_ifuse_data
  output :sparc_sscan_so
  output :mbist_icache_fail
  output :mbist_done
  output :mbist_dcache_write
  output :mbist_dcache_word
  output :mbist_dcache_way, width: 2
  output :mbist_dcache_read
  output :mbist_dcache_index, width: 7
  output :mbist_dcache_fail
  output :ifu_tlu_ttype_m, width: 9
  output :ifu_tlu_trap_m
  output :ifu_tlu_thrid_e, width: 2
  output :ifu_tlu_thrid_d, width: 2
  output :ifu_tlu_sraddr_d_v2, width: 7
  output :ifu_tlu_sraddr_d, width: 7
  output :ifu_tlu_sir_inst_m
  output :ifu_tlu_sftint_m
  output :ifu_tlu_rstint_m
  output :ifu_tlu_rsr_inst_d
  output :ifu_tlu_retry_inst_d
  output :ifu_tlu_priv_violtn_m
  output :ifu_tlu_pc_oor_e
  output :ifu_tlu_pc_m, width: 49
  output :ifu_tlu_npc_m, width: 49
  output :ifu_tlu_mb_inst_e
  output :ifu_tlu_l2imiss, width: 4
  output :ifu_tlu_itlb_done
  output :ifu_tlu_inst_vld_m
  output :ifu_tlu_immu_miss_m
  output :ifu_tlu_imm_asi_d, width: 9
  output :ifu_tlu_icmiss_e
  output :ifu_tlu_hwint_m
  output :ifu_tlu_flush_m
  output :ifu_tlu_flsh_inst_e
  output :ifu_tlu_done_inst_d
  output :ifu_tlu_alt_space_d
  output :ifu_spu_trap_ack
  output :ifu_spu_nceen, width: 4
  output :ifu_spu_inst_vld_w
  output :ifu_mmu_trap_m
  output :ifu_lsu_wsr_inst_d
  output :ifu_lsu_swap_e
  output :ifu_lsu_st_inst_e
  output :ifu_lsu_sign_ext_e
  output :ifu_lsu_rd_e, width: 5
  output :ifu_lsu_pref_inst_e
  output :ifu_lsu_pcxreq_d
  output :ifu_lsu_pcxpkt_e, width: 52
  output :ifu_lsu_nceen, width: 4
  output :ifu_lsu_memref_d
  output :ifu_lsu_ldxa_tid_w2, width: 2
  output :ifu_lsu_ldxa_illgl_va_w2
  output :ifu_lsu_ldxa_data_w2, width: 64
  output :ifu_lsu_ldxa_data_vld_w2
  output :ifu_lsu_ldstub_e
  output :ifu_lsu_ldst_size_e, width: 2
  output :ifu_lsu_ldst_fp_e
  output :ifu_lsu_ldst_dbl_e
  output :ifu_lsu_ld_inst_e
  output :ifu_lsu_inv_clear
  output :ifu_lsu_imm_asi_vld_d
  output :ifu_lsu_imm_asi_d, width: 8
  output :ifu_lsu_ibuf_busy
  output :ifu_lsu_fwd_wr_ack
  output :ifu_lsu_fwd_data_vld
  output :ifu_lsu_error_inj, width: 4
  output :ifu_lsu_destid_s, width: 3
  output :ifu_lsu_casa_e
  output :ifu_lsu_asi_rd_unc
  output :ifu_lsu_asi_ack
  output :ifu_lsu_alt_space_d
  output :ifu_ffu_visop_d
  output :ifu_ffu_stfsr_d
  output :ifu_ffu_quad_op_e
  output :ifu_ffu_mvcnd_m
  output :ifu_ffu_ldxfsr_d
  output :ifu_ffu_ldst_size_d
  output :ifu_ffu_ldfsr_d
  output :ifu_ffu_inj_frferr
  output :ifu_ffu_fst_d
  output :ifu_ffu_frs2_d, width: 5
  output :ifu_ffu_frs1_d, width: 5
  output :ifu_ffu_frd_d, width: 5
  output :ifu_ffu_fpopcode_d, width: 9
  output :ifu_ffu_fpop2_d
  output :ifu_ffu_fpop1_d
  output :ifu_ffu_fld_d
  output :ifu_ffu_fcc_num_d, width: 2
  output :ifu_exu_wsr_inst_d
  output :ifu_exu_wen_d
  output :ifu_exu_useimm_d
  output :ifu_exu_usecin_d
  output :ifu_exu_use_rsr_e_l
  output :ifu_exu_tv_d
  output :ifu_exu_ttype_vld_m
  output :ifu_exu_tid_s2, width: 2
  output :ifu_exu_tcc_e
  output :ifu_exu_tagop_d
  output :ifu_exu_shiftop_d, width: 3
  output :ifu_exu_sethi_inst_d
  output :ifu_exu_setcc_d
  output :ifu_exu_saved_e
  output :ifu_exu_save_d
  output :ifu_exu_rs3o_vld_d
  output :ifu_exu_rs3e_vld_d
  output :ifu_exu_rs3_s, width: 5
  output :ifu_exu_rs2_vld_d
  output :ifu_exu_rs2_s, width: 5
  output :ifu_exu_rs1_vld_d
  output :ifu_exu_rs1_s, width: 5
  output :ifu_exu_return_d
  output :ifu_exu_restored_e
  output :ifu_exu_restore_d
  output :ifu_exu_ren3_s
  output :ifu_exu_ren2_s
  output :ifu_exu_ren1_s
  output :ifu_exu_rd_ifusr_e
  output :ifu_exu_rd_ffusr_e
  output :ifu_exu_rd_exusr_e
  output :ifu_exu_rd_d, width: 5
  output :ifu_exu_range_check_other_d
  output :ifu_exu_range_check_jlret_d
  output :ifu_exu_pcver_e, width: 64
  output :ifu_exu_pc_d, width: 48
  output :ifu_exu_nceen_e
  output :ifu_exu_muls_d
  output :ifu_exu_kill_e
  output :ifu_exu_invert_d
  output :ifu_exu_inst_vld_w
  output :ifu_exu_inst_vld_e
  output :ifu_exu_inj_irferr
  output :ifu_exu_imm_data_d, width: 32
  output :ifu_exu_ialign_d
  output :ifu_exu_flushw_e
  output :ifu_exu_enshift_d
  output :ifu_exu_ecc_mask, width: 8
  output :ifu_exu_dontmv_regz1_e
  output :ifu_exu_dontmv_regz0_e
  output :ifu_exu_disable_ce_e
  output :ifu_exu_dbrinst_d
  output :ifu_exu_casa_d
  output :ifu_exu_aluop_d, width: 3
  output :ifu_exu_addr_mask_d
  output :so0
  output :short_so0
  output :short_so1
  output :ifu_tlu_inst_vld_w
  output :ifu_tlu_flush_w
  output :ifu_lsu_alt_space_e
  output :ifu_tlu_ttype_vld_m
  output :ifu_exu_muldivop_d, width: 5
  output :ifu_lsu_thrid_s, width: 2
  output :mbist_write_data, width: 8
  input :tlu_lsu_redmode, width: 4
  input :tlu_lsu_pstate_priv, width: 4
  input :tlu_lsu_pstate_am, width: 4
  input :tlu_itlb_wr_vld_g
  input :tlu_itlb_tag_rd_g
  input :tlu_itlb_invalidate_all_g
  input :tlu_itlb_dmp_vld_g
  input :tlu_itlb_dmp_nctxt_g
  input :tlu_itlb_dmp_actxt_g
  input :tlu_itlb_data_rd_g
  input :tlu_ifu_trappc_w2, width: 49
  input :tlu_ifu_trappc_vld_w1
  input :tlu_ifu_trapnpc_w2, width: 49
  input :tlu_ifu_trapnpc_vld_w1
  input :tlu_ifu_trap_tid_w1, width: 2
  input :tlu_ifu_sftint_vld, width: 4
  input :tlu_ifu_rstthr_i2, width: 4
  input :tlu_ifu_rstint_i2
  input :tlu_ifu_resumint_i2
  input :tlu_ifu_rerr_vld, width: 4
  input :tlu_ifu_pstate_pef, width: 4
  input :tlu_ifu_pstate_ie, width: 4
  input :tlu_ifu_nukeint_i2
  input :tlu_ifu_hwint_i3, width: 4
  input :tlu_ifu_hintp_vld, width: 4
  input :tlu_ifu_flush_pipe_w
  input :tlu_idtlb_dmp_thrid_g, width: 2
  input :tlu_hpstate_priv, width: 4
  input :tlu_hpstate_ibe, width: 4
  input :tlu_hpstate_enb, width: 4
  input :testmode_l
  input :spu_ifu_unc_err_w1
  input :spu_ifu_ttype_w2
  input :spu_ifu_ttype_vld_w2
  input :spu_ifu_ttype_tid_w2, width: 2
  input :spu_ifu_mamem_err_w1
  input :spu_ifu_int_w2
  input :spu_ifu_err_addr_w2, width: 36
  input :spu_ifu_corr_err_w2
  input :sehold
  input :se
  input :rclk
  input :mbist_userdata_mode
  input :mbist_stop_on_next_fail
  input :mbist_stop_on_fail
  input :mbist_start
  input :mbist_loop_on_address
  input :mbist_loop_mode
  input :mbist_dcache_data_in, width: 72
  input :mbist_bisi_mode
  input :lsu_t3_pctxt_state, width: 13
  input :lsu_t2_pctxt_state, width: 13
  input :lsu_t1_pctxt_state, width: 13
  input :lsu_t0_pctxt_state, width: 13
  input :lsu_pid_state3, width: 3
  input :lsu_pid_state2, width: 3
  input :lsu_pid_state1, width: 3
  input :lsu_pid_state0, width: 3
  input :lsu_ifu_t3_tlz
  input :lsu_ifu_t2_tlz
  input :lsu_ifu_t1_tlz
  input :lsu_ifu_t0_tlz
  input :lsu_ifu_stxa_data, width: 48
  input :lsu_ifu_stbcnt3, width: 4
  input :lsu_ifu_stbcnt2, width: 4
  input :lsu_ifu_stbcnt1, width: 4
  input :lsu_ifu_stbcnt0, width: 4
  input :lsu_ifu_stallreq
  input :lsu_ifu_quad_asi_e
  input :lsu_ifu_pcxpkt_ack_d
  input :lsu_ifu_ldsta_internal_e
  input :lsu_ifu_ldst_miss_g
  input :lsu_ifu_ldst_cmplt, width: 4
  input :lsu_ifu_ld_pcxpkt_vld
  input :lsu_ifu_ld_pcxpkt_tid, width: 2
  input :lsu_ifu_ld_icache_index, width: 7
  input :lsu_ifu_l2_unc_error
  input :lsu_ifu_l2_corr_error
  input :lsu_ifu_io_error
  input :lsu_ifu_inj_ack, width: 4
  input :lsu_ifu_icache_en, width: 4
  input :lsu_ifu_error_tid, width: 2
  input :lsu_ifu_err_addr, width: 44
  input :lsu_ifu_dtlb_tag_ue
  input :lsu_ifu_dtlb_data_ue
  input :lsu_ifu_dtlb_data_su
  input :lsu_ifu_direct_map_l1
  input :lsu_ifu_dcache_tag_perror
  input :lsu_ifu_dcache_data_perror
  input :lsu_ifu_dc_parity_error_w2
  input :lsu_ifu_cpxpkt_i1, width: 145
  input :lsu_ifu_asi_vld
  input :lsu_ifu_asi_thrid, width: 2
  input :lsu_ifu_asi_state, width: 8
  input :lsu_ifu_asi_load
  input :lsu_ifu_asi_addr, width: 18
  input :lsu_ifu_addr_real_l, width: 4
  input :grst_l
  input :gdbginit_l
  input :ffu_ifu_tid_w2, width: 2
  input :ffu_ifu_stallreq
  input :ffu_ifu_inj_ack
  input :ffu_ifu_fst_ce_w
  input :ffu_ifu_fpop_done_w2
  input :ffu_ifu_err_synd_w2, width: 14
  input :ffu_ifu_err_reg_w2, width: 6
  input :ffu_ifu_ecc_ue_w2
  input :ffu_ifu_ecc_ce_w2
  input :ffu_ifu_cc_w2, width: 8
  input :ffu_ifu_cc_vld_w2, width: 4
  input :exu_ifu_va_oor_m
  input :exu_ifu_spill_e
  input :exu_ifu_regz_e
  input :exu_ifu_regn_e
  input :exu_ifu_oddwin_s, width: 4
  input :exu_ifu_longop_done_g, width: 4
  input :exu_ifu_inj_ack
  input :exu_ifu_err_synd_m, width: 8
  input :exu_ifu_err_reg_m, width: 8
  input :exu_ifu_ecc_ue_m
  input :exu_ifu_ecc_ce_m
  input :exu_ifu_cc_d, width: 8
  input :exu_ifu_brpc_e, width: 48
  input :efc_spc_ifuse_dshift
  input :efc_spc_ifuse_data
  input :efc_spc_ifuse_ashift
  input :efc_spc_fuse_clk2
  input :efc_spc_fuse_clk1
  input :ctu_tck
  input :ctu_sscan_tid, width: 4
  input :ctu_sscan_snap
  input :ctu_sscan_se
  input :const_maskid, width: 8
  input :const_cpuid, width: 4
  input :arst_l
  input :mem_write_disable
  input :mux_drive_disable
  input :exu_tlu_wsr_data_m, width: 3
  input :lsu_ictag_mrgn, width: 4
  input :lsu_idtlb_mrgn, width: 8
  input :si0
  input :short_si0
  input :short_si1
  input :tlu_itlb_tte_tag_w2, width: 59
  input :tlu_itlb_tte_data_w2, width: 43
  input :tlu_itlb_rw_index_vld_g
  input :tlu_itlb_rw_index_g, width: 6
  input :tlu_idtlb_dmp_key_g, width: 41
  input :tlu_itlb_dmp_all_g
  input :lsu_sscan_data, width: 16
  input :tlu_sscan_data, width: 63

  wire :observe_imiss_paddr_s, width: 40
  wire :dcl_fcl_bcregz0_e
  wire :dcl_fcl_bcregz1_e
  wire :dcl_imd_broff_sel_bcc_d_l
  wire :dcl_imd_broff_sel_bpcc_d_l
  wire :dcl_imd_broff_sel_br_d_l
  wire :dcl_imd_broff_sel_call_d_l
  wire :dcl_imd_immbr_sel_br_d
  wire :dcl_imd_immdata_sel_movcc_d_l
  wire :dcl_imd_immdata_sel_movr_d_l
  wire :dcl_imd_immdata_sel_sethi_d_l
  wire :dcl_imd_immdata_sel_simm13_d_l
  wire :dcl_swl_tcc_done_m
  wire :dec_dcl_cctype_d, width: 3
  wire :dec_fcl_rdsr_sel_pc_d
  wire :dec_fcl_rdsr_sel_thr_d
  wire :dec_imd_call_inst_d
  wire :dec_swl_allfp_d
  wire :dec_swl_br_done_d
  wire :dec_swl_div_inst_d
  wire :dec_swl_fpop_d
  wire :dec_swl_frf_lower_d
  wire :dec_swl_frf_upper_d
  wire :dec_swl_ld_inst_d
  wire :dec_swl_ll_done_d
  wire :dec_swl_mul_inst_d
  wire :dec_swl_rdsr_sel_thr_d
  wire :dec_swl_st_inst_d
  wire :dec_swl_sta_inst_e
  wire :dec_swl_std_inst_d
  wire :dec_swl_wrt_tcr_w
  wire :dec_swl_wrtfprs_w
  wire :dtu_fcl_br_inst_d
  wire :dtu_fcl_flush_sonly_e
  wire :dtu_fcl_fpdis_e
  wire :dtu_fcl_illinst_e
  wire :dtu_fcl_imask_hit_e
  wire :dtu_fcl_nextthr_bf, width: 4
  wire :dtu_fcl_ntr_s
  wire :dtu_fcl_privop_e
  wire :dtu_fcl_retract_d
  wire :dtu_fcl_rollback_g
  wire :dtu_fcl_running_s
  wire :dtu_fcl_sir_inst_e
  wire :dtu_fcl_thr_active, width: 4
  wire :dtu_fdp_thrconf_e, width: 41
  wire :dtu_ifq_kill_latest_d
  wire :dtu_inst_anull_e
  wire :dtu_inst_d, width: 32
  wire :dtu_reset
  wire :erb_dtu_ifeterr_d1
  wire :erb_dtu_imask, width: 39
  wire :erb_fcl_ce_trapvec, width: 4
  wire :erb_fcl_ifet_uevec_d1, width: 4
  wire :erb_fcl_itlb_ce_d1
  wire :erb_fcl_spu_uetrap, width: 4
  wire :erb_fcl_ue_trapvec, width: 4
  wire :erb_ifq_ifeterr_d1
  wire :erb_ifq_itlberr_s1
  wire :erb_reset
  wire :erc_erd_asi_thr_l, width: 4
  wire :erc_erd_asisrc_sel_err_s_l
  wire :erc_erd_asisrc_sel_icd_s_l
  wire :erc_erd_asisrc_sel_itlb_s_l
  wire :erc_erd_asisrc_sel_misc_s_l
  wire :erc_erd_asiway_s1_l, width: 4
  wire :erc_erd_eadr0_sel_frf_l, width: 4
  wire :erc_erd_eadr0_sel_irf_l, width: 4
  wire :erc_erd_eadr0_sel_itlb_l, width: 4
  wire :erc_erd_eadr0_sel_lsu_l, width: 4
  wire :erc_erd_eadr1_sel_l1pa_l, width: 4
  wire :erc_erd_eadr1_sel_l2pa_l, width: 4
  wire :erc_erd_eadr1_sel_other_l, width: 4
  wire :erc_erd_eadr1_sel_pcd1_l, width: 4
  wire :erc_erd_eadr2_sel_mx0_l, width: 4
  wire :erc_erd_eadr2_sel_mx1_l, width: 4
  wire :erc_erd_eadr2_sel_old_l, width: 4
  wire :erc_erd_eadr2_sel_wrt_l, width: 4
  wire :erc_erd_errasi_sel_addr_l
  wire :erc_erd_errasi_sel_en_l
  wire :erc_erd_errasi_sel_inj_l
  wire :erc_erd_errasi_sel_stat_l
  wire :erc_erd_erren_asidata, width: 2
  wire :erc_erd_errinj_asidata, width: 32
  wire :erc_erd_errstat_asidata, width: 23
  wire :erc_erd_ld_imask
  wire :erc_erd_miscasi_sel_ict_l
  wire :erc_erd_miscasi_sel_imask_l
  wire :erc_erd_miscasi_sel_other_l
  wire :erc_erd_pgsz_b0
  wire :erc_erd_pgsz_b1
  wire :erd_erc_fetpe_s1
  wire :erd_erc_nirpe_s1
  wire :erd_erc_tagpe_s1, width: 4
  wire :erd_erc_tlbd_pe_s1, width: 2
  wire :erd_erc_tlbt_pe_s1, width: 2
  wire :erd_erc_tte_pgsz, width: 3
  wire :fcl_dcl_regz_e
  wire :fcl_dec_dslot_s
  wire :fcl_dec_intr_vld_d
  wire :fcl_dtu_ely_inst_vld_d
  wire :fcl_dtu_hprivmode_d
  wire :fcl_dtu_hprivmode_w2
  wire :fcl_dtu_inst_vld_d
  wire :fcl_dtu_inst_vld_e
  wire :fcl_dtu_intr_vld_e
  wire :fcl_dtu_nuke_thr_w
  wire :fcl_dtu_privmode_d
  wire :fcl_dtu_resum_thr_w
  wire :fcl_dtu_rst_thr_w
  wire :fcl_dtu_stall_bf
  wire :fcl_dtu_sync_intr_d
  wire :fcl_dtu_thr_f, width: 4
  wire :fcl_dtu_tlzero_d
  wire :fcl_erb_asi_tid_f, width: 2
  wire :fcl_erb_clear_iferr, width: 4
  wire :fcl_erb_ievld_s1
  wire :fcl_erb_immuevld_s1
  wire :fcl_erb_inst_issue_d
  wire :fcl_erb_inst_vld_d1
  wire :fcl_erb_itlbrd_data_s
  wire :fcl_erb_itlbrd_vld_s
  wire :fcl_erb_tevld_s1
  wire :fcl_fdp_ctxt_sel_curr_bf_l
  wire :fcl_fdp_ctxt_sel_dmp_bf_l
  wire :fcl_fdp_ctxt_sel_sw_bf_l
  wire :fcl_fdp_dmpthr_l, width: 4
  wire :fcl_fdp_inst_sel_curr_s_l
  wire :fcl_fdp_inst_sel_nir_s_l
  wire :fcl_fdp_inst_sel_nop_s_l
  wire :fcl_fdp_inst_sel_switch_s_l
  wire :fcl_fdp_mask32b_f
  wire :fcl_fdp_next_ctxt_bf_l, width: 4
  wire :fcl_fdp_next_thr_bf_l, width: 4
  wire :fcl_fdp_nextpcs_sel_pcd_f_l, width: 4
  wire :fcl_fdp_nextpcs_sel_pce_f_l, width: 4
  wire :fcl_fdp_nextpcs_sel_pcf_f_l, width: 4
  wire :fcl_fdp_nextpcs_sel_pcs_f_l, width: 4
  wire :fcl_fdp_nirthr_s1_l, width: 4
  wire :fcl_fdp_noswpc_sel_inc_l_bf
  wire :fcl_fdp_noswpc_sel_old_l_bf
  wire :fcl_fdp_noswpc_sel_tnpc_l_bf
  wire :fcl_fdp_oddwin_s
  wire :fcl_fdp_pcbf_sel_br_bf_l
  wire :fcl_fdp_pcbf_sel_nosw_bf_l
  wire :fcl_fdp_pcbf_sel_swpc_bf_l
  wire :fcl_fdp_pcoor_f
  wire :fcl_fdp_pcoor_vec_f, width: 4
  wire :fcl_fdp_rbinst_sel_inste_s, width: 4
  wire :fcl_fdp_rdsr_sel_pc_e_l
  wire :fcl_fdp_rdsr_sel_thr_e_l
  wire :fcl_fdp_rdsr_sel_ver_e_l
  wire :fcl_fdp_tctxt_sel_prim, width: 4
  wire :fcl_fdp_thr_s1_l, width: 4
  wire :fcl_fdp_thr_s2_l, width: 4
  wire :fcl_fdp_thrtnpc_sel_npcw_l, width: 4
  wire :fcl_fdp_thrtnpc_sel_old_l, width: 4
  wire :fcl_fdp_thrtnpc_sel_pcf_l, width: 4
  wire :fcl_fdp_thrtnpc_sel_tnpc_l, width: 4
  wire :fcl_fdp_tinst_sel_curr_s_l, width: 4
  wire :fcl_fdp_tinst_sel_ifq_s_l, width: 4
  wire :fcl_fdp_tinst_sel_old_s_l, width: 4
  wire :fcl_fdp_tinst_sel_rb_s_l, width: 4
  wire :fcl_fdp_tpcbf_sel_brpc_bf_l, width: 4
  wire :fcl_fdp_tpcbf_sel_old_bf_l, width: 4
  wire :fcl_fdp_tpcbf_sel_pcp4_bf_l, width: 4
  wire :fcl_fdp_tpcbf_sel_trap_bf_l, width: 4
  wire :fcl_fdp_trrbpc_sel_err_bf_l, width: 4
  wire :fcl_fdp_trrbpc_sel_pcs_bf_l, width: 4
  wire :fcl_fdp_trrbpc_sel_rb_bf_l, width: 4
  wire :fcl_fdp_trrbpc_sel_trap_bf_l, width: 4
  wire :fcl_fdp_usenir_sel_nir_s1
  wire :fcl_icd_index_sel_ifq_bf
  wire :fcl_icd_rdreq_bf
  wire :fcl_icd_wrreq_bf
  wire :fcl_ict_wrreq_bf
  wire :fcl_icv_rdreq_bf
  wire :fcl_icv_wrreq_bf
  wire :fcl_ifq_canthr, width: 4
  wire :fcl_ifq_grant_bf
  wire :fcl_ifq_icache_en_s_l
  wire :fcl_ifq_icmiss_s1
  wire :fcl_ifq_rdreq_s1
  wire :fcl_ifq_thr_s1, width: 2
  wire :fcl_imd_oddwin_d
  wire :fcl_swl_flush_w
  wire :fcl_swl_flush_wake_w
  wire :fcl_swl_int_activate_i3, width: 4
  wire :fcl_swl_swcvld_s
  wire :fcl_swl_swout_f
  wire :fdp_dtu_inst_s, width: 32
  wire :fdp_erb_pc_f, width: 48
  wire :fdp_fcl_ibit_s
  wire :fdp_fcl_op3_s, width: 4
  wire :fdp_fcl_op_s, width: 2
  wire :fdp_fcl_pc_oor_e
  wire :fdp_fcl_pc_oor_vec_f, width: 4
  wire :fdp_fcl_swc_s2
  wire :fdp_icv_index_bf, width: 7
  wire :fuse_icd_repair_en, width: 2
  wire :fuse_icd_repair_value, width: 8
  wire :fuse_icd_rid, width: 6
  wire :fuse_icd_wren
  wire :icd_fuse_repair_en, width: 2
  wire :icd_fuse_repair_value, width: 8
  wire :icd_wsel_fetdata_s1, width: 136
  wire :icd_wsel_topdata_s1, width: 136
  wire :icv_itlb_valid_f, width: 4
  wire :ifc_ifd_addr_sel_asi_i2_l
  wire :ifc_ifd_addr_sel_bist_i2_l
  wire :ifc_ifd_addr_sel_fill_i2_l
  wire :ifc_ifd_addr_sel_old_i2_l
  wire :ifc_ifd_errinv_e
  wire :ifc_ifd_filladdr4_i2
  wire :ifc_ifd_finst_sel_l, width: 4
  wire :ifc_ifd_idx_sel_fwd_i2
  wire :ifc_ifd_ifqbyp_en_l
  wire :ifc_ifd_ifqbyp_sel_asi_l
  wire :ifc_ifd_ifqbyp_sel_fwd_l
  wire :ifc_ifd_ifqbyp_sel_inq_l
  wire :ifc_ifd_ifqbyp_sel_lsu_l
  wire :ifc_ifd_ld_inq_i1
  wire :ifc_ifd_ldmil_sel_new, width: 4
  wire :ifc_ifd_milfill_sel_i2_l, width: 4
  wire :ifc_ifd_milreq_sel_d_l, width: 4
  wire :ifc_ifd_pcxline_adj_d, width: 3
  wire :ifc_ifd_repway_s, width: 2
  wire :ifc_ifd_reqvalid_e
  wire :ifc_ifd_thrid_e, width: 2
  wire :ifc_ifd_uncached_e
  wire :ifc_inv_asireq_i2
  wire :ifc_inv_ifqadv_i2
  wire :ifd_ifc_4bpkt_i2
  wire :ifd_ifc_asi_vachklo_i2
  wire :ifd_ifc_asiaddr_i2, width: 2
  wire :ifd_ifc_cpxce_i2
  wire :ifd_ifc_cpxms_i2
  wire :ifd_ifc_cpxnc_i2
  wire :ifd_ifc_cpxreq_i1, width: 5
  wire :ifd_ifc_cpxreq_nxt, width: 4
  wire :ifd_ifc_cpxthr_nxt, width: 2
  wire :ifd_ifc_cpxue_i2
  wire :ifd_ifc_cpxvld_i2
  wire :ifd_ifc_destid0, width: 3
  wire :ifd_ifc_destid1, width: 3
  wire :ifd_ifc_destid2, width: 3
  wire :ifd_ifc_destid3, width: 3
  wire :ifd_ifc_fwd2ic_i2
  wire :ifd_ifc_instoffset0, width: 2
  wire :ifd_ifc_instoffset1, width: 2
  wire :ifd_ifc_instoffset2, width: 2
  wire :ifd_ifc_instoffset3, width: 2
  wire :ifd_ifc_iobpkt_i2
  wire :ifd_ifc_miladdr4_i2, width: 4
  wire :ifd_ifc_milhit_s, width: 4
  wire :ifd_ifc_newdestid_s, width: 3
  wire :ifd_ifc_pcxline_d, width: 3
  wire :ifd_inv_ifqop_i2, width: 145
  wire :ifd_inv_wrway_i2, width: 2
  wire :ifq_dtu_pred_rdy, width: 4
  wire :ifq_dtu_thrrdy, width: 4
  wire :ifq_erb_asi_erraddr_i2
  wire :ifq_erb_asi_erren_i2
  wire :ifq_erb_asi_errinj_i2
  wire :ifq_erb_asi_errstat_i2
  wire :ifq_erb_asi_imask_i2
  wire :ifq_erb_asidata_i2, width: 48
  wire :ifq_erb_asiway_f, width: 2
  wire :ifq_erb_asiwr_i2
  wire :ifq_erb_ce_rep
  wire :ifq_erb_fwdrd_bf
  wire :ifq_erb_ifet_ce
  wire :ifq_erb_io_ue
  wire :ifq_erb_l2_ue
  wire :ifq_erb_l2err_tid, width: 2
  wire :ifq_erb_rdinst_f
  wire :ifq_erb_rdtag_f
  wire :ifq_erb_ue_rep
  wire :ifq_erb_wrindex_f, width: 8
  wire :ifq_fcl_asi_tid_bf, width: 2
  wire :ifq_fcl_asird_bf
  wire :ifq_fcl_fill_thr, width: 4
  wire :ifq_fcl_flush_sonly_e
  wire :ifq_fcl_icd_wrreq_bf
  wire :ifq_fcl_ictv_wrreq_bf
  wire :ifq_fcl_invreq_bf
  wire :ifq_fcl_rdreq_bf
  wire :ifq_fcl_stallreq
  wire :ifq_fcl_wrreq_bf
  wire :ifq_fdp_fill_inst, width: 33
  wire :ifq_icd_data_sel_bist_i2
  wire :ifq_icd_data_sel_fill_i2
  wire :ifq_icd_data_sel_old_i2
  wire :ifq_icd_index_bf, width: 10
  wire :ifq_icd_worden_bf, width: 4
  wire :ifq_icd_wrdata_i2, width: 136
  wire :ifq_icd_wrway_bf, width: 2
  wire :ifq_ict_dec_wrway_bf, width: 4
  wire :ifq_icv_wrdata_bf
  wire :ifq_icv_wren_bf, width: 16
  wire :ifq_icv_wrindex_bf, width: 7
  wire :ifq_swl_stallreq
  wire :imd_dcl_abit_d
  wire :imd_dcl_brcond_d, width: 4
  wire :imd_dcl_mvcond_d, width: 8
  wire :inv_ifc_inv_pending
  wire :mbist_icache_index, width: 8
  wire :mbist_icache_read
  wire :mbist_icache_way, width: 2
  wire :mbist_icache_word
  wire :mbist_icache_write
  wire :mbist_ifq_run_bist
  wire :swl_dcl_thr_d, width: 4
  wire :swl_dcl_thr_w2, width: 4
  wire :swl_dec_divbusy_e
  wire :swl_dec_fp_enable_d
  wire :swl_dec_fpbusy_e
  wire :swl_dec_ibe_e
  wire :swl_dec_mulbusy_e
  wire :swl_sscan_thrstate, width: 11
  wire :wsel_fdp_fetdata_s1, width: 34
  wire :wsel_fdp_topdata_s1, width: 34
  wire :wsr_fixed_inst_w
  wire :fcl_itlb_invall_f_l
  wire :itlb_fcl_imiss_s_l
  wire :itlb_fcl_tlbmiss_f_l
  wire :itlb_wsel_waysel_s1, width: 4
  wire :itlb_ifq_paddr_s, width: 30
  wire :itlb_rd_tte_data, width: 43
  wire :itlb_rd_tte_tag, width: 59
  wire :fcl_itlb_addr_mask_l
  wire :fcl_itlb_cam_bypass_bf
  wire :fcl_itlb_cam_pid_bf, width: 3
  wire :fcl_itlb_cam_real_bf
  wire :fcl_itlb_cam_vld_bf
  wire :fcl_itlb_data_rd_vld_bf
  wire :fcl_itlb_dmp_vld_bf
  wire :fcl_itlb_dmp_all_bf
  wire :fcl_itlb_tag_rd_vld_bf
  wire :fcl_itlb_wr_vld_bf
  wire :fdp_icd_vaddr_bf, width: 46
  wire :fdp_itlb_ctxt_bf, width: 13
  wire :ict_itlb_tag0_f, width: 33
  wire :ict_itlb_tag1_f, width: 33
  wire :ict_itlb_tag2_f, width: 33
  wire :ict_itlb_tag3_f, width: 33
  wire :ifq_sscan_data, width: 4
  wire :mbist_icache_wdata, width: 8
  wire :wsel_mbist_icache_data, width: 68
  wire :ifq_ict_wrtag_f, width: 29
  wire :scan0_1
  wire :scan0_2
  wire :scan0_3
  wire :scan0_4
  wire :scan0_5
  wire :scan0_6
  wire :scan0_7
  wire :scan0_8
  wire :scan0_9
  wire :scan0_10
  wire :scan0_11
  wire :scan0_12
  wire :scan0_13
  wire :short_scan1_1
  wire :short_scan0_1
  wire :short_scan0_2
  wire :obs_pcf, width: 4
  wire :obs_pcs, width: 4
  wire :obs_pcd, width: 4
  wire :obs_pce, width: 4
  wire :obs_s0, width: 40
  wire :obs_s1, width: 40
  wire :obs_s2, width: 40
  wire :obs_s3, width: 40
  wire :obs_d, width: 40
  wire :obs_e, width: 40
  wire :obs_m, width: 40
  wire :dec_ifu_exu_aluop_d, width: 3
  wire :dec_ifu_exu_shiftop_d, width: 3
  wire :dec_ifu_exu_muldivop_d, width: 5
  wire :dec_ifu_lsu_ldst_size_e, width: 2
  wire :dec_dec_dcl_cctype_d, width: 3
  wire :swl_swl_sscan_thrstate, width: 11
  wire :swl_dtu_fcl_thr_active, width: 4
  wire :swl_dtu_fcl_nextthr_bf, width: 4
  wire :swl_swl_dcl_thr_d, width: 4
  wire :swl_swl_dcl_thr_w2, width: 4
  wire :swl_dtu_fdp_thrconf_e, width: 41
  wire :swl_extra_longlat_compl, width: 4
  wire :dcl_fdp_dcl_op_s, width: 2
  wire :dcl_fdp_dcl_op3_s, width: 6
  wire :dcl_dtu_dcl_opf2_d
  wire :imd_ifu_exu_imm_data_d, width: 32
  wire :imd_dtu_inst_d, width: 32
  wire :imd_ifu_exu_rd_d, width: 5
  wire :imd_ifu_lsu_rd_e, width: 5
  wire :imd_ifu_lsu_imm_asi_d, width: 8
  wire :imd_ifu_tlu_imm_asi_d, width: 9
  wire :imd_ifu_tlu_sraddr_d, width: 7
  wire :imd_ifu_tlu_sraddr_d_v2, width: 7
  wire :imd_imd_dcl_brcond_d, width: 4
  wire :imd_imd_dcl_mvcond_d, width: 8
  wire :imd_ifu_ffu_frs1_d, width: 5
  wire :imd_ifu_ffu_frs2_d, width: 5
  wire :imd_ifu_ffu_frd_d, width: 5
  wire :imd_ifu_ffu_fpopcode_d, width: 9
  wire :imd_ifu_ffu_fcc_num_d, width: 2
  wire :fdp_fdp_itlb_ctxt_bf, width: 13
  wire :fdp_fdp_icd_vaddr_bf, width: 46
  wire :fdp_fdp_icv_index_bf, width: 7
  wire :fdp_fdp_erb_pc_f, width: 48
  wire :fdp_fdp_dtu_inst_s, width: 32
  wire :fdp_ifu_exu_pc_d, width: 48
  wire :fdp_ifu_exu_rs1_s, width: 5
  wire :fdp_ifu_exu_rs2_s, width: 5
  wire :fdp_ifu_exu_rs3_s, width: 5
  wire :fdp_ifu_tlu_pc_m, width: 49
  wire :fdp_ifu_tlu_npc_m, width: 49
  wire :fdp_ifu_exu_pcver_e, width: 64
  wire :fdp_fdp_fcl_pc_oor_vec_f, width: 4
  wire :fdp_fdp_fcl_op_s, width: 2
  wire :fdp_fdp_fcl_op3_s, width: 4
  wire :fdp_tlu_itlb_tte_tag_w2, width: 13
  wire :fdp_icd_fdp_fetdata_s1, width: 33
  wire :fdp_icd_fdp_topdata_s1, width: 33
  wire :fcl_fcl_ifq_thr_s1, width: 2
  wire :fcl_fcl_ifq_canthr, width: 4
  wire :fcl_fcl_itlb_cam_pid_bf, width: 3
  wire :fcl_ifu_lsu_thrid_s, width: 2
  wire :fcl_fcl_erb_asi_tid_f, width: 2
  wire :fcl_fcl_erb_clear_iferr, width: 4
  wire :fcl_fcl_swl_int_activate_i3, width: 4
  wire :fcl_ifu_tlu_thrid_e, width: 2
  wire :fcl_ifu_tlu_thrid_d, width: 2
  wire :fcl_ifu_tlu_ttype_m, width: 9
  wire :fcl_ifu_exu_tid_s2, width: 2
  wire :fcl_fcl_dtu_thr_f, width: 4
  wire :fcl_fcl_fdp_pcoor_vec_f, width: 4
  wire :fcl_fcl_fdp_tctxt_sel_prim, width: 4
  wire :fcl_fcl_fdp_rbinst_sel_inste_s, width: 4
  wire :fcl_fcl_fdp_thrtnpc_sel_tnpc_l, width: 4
  wire :fcl_fcl_fdp_thrtnpc_sel_npcw_l, width: 4
  wire :fcl_fcl_fdp_thrtnpc_sel_pcf_l, width: 4
  wire :fcl_fcl_fdp_thrtnpc_sel_old_l, width: 4
  wire :fcl_fcl_fdp_thr_s1_l, width: 4
  wire :fcl_fcl_fdp_next_thr_bf_l, width: 4
  wire :fcl_fcl_fdp_next_ctxt_bf_l, width: 4
  wire :fcl_fcl_fdp_nirthr_s1_l, width: 4
  wire :fcl_fcl_fdp_thr_s2_l, width: 4
  wire :fcl_fcl_fdp_tpcbf_sel_pcp4_bf_l, width: 4
  wire :fcl_fcl_fdp_tpcbf_sel_brpc_bf_l, width: 4
  wire :fcl_fcl_fdp_tpcbf_sel_trap_bf_l, width: 4
  wire :fcl_fcl_fdp_tpcbf_sel_old_bf_l, width: 4
  wire :fcl_fcl_fdp_trrbpc_sel_trap_bf_l, width: 4
  wire :fcl_fcl_fdp_trrbpc_sel_rb_bf_l, width: 4
  wire :fcl_fcl_fdp_trrbpc_sel_err_bf_l, width: 4
  wire :fcl_fcl_fdp_trrbpc_sel_pcs_bf_l, width: 4
  wire :fcl_fcl_fdp_nextpcs_sel_pce_f_l, width: 4
  wire :fcl_fcl_fdp_nextpcs_sel_pcd_f_l, width: 4
  wire :fcl_fcl_fdp_nextpcs_sel_pcs_f_l, width: 4
  wire :fcl_fcl_fdp_nextpcs_sel_pcf_f_l, width: 4
  wire :fcl_fcl_fdp_tinst_sel_curr_s_l, width: 4
  wire :fcl_fcl_fdp_tinst_sel_rb_s_l, width: 4
  wire :fcl_fcl_fdp_tinst_sel_old_s_l, width: 4
  wire :fcl_fcl_fdp_tinst_sel_ifq_s_l, width: 4
  wire :fcl_fcl_fdp_dmpthr_l, width: 4
  wire :fcl_fdp_fcl_va2_bf
  wire :fcl_itlb_fcl_priv_s1
  wire :fcl_itlb_fcl_cp_s1
  wire :fcl_tlu_fcl_dmp_pid_bf, width: 3
  wire :fcl_tlu_fcl_dmp_real_bf
  wire :itlb_tlb_rd_tte_tag, width: 59
  wire :itlb_tlb_rd_tte_data, width: 43
  wire :itlb_tlb_pgnum, width: 30
  wire :itlb_cache_way_hit, width: 4
  wire :itlb_tlb_cam_key, width: 41
  wire :itlb_cache_ptag_w0, width: 30
  wire :itlb_cache_ptag_w1, width: 30
  wire :itlb_cache_ptag_w2, width: 30
  wire :itlb_cache_ptag_w3, width: 30
  wire :itlb_tlb_bypass_va, width: 3
  wire :wseldp_wsel_fdp_fetdata_s1, width: 34
  wire :wseldp_wsel_fdp_topdata_s1, width: 34
  wire :wseldp_wsel_mbist_icache_data, width: 68
  wire :icdhdr_fuse_ary_rid, width: 6
  wire :icdhdr_fuse_ary_repair_value, width: 8
  wire :icdhdr_fuse_ary_repair_en, width: 2
  wire :icd_icd_wsel_fetdata_s1, width: 136
  wire :icd_icd_wsel_topdata_s1, width: 136
  wire :icd_icd_fuse_repair_value, width: 8
  wire :icd_icd_fuse_repair_en, width: 2
  wire :icd_fdp_icd_index_bf, width: 10
  wire :icd_fuse_icd_rid, width: 4
  wire :ict_rdtag_w0_y, width: 33
  wire :ict_rdtag_w1_y, width: 33
  wire :ict_rdtag_w2_y, width: 33
  wire :ict_rdtag_w3_y, width: 33
  wire :ict_index0_x, width: 7
  wire :ict_index1_x, width: 7
  wire :ict_wrtag_w0_y, width: 33
  wire :ict_wrtag_w1_y, width: 33
  wire :ict_wrtag_w2_y, width: 33
  wire :ict_wrtag_w3_y, width: 33
  wire :icv_dout, width: 4
  wire :icv_wr_adr, width: 5
  wire :ifqdp_ifu_lsu_pcxpkt_e, width: 52
  wire :ifqdp_ifq_fdp_fill_inst, width: 33
  wire :ifqdp_ifq_erb_asidata_i2, width: 48
  wire :ifqdp_ifd_inv_ifqop_i2, width: 145
  wire :ifqdp_ifq_icd_index_bf, width: 10
  wire :ifqdp_ifq_icd_wrdata_i2, width: 136
  wire :ifqdp_ifq_ict_wrtag_f, width: 29
  wire :ifqdp_ifq_erb_wrindex_f, width: 8
  wire :ifqdp_ifq_icd_wrway_bf, width: 2
  wire :ifqdp_ifd_ifc_milhit_s, width: 4
  wire :ifqdp_ifd_ifc_instoffset0, width: 2
  wire :ifqdp_ifd_ifc_instoffset1, width: 2
  wire :ifqdp_ifd_ifc_instoffset2, width: 2
  wire :ifqdp_ifd_ifc_instoffset3, width: 2
  wire :ifqdp_ifd_ifc_cpxthr_nxt, width: 2
  wire :ifqdp_ifd_ifc_cpxreq_nxt, width: 4
  wire :ifqdp_ifd_ifc_cpxreq_i1, width: 5
  wire :ifqdp_ifd_ifc_destid0, width: 3
  wire :ifqdp_ifd_ifc_destid1, width: 3
  wire :ifqdp_ifd_ifc_destid2, width: 3
  wire :ifqdp_ifd_ifc_destid3, width: 3
  wire :ifqdp_ifd_ifc_newdestid_s, width: 3
  wire :ifqdp_ifd_ifc_pcxline_d, width: 3
  wire :ifqdp_ifd_ifc_asiaddr_i2, width: 2
  wire :ifqdp_ifd_ifc_miladdr4_i2, width: 4
  wire :ifqdp_ifd_inv_wrway_i2, width: 2
  wire :ifqdp_fdp_ifq_paddr_f, width: 8
  wire :ifqctl_ifu_lsu_destid_s, width: 3
  wire :ifqctl_ifu_tlu_l2imiss, width: 4
  wire :ifqctl_ifq_fcl_asi_tid_bf, width: 2
  wire :ifqctl_ifq_erb_l2err_tid, width: 2
  wire :ifqctl_ifq_icd_worden_bf, width: 4
  wire :ifqctl_ifq_fcl_fill_thr, width: 4
  wire :ifqctl_ifq_dtu_thrrdy, width: 4
  wire :ifqctl_ifq_dtu_pred_rdy, width: 4
  wire :ifqctl_ifc_ifd_thrid_e, width: 2
  wire :ifqctl_ifc_ifd_pcxline_adj_d, width: 3
  wire :ifqctl_ifc_ifd_repway_s, width: 2
  wire :ifqctl_ifq_sscan_data, width: 4
  wire :ifqctl_ifc_ifd_milfill_sel_i2_l, width: 4
  wire :ifqctl_ifc_ifd_finst_sel_l, width: 4
  wire :ifqctl_ifc_ifd_milreq_sel_d_l, width: 4
  wire :ifqctl_ifc_ifd_ldmil_sel_new, width: 4
  wire :ifqctl_lsu_ifu_cpxpkt_wayvld_i1
  wire :ifqctl_ifd_ifc_cpxvalid_i1
  wire :invctl_ifq_icv_wrindex_bf, width: 7
  wire :invctl_ifq_icv_wren_bf, width: 16
  wire :invctl_ifq_ict_dec_wrway_bf, width: 4
  wire :invctl_ifq_erb_asiway_f, width: 2
  wire :invctl_const_cpuid, width: 3
  wire :invctl_ifq_icd_index_bf, width: 7
  wire :errdp_ifu_lsu_ldxa_data_w2, width: 64
  wire :errdp_erb_dtu_imask, width: 39
  wire :errdp_erd_erc_tlbt_pe_s1, width: 2
  wire :errdp_erd_erc_tlbd_pe_s1, width: 2
  wire :errdp_erd_erc_tagpe_s1, width: 4
  wire :errdp_erd_erc_tte_pgsz, width: 3
  wire :errdp_wsel_erb_asidata_s, width: 34
  wire :errdp_ict_itlb_tags_f, width: 116
  wire :errdp_ifq_erb_wrtag_f, width: 28
  wire :errctl_ifu_lsu_ldxa_tid_w2, width: 2
  wire :errctl_ifu_lsu_error_inj, width: 4
  wire :errctl_ifu_exu_ecc_mask, width: 8
  wire :errctl_ifu_lsu_nceen, width: 4
  wire :errctl_ifu_spu_nceen, width: 4
  wire :errctl_erb_fcl_spu_uetrap, width: 4
  wire :errctl_erb_fcl_ce_trapvec, width: 4
  wire :errctl_erb_fcl_ue_trapvec, width: 4
  wire :errctl_erb_fcl_ifet_uevec_d1, width: 4
  wire :errctl_erc_erd_errstat_asidata, width: 23
  wire :errctl_erc_erd_errinj_asidata, width: 32
  wire :errctl_erc_erd_erren_asidata, width: 2
  wire :errctl_erc_erd_eadr0_sel_irf_l, width: 4
  wire :errctl_erc_erd_eadr0_sel_itlb_l, width: 4
  wire :errctl_erc_erd_eadr0_sel_frf_l, width: 4
  wire :errctl_erc_erd_eadr0_sel_lsu_l, width: 4
  wire :errctl_erc_erd_asiway_s1_l, width: 4
  wire :errctl_erc_erd_eadr1_sel_pcd1_l, width: 4
  wire :errctl_erc_erd_eadr1_sel_l1pa_l, width: 4
  wire :errctl_erc_erd_eadr1_sel_l2pa_l, width: 4
  wire :errctl_erc_erd_eadr1_sel_other_l, width: 4
  wire :errctl_erc_erd_eadr2_sel_mx1_l, width: 4
  wire :errctl_erc_erd_eadr2_sel_wrt_l, width: 4
  wire :errctl_erc_erd_eadr2_sel_mx0_l, width: 4
  wire :errctl_erc_erd_eadr2_sel_old_l, width: 4
  wire :errctl_erc_erd_asi_thr_l, width: 4
  wire :errctl_ifq_erb_asidata_i2, width: 32
  wire :mbist_mbist_dcache_index, width: 7
  wire :mbist_mbist_dcache_way, width: 2
  wire :mbist_mbist_icache_index, width: 8
  wire :mbist_mbist_icache_way, width: 2
  wire :mbist_mbist_icache_wdata, width: 8
  wire :mbist_mbist_dcache_wdata, width: 8
  wire :s0_in, width: 4
  wire :s1_in, width: 4
  wire :s2_in, width: 4
  wire :s3_in, width: 4
  wire :s4_in, width: 2

  instance :dec, SparcIfuDec
  port [:dec, :so] => :scan0_1
  port [:dec, :ifu_exu_aluop_d] => :dec_ifu_exu_aluop_d
  port [:dec, :ifu_exu_invert_d] => :ifu_exu_invert_d
  port [:dec, :ifu_exu_useimm_d] => :ifu_exu_useimm_d
  port [:dec, :ifu_exu_usecin_d] => :ifu_exu_usecin_d
  port [:dec, :ifu_exu_enshift_d] => :ifu_exu_enshift_d
  port [:dec, :ifu_exu_tagop_d] => :ifu_exu_tagop_d
  port [:dec, :ifu_exu_tv_d] => :ifu_exu_tv_d
  port [:dec, :ifu_exu_muls_d] => :ifu_exu_muls_d
  port [:dec, :ifu_exu_ialign_d] => :ifu_exu_ialign_d
  port [:dec, :ifu_exu_range_check_jlret_d] => :ifu_exu_range_check_jlret_d
  port [:dec, :ifu_exu_range_check_other_d] => :ifu_exu_range_check_other_d
  port [:dec, :ifu_exu_shiftop_d] => :dec_ifu_exu_shiftop_d
  port [:dec, :ifu_exu_muldivop_d] => :dec_ifu_exu_muldivop_d
  port [:dec, :ifu_exu_wen_d] => :ifu_exu_wen_d
  port [:dec, :ifu_exu_setcc_d] => :ifu_exu_setcc_d
  port [:dec, :ifu_exu_rd_ifusr_e] => :ifu_exu_rd_ifusr_e
  port [:dec, :ifu_exu_rd_exusr_e] => :ifu_exu_rd_exusr_e
  port [:dec, :ifu_exu_rd_ffusr_e] => :ifu_exu_rd_ffusr_e
  port [:dec, :ifu_exu_rs1_vld_d] => :ifu_exu_rs1_vld_d
  port [:dec, :ifu_exu_rs2_vld_d] => :ifu_exu_rs2_vld_d
  port [:dec, :ifu_exu_rs3e_vld_d] => :ifu_exu_rs3e_vld_d
  port [:dec, :ifu_exu_rs3o_vld_d] => :ifu_exu_rs3o_vld_d
  port [:dec, :ifu_exu_use_rsr_e_l] => :ifu_exu_use_rsr_e_l
  port [:dec, :ifu_exu_save_d] => :ifu_exu_save_d
  port [:dec, :ifu_exu_restore_d] => :ifu_exu_restore_d
  port [:dec, :ifu_exu_return_d] => :ifu_exu_return_d
  port [:dec, :ifu_exu_flushw_e] => :ifu_exu_flushw_e
  port [:dec, :ifu_exu_saved_e] => :ifu_exu_saved_e
  port [:dec, :ifu_exu_restored_e] => :ifu_exu_restored_e
  port [:dec, :ifu_tlu_rsr_inst_d] => :ifu_tlu_rsr_inst_d
  port [:dec, :ifu_lsu_wsr_inst_d] => :ifu_lsu_wsr_inst_d
  port [:dec, :ifu_exu_wsr_inst_d] => :ifu_exu_wsr_inst_d
  port [:dec, :ifu_tlu_done_inst_d] => :ifu_tlu_done_inst_d
  port [:dec, :ifu_tlu_retry_inst_d] => :ifu_tlu_retry_inst_d
  port [:dec, :ifu_lsu_ld_inst_e] => :ifu_lsu_ld_inst_e
  port [:dec, :ifu_lsu_st_inst_e] => :ifu_lsu_st_inst_e
  port [:dec, :ifu_lsu_pref_inst_e] => :ifu_lsu_pref_inst_e
  port [:dec, :ifu_lsu_alt_space_e] => :ifu_lsu_alt_space_e
  port [:dec, :ifu_lsu_alt_space_d] => :ifu_lsu_alt_space_d
  port [:dec, :ifu_tlu_alt_space_d] => :ifu_tlu_alt_space_d
  port [:dec, :ifu_lsu_memref_d] => :ifu_lsu_memref_d
  port [:dec, :ifu_lsu_sign_ext_e] => :ifu_lsu_sign_ext_e
  port [:dec, :ifu_lsu_ldstub_e] => :ifu_lsu_ldstub_e
  port [:dec, :ifu_lsu_casa_e] => :ifu_lsu_casa_e
  port [:dec, :ifu_exu_casa_d] => :ifu_exu_casa_d
  port [:dec, :ifu_lsu_swap_e] => :ifu_lsu_swap_e
  port [:dec, :ifu_tlu_mb_inst_e] => :ifu_tlu_mb_inst_e
  port [:dec, :ifu_tlu_sir_inst_m] => :ifu_tlu_sir_inst_m
  port [:dec, :ifu_tlu_flsh_inst_e] => :ifu_tlu_flsh_inst_e
  port [:dec, :ifu_lsu_ldst_dbl_e] => :ifu_lsu_ldst_dbl_e
  port [:dec, :ifu_lsu_ldst_fp_e] => :ifu_lsu_ldst_fp_e
  port [:dec, :ifu_lsu_ldst_size_e] => :dec_ifu_lsu_ldst_size_e
  port [:dec, :ifu_ffu_fpop1_d] => :ifu_ffu_fpop1_d
  port [:dec, :ifu_ffu_visop_d] => :ifu_ffu_visop_d
  port [:dec, :ifu_ffu_fpop2_d] => :ifu_ffu_fpop2_d
  port [:dec, :ifu_ffu_fld_d] => :ifu_ffu_fld_d
  port [:dec, :ifu_ffu_fst_d] => :ifu_ffu_fst_d
  port [:dec, :ifu_ffu_ldst_size_d] => :ifu_ffu_ldst_size_d
  port [:dec, :ifu_ffu_ldfsr_d] => :ifu_ffu_ldfsr_d
  port [:dec, :ifu_ffu_ldxfsr_d] => :ifu_ffu_ldxfsr_d
  port [:dec, :ifu_ffu_stfsr_d] => :ifu_ffu_stfsr_d
  port [:dec, :ifu_ffu_quad_op_e] => :ifu_ffu_quad_op_e
  port [:dec, :dec_fcl_rdsr_sel_pc_d] => :dec_fcl_rdsr_sel_pc_d
  port [:dec, :dec_fcl_rdsr_sel_thr_d] => :dec_fcl_rdsr_sel_thr_d
  port [:dec, :dec_imd_call_inst_d] => :dec_imd_call_inst_d
  port [:dec, :dtu_fcl_flush_sonly_e] => :dtu_fcl_flush_sonly_e
  port [:dec, :dtu_fcl_illinst_e] => :dtu_fcl_illinst_e
  port [:dec, :dtu_fcl_fpdis_e] => :dtu_fcl_fpdis_e
  port [:dec, :dtu_fcl_privop_e] => :dtu_fcl_privop_e
  port [:dec, :dtu_fcl_imask_hit_e] => :dtu_fcl_imask_hit_e
  port [:dec, :dtu_fcl_br_inst_d] => :dtu_fcl_br_inst_d
  port [:dec, :dtu_fcl_sir_inst_e] => :dtu_fcl_sir_inst_e
  port [:dec, :dtu_ifq_kill_latest_d] => :dtu_ifq_kill_latest_d
  port [:dec, :dec_swl_wrt_tcr_w] => :dec_swl_wrt_tcr_w
  port [:dec, :dec_swl_wrtfprs_w] => :dec_swl_wrtfprs_w
  port [:dec, :dec_swl_ll_done_d] => :dec_swl_ll_done_d
  port [:dec, :dec_swl_br_done_d] => :dec_swl_br_done_d
  port [:dec, :dec_swl_rdsr_sel_thr_d] => :dec_swl_rdsr_sel_thr_d
  port [:dec, :dec_swl_ld_inst_d] => :dec_swl_ld_inst_d
  port [:dec, :dec_swl_sta_inst_e] => :dec_swl_sta_inst_e
  port [:dec, :dec_swl_std_inst_d] => :dec_swl_std_inst_d
  port [:dec, :dec_swl_st_inst_d] => :dec_swl_st_inst_d
  port [:dec, :dec_swl_fpop_d] => :dec_swl_fpop_d
  port [:dec, :dec_swl_allfp_d] => :dec_swl_allfp_d
  port [:dec, :dec_swl_frf_upper_d] => :dec_swl_frf_upper_d
  port [:dec, :dec_swl_frf_lower_d] => :dec_swl_frf_lower_d
  port [:dec, :dec_swl_div_inst_d] => :dec_swl_div_inst_d
  port [:dec, :dec_swl_mul_inst_d] => :dec_swl_mul_inst_d
  port [:dec, :wsr_fixed_inst_w] => :wsr_fixed_inst_w
  port [:dec, :ifu_exu_sethi_inst_d] => :ifu_exu_sethi_inst_d
  port [:dec, :dec_dcl_cctype_d] => :dec_dec_dcl_cctype_d
  port :rclk => [:dec, :rclk]
  port :se => [:dec, :se]
  port :si0 => [:dec, :si]
  port :dtu_inst_d => [:dec, :dtu_inst_d]
  port :erb_dtu_imask => [:dec, :erb_dtu_imask]
  port :swl_dec_ibe_e => [:dec, :swl_dec_ibe_e]
  port :dtu_inst_anull_e => [:dec, :dtu_inst_anull_e]
  port :lsu_ifu_ldsta_internal_e => [:dec, :lsu_ifu_ldsta_internal_e]
  port :fcl_dtu_tlzero_d => [:dec, :fcl_dtu_tlzero_d]
  port :fcl_dtu_privmode_d => [:dec, :fcl_dtu_privmode_d]
  port :fcl_dtu_hprivmode_d => [:dec, :fcl_dtu_hprivmode_d]
  port :fcl_dtu_inst_vld_d => [:dec, :fcl_dtu_inst_vld_d]
  port :fcl_dtu_ely_inst_vld_d => [:dec, :fcl_dtu_ely_inst_vld_d]
  port :fcl_dec_intr_vld_d => [:dec, :fcl_dec_intr_vld_d]
  port :fcl_dtu_inst_vld_e => [:dec, :fcl_dtu_inst_vld_e]
  port :fcl_dec_dslot_s => [:dec, :fcl_dec_dslot_s]
  port :swl_dec_mulbusy_e => [:dec, :swl_dec_mulbusy_e]
  port :swl_dec_fpbusy_e => [:dec, :swl_dec_fpbusy_e]
  port :swl_dec_divbusy_e => [:dec, :swl_dec_divbusy_e]
  port :swl_dec_fp_enable_d => [:dec, :swl_dec_fp_enable_d]

  instance :swl, SparcIfuSwl
  port [:swl, :swl_sscan_thrstate] => :swl_swl_sscan_thrstate
  port [:swl, :so] => :scan0_2
  port [:swl, :dtu_reset] => :dtu_reset
  port [:swl, :swl_dec_mulbusy_e] => :swl_dec_mulbusy_e
  port [:swl, :swl_dec_divbusy_e] => :swl_dec_divbusy_e
  port [:swl, :swl_dec_fpbusy_e] => :swl_dec_fpbusy_e
  port [:swl, :swl_dec_fp_enable_d] => :swl_dec_fp_enable_d
  port [:swl, :swl_dec_ibe_e] => :swl_dec_ibe_e
  port [:swl, :dtu_fcl_ntr_s] => :dtu_fcl_ntr_s
  port [:swl, :dtu_fcl_running_s] => :dtu_fcl_running_s
  port [:swl, :dtu_fcl_rollback_g] => :dtu_fcl_rollback_g
  port [:swl, :dtu_fcl_retract_d] => :dtu_fcl_retract_d
  port [:swl, :dtu_fcl_thr_active] => :swl_dtu_fcl_thr_active
  port [:swl, :dtu_fcl_nextthr_bf] => :swl_dtu_fcl_nextthr_bf
  port [:swl, :swl_dcl_thr_d] => :swl_swl_dcl_thr_d
  port [:swl, :swl_dcl_thr_w2] => :swl_swl_dcl_thr_w2
  port [:swl, :dtu_fdp_thrconf_e] => :swl_dtu_fdp_thrconf_e
  port :rclk => [:swl, :rclk]
  port :se => [:swl, :se]
  port :scan0_1 => [:swl, :si]
  port :gdbginit_l => [:swl, :gdbginit_l]
  port :arst_l => [:swl, :arst_l]
  port :grst_l => [:swl, :grst_l]
  port :ctu_sscan_tid => [:swl, :ctu_sscan_tid]
  port :ifq_dtu_thrrdy => [:swl, :ifq_dtu_thrrdy]
  port :ifq_dtu_pred_rdy => [:swl, :ifq_dtu_pred_rdy]
  port :ifu_tlu_inst_vld_w => [:swl, :ifu_tlu_inst_vld_w]
  port :ifu_tlu_ttype_vld_m => [:swl, :ifu_tlu_ttype_vld_m]
  port :fcl_dtu_hprivmode_d => [:swl, :fcl_dtu_hprivmode_d]
  port :fcl_dtu_hprivmode_w2 => [:swl, :fcl_dtu_hprivmode_w2]
  port :tlu_ifu_flush_pipe_w => [:swl, :tlu_ifu_flush_pipe_w]
  port :fcl_swl_flush_w => [:swl, :fcl_swl_flush_w]
  port :fcl_dtu_sync_intr_d => [:swl, :fcl_dtu_sync_intr_d]
  port :fcl_dtu_nuke_thr_w => [:swl, :fcl_dtu_nuke_thr_w]
  port :fcl_dtu_rst_thr_w => [:swl, :fcl_dtu_rst_thr_w]
  port :fcl_dtu_resum_thr_w => [:swl, :fcl_dtu_resum_thr_w]
  port :fcl_dtu_thr_f => [:swl, :fcl_dtu_thr_f]
  port :tlu_hpstate_ibe => [:swl, :tlu_hpstate_ibe]
  port :lsu_ifu_ldsta_internal_e => [:swl, :lsu_ifu_ldsta_internal_e]
  port :tlu_ifu_trappc_vld_w1 => [:swl, :tlu_ifu_trappc_vld_w1]
  port :dec_swl_ll_done_d => [:swl, :dec_swl_ll_done_d]
  port :dec_swl_br_done_d => [:swl, :dec_swl_br_done_d]
  port :dec_swl_rdsr_sel_thr_d => [:swl, :dec_swl_rdsr_sel_thr_d]
  port :dec_swl_std_inst_d => [:swl, :dec_swl_std_inst_d]
  port :dec_swl_sta_inst_e => [:swl, :dec_swl_sta_inst_e]
  port :wsr_fixed_inst_w => [:swl, :wsr_fixed_inst_w]
  port :dec_swl_ld_inst_d => [:swl, :dec_swl_ld_inst_d]
  port :dec_swl_mul_inst_d => [:swl, :dec_swl_mul_inst_d]
  port :dec_swl_div_inst_d => [:swl, :dec_swl_div_inst_d]
  port :dec_swl_fpop_d => [:swl, :dec_swl_fpop_d]
  port :dec_swl_allfp_d => [:swl, :dec_swl_allfp_d]
  port :dec_swl_frf_upper_d => [:swl, :dec_swl_frf_upper_d]
  port :dec_swl_frf_lower_d => [:swl, :dec_swl_frf_lower_d]
  port :dec_swl_wrtfprs_w => [:swl, :dec_swl_wrtfprs_w]
  port :dcl_swl_tcc_done_m => [:swl, :dcl_swl_tcc_done_m]
  port :exu_ifu_longop_done_g => [:swl, :exu_ifu_longop_done_g]
  port :exu_ifu_spill_e => [:swl, :exu_ifu_spill_e]
  port :lsu_ifu_ldst_cmplt => [:swl, :lsu_ifu_ldst_cmplt]
  port :lsu_ifu_dc_parity_error_w2 => [:swl, :lsu_ifu_dc_parity_error_w2]
  port :lsu_ifu_stbcnt0 => [:swl, :lsu_ifu_stbcnt0]
  port :lsu_ifu_stbcnt1 => [:swl, :lsu_ifu_stbcnt1]
  port :lsu_ifu_stbcnt2 => [:swl, :lsu_ifu_stbcnt2]
  port :lsu_ifu_stbcnt3 => [:swl, :lsu_ifu_stbcnt3]
  port :lsu_ifu_quad_asi_e => [:swl, :lsu_ifu_quad_asi_e]
  port :ffu_ifu_fpop_done_w2 => [:swl, :ffu_ifu_fpop_done_w2]
  port :ffu_ifu_tid_w2 => [:swl, :ffu_ifu_tid_w2]
  port :ffu_ifu_fst_ce_w => [:swl, :ffu_ifu_fst_ce_w]
  port :tlu_ifu_trap_tid_w1 => [:swl, :tlu_ifu_trap_tid_w1]
  port :tlu_ifu_pstate_pef => [:swl, :tlu_ifu_pstate_pef]
  port :lsu_ifu_ldst_miss_g => [:swl, :lsu_ifu_ldst_miss_g]
  port :fcl_swl_int_activate_i3 => [:swl, :fcl_swl_int_activate_i3]
  port :fcl_swl_flush_wake_w => [:swl, :fcl_swl_flush_wake_w]
  port :ifq_swl_stallreq => [:swl, :ifq_swl_stallreq]
  port :fcl_dtu_stall_bf => [:swl, :fcl_dtu_stall_bf]
  port :fcl_swl_swout_f => [:swl, :fcl_swl_swout_f]
  port :fcl_swl_swcvld_s => [:swl, :fcl_swl_swcvld_s]
  port :fdp_fcl_swc_s2 => [:swl, :fdp_fcl_swc_s2]
  port :fcl_ifq_icmiss_s1 => [:swl, :fcl_ifq_icmiss_s1]
  port :fcl_dtu_inst_vld_e => [:swl, :fcl_dtu_inst_vld_e]
  port :fcl_dtu_intr_vld_e => [:swl, :fcl_dtu_intr_vld_e]
  port :fcl_dtu_inst_vld_d => [:swl, :fcl_dtu_inst_vld_d]
  port :erb_dtu_ifeterr_d1 => [:swl, :erb_dtu_ifeterr_d1]
  port :dtu_inst_anull_e => [:swl, :dtu_inst_anull_e]
  port :const_cpuid => [:swl, :const_cpuid]
  port :exu_tlu_wsr_data_m => [:swl, :thr_config_in_m]
  port :dec_swl_wrt_tcr_w => [:swl, :dec_swl_wrt_tcr_w]
  port :dec_swl_st_inst_d => [:swl, :dec_swl_st_inst_d]
  port :swl_extra_longlat_compl => [:swl, :extra_longlat_compl]

  instance :dcl, SparcIfuDcl
  port [:dcl, :ifu_exu_kill_e] => :ifu_exu_kill_e
  port [:dcl, :ifu_exu_dontmv_regz0_e] => :ifu_exu_dontmv_regz0_e
  port [:dcl, :ifu_exu_dontmv_regz1_e] => :ifu_exu_dontmv_regz1_e
  port [:dcl, :ifu_exu_tcc_e] => :ifu_exu_tcc_e
  port [:dcl, :ifu_exu_dbrinst_d] => :ifu_exu_dbrinst_d
  port [:dcl, :ifu_ffu_mvcnd_m] => :ifu_ffu_mvcnd_m
  port [:dcl, :dcl_fcl_bcregz0_e] => :dcl_fcl_bcregz0_e
  port [:dcl, :dcl_fcl_bcregz1_e] => :dcl_fcl_bcregz1_e
  port [:dcl, :dtu_inst_anull_e] => :dtu_inst_anull_e
  port [:dcl, :dcl_swl_tcc_done_m] => :dcl_swl_tcc_done_m
  port [:dcl, :dcl_imd_immdata_sel_simm13_d_l] => :dcl_imd_immdata_sel_simm13_d_l
  port [:dcl, :dcl_imd_immdata_sel_movcc_d_l] => :dcl_imd_immdata_sel_movcc_d_l
  port [:dcl, :dcl_imd_immdata_sel_sethi_d_l] => :dcl_imd_immdata_sel_sethi_d_l
  port [:dcl, :dcl_imd_immdata_sel_movr_d_l] => :dcl_imd_immdata_sel_movr_d_l
  port [:dcl, :dcl_imd_broff_sel_call_d_l] => :dcl_imd_broff_sel_call_d_l
  port [:dcl, :dcl_imd_broff_sel_br_d_l] => :dcl_imd_broff_sel_br_d_l
  port [:dcl, :dcl_imd_broff_sel_bcc_d_l] => :dcl_imd_broff_sel_bcc_d_l
  port [:dcl, :dcl_imd_broff_sel_bpcc_d_l] => :dcl_imd_broff_sel_bpcc_d_l
  port [:dcl, :dcl_imd_immbr_sel_br_d] => :dcl_imd_immbr_sel_br_d
  port [:dcl, :so] => :scan0_3
  port :rclk => [:dcl, :rclk]
  port :se => [:dcl, :se]
  port :scan0_2 => [:dcl, :si]
  port :dtu_reset => [:dcl, :dtu_reset]
  port :exu_ifu_cc_d => [:dcl, :exu_ifu_cc_d]
  port :fcl_dcl_regz_e => [:dcl, :fcl_dcl_regz_e]
  port :exu_ifu_regn_e => [:dcl, :exu_ifu_regn_e]
  port :ffu_ifu_cc_w2 => [:dcl, :ffu_ifu_cc_w2]
  port :ffu_ifu_cc_vld_w2 => [:dcl, :ffu_ifu_cc_vld_w2]
  port :tlu_ifu_flush_pipe_w => [:dcl, :tlu_ifu_flush_pipe_w]
  port :swl_dcl_thr_d => [:dcl, :swl_dcl_thr_d]
  port :swl_dcl_thr_w2 => [:dcl, :swl_dcl_thr_w2]
  port :imd_dcl_brcond_d => [:dcl, :imd_dcl_brcond_d]
  port :imd_dcl_mvcond_d => [:dcl, :imd_dcl_mvcond_d]
  port :dcl_fdp_dcl_op_s => [:dcl, :fdp_dcl_op_s]
  port :dcl_fdp_dcl_op3_s => [:dcl, :fdp_dcl_op3_s]
  port :imd_dcl_abit_d => [:dcl, :imd_dcl_abit_d]
  port :dec_dcl_cctype_d => [:dcl, :dec_dcl_cctype_d]
  port :dcl_dtu_dcl_opf2_d => [:dcl, :dtu_dcl_opf2_d]
  port :fcl_dtu_inst_vld_e => [:dcl, :fcl_dtu_inst_vld_e]
  port :fcl_dtu_intr_vld_e => [:dcl, :fcl_dtu_intr_vld_e]
  port :ifu_tlu_flush_w => [:dcl, :ifu_tlu_flush_w]

  instance :imd, SparcIfuImd
  port [:imd, :ifu_exu_imm_data_d] => :imd_ifu_exu_imm_data_d
  port [:imd, :dtu_inst_d] => :imd_dtu_inst_d
  port [:imd, :ifu_exu_rd_d] => :imd_ifu_exu_rd_d
  port [:imd, :ifu_lsu_rd_e] => :imd_ifu_lsu_rd_e
  port [:imd, :ifu_lsu_imm_asi_d] => :imd_ifu_lsu_imm_asi_d
  port [:imd, :ifu_tlu_imm_asi_d] => :imd_ifu_tlu_imm_asi_d
  port [:imd, :ifu_lsu_imm_asi_vld_d] => :ifu_lsu_imm_asi_vld_d
  port [:imd, :ifu_tlu_sraddr_d] => :imd_ifu_tlu_sraddr_d
  port [:imd, :ifu_tlu_sraddr_d_v2] => :imd_ifu_tlu_sraddr_d_v2
  port [:imd, :imd_dcl_brcond_d] => :imd_imd_dcl_brcond_d
  port [:imd, :imd_dcl_mvcond_d] => :imd_imd_dcl_mvcond_d
  port [:imd, :imd_dcl_abit_d] => :imd_dcl_abit_d
  port [:imd, :so] => :scan0_4
  port [:imd, :ifu_ffu_frs1_d] => :imd_ifu_ffu_frs1_d
  port [:imd, :ifu_ffu_frs2_d] => :imd_ifu_ffu_frs2_d
  port [:imd, :ifu_ffu_frd_d] => :imd_ifu_ffu_frd_d
  port [:imd, :ifu_ffu_fpopcode_d] => :imd_ifu_ffu_fpopcode_d
  port [:imd, :ifu_ffu_fcc_num_d] => :imd_ifu_ffu_fcc_num_d
  port :rclk => [:imd, :rclk]
  port :se => [:imd, :se]
  port :scan0_3 => [:imd, :si]
  port :fdp_dtu_inst_s => [:imd, :fdp_dtu_inst_s]
  port :fcl_imd_oddwin_d => [:imd, :fcl_imd_oddwin_d]
  port :dcl_imd_immdata_sel_simm13_d_l => [:imd, :dcl_imd_immdata_sel_simm13_d_l]
  port :dcl_imd_immdata_sel_movcc_d_l => [:imd, :dcl_imd_immdata_sel_movcc_d_l]
  port :dcl_imd_immdata_sel_sethi_d_l => [:imd, :dcl_imd_immdata_sel_sethi_d_l]
  port :dcl_imd_immdata_sel_movr_d_l => [:imd, :dcl_imd_immdata_sel_movr_d_l]
  port :dcl_imd_broff_sel_call_d_l => [:imd, :dcl_imd_broff_sel_call_d_l]
  port :dcl_imd_broff_sel_br_d_l => [:imd, :dcl_imd_broff_sel_br_d_l]
  port :dcl_imd_broff_sel_bcc_d_l => [:imd, :dcl_imd_broff_sel_bcc_d_l]
  port :dcl_imd_broff_sel_bpcc_d_l => [:imd, :dcl_imd_broff_sel_bpcc_d_l]
  port :dcl_imd_immbr_sel_br_d => [:imd, :dcl_imd_immbr_sel_br_d]
  port :dec_imd_call_inst_d => [:imd, :dcl_imd_call_inst_d]

  instance :fdp, SparcIfuFdp
  port [:fdp, :retire_pc] => :retire_pc
  port [:fdp, :so] => :scan0_5
  port [:fdp, :fdp_itlb_ctxt_bf] => :fdp_fdp_itlb_ctxt_bf
  port [:fdp, :fdp_icd_vaddr_bf] => :fdp_fdp_icd_vaddr_bf
  port [:fdp, :fdp_icv_index_bf] => :fdp_fdp_icv_index_bf
  port [:fdp, :fdp_erb_pc_f] => :fdp_fdp_erb_pc_f
  port [:fdp, :fdp_dtu_inst_s] => :fdp_fdp_dtu_inst_s
  port [:fdp, :ifu_exu_pc_d] => :fdp_ifu_exu_pc_d
  port [:fdp, :ifu_exu_rs1_s] => :fdp_ifu_exu_rs1_s
  port [:fdp, :ifu_exu_rs2_s] => :fdp_ifu_exu_rs2_s
  port [:fdp, :ifu_exu_rs3_s] => :fdp_ifu_exu_rs3_s
  port [:fdp, :ifu_tlu_pc_m] => :fdp_ifu_tlu_pc_m
  port [:fdp, :ifu_tlu_npc_m] => :fdp_ifu_tlu_npc_m
  port [:fdp, :ifu_tlu_pc_oor_e] => :ifu_tlu_pc_oor_e
  port [:fdp, :ifu_exu_pcver_e] => :fdp_ifu_exu_pcver_e
  port [:fdp, :fdp_fcl_swc_s2] => :fdp_fcl_swc_s2
  port [:fdp, :fdp_fcl_pc_oor_vec_f] => :fdp_fdp_fcl_pc_oor_vec_f
  port [:fdp, :fdp_fcl_pc_oor_e] => :fdp_fcl_pc_oor_e
  port [:fdp, :fdp_fcl_op_s] => :fdp_fdp_fcl_op_s
  port [:fdp, :fdp_fcl_op3_s] => :fdp_fdp_fcl_op3_s
  port [:fdp, :fdp_fcl_ibit_s] => :fdp_fcl_ibit_s
  port :rclk => [:fdp, :rclk]
  port :se => [:fdp, :se]
  port :scan0_4 => [:fdp, :si]
  port :const_maskid => [:fdp, :const_maskid]
  port :lsu_t0_pctxt_state => [:fdp, :lsu_t0_pctxt_state]
  port :lsu_t1_pctxt_state => [:fdp, :lsu_t1_pctxt_state]
  port :lsu_t2_pctxt_state => [:fdp, :lsu_t2_pctxt_state]
  port :lsu_t3_pctxt_state => [:fdp, :lsu_t3_pctxt_state]
  port :exu_ifu_brpc_e => [:fdp, :exu_ifu_brpc_e]
  port :tlu_ifu_trappc_w2 => [:fdp, :tlu_ifu_trappc_w2]
  port :tlu_ifu_trapnpc_w2 => [:fdp, :tlu_ifu_trapnpc_w2]
  port :tlu_itlb_dmp_nctxt_g => [:fdp, :tlu_itlb_dmp_nctxt_g]
  port :tlu_itlb_dmp_actxt_g => [:fdp, :tlu_itlb_dmp_actxt_g]
  port :fdp_tlu_itlb_tte_tag_w2 => [:fdp, :tlu_itlb_tte_tag_w2]
  port :dtu_fdp_thrconf_e => [:fdp, :dtu_fdp_thrconf_e]
  port :fdp_icd_fdp_fetdata_s1 => [:fdp, :icd_fdp_fetdata_s1]
  port :fdp_icd_fdp_topdata_s1 => [:fdp, :icd_fdp_topdata_s1]
  port :ifq_fdp_fill_inst => [:fdp, :ifq_fdp_fill_inst]
  port :fcl_fdp_oddwin_s => [:fdp, :fcl_fdp_oddwin_s]
  port :fcl_fdp_pcoor_vec_f => [:fdp, :fcl_fdp_pcoor_vec_f]
  port :fcl_fdp_pcoor_f => [:fdp, :fcl_fdp_pcoor_f]
  port :fcl_fdp_mask32b_f => [:fdp, :fcl_fdp_mask32b_f]
  port :ifu_exu_addr_mask_d => [:fdp, :fcl_fdp_addr_mask_d]
  port :fcl_fdp_tctxt_sel_prim => [:fdp, :fcl_fdp_tctxt_sel_prim]
  port :fcl_fdp_usenir_sel_nir_s1 => [:fdp, :fcl_fdp_usenir_sel_nir_s1]
  port :fcl_fdp_rbinst_sel_inste_s => [:fdp, :fcl_fdp_rbinst_sel_inste_s]
  port :fcl_fdp_thrtnpc_sel_tnpc_l => [:fdp, :fcl_fdp_thrtnpc_sel_tnpc_l]
  port :fcl_fdp_thrtnpc_sel_npcw_l => [:fdp, :fcl_fdp_thrtnpc_sel_npcw_l]
  port :fcl_fdp_thrtnpc_sel_pcf_l => [:fdp, :fcl_fdp_thrtnpc_sel_pcf_l]
  port :fcl_fdp_thrtnpc_sel_old_l => [:fdp, :fcl_fdp_thrtnpc_sel_old_l]
  port :fcl_fdp_thr_s1_l => [:fdp, :fcl_fdp_thr_s1_l]
  port :fcl_fdp_next_thr_bf_l => [:fdp, :fcl_fdp_next_thr_bf_l]
  port :fcl_fdp_next_ctxt_bf_l => [:fdp, :fcl_fdp_next_ctxt_bf_l]
  port :fcl_fdp_thr_s2_l => [:fdp, :fcl_fdp_thr_s2_l]
  port :fcl_fdp_nirthr_s1_l => [:fdp, :fcl_fdp_nirthr_s1_l]
  port :fcl_fdp_tpcbf_sel_pcp4_bf_l => [:fdp, :fcl_fdp_tpcbf_sel_pcp4_bf_l]
  port :fcl_fdp_tpcbf_sel_brpc_bf_l => [:fdp, :fcl_fdp_tpcbf_sel_brpc_bf_l]
  port :fcl_fdp_tpcbf_sel_trap_bf_l => [:fdp, :fcl_fdp_tpcbf_sel_trap_bf_l]
  port :fcl_fdp_tpcbf_sel_old_bf_l => [:fdp, :fcl_fdp_tpcbf_sel_old_bf_l]
  port :fcl_fdp_pcbf_sel_swpc_bf_l => [:fdp, :fcl_fdp_pcbf_sel_swpc_bf_l]
  port :fcl_fdp_pcbf_sel_nosw_bf_l => [:fdp, :fcl_fdp_pcbf_sel_nosw_bf_l]
  port :fcl_fdp_pcbf_sel_br_bf_l => [:fdp, :fcl_fdp_pcbf_sel_br_bf_l]
  port :fcl_fdp_trrbpc_sel_trap_bf_l => [:fdp, :fcl_fdp_trrbpc_sel_trap_bf_l]
  port :fcl_fdp_trrbpc_sel_rb_bf_l => [:fdp, :fcl_fdp_trrbpc_sel_rb_bf_l]
  port :fcl_fdp_trrbpc_sel_err_bf_l => [:fdp, :fcl_fdp_trrbpc_sel_err_bf_l]
  port :fcl_fdp_trrbpc_sel_pcs_bf_l => [:fdp, :fcl_fdp_trrbpc_sel_pcs_bf_l]
  port :fcl_fdp_noswpc_sel_tnpc_l_bf => [:fdp, :fcl_fdp_noswpc_sel_tnpc_l_bf]
  port :fcl_fdp_noswpc_sel_old_l_bf => [:fdp, :fcl_fdp_noswpc_sel_old_l_bf]
  port :fcl_fdp_noswpc_sel_inc_l_bf => [:fdp, :fcl_fdp_noswpc_sel_inc_l_bf]
  port :fcl_fdp_nextpcs_sel_pce_f_l => [:fdp, :fcl_fdp_nextpcs_sel_pce_f_l]
  port :fcl_fdp_nextpcs_sel_pcd_f_l => [:fdp, :fcl_fdp_nextpcs_sel_pcd_f_l]
  port :fcl_fdp_nextpcs_sel_pcs_f_l => [:fdp, :fcl_fdp_nextpcs_sel_pcs_f_l]
  port :fcl_fdp_nextpcs_sel_pcf_f_l => [:fdp, :fcl_fdp_nextpcs_sel_pcf_f_l]
  port :fcl_fdp_rdsr_sel_pc_e_l => [:fdp, :fcl_fdp_rdsr_sel_pc_e_l]
  port :fcl_fdp_rdsr_sel_ver_e_l => [:fdp, :fcl_fdp_rdsr_sel_ver_e_l]
  port :fcl_fdp_rdsr_sel_thr_e_l => [:fdp, :fcl_fdp_rdsr_sel_thr_e_l]
  port :fcl_fdp_inst_sel_curr_s_l => [:fdp, :fcl_fdp_inst_sel_curr_s_l]
  port :fcl_fdp_inst_sel_switch_s_l => [:fdp, :fcl_fdp_inst_sel_switch_s_l]
  port :fcl_fdp_inst_sel_nir_s_l => [:fdp, :fcl_fdp_inst_sel_nir_s_l]
  port :fcl_fdp_inst_sel_nop_s_l => [:fdp, :fcl_fdp_inst_sel_nop_s_l]
  port :fcl_fdp_tinst_sel_curr_s_l => [:fdp, :fcl_fdp_tinst_sel_curr_s_l]
  port :fcl_fdp_tinst_sel_rb_s_l => [:fdp, :fcl_fdp_tinst_sel_rb_s_l]
  port :fcl_fdp_tinst_sel_old_s_l => [:fdp, :fcl_fdp_tinst_sel_old_s_l]
  port :fcl_fdp_tinst_sel_ifq_s_l => [:fdp, :fcl_fdp_tinst_sel_ifq_s_l]
  port :fcl_fdp_dmpthr_l => [:fdp, :fcl_fdp_dmpthr_l]
  port :fcl_fdp_ctxt_sel_dmp_bf_l => [:fdp, :fcl_fdp_ctxt_sel_dmp_bf_l]
  port :fcl_fdp_ctxt_sel_sw_bf_l => [:fdp, :fcl_fdp_ctxt_sel_sw_bf_l]
  port :fcl_fdp_ctxt_sel_curr_bf_l => [:fdp, :fcl_fdp_ctxt_sel_curr_bf_l]

  instance :fcl, SparcIfuFcl
  port [:fcl, :retire_valid] => :retire_valid
  port [:fcl, :retire_strand] => :retire_strand
  port [:fcl, :fcl_icd_rdreq_bf] => :fcl_icd_rdreq_bf
  port [:fcl, :fcl_icv_rdreq_bf] => :fcl_icv_rdreq_bf
  port [:fcl, :fcl_icd_wrreq_bf] => :fcl_icd_wrreq_bf
  port [:fcl, :fcl_ict_wrreq_bf] => :fcl_ict_wrreq_bf
  port [:fcl, :fcl_icv_wrreq_bf] => :fcl_icv_wrreq_bf
  port [:fcl, :fcl_icd_index_sel_ifq_bf] => :fcl_icd_index_sel_ifq_bf
  port [:fcl, :fcl_ifq_grant_bf] => :fcl_ifq_grant_bf
  port [:fcl, :fcl_ifq_icmiss_s1] => :fcl_ifq_icmiss_s1
  port [:fcl, :fcl_ifq_rdreq_s1] => :fcl_ifq_rdreq_s1
  port [:fcl, :fcl_ifq_icache_en_s_l] => :fcl_ifq_icache_en_s_l
  port [:fcl, :fcl_ifq_thr_s1] => :fcl_fcl_ifq_thr_s1
  port [:fcl, :fcl_ifq_canthr] => :fcl_fcl_ifq_canthr
  port [:fcl, :fcl_itlb_cam_vld_bf] => :fcl_itlb_cam_vld_bf
  port [:fcl, :fcl_itlb_cam_bypass_bf] => :fcl_itlb_cam_bypass_bf
  port [:fcl, :fcl_itlb_addr_mask_l] => :fcl_itlb_addr_mask_l
  port [:fcl, :fcl_itlb_cam_real_bf] => :fcl_itlb_cam_real_bf
  port [:fcl, :fcl_itlb_cam_pid_bf] => :fcl_fcl_itlb_cam_pid_bf
  port [:fcl, :fcl_itlb_wr_vld_bf] => :fcl_itlb_wr_vld_bf
  port [:fcl, :fcl_itlb_dmp_vld_bf] => :fcl_itlb_dmp_vld_bf
  port [:fcl, :fcl_itlb_dmp_all_bf] => :fcl_itlb_dmp_all_bf
  port [:fcl, :fcl_itlb_tag_rd_vld_bf] => :fcl_itlb_tag_rd_vld_bf
  port [:fcl, :fcl_itlb_invall_f_l] => :fcl_itlb_invall_f_l
  port [:fcl, :fcl_itlb_data_rd_vld_bf] => :fcl_itlb_data_rd_vld_bf
  port [:fcl, :fcl_erb_ievld_s1] => :fcl_erb_ievld_s1
  port [:fcl, :fcl_erb_tevld_s1] => :fcl_erb_tevld_s1
  port [:fcl, :fcl_erb_immuevld_s1] => :fcl_erb_immuevld_s1
  port [:fcl, :ifu_lsu_thrid_s] => :fcl_ifu_lsu_thrid_s
  port [:fcl, :fcl_erb_asi_tid_f] => :fcl_fcl_erb_asi_tid_f
  port [:fcl, :fcl_erb_clear_iferr] => :fcl_fcl_erb_clear_iferr
  port [:fcl, :fcl_erb_itlbrd_vld_s] => :fcl_erb_itlbrd_vld_s
  port [:fcl, :fcl_erb_itlbrd_data_s] => :fcl_erb_itlbrd_data_s
  port [:fcl, :fcl_dec_dslot_s] => :fcl_dec_dslot_s
  port [:fcl, :fcl_dtu_inst_vld_e] => :fcl_dtu_inst_vld_e
  port [:fcl, :fcl_dtu_intr_vld_e] => :fcl_dtu_intr_vld_e
  port [:fcl, :fcl_dtu_inst_vld_d] => :fcl_dtu_inst_vld_d
  port [:fcl, :fcl_dtu_ely_inst_vld_d] => :fcl_dtu_ely_inst_vld_d
  port [:fcl, :fcl_dec_intr_vld_d] => :fcl_dec_intr_vld_d
  port [:fcl, :fcl_erb_inst_issue_d] => :fcl_erb_inst_issue_d
  port [:fcl, :fcl_erb_inst_vld_d1] => :fcl_erb_inst_vld_d1
  port [:fcl, :ifu_tlu_inst_vld_m] => :ifu_tlu_inst_vld_m
  port [:fcl, :ifu_exu_inst_vld_e] => :ifu_exu_inst_vld_e
  port [:fcl, :ifu_exu_inst_vld_w] => :ifu_exu_inst_vld_w
  port [:fcl, :ifu_spu_inst_vld_w] => :ifu_spu_inst_vld_w
  port [:fcl, :ifu_tlu_inst_vld_w] => :ifu_tlu_inst_vld_w
  port [:fcl, :ifu_tlu_flush_w] => :ifu_tlu_flush_w
  port [:fcl, :ifu_tlu_flush_m] => :ifu_tlu_flush_m
  port [:fcl, :fcl_swl_int_activate_i3] => :fcl_fcl_swl_int_activate_i3
  port [:fcl, :fcl_swl_flush_wake_w] => :fcl_swl_flush_wake_w
  port [:fcl, :fcl_swl_flush_w] => :fcl_swl_flush_w
  port [:fcl, :fcl_dcl_regz_e] => :fcl_dcl_regz_e
  port [:fcl, :ifu_tlu_thrid_e] => :fcl_ifu_tlu_thrid_e
  port [:fcl, :ifu_tlu_thrid_d] => :fcl_ifu_tlu_thrid_d
  port [:fcl, :ifu_tlu_immu_miss_m] => :ifu_tlu_immu_miss_m
  port [:fcl, :ifu_tlu_priv_violtn_m] => :ifu_tlu_priv_violtn_m
  port [:fcl, :ifu_tlu_icmiss_e] => :ifu_tlu_icmiss_e
  port [:fcl, :ifu_tlu_ttype_vld_m] => :ifu_tlu_ttype_vld_m
  port [:fcl, :ifu_exu_ttype_vld_m] => :ifu_exu_ttype_vld_m
  port [:fcl, :ifu_mmu_trap_m] => :ifu_mmu_trap_m
  port [:fcl, :ifu_tlu_trap_m] => :ifu_tlu_trap_m
  port [:fcl, :ifu_tlu_ttype_m] => :fcl_ifu_tlu_ttype_m
  port [:fcl, :ifu_tlu_hwint_m] => :ifu_tlu_hwint_m
  port [:fcl, :ifu_tlu_sftint_m] => :ifu_tlu_sftint_m
  port [:fcl, :ifu_tlu_rstint_m] => :ifu_tlu_rstint_m
  port [:fcl, :fcl_dtu_rst_thr_w] => :fcl_dtu_rst_thr_w
  port [:fcl, :fcl_dtu_resum_thr_w] => :fcl_dtu_resum_thr_w
  port [:fcl, :ifu_tlu_itlb_done] => :ifu_tlu_itlb_done
  port [:fcl, :ifu_spu_trap_ack] => :ifu_spu_trap_ack
  port [:fcl, :ifu_exu_tid_s2] => :fcl_ifu_exu_tid_s2
  port [:fcl, :ifu_exu_ren1_s] => :ifu_exu_ren1_s
  port [:fcl, :ifu_exu_ren2_s] => :ifu_exu_ren2_s
  port [:fcl, :ifu_exu_ren3_s] => :ifu_exu_ren3_s
  port [:fcl, :ifu_exu_disable_ce_e] => :ifu_exu_disable_ce_e
  port [:fcl, :fcl_dtu_sync_intr_d] => :fcl_dtu_sync_intr_d
  port [:fcl, :fcl_dtu_tlzero_d] => :fcl_dtu_tlzero_d
  port [:fcl, :fcl_dtu_privmode_d] => :fcl_dtu_privmode_d
  port [:fcl, :fcl_dtu_hprivmode_d] => :fcl_dtu_hprivmode_d
  port [:fcl, :fcl_dtu_hprivmode_w2] => :fcl_dtu_hprivmode_w2
  port [:fcl, :fcl_dtu_nuke_thr_w] => :fcl_dtu_nuke_thr_w
  port [:fcl, :fcl_swl_swout_f] => :fcl_swl_swout_f
  port [:fcl, :fcl_dtu_stall_bf] => :fcl_dtu_stall_bf
  port [:fcl, :fcl_swl_swcvld_s] => :fcl_swl_swcvld_s
  port [:fcl, :fcl_dtu_thr_f] => :fcl_fcl_dtu_thr_f
  port [:fcl, :fcl_imd_oddwin_d] => :fcl_imd_oddwin_d
  port [:fcl, :fcl_fdp_oddwin_s] => :fcl_fdp_oddwin_s
  port [:fcl, :fcl_fdp_pcoor_vec_f] => :fcl_fcl_fdp_pcoor_vec_f
  port [:fcl, :fcl_fdp_pcoor_f] => :fcl_fdp_pcoor_f
  port [:fcl, :fcl_fdp_mask32b_f] => :fcl_fdp_mask32b_f
  port [:fcl, :fcl_fdp_addr_mask_d] => :ifu_exu_addr_mask_d
  port [:fcl, :fcl_fdp_tctxt_sel_prim] => :fcl_fcl_fdp_tctxt_sel_prim
  port [:fcl, :fcl_fdp_usenir_sel_nir_s1] => :fcl_fdp_usenir_sel_nir_s1
  port [:fcl, :fcl_fdp_rbinst_sel_inste_s] => :fcl_fcl_fdp_rbinst_sel_inste_s
  port [:fcl, :fcl_fdp_thrtnpc_sel_tnpc_l] => :fcl_fcl_fdp_thrtnpc_sel_tnpc_l
  port [:fcl, :fcl_fdp_thrtnpc_sel_npcw_l] => :fcl_fcl_fdp_thrtnpc_sel_npcw_l
  port [:fcl, :fcl_fdp_thrtnpc_sel_pcf_l] => :fcl_fcl_fdp_thrtnpc_sel_pcf_l
  port [:fcl, :fcl_fdp_thrtnpc_sel_old_l] => :fcl_fcl_fdp_thrtnpc_sel_old_l
  port [:fcl, :fcl_fdp_thr_s1_l] => :fcl_fcl_fdp_thr_s1_l
  port [:fcl, :fcl_fdp_next_thr_bf_l] => :fcl_fcl_fdp_next_thr_bf_l
  port [:fcl, :fcl_fdp_next_ctxt_bf_l] => :fcl_fcl_fdp_next_ctxt_bf_l
  port [:fcl, :fcl_fdp_nirthr_s1_l] => :fcl_fcl_fdp_nirthr_s1_l
  port [:fcl, :fcl_fdp_thr_s2_l] => :fcl_fcl_fdp_thr_s2_l
  port [:fcl, :fcl_fdp_tpcbf_sel_pcp4_bf_l] => :fcl_fcl_fdp_tpcbf_sel_pcp4_bf_l
  port [:fcl, :fcl_fdp_tpcbf_sel_brpc_bf_l] => :fcl_fcl_fdp_tpcbf_sel_brpc_bf_l
  port [:fcl, :fcl_fdp_tpcbf_sel_trap_bf_l] => :fcl_fcl_fdp_tpcbf_sel_trap_bf_l
  port [:fcl, :fcl_fdp_tpcbf_sel_old_bf_l] => :fcl_fcl_fdp_tpcbf_sel_old_bf_l
  port [:fcl, :fcl_fdp_pcbf_sel_nosw_bf_l] => :fcl_fdp_pcbf_sel_nosw_bf_l
  port [:fcl, :fcl_fdp_pcbf_sel_swpc_bf_l] => :fcl_fdp_pcbf_sel_swpc_bf_l
  port [:fcl, :fcl_fdp_pcbf_sel_br_bf_l] => :fcl_fdp_pcbf_sel_br_bf_l
  port [:fcl, :fcl_fdp_trrbpc_sel_trap_bf_l] => :fcl_fcl_fdp_trrbpc_sel_trap_bf_l
  port [:fcl, :fcl_fdp_trrbpc_sel_rb_bf_l] => :fcl_fcl_fdp_trrbpc_sel_rb_bf_l
  port [:fcl, :fcl_fdp_trrbpc_sel_err_bf_l] => :fcl_fcl_fdp_trrbpc_sel_err_bf_l
  port [:fcl, :fcl_fdp_trrbpc_sel_pcs_bf_l] => :fcl_fcl_fdp_trrbpc_sel_pcs_bf_l
  port [:fcl, :fcl_fdp_noswpc_sel_tnpc_l_bf] => :fcl_fdp_noswpc_sel_tnpc_l_bf
  port [:fcl, :fcl_fdp_noswpc_sel_old_l_bf] => :fcl_fdp_noswpc_sel_old_l_bf
  port [:fcl, :fcl_fdp_noswpc_sel_inc_l_bf] => :fcl_fdp_noswpc_sel_inc_l_bf
  port [:fcl, :fcl_fdp_nextpcs_sel_pce_f_l] => :fcl_fcl_fdp_nextpcs_sel_pce_f_l
  port [:fcl, :fcl_fdp_nextpcs_sel_pcd_f_l] => :fcl_fcl_fdp_nextpcs_sel_pcd_f_l
  port [:fcl, :fcl_fdp_nextpcs_sel_pcs_f_l] => :fcl_fcl_fdp_nextpcs_sel_pcs_f_l
  port [:fcl, :fcl_fdp_nextpcs_sel_pcf_f_l] => :fcl_fcl_fdp_nextpcs_sel_pcf_f_l
  port [:fcl, :fcl_fdp_inst_sel_curr_s_l] => :fcl_fdp_inst_sel_curr_s_l
  port [:fcl, :fcl_fdp_inst_sel_switch_s_l] => :fcl_fdp_inst_sel_switch_s_l
  port [:fcl, :fcl_fdp_inst_sel_nir_s_l] => :fcl_fdp_inst_sel_nir_s_l
  port [:fcl, :fcl_fdp_inst_sel_nop_s_l] => :fcl_fdp_inst_sel_nop_s_l
  port [:fcl, :fcl_fdp_tinst_sel_curr_s_l] => :fcl_fcl_fdp_tinst_sel_curr_s_l
  port [:fcl, :fcl_fdp_tinst_sel_rb_s_l] => :fcl_fcl_fdp_tinst_sel_rb_s_l
  port [:fcl, :fcl_fdp_tinst_sel_old_s_l] => :fcl_fcl_fdp_tinst_sel_old_s_l
  port [:fcl, :fcl_fdp_tinst_sel_ifq_s_l] => :fcl_fcl_fdp_tinst_sel_ifq_s_l
  port [:fcl, :fcl_fdp_dmpthr_l] => :fcl_fcl_fdp_dmpthr_l
  port [:fcl, :fcl_fdp_ctxt_sel_dmp_bf_l] => :fcl_fdp_ctxt_sel_dmp_bf_l
  port [:fcl, :fcl_fdp_ctxt_sel_sw_bf_l] => :fcl_fdp_ctxt_sel_sw_bf_l
  port [:fcl, :fcl_fdp_ctxt_sel_curr_bf_l] => :fcl_fdp_ctxt_sel_curr_bf_l
  port [:fcl, :fcl_fdp_rdsr_sel_pc_e_l] => :fcl_fdp_rdsr_sel_pc_e_l
  port [:fcl, :fcl_fdp_rdsr_sel_thr_e_l] => :fcl_fdp_rdsr_sel_thr_e_l
  port [:fcl, :fcl_fdp_rdsr_sel_ver_e_l] => :fcl_fdp_rdsr_sel_ver_e_l
  port [:fcl, :so] => :short_scan1_1
  port :rclk => [:fcl, :rclk]
  port :grst_l => [:fcl, :grst_l]
  port :arst_l => [:fcl, :arst_l]
  port :se => [:fcl, :se]
  port :sehold => [:fcl, :sehold]
  port :short_si1 => [:fcl, :si]
  port :mux_drive_disable => [:fcl, :rst_tri_en]
  port :tlu_ifu_flush_pipe_w => [:fcl, :tlu_ifu_flush_pipe_w]
  port :exu_ifu_va_oor_m => [:fcl, :exu_ifu_va_oor_m]
  port :exu_ifu_oddwin_s => [:fcl, :exu_ifu_oddwin_s]
  port :spu_ifu_ttype_tid_w2 => [:fcl, :spu_ifu_ttype_tid_w2]
  port :spu_ifu_ttype_vld_w2 => [:fcl, :spu_ifu_ttype_vld_w2]
  port :spu_ifu_ttype_w2 => [:fcl, :spu_ifu_ttype_w2]
  port :erb_fcl_spu_uetrap => [:fcl, :erb_fcl_spu_uetrap]
  port :exu_ifu_regz_e => [:fcl, :exu_ifu_regz_e]
  port :dcl_fcl_bcregz0_e => [:fcl, :dcl_fcl_bcregz0_e]
  port :dcl_fcl_bcregz1_e => [:fcl, :dcl_fcl_bcregz1_e]
  port :dtu_fcl_rollback_g => [:fcl, :dtu_fcl_rollback_g]
  port :dtu_fcl_retract_d => [:fcl, :dtu_fcl_retract_d]
  port :dtu_fcl_br_inst_d => [:fcl, :dtu_fcl_br_inst_d]
  port :dtu_fcl_sir_inst_e => [:fcl, :dtu_fcl_sir_inst_e]
  port :dtu_fcl_privop_e => [:fcl, :dtu_fcl_privop_e]
  port :dtu_fcl_fpdis_e => [:fcl, :dtu_fcl_fpdis_e]
  port :dtu_fcl_imask_hit_e => [:fcl, :dtu_fcl_imask_hit_e]
  port :dtu_fcl_illinst_e => [:fcl, :dtu_fcl_illinst_e]
  port :dtu_fcl_thr_active => [:fcl, :dtu_fcl_thr_active]
  port :dec_fcl_rdsr_sel_pc_d => [:fcl, :dec_fcl_rdsr_sel_pc_d]
  port :dec_fcl_rdsr_sel_thr_d => [:fcl, :dec_fcl_rdsr_sel_thr_d]
  port :ifq_fcl_wrreq_bf => [:fcl, :ifq_fcl_wrreq_bf]
  port :ifq_fcl_icd_wrreq_bf => [:fcl, :ifq_fcl_icd_wrreq_bf]
  port :ifq_fcl_ictv_wrreq_bf => [:fcl, :ifq_fcl_ictv_wrreq_bf]
  port :ifq_fcl_rdreq_bf => [:fcl, :ifq_fcl_rdreq_bf]
  port :ifq_fcl_asi_tid_bf => [:fcl, :ifq_fcl_asi_tid_bf]
  port :ifq_fcl_asird_bf => [:fcl, :ifq_fcl_asird_bf]
  port :ifq_fcl_invreq_bf => [:fcl, :ifq_fcl_invreq_bf]
  port :erb_fcl_itlb_ce_d1 => [:fcl, :erb_fcl_itlb_ce_d1]
  port :erb_dtu_ifeterr_d1 => [:fcl, :erb_dtu_ifeterr_d1]
  port :erb_fcl_ifet_uevec_d1 => [:fcl, :erb_fcl_ifet_uevec_d1]
  port :erb_fcl_ue_trapvec => [:fcl, :erb_fcl_ue_trapvec]
  port :erb_fcl_ce_trapvec => [:fcl, :erb_fcl_ce_trapvec]
  port :dtu_fcl_nextthr_bf => [:fcl, :dtu_fcl_nextthr_bf]
  port :dtu_fcl_ntr_s => [:fcl, :dtu_fcl_ntr_s]
  port :dtu_fcl_running_s => [:fcl, :dtu_fcl_running_s]
  port :dtu_fcl_flush_sonly_e => [:fcl, :dtu_fcl_flush_sonly_e]
  port :fdp_fcl_swc_s2 => [:fcl, :fdp_fcl_swc_s2]
  port :fcl_fdp_fcl_va2_bf => [:fcl, :fdp_fcl_va2_bf]
  port :itlb_fcl_tlbmiss_f_l => [:fcl, :itlb_fcl_tlbmiss_f_l]
  port :fcl_itlb_fcl_priv_s1 => [:fcl, :itlb_fcl_priv_s1]
  port :fcl_itlb_fcl_cp_s1 => [:fcl, :itlb_fcl_cp_s1]
  port :itlb_fcl_imiss_s_l => [:fcl, :itlb_fcl_imiss_s_l]
  port :fdp_fcl_pc_oor_vec_f => [:fcl, :fdp_fcl_pc_oor_vec_f]
  port :fdp_fcl_pc_oor_e => [:fcl, :fdp_fcl_pc_oor_e]
  port :fdp_fcl_op_s => [:fcl, :fdp_fcl_op_s]
  port :fdp_fcl_op3_s => [:fcl, :fdp_fcl_op3_s]
  port :fdp_fcl_ibit_s => [:fcl, :fdp_fcl_ibit_s]
  port :lsu_ifu_stallreq => [:fcl, :lsu_ifu_stallreq]
  port :ffu_ifu_stallreq => [:fcl, :ffu_ifu_stallreq]
  port :ifq_fcl_stallreq => [:fcl, :ifq_fcl_stallreq]
  port :dtu_inst_anull_e => [:fcl, :dtu_inst_anull_e]
  port :ifq_fcl_fill_thr => [:fcl, :ifq_fcl_fill_thr]
  port :ifq_fcl_flush_sonly_e => [:fcl, :ifq_fcl_flush_sonly_e]
  port :tlu_ifu_trap_tid_w1 => [:fcl, :tlu_ifu_trap_tid_w1]
  port :tlu_ifu_trappc_vld_w1 => [:fcl, :tlu_ifu_trappc_vld_w1]
  port :tlu_ifu_trapnpc_vld_w1 => [:fcl, :tlu_ifu_trapnpc_vld_w1]
  port :tlu_lsu_pstate_priv => [:fcl, :tlu_lsu_pstate_priv]
  port :tlu_lsu_pstate_am => [:fcl, :tlu_lsu_pstate_am]
  port :tlu_hpstate_priv => [:fcl, :tlu_hpstate_priv]
  port :tlu_lsu_redmode => [:fcl, :tlu_lsu_redmode]
  port :tlu_hpstate_enb => [:fcl, :tlu_hpstate_enb]
  port :lsu_ifu_addr_real_l => [:fcl, :lsu_ifu_addr_real_l]
  port :lsu_pid_state0 => [:fcl, :lsu_pid_state0]
  port :lsu_pid_state1 => [:fcl, :lsu_pid_state1]
  port :lsu_pid_state2 => [:fcl, :lsu_pid_state2]
  port :lsu_pid_state3 => [:fcl, :lsu_pid_state3]
  port :lsu_ifu_icache_en => [:fcl, :lsu_ifu_icache_en]
  port :lsu_ifu_dc_parity_error_w2 => [:fcl, :lsu_ifu_dc_parity_error_w2]
  port :lsu_ifu_t0_tlz => [:fcl, :lsu_ifu_t0_tlz]
  port :lsu_ifu_t1_tlz => [:fcl, :lsu_ifu_t1_tlz]
  port :lsu_ifu_t2_tlz => [:fcl, :lsu_ifu_t2_tlz]
  port :lsu_ifu_t3_tlz => [:fcl, :lsu_ifu_t3_tlz]
  port :tlu_ifu_hwint_i3 => [:fcl, :tlu_ifu_hwint_i3]
  port :tlu_ifu_pstate_ie => [:fcl, :tlu_ifu_pstate_ie]
  port :tlu_ifu_sftint_vld => [:fcl, :tlu_ifu_sftint_vld]
  port :tlu_ifu_hintp_vld => [:fcl, :tlu_ifu_hintp_vld]
  port :tlu_ifu_rerr_vld => [:fcl, :tlu_ifu_rerr_vld]
  port :tlu_ifu_rstthr_i2 => [:fcl, :tlu_ifu_rstthr_i2]
  port :tlu_ifu_rstint_i2 => [:fcl, :tlu_ifu_rstint_i2]
  port :tlu_ifu_resumint_i2 => [:fcl, :tlu_ifu_resumint_i2]
  port :tlu_ifu_nukeint_i2 => [:fcl, :tlu_ifu_nukeint_i2]
  port :tlu_itlb_wr_vld_g => [:fcl, :tlu_itlb_wr_vld_g]
  port :tlu_itlb_dmp_vld_g => [:fcl, :tlu_itlb_dmp_vld_g]
  port :tlu_itlb_dmp_all_g => [:fcl, :tlu_itlb_dmp_all_g]
  port :tlu_itlb_data_rd_g => [:fcl, :tlu_itlb_data_rd_g]
  port :tlu_itlb_tag_rd_g => [:fcl, :tlu_itlb_tag_rd_g]
  port :tlu_itlb_invalidate_all_g => [:fcl, :tlu_itlb_invalidate_all_g]
  port :fcl_tlu_fcl_dmp_pid_bf => [:fcl, :tlu_fcl_dmp_pid_bf]
  port :fcl_tlu_fcl_dmp_real_bf => [:fcl, :tlu_fcl_dmp_real_bf]
  port :tlu_idtlb_dmp_thrid_g => [:fcl, :tlu_idtlb_dmp_thrid_g]
  port :exu_ifu_ecc_ce_m => [:fcl, :exu_ifu_ecc_ce_m]
  port :ffu_ifu_fst_ce_w => [:fcl, :ffu_ifu_fst_ce_w]

  instance :itlb, BwRTlb
  port [:itlb, :tlb_rd_tte_tag] => :itlb_tlb_rd_tte_tag
  port [:itlb, :tlb_rd_tte_data] => :itlb_tlb_rd_tte_data
  port [:itlb, :tlb_pgnum] => :itlb_tlb_pgnum
  port [:itlb, :tlb_cam_hit] => :itlb_fcl_tlbmiss_f_l
  port [:itlb, :cache_way_hit] => :itlb_cache_way_hit
  port [:itlb, :cache_hit] => :itlb_fcl_imiss_s_l
  port [:itlb, :so] => :short_scan0_1
  port :fcl_itlb_cam_vld_bf => [:itlb, :tlb_cam_vld]
  port :itlb_tlb_cam_key => [:itlb, :tlb_cam_key]
  port :fcl_itlb_cam_pid_bf => [:itlb, :tlb_cam_pid]
  port :tlu_idtlb_dmp_key_g => [:itlb, :tlb_demap_key]
  port :fcl_itlb_addr_mask_l => [:itlb, :tlb_addr_mask_l]
  port :fdp_itlb_ctxt_bf => [:itlb, :tlb_ctxt]
  port :fcl_itlb_wr_vld_bf => [:itlb, :tlb_wr_vld]
  port :tlu_itlb_tte_tag_w2 => [:itlb, :tlb_wr_tte_tag]
  port :tlu_itlb_tte_data_w2 => [:itlb, :tlb_wr_tte_data]
  port :fcl_itlb_tag_rd_vld_bf => [:itlb, :tlb_rd_tag_vld]
  port :fcl_itlb_data_rd_vld_bf => [:itlb, :tlb_rd_data_vld]
  port :tlu_itlb_rw_index_g => [:itlb, :tlb_rw_index]
  port :tlu_itlb_rw_index_vld_g => [:itlb, :tlb_rw_index_vld]
  port :fcl_itlb_dmp_vld_bf => [:itlb, :tlb_demap]
  port :tlu_itlb_dmp_actxt_g => [:itlb, :tlb_demap_auto]
  port :fcl_itlb_dmp_all_bf => [:itlb, :tlb_demap_all]
  port :itlb_cache_ptag_w0 => [:itlb, :cache_ptag_w0]
  port :itlb_cache_ptag_w1 => [:itlb, :cache_ptag_w1]
  port :itlb_cache_ptag_w2 => [:itlb, :cache_ptag_w2]
  port :itlb_cache_ptag_w3 => [:itlb, :cache_ptag_w3]
  port :icv_itlb_valid_f => [:itlb, :cache_set_vld]
  port :itlb_tlb_bypass_va => [:itlb, :tlb_bypass_va]
  port :fcl_itlb_cam_bypass_bf => [:itlb, :tlb_bypass]
  port :se => [:itlb, :se]
  port :short_si0 => [:itlb, :si]
  port :sehold => [:itlb, :hold]
  port :lsu_idtlb_mrgn => [:itlb, :adj]
  port :arst_l => [:itlb, :arst_l]
  port :fcl_itlb_invall_f_l => [:itlb, :rst_soft_l]
  port :rclk => [:itlb, :rclk]
  port :mem_write_disable => [:itlb, :rst_tri_en]

  instance :wseldp, SparcIfuWseldp
  port [:wseldp, :wsel_fdp_fetdata_s1] => :wseldp_wsel_fdp_fetdata_s1
  port [:wseldp, :wsel_fdp_topdata_s1] => :wseldp_wsel_fdp_topdata_s1
  port [:wseldp, :wsel_mbist_icache_data] => :wseldp_wsel_mbist_icache_data
  port [:wseldp, :so] => :scan0_6
  port :rclk => [:wseldp, :rclk]
  port :se => [:wseldp, :se]
  port :scan0_5 => [:wseldp, :si]
  port :icd_wsel_fetdata_s1 => [:wseldp, :icd_wsel_fetdata_s1]
  port :icd_wsel_topdata_s1 => [:wseldp, :icd_wsel_topdata_s1]
  port :itlb_wsel_waysel_s1 => [:wseldp, :itlb_wsel_waysel_s1]
  port :ifq_erb_asiway_f => [:wseldp, :ifq_erb_asiway_f]

  instance :icdhdr, CmpSramRedhdr
  port [:icdhdr, :fuse_ary_wren] => :fuse_icd_wren
  port [:icdhdr, :fuse_ary_rid] => :icdhdr_fuse_ary_rid
  port [:icdhdr, :fuse_ary_repair_value] => :icdhdr_fuse_ary_repair_value
  port [:icdhdr, :fuse_ary_repair_en] => :icdhdr_fuse_ary_repair_en
  port [:icdhdr, :spc_efc_xfuse_data] => :spc_efc_ifuse_data
  port [:icdhdr, :scanout] => :scan0_7
  port :rclk => [:icdhdr, :rclk]
  port :se => [:icdhdr, :se]
  port :scan0_6 => [:icdhdr, :scanin]
  port :arst_l => [:icdhdr, :arst_l]
  port :testmode_l => [:icdhdr, :testmode_l]
  port :efc_spc_fuse_clk1 => [:icdhdr, :efc_spc_fuse_clk1]
  port :efc_spc_fuse_clk2 => [:icdhdr, :efc_spc_fuse_clk2]
  port :efc_spc_ifuse_data => [:icdhdr, :efc_spc_xfuse_data]
  port :efc_spc_ifuse_ashift => [:icdhdr, :efc_spc_xfuse_ashift]
  port :efc_spc_ifuse_dshift => [:icdhdr, :efc_spc_xfuse_dshift]
  port :icd_fuse_repair_value => [:icdhdr, :ary_fuse_repair_value]
  port :icd_fuse_repair_en => [:icdhdr, :ary_fuse_repair_en]

  instance :icd, BwRIcd
  port [:icd, :icd_wsel_fetdata_s1] => :icd_icd_wsel_fetdata_s1
  port [:icd, :icd_wsel_topdata_s1] => :icd_icd_wsel_topdata_s1
  port [:icd, :icd_fuse_repair_value] => :icd_icd_fuse_repair_value
  port [:icd, :icd_fuse_repair_en] => :icd_icd_fuse_repair_en
  port [:icd, :so] => :scan0_8
  port :rclk => [:icd, :rclk]
  port :se => [:icd, :se]
  port :scan0_7 => [:icd, :si]
  port :arst_l => [:icd, :reset_l]
  port :sehold => [:icd, :sehold]
  port :icd_fdp_icd_index_bf => [:icd, :fdp_icd_index_bf]
  port :ifq_icd_index_bf => [:icd, :ifq_icd_index_bf]
  port :fcl_icd_index_sel_ifq_bf => [:icd, :fcl_icd_index_sel_ifq_bf]
  port :ifq_icd_wrway_bf => [:icd, :ifq_icd_wrway_bf]
  port :ifq_icd_worden_bf => [:icd, :ifq_icd_worden_bf]
  port :ifq_icd_wrdata_i2 => [:icd, :ifq_icd_wrdata_i2]
  port :fcl_icd_rdreq_bf => [:icd, :fcl_icd_rdreq_bf]
  port :fcl_icd_wrreq_bf => [:icd, :fcl_icd_wrreq_bf]
  port :mbist_icache_wdata => [:icd, :bist_ic_data]
  port :mem_write_disable => [:icd, :rst_tri_en]
  port :ifq_icd_data_sel_old_i2 => [:icd, :ifq_icd_data_sel_old_i2]
  port :ifq_icd_data_sel_fill_i2 => [:icd, :ifq_icd_data_sel_fill_i2]
  port :ifq_icd_data_sel_bist_i2 => [:icd, :ifq_icd_data_sel_bist_i2]
  port :fuse_icd_wren => [:icd, :fuse_icd_wren]
  port :icd_fuse_icd_rid => [:icd, :fuse_icd_rid]
  port :fuse_icd_repair_value => [:icd, :fuse_icd_repair_value]
  port :fuse_icd_repair_en => [:icd, :fuse_icd_repair_en]
  port :efc_spc_fuse_clk1 => [:icd, :efc_spc_fuse_clk1]

  instance :ict, BwRIdct
  port [:ict, :rdtag_w0_y] => :ict_rdtag_w0_y
  port [:ict, :rdtag_w1_y] => :ict_rdtag_w1_y
  port [:ict, :rdtag_w2_y] => :ict_rdtag_w2_y
  port [:ict, :rdtag_w3_y] => :ict_rdtag_w3_y
  port [:ict, :so] => :short_scan0_2
  port :rclk => [:ict, :rclk]
  port :se => [:ict, :se]
  port :short_scan0_1 => [:ict, :si]
  port :arst_l => [:ict, :reset_l]
  port :sehold => [:ict, :sehold]
  port :mem_write_disable => [:ict, :rst_tri_en]
  port :ict_index0_x => [:ict, :index0_x]
  port :ict_index1_x => [:ict, :index1_x]
  port :fcl_icd_index_sel_ifq_bf => [:ict, :index_sel_x]
  port :ifq_ict_dec_wrway_bf => [:ict, :dec_wrway_x]
  port :fcl_icd_rdreq_bf => [:ict, :rdreq_x]
  port :fcl_ict_wrreq_bf => [:ict, :wrreq_x]
  port :ict_wrtag_w0_y => [:ict, :wrtag_w0_y]
  port :ict_wrtag_w1_y => [:ict, :wrtag_w1_y]
  port :ict_wrtag_w2_y => [:ict, :wrtag_w2_y]
  port :ict_wrtag_w3_y => [:ict, :wrtag_w3_y]
  port :lsu_ictag_mrgn => [:ict, :adj]

  instance :icv, BwRRf16x32
  port [:icv, :dout] => :icv_dout
  port [:icv, :so] => :short_so0
  port :rclk => [:icv, :rclk]
  port :se => [:icv, :se]
  port :short_scan0_2 => [:icv, :si]
  port :arst_l => [:icv, :reset_l]
  port :sehold => [:icv, :sehold]
  port :mem_write_disable => [:icv, :rst_tri_en]
  port :ifq_icv_wrindex_bf => [:icv, :rd_adr1]
  port :fdp_icv_index_bf => [:icv, :rd_adr2]
  port :fcl_ifq_grant_bf => [:icv, :rd_adr1_sel]
  port :fcl_icv_rdreq_bf => [:icv, :rd_en]
  port :icv_wr_adr => [:icv, :wr_adr]
  port :fcl_icv_wrreq_bf => [:icv, :wr_en]
  port :ifq_icv_wren_bf => [:icv, :bit_wen]
  port :ifq_icv_wrdata_bf => [:icv, :din]

  instance :ifqdp, SparcIfuIfqdp
  port [:ifqdp, :observe_imiss_paddr_s] => :observe_imiss_paddr_s
  port [:ifqdp, :so] => :short_so1
  port [:ifqdp, :ifu_lsu_pcxpkt_e] => :ifqdp_ifu_lsu_pcxpkt_e
  port [:ifqdp, :ifq_fdp_fill_inst] => :ifqdp_ifq_fdp_fill_inst
  port [:ifqdp, :ifq_erb_asidata_i2] => :ifqdp_ifq_erb_asidata_i2
  port [:ifqdp, :ifd_inv_ifqop_i2] => :ifqdp_ifd_inv_ifqop_i2
  port [:ifqdp, :ifq_icd_index_bf] => :ifqdp_ifq_icd_index_bf
  port [:ifqdp, :ifq_icd_wrdata_i2] => :ifqdp_ifq_icd_wrdata_i2
  port [:ifqdp, :ifq_ict_wrtag_f] => :ifqdp_ifq_ict_wrtag_f
  port [:ifqdp, :ifq_erb_wrindex_f] => :ifqdp_ifq_erb_wrindex_f
  port [:ifqdp, :ifq_icd_wrway_bf] => :ifqdp_ifq_icd_wrway_bf
  port [:ifqdp, :ifd_ifc_milhit_s] => :ifqdp_ifd_ifc_milhit_s
  port [:ifqdp, :ifd_ifc_instoffset0] => :ifqdp_ifd_ifc_instoffset0
  port [:ifqdp, :ifd_ifc_instoffset1] => :ifqdp_ifd_ifc_instoffset1
  port [:ifqdp, :ifd_ifc_instoffset2] => :ifqdp_ifd_ifc_instoffset2
  port [:ifqdp, :ifd_ifc_instoffset3] => :ifqdp_ifd_ifc_instoffset3
  port [:ifqdp, :ifd_ifc_cpxthr_nxt] => :ifqdp_ifd_ifc_cpxthr_nxt
  port [:ifqdp, :ifd_ifc_cpxreq_nxt] => :ifqdp_ifd_ifc_cpxreq_nxt
  port [:ifqdp, :ifd_ifc_cpxreq_i1] => :ifqdp_ifd_ifc_cpxreq_i1
  port [:ifqdp, :ifd_ifc_destid0] => :ifqdp_ifd_ifc_destid0
  port [:ifqdp, :ifd_ifc_destid1] => :ifqdp_ifd_ifc_destid1
  port [:ifqdp, :ifd_ifc_destid2] => :ifqdp_ifd_ifc_destid2
  port [:ifqdp, :ifd_ifc_destid3] => :ifqdp_ifd_ifc_destid3
  port [:ifqdp, :ifd_ifc_newdestid_s] => :ifqdp_ifd_ifc_newdestid_s
  port [:ifqdp, :ifd_ifc_pcxline_d] => :ifqdp_ifd_ifc_pcxline_d
  port [:ifqdp, :ifd_ifc_asi_vachklo_i2] => :ifd_ifc_asi_vachklo_i2
  port [:ifqdp, :ifd_ifc_cpxvld_i2] => :ifd_ifc_cpxvld_i2
  port [:ifqdp, :ifd_ifc_asiaddr_i2] => :ifqdp_ifd_ifc_asiaddr_i2
  port [:ifqdp, :ifd_ifc_iobpkt_i2] => :ifd_ifc_iobpkt_i2
  port [:ifqdp, :ifd_ifc_fwd2ic_i2] => :ifd_ifc_fwd2ic_i2
  port [:ifqdp, :ifd_ifc_4bpkt_i2] => :ifd_ifc_4bpkt_i2
  port [:ifqdp, :ifd_ifc_cpxnc_i2] => :ifd_ifc_cpxnc_i2
  port [:ifqdp, :ifd_ifc_cpxce_i2] => :ifd_ifc_cpxce_i2
  port [:ifqdp, :ifd_ifc_cpxue_i2] => :ifd_ifc_cpxue_i2
  port [:ifqdp, :ifd_ifc_cpxms_i2] => :ifd_ifc_cpxms_i2
  port [:ifqdp, :ifd_ifc_miladdr4_i2] => :ifqdp_ifd_ifc_miladdr4_i2
  port [:ifqdp, :ifd_inv_wrway_i2] => :ifqdp_ifd_inv_wrway_i2
  port :rclk => [:ifqdp, :rclk]
  port :se => [:ifqdp, :se]
  port :short_scan1_1 => [:ifqdp, :si]
  port :lsu_ifu_cpxpkt_i1 => [:ifqdp, :lsu_ifu_cpxpkt_i1]
  port :lsu_ifu_asi_addr => [:ifqdp, :lsu_ifu_asi_addr]
  port :lsu_ifu_stxa_data => [:ifqdp, :lsu_ifu_stxa_data]
  port :itlb_ifq_paddr_s => [:ifqdp, :itlb_ifq_paddr_s]
  port :ifqdp_fdp_ifq_paddr_f => [:ifqdp, :fdp_ifq_paddr_f]
  port :ifc_ifd_reqvalid_e => [:ifqdp, :ifc_ifd_reqvalid_e]
  port :ifc_ifd_filladdr4_i2 => [:ifqdp, :ifc_ifd_filladdr4_i2]
  port :ifc_ifd_repway_s => [:ifqdp, :ifc_ifd_repway_s]
  port :ifc_ifd_uncached_e => [:ifqdp, :ifc_ifd_uncached_e]
  port :ifc_ifd_thrid_e => [:ifqdp, :ifc_ifd_thrid_e]
  port :ifc_ifd_pcxline_adj_d => [:ifqdp, :ifc_ifd_pcxline_adj_d]
  port :ifc_ifd_errinv_e => [:ifqdp, :ifc_ifd_errinv_e]
  port :ifc_ifd_ldmil_sel_new => [:ifqdp, :ifc_ifd_ldmil_sel_new]
  port :ifc_ifd_ld_inq_i1 => [:ifqdp, :ifc_ifd_ld_inq_i1]
  port :ifc_ifd_idx_sel_fwd_i2 => [:ifqdp, :ifc_ifd_idx_sel_fwd_i2]
  port :ifc_ifd_milreq_sel_d_l => [:ifqdp, :ifc_ifd_milreq_sel_d_l]
  port :ifc_ifd_milfill_sel_i2_l => [:ifqdp, :ifc_ifd_milfill_sel_i2_l]
  port :ifc_ifd_finst_sel_l => [:ifqdp, :ifc_ifd_finst_sel_l]
  port :ifc_ifd_ifqbyp_sel_fwd_l => [:ifqdp, :ifc_ifd_ifqbyp_sel_fwd_l]
  port :ifc_ifd_ifqbyp_sel_inq_l => [:ifqdp, :ifc_ifd_ifqbyp_sel_inq_l]
  port :ifc_ifd_ifqbyp_sel_asi_l => [:ifqdp, :ifc_ifd_ifqbyp_sel_asi_l]
  port :ifc_ifd_ifqbyp_sel_lsu_l => [:ifqdp, :ifc_ifd_ifqbyp_sel_lsu_l]
  port :ifc_ifd_ifqbyp_en_l => [:ifqdp, :ifc_ifd_ifqbyp_en_l]
  port :ifc_ifd_addr_sel_bist_i2_l => [:ifqdp, :ifc_ifd_addr_sel_bist_i2_l]
  port :ifc_ifd_addr_sel_asi_i2_l => [:ifqdp, :ifc_ifd_addr_sel_asi_i2_l]
  port :ifc_ifd_addr_sel_old_i2_l => [:ifqdp, :ifc_ifd_addr_sel_old_i2_l]
  port :ifc_ifd_addr_sel_fill_i2_l => [:ifqdp, :ifc_ifd_addr_sel_fill_i2_l]
  port :mbist_icache_way => [:ifqdp, :mbist_icache_way]
  port :mbist_icache_word => [:ifqdp, :mbist_icache_word]
  port :mbist_icache_index => [:ifqdp, :mbist_icache_index]

  instance :ifqctl, SparcIfuIfqctl
  port [:ifqctl, :ifu_lsu_inv_clear] => :ifu_lsu_inv_clear
  port [:ifqctl, :ifu_lsu_ibuf_busy] => :ifu_lsu_ibuf_busy
  port [:ifqctl, :ifu_lsu_asi_ack] => :ifu_lsu_asi_ack
  port [:ifqctl, :ifu_lsu_ldxa_illgl_va_w2] => :ifu_lsu_ldxa_illgl_va_w2
  port [:ifqctl, :ifu_lsu_fwd_wr_ack] => :ifu_lsu_fwd_wr_ack
  port [:ifqctl, :ifu_lsu_pcxreq_d] => :ifu_lsu_pcxreq_d
  port [:ifqctl, :ifu_lsu_destid_s] => :ifqctl_ifu_lsu_destid_s
  port [:ifqctl, :ifu_tlu_l2imiss] => :ifqctl_ifu_tlu_l2imiss
  port [:ifqctl, :ifq_fcl_stallreq] => :ifq_fcl_stallreq
  port [:ifqctl, :ifq_swl_stallreq] => :ifq_swl_stallreq
  port [:ifqctl, :ifq_fcl_flush_sonly_e] => :ifq_fcl_flush_sonly_e
  port [:ifqctl, :ifq_fcl_wrreq_bf] => :ifq_fcl_wrreq_bf
  port [:ifqctl, :ifq_fcl_rdreq_bf] => :ifq_fcl_rdreq_bf
  port [:ifqctl, :ifq_fcl_icd_wrreq_bf] => :ifq_fcl_icd_wrreq_bf
  port [:ifqctl, :ifq_fcl_ictv_wrreq_bf] => :ifq_fcl_ictv_wrreq_bf
  port [:ifqctl, :ifq_erb_fwdrd_bf] => :ifq_erb_fwdrd_bf
  port [:ifqctl, :ifq_erb_rdtag_f] => :ifq_erb_rdtag_f
  port [:ifqctl, :ifq_erb_rdinst_f] => :ifq_erb_rdinst_f
  port [:ifqctl, :ifq_erb_asi_erren_i2] => :ifq_erb_asi_erren_i2
  port [:ifqctl, :ifq_erb_asi_errstat_i2] => :ifq_erb_asi_errstat_i2
  port [:ifqctl, :ifq_erb_asi_errinj_i2] => :ifq_erb_asi_errinj_i2
  port [:ifqctl, :ifq_erb_asi_erraddr_i2] => :ifq_erb_asi_erraddr_i2
  port [:ifqctl, :ifq_erb_asi_imask_i2] => :ifq_erb_asi_imask_i2
  port [:ifqctl, :ifq_erb_asiwr_i2] => :ifq_erb_asiwr_i2
  port [:ifqctl, :ifq_fcl_asird_bf] => :ifq_fcl_asird_bf
  port [:ifqctl, :ifq_fcl_asi_tid_bf] => :ifqctl_ifq_fcl_asi_tid_bf
  port [:ifqctl, :ifq_erb_ue_rep] => :ifq_erb_ue_rep
  port [:ifqctl, :ifq_erb_ce_rep] => :ifq_erb_ce_rep
  port [:ifqctl, :ifq_erb_l2_ue] => :ifq_erb_l2_ue
  port [:ifqctl, :ifq_erb_io_ue] => :ifq_erb_io_ue
  port [:ifqctl, :ifq_erb_ifet_ce] => :ifq_erb_ifet_ce
  port [:ifqctl, :ifq_erb_l2err_tid] => :ifqctl_ifq_erb_l2err_tid
  port [:ifqctl, :ifq_icv_wrdata_bf] => :ifq_icv_wrdata_bf
  port [:ifqctl, :ifq_icd_worden_bf] => :ifqctl_ifq_icd_worden_bf
  port [:ifqctl, :ifq_fcl_fill_thr] => :ifqctl_ifq_fcl_fill_thr
  port [:ifqctl, :ifq_dtu_thrrdy] => :ifqctl_ifq_dtu_thrrdy
  port [:ifqctl, :ifq_dtu_pred_rdy] => :ifqctl_ifq_dtu_pred_rdy
  port [:ifqctl, :ifc_ifd_filladdr4_i2] => :ifc_ifd_filladdr4_i2
  port [:ifqctl, :ifc_ifd_reqvalid_e] => :ifc_ifd_reqvalid_e
  port [:ifqctl, :ifc_ifd_idx_sel_fwd_i2] => :ifc_ifd_idx_sel_fwd_i2
  port [:ifqctl, :ifc_ifd_errinv_e] => :ifc_ifd_errinv_e
  port [:ifqctl, :ifc_ifd_uncached_e] => :ifc_ifd_uncached_e
  port [:ifqctl, :ifc_ifd_thrid_e] => :ifqctl_ifc_ifd_thrid_e
  port [:ifqctl, :ifc_ifd_pcxline_adj_d] => :ifqctl_ifc_ifd_pcxline_adj_d
  port [:ifqctl, :ifc_inv_asireq_i2] => :ifc_inv_asireq_i2
  port [:ifqctl, :ifc_ifd_repway_s] => :ifqctl_ifc_ifd_repway_s
  port [:ifqctl, :ifq_sscan_data] => :ifqctl_ifq_sscan_data
  port [:ifqctl, :ifc_ifd_milfill_sel_i2_l] => :ifqctl_ifc_ifd_milfill_sel_i2_l
  port [:ifqctl, :ifc_ifd_finst_sel_l] => :ifqctl_ifc_ifd_finst_sel_l
  port [:ifqctl, :ifc_ifd_milreq_sel_d_l] => :ifqctl_ifc_ifd_milreq_sel_d_l
  port [:ifqctl, :ifc_ifd_ifqbyp_sel_fwd_l] => :ifc_ifd_ifqbyp_sel_fwd_l
  port [:ifqctl, :ifc_ifd_ifqbyp_sel_inq_l] => :ifc_ifd_ifqbyp_sel_inq_l
  port [:ifqctl, :ifc_ifd_ifqbyp_sel_asi_l] => :ifc_ifd_ifqbyp_sel_asi_l
  port [:ifqctl, :ifc_ifd_ifqbyp_sel_lsu_l] => :ifc_ifd_ifqbyp_sel_lsu_l
  port [:ifqctl, :ifc_ifd_ifqbyp_en_l] => :ifc_ifd_ifqbyp_en_l
  port [:ifqctl, :ifc_ifd_addr_sel_bist_i2_l] => :ifc_ifd_addr_sel_bist_i2_l
  port [:ifqctl, :ifc_ifd_addr_sel_asi_i2_l] => :ifc_ifd_addr_sel_asi_i2_l
  port [:ifqctl, :ifc_ifd_addr_sel_old_i2_l] => :ifc_ifd_addr_sel_old_i2_l
  port [:ifqctl, :ifc_ifd_addr_sel_fill_i2_l] => :ifc_ifd_addr_sel_fill_i2_l
  port [:ifqctl, :ifq_icd_data_sel_bist_i2] => :ifq_icd_data_sel_bist_i2
  port [:ifqctl, :ifq_icd_data_sel_fill_i2] => :ifq_icd_data_sel_fill_i2
  port [:ifqctl, :ifq_icd_data_sel_old_i2] => :ifq_icd_data_sel_old_i2
  port [:ifqctl, :ifc_ifd_ldmil_sel_new] => :ifqctl_ifc_ifd_ldmil_sel_new
  port [:ifqctl, :ifc_ifd_ld_inq_i1] => :ifc_ifd_ld_inq_i1
  port [:ifqctl, :ifc_inv_ifqadv_i2] => :ifc_inv_ifqadv_i2
  port [:ifqctl, :so] => :scan0_9
  port :ifqctl_lsu_ifu_cpxpkt_wayvld_i1 => [:ifqctl, :lsu_ifu_cpxpkt_wayvld_i1]
  port :ifd_ifc_milhit_s => [:ifqctl, :ifd_ifc_milhit_s]
  port :ifd_ifc_instoffset0 => [:ifqctl, :ifd_ifc_instoffset0]
  port :ifd_ifc_instoffset1 => [:ifqctl, :ifd_ifc_instoffset1]
  port :ifd_ifc_instoffset2 => [:ifqctl, :ifd_ifc_instoffset2]
  port :ifd_ifc_instoffset3 => [:ifqctl, :ifd_ifc_instoffset3]
  port :ifqctl_ifd_ifc_cpxvalid_i1 => [:ifqctl, :ifd_ifc_cpxvalid_i1]
  port :ifd_ifc_cpxreq_i1 => [:ifqctl, :ifd_ifc_cpxreq_i1]
  port :ifd_ifc_cpxreq_nxt => [:ifqctl, :ifd_ifc_cpxreq_nxt]
  port :ifd_ifc_cpxthr_nxt => [:ifqctl, :ifd_ifc_cpxthr_nxt]
  port :ifd_ifc_cpxvld_i2 => [:ifqctl, :ifd_ifc_cpxvld_i2]
  port :ifd_ifc_iobpkt_i2 => [:ifqctl, :ifd_ifc_iobpkt_i2]
  port :ifd_ifc_4bpkt_i2 => [:ifqctl, :ifd_ifc_4bpkt_i2]
  port :ifd_ifc_cpxnc_i2 => [:ifqctl, :ifd_ifc_cpxnc_i2]
  port :ifd_ifc_fwd2ic_i2 => [:ifqctl, :ifd_ifc_fwd2ic_i2]
  port :ifd_ifc_cpxce_i2 => [:ifqctl, :ifd_ifc_cpxce_i2]
  port :ifd_ifc_cpxue_i2 => [:ifqctl, :ifd_ifc_cpxue_i2]
  port :ifd_ifc_cpxms_i2 => [:ifqctl, :ifd_ifc_cpxms_i2]
  port :ifd_ifc_miladdr4_i2 => [:ifqctl, :ifd_ifc_miladdr4_i2]
  port :ifd_ifc_asiaddr_i2 => [:ifqctl, :ifd_ifc_asiaddr_i2]
  port :ifd_ifc_asi_vachklo_i2 => [:ifqctl, :ifd_ifc_asi_vachklo_i2]
  port :ifd_ifc_destid0 => [:ifqctl, :ifd_ifc_destid0]
  port :ifd_ifc_destid1 => [:ifqctl, :ifd_ifc_destid1]
  port :ifd_ifc_destid2 => [:ifqctl, :ifd_ifc_destid2]
  port :ifd_ifc_destid3 => [:ifqctl, :ifd_ifc_destid3]
  port :ifd_ifc_newdestid_s => [:ifqctl, :ifd_ifc_newdestid_s]
  port :ifd_ifc_pcxline_d => [:ifqctl, :ifd_ifc_pcxline_d]
  port :inv_ifc_inv_pending => [:ifqctl, :inv_ifc_inv_pending]
  port :fcl_ifq_icmiss_s1 => [:ifqctl, :fcl_ifq_icmiss_s1]
  port :fcl_ifq_rdreq_s1 => [:ifqctl, :fcl_ifq_rdreq_s1]
  port :fcl_ifq_thr_s1 => [:ifqctl, :fcl_ifq_thr_s1]
  port :fcl_ifq_canthr => [:ifqctl, :fcl_ifq_canthr]
  port :fcl_ifq_grant_bf => [:ifqctl, :fcl_ifq_grant_bf]
  port :dtu_ifq_kill_latest_d => [:ifqctl, :dtu_ifq_kill_latest_d]
  port :erb_ifq_ifeterr_d1 => [:ifqctl, :erb_ifq_ifeterr_d1]
  port :erb_ifq_itlberr_s1 => [:ifqctl, :erb_ifq_itlberr_s1]
  port :lsu_ifu_pcxpkt_ack_d => [:ifqctl, :lsu_ifu_pcxpkt_ack_d]
  port :lsu_ifu_direct_map_l1 => [:ifqctl, :lsu_ifu_direct_map_l1]
  port :lsu_ifu_asi_vld => [:ifqctl, :lsu_ifu_asi_vld]
  port :lsu_ifu_asi_state => [:ifqctl, :lsu_ifu_asi_state]
  port :lsu_ifu_asi_load => [:ifqctl, :lsu_ifu_asi_load]
  port :lsu_ifu_asi_thrid => [:ifqctl, :lsu_ifu_asi_thrid]
  port :fcl_ifq_icache_en_s_l => [:ifqctl, :fcl_ifq_icache_en_s_l]
  port :mbist_ifq_run_bist => [:ifqctl, :mbist_ifq_run_bist]
  port :mbist_icache_write => [:ifqctl, :mbist_icache_write]
  port :mbist_icache_read => [:ifqctl, :mbist_icache_read]
  port :ctu_sscan_tid => [:ifqctl, :ctu_sscan_tid]
  port :rclk => [:ifqctl, :rclk]
  port :se => [:ifqctl, :se]
  port :scan0_8 => [:ifqctl, :si]
  port :gdbginit_l => [:ifqctl, :gdbginit_l]
  port :arst_l => [:ifqctl, :arst_l]
  port :grst_l => [:ifqctl, :grst_l]
  port :mux_drive_disable => [:ifqctl, :rst_tri_en]
  port :sehold => [:ifqctl, :sehold]

  instance :invctl, SparcIfuInvctl
  port [:invctl, :so] => :scan0_10
  port [:invctl, :inv_ifc_inv_pending] => :inv_ifc_inv_pending
  port [:invctl, :ifq_icv_wrindex_bf] => :invctl_ifq_icv_wrindex_bf
  port [:invctl, :ifq_icv_wren_bf] => :invctl_ifq_icv_wren_bf
  port [:invctl, :ifq_ict_dec_wrway_bf] => :invctl_ifq_ict_dec_wrway_bf
  port [:invctl, :ifq_fcl_invreq_bf] => :ifq_fcl_invreq_bf
  port [:invctl, :ifq_erb_asiway_f] => :invctl_ifq_erb_asiway_f
  port :rclk => [:invctl, :rclk]
  port :se => [:invctl, :se]
  port :scan0_9 => [:invctl, :si]
  port :invctl_const_cpuid => [:invctl, :const_cpuid]
  port :mbist_icache_write => [:invctl, :mbist_icache_write]
  port :lsu_ifu_ld_icache_index => [:invctl, :lsu_ifu_ld_icache_index]
  port :lsu_ifu_ld_pcxpkt_vld => [:invctl, :lsu_ifu_ld_pcxpkt_vld]
  port :lsu_ifu_ld_pcxpkt_tid => [:invctl, :lsu_ifu_ld_pcxpkt_tid]
  port :ifc_inv_ifqadv_i2 => [:invctl, :ifc_inv_ifqadv_i2]
  port :ifc_inv_asireq_i2 => [:invctl, :ifc_inv_asireq_i2]
  port :invctl_ifq_icd_index_bf => [:invctl, :ifq_icd_index_bf]
  port :ifd_inv_ifqop_i2 => [:invctl, :ifd_inv_ifqop_i2]
  port :ifd_inv_wrway_i2 => [:invctl, :ifd_inv_wrway_i2]

  instance :errdp, SparcIfuErrdp
  port [:errdp, :so] => :scan0_11
  port [:errdp, :ifu_lsu_ldxa_data_w2] => :errdp_ifu_lsu_ldxa_data_w2
  port [:errdp, :erb_dtu_imask] => :errdp_erb_dtu_imask
  port [:errdp, :erd_erc_tlbt_pe_s1] => :errdp_erd_erc_tlbt_pe_s1
  port [:errdp, :erd_erc_tlbd_pe_s1] => :errdp_erd_erc_tlbd_pe_s1
  port [:errdp, :erd_erc_tagpe_s1] => :errdp_erd_erc_tagpe_s1
  port [:errdp, :erd_erc_nirpe_s1] => :erd_erc_nirpe_s1
  port [:errdp, :erd_erc_fetpe_s1] => :erd_erc_fetpe_s1
  port [:errdp, :erd_erc_tte_pgsz] => :errdp_erd_erc_tte_pgsz
  port :rclk => [:errdp, :rclk]
  port :se => [:errdp, :se]
  port :scan0_10 => [:errdp, :si]
  port :erb_reset => [:errdp, :erb_reset]
  port :itlb_rd_tte_data => [:errdp, :itlb_rd_tte_data]
  port :itlb_rd_tte_tag => [:errdp, :itlb_rd_tte_tag]
  port :itlb_ifq_paddr_s => [:errdp, :itlb_ifq_paddr_s]
  port :wsel_fdp_fetdata_s1 => [:errdp, :wsel_fdp_fetdata_s1]
  port :wsel_fdp_topdata_s1 => [:errdp, :wsel_fdp_topdata_s1]
  port :errdp_wsel_erb_asidata_s => [:errdp, :wsel_erb_asidata_s]
  port :errdp_ict_itlb_tags_f => [:errdp, :ict_itlb_tags_f]
  port :icv_itlb_valid_f => [:errdp, :icv_itlb_valid_f]
  port :lsu_ifu_err_addr => [:errdp, :lsu_ifu_err_addr]
  port :spu_ifu_err_addr_w2 => [:errdp, :spu_ifu_err_addr_w2]
  port :fdp_erb_pc_f => [:errdp, :fdp_erb_pc_f]
  port :exu_ifu_err_reg_m => [:errdp, :exu_ifu_err_reg_m]
  port :exu_ifu_err_synd_m => [:errdp, :exu_ifu_err_synd_m]
  port :ffu_ifu_err_reg_w2 => [:errdp, :ffu_ifu_err_reg_w2]
  port :ffu_ifu_err_synd_w2 => [:errdp, :ffu_ifu_err_synd_w2]
  port :tlu_itlb_rw_index_g => [:errdp, :tlu_itlb_rw_index_g]
  port :erc_erd_pgsz_b0 => [:errdp, :erc_erd_pgsz_b0]
  port :erc_erd_pgsz_b1 => [:errdp, :erc_erd_pgsz_b1]
  port :erc_erd_erren_asidata => [:errdp, :erc_erd_erren_asidata]
  port :erc_erd_errstat_asidata => [:errdp, :erc_erd_errstat_asidata]
  port :erc_erd_errinj_asidata => [:errdp, :erc_erd_errinj_asidata]
  port :ifq_erb_asidata_i2 => [:errdp, :ifq_erb_asidata_i2]
  port :errdp_ifq_erb_wrtag_f => [:errdp, :ifq_erb_wrtag_f]
  port :ifq_erb_wrindex_f => [:errdp, :ifq_erb_wrindex_f]
  port :erc_erd_asiway_s1_l => [:errdp, :erc_erd_asiway_s1_l]
  port :fcl_erb_itlbrd_data_s => [:errdp, :fcl_erb_itlbrd_data_s]
  port :erc_erd_ld_imask => [:errdp, :erc_erd_ld_imask]
  port :erc_erd_asisrc_sel_icd_s_l => [:errdp, :erc_erd_asisrc_sel_icd_s_l]
  port :erc_erd_asisrc_sel_misc_s_l => [:errdp, :erc_erd_asisrc_sel_misc_s_l]
  port :erc_erd_asisrc_sel_err_s_l => [:errdp, :erc_erd_asisrc_sel_err_s_l]
  port :erc_erd_asisrc_sel_itlb_s_l => [:errdp, :erc_erd_asisrc_sel_itlb_s_l]
  port :erc_erd_errasi_sel_en_l => [:errdp, :erc_erd_errasi_sel_en_l]
  port :erc_erd_errasi_sel_stat_l => [:errdp, :erc_erd_errasi_sel_stat_l]
  port :erc_erd_errasi_sel_inj_l => [:errdp, :erc_erd_errasi_sel_inj_l]
  port :erc_erd_errasi_sel_addr_l => [:errdp, :erc_erd_errasi_sel_addr_l]
  port :erc_erd_miscasi_sel_ict_l => [:errdp, :erc_erd_miscasi_sel_ict_l]
  port :erc_erd_miscasi_sel_imask_l => [:errdp, :erc_erd_miscasi_sel_imask_l]
  port :erc_erd_miscasi_sel_other_l => [:errdp, :erc_erd_miscasi_sel_other_l]
  port :erc_erd_asi_thr_l => [:errdp, :erc_erd_asi_thr_l]
  port :erc_erd_eadr0_sel_irf_l => [:errdp, :erc_erd_eadr0_sel_irf_l]
  port :erc_erd_eadr0_sel_itlb_l => [:errdp, :erc_erd_eadr0_sel_itlb_l]
  port :erc_erd_eadr0_sel_frf_l => [:errdp, :erc_erd_eadr0_sel_frf_l]
  port :erc_erd_eadr0_sel_lsu_l => [:errdp, :erc_erd_eadr0_sel_lsu_l]
  port :erc_erd_eadr1_sel_pcd1_l => [:errdp, :erc_erd_eadr1_sel_pcd1_l]
  port :erc_erd_eadr1_sel_l1pa_l => [:errdp, :erc_erd_eadr1_sel_l1pa_l]
  port :erc_erd_eadr1_sel_l2pa_l => [:errdp, :erc_erd_eadr1_sel_l2pa_l]
  port :erc_erd_eadr1_sel_other_l => [:errdp, :erc_erd_eadr1_sel_other_l]
  port :erc_erd_eadr2_sel_mx1_l => [:errdp, :erc_erd_eadr2_sel_mx1_l]
  port :erc_erd_eadr2_sel_wrt_l => [:errdp, :erc_erd_eadr2_sel_wrt_l]
  port :erc_erd_eadr2_sel_mx0_l => [:errdp, :erc_erd_eadr2_sel_mx0_l]
  port :erc_erd_eadr2_sel_old_l => [:errdp, :erc_erd_eadr2_sel_old_l]

  instance :errctl, SparcIfuErrctl
  port [:errctl, :erc_erd_pgsz_b0] => :erc_erd_pgsz_b0
  port [:errctl, :erc_erd_pgsz_b1] => :erc_erd_pgsz_b1
  port [:errctl, :ifu_lsu_asi_rd_unc] => :ifu_lsu_asi_rd_unc
  port [:errctl, :ifu_lsu_ldxa_tid_w2] => :errctl_ifu_lsu_ldxa_tid_w2
  port [:errctl, :ifu_lsu_ldxa_data_vld_w2] => :ifu_lsu_ldxa_data_vld_w2
  port [:errctl, :ifu_lsu_fwd_data_vld] => :ifu_lsu_fwd_data_vld
  port [:errctl, :ifu_lsu_error_inj] => :errctl_ifu_lsu_error_inj
  port [:errctl, :ifu_exu_ecc_mask] => :errctl_ifu_exu_ecc_mask
  port [:errctl, :ifu_exu_inj_irferr] => :ifu_exu_inj_irferr
  port [:errctl, :ifu_ffu_inj_frferr] => :ifu_ffu_inj_frferr
  port [:errctl, :ifu_exu_nceen_e] => :ifu_exu_nceen_e
  port [:errctl, :ifu_lsu_nceen] => :errctl_ifu_lsu_nceen
  port [:errctl, :ifu_spu_nceen] => :errctl_ifu_spu_nceen
  port [:errctl, :erb_fcl_spu_uetrap] => :errctl_erb_fcl_spu_uetrap
  port [:errctl, :erb_ifq_itlberr_s1] => :erb_ifq_itlberr_s1
  port [:errctl, :erb_ifq_ifeterr_d1] => :erb_ifq_ifeterr_d1
  port [:errctl, :erb_dtu_ifeterr_d1] => :erb_dtu_ifeterr_d1
  port [:errctl, :erb_fcl_itlb_ce_d1] => :erb_fcl_itlb_ce_d1
  port [:errctl, :erb_fcl_ce_trapvec] => :errctl_erb_fcl_ce_trapvec
  port [:errctl, :erb_fcl_ue_trapvec] => :errctl_erb_fcl_ue_trapvec
  port [:errctl, :erb_fcl_ifet_uevec_d1] => :errctl_erb_fcl_ifet_uevec_d1
  port [:errctl, :erc_erd_errstat_asidata] => :errctl_erc_erd_errstat_asidata
  port [:errctl, :erc_erd_errinj_asidata] => :errctl_erc_erd_errinj_asidata
  port [:errctl, :erc_erd_erren_asidata] => :errctl_erc_erd_erren_asidata
  port [:errctl, :erc_erd_eadr0_sel_irf_l] => :errctl_erc_erd_eadr0_sel_irf_l
  port [:errctl, :erc_erd_eadr0_sel_itlb_l] => :errctl_erc_erd_eadr0_sel_itlb_l
  port [:errctl, :erc_erd_eadr0_sel_frf_l] => :errctl_erc_erd_eadr0_sel_frf_l
  port [:errctl, :erc_erd_eadr0_sel_lsu_l] => :errctl_erc_erd_eadr0_sel_lsu_l
  port [:errctl, :erc_erd_asiway_s1_l] => :errctl_erc_erd_asiway_s1_l
  port [:errctl, :erc_erd_eadr1_sel_pcd1_l] => :errctl_erc_erd_eadr1_sel_pcd1_l
  port [:errctl, :erc_erd_eadr1_sel_l1pa_l] => :errctl_erc_erd_eadr1_sel_l1pa_l
  port [:errctl, :erc_erd_eadr1_sel_l2pa_l] => :errctl_erc_erd_eadr1_sel_l2pa_l
  port [:errctl, :erc_erd_eadr1_sel_other_l] => :errctl_erc_erd_eadr1_sel_other_l
  port [:errctl, :erc_erd_eadr2_sel_mx1_l] => :errctl_erc_erd_eadr2_sel_mx1_l
  port [:errctl, :erc_erd_eadr2_sel_wrt_l] => :errctl_erc_erd_eadr2_sel_wrt_l
  port [:errctl, :erc_erd_eadr2_sel_mx0_l] => :errctl_erc_erd_eadr2_sel_mx0_l
  port [:errctl, :erc_erd_eadr2_sel_old_l] => :errctl_erc_erd_eadr2_sel_old_l
  port [:errctl, :erc_erd_asi_thr_l] => :errctl_erc_erd_asi_thr_l
  port [:errctl, :erc_erd_asisrc_sel_icd_s_l] => :erc_erd_asisrc_sel_icd_s_l
  port [:errctl, :erc_erd_asisrc_sel_misc_s_l] => :erc_erd_asisrc_sel_misc_s_l
  port [:errctl, :erc_erd_asisrc_sel_err_s_l] => :erc_erd_asisrc_sel_err_s_l
  port [:errctl, :erc_erd_asisrc_sel_itlb_s_l] => :erc_erd_asisrc_sel_itlb_s_l
  port [:errctl, :erc_erd_errasi_sel_en_l] => :erc_erd_errasi_sel_en_l
  port [:errctl, :erc_erd_errasi_sel_stat_l] => :erc_erd_errasi_sel_stat_l
  port [:errctl, :erc_erd_errasi_sel_inj_l] => :erc_erd_errasi_sel_inj_l
  port [:errctl, :erc_erd_errasi_sel_addr_l] => :erc_erd_errasi_sel_addr_l
  port [:errctl, :erc_erd_miscasi_sel_ict_l] => :erc_erd_miscasi_sel_ict_l
  port [:errctl, :erc_erd_miscasi_sel_imask_l] => :erc_erd_miscasi_sel_imask_l
  port [:errctl, :erc_erd_miscasi_sel_other_l] => :erc_erd_miscasi_sel_other_l
  port [:errctl, :erc_erd_ld_imask] => :erc_erd_ld_imask
  port [:errctl, :erb_reset] => :erb_reset
  port [:errctl, :so] => :scan0_12
  port :rclk => [:errctl, :rclk]
  port :se => [:errctl, :se]
  port :scan0_11 => [:errctl, :si]
  port :arst_l => [:errctl, :arst_l]
  port :grst_l => [:errctl, :grst_l]
  port :erd_erc_tte_pgsz => [:errctl, :erd_erc_tte_pgsz]
  port :icv_itlb_valid_f => [:errctl, :icv_itlb_valid_f]
  port :fcl_erb_ievld_s1 => [:errctl, :fcl_erb_ievld_s1]
  port :fcl_erb_tevld_s1 => [:errctl, :fcl_erb_tevld_s1]
  port :fcl_erb_immuevld_s1 => [:errctl, :fcl_erb_immuevld_s1]
  port :fcl_erb_inst_issue_d => [:errctl, :fcl_erb_inst_issue_d]
  port :fcl_erb_inst_vld_d1 => [:errctl, :fcl_erb_inst_vld_d1]
  port :ifu_spu_inst_vld_w => [:errctl, :ifu_tlu_inst_vld_w]
  port :ifu_lsu_thrid_s => [:errctl, :ifu_lsu_thrid_s]
  port :fcl_erb_asi_tid_f => [:errctl, :fcl_erb_asi_tid_f]
  port :ifq_fcl_asi_tid_bf => [:errctl, :ifq_fcl_asi_tid_bf]
  port :fcl_erb_clear_iferr => [:errctl, :fcl_erb_clear_iferr]
  port :fcl_erb_itlbrd_vld_s => [:errctl, :fcl_erb_itlbrd_vld_s]
  port :fcl_erb_itlbrd_data_s => [:errctl, :fcl_erb_itlbrd_data_s]
  port :erd_erc_tagpe_s1 => [:errctl, :erd_erc_tagpe_s1]
  port :erd_erc_nirpe_s1 => [:errctl, :erd_erc_nirpe_s1]
  port :erd_erc_fetpe_s1 => [:errctl, :erd_erc_fetpe_s1]
  port :erd_erc_tlbt_pe_s1 => [:errctl, :erd_erc_tlbt_pe_s1]
  port :erd_erc_tlbd_pe_s1 => [:errctl, :erd_erc_tlbd_pe_s1]
  port :tlu_lsu_pstate_priv => [:errctl, :tlu_lsu_pstate_priv]
  port :tlu_hpstate_priv => [:errctl, :tlu_hpstate_priv]
  port :lsu_ifu_dtlb_data_su => [:errctl, :lsu_ifu_dtlb_data_su]
  port :lsu_ifu_dtlb_data_ue => [:errctl, :lsu_ifu_dtlb_data_ue]
  port :lsu_ifu_dtlb_tag_ue => [:errctl, :lsu_ifu_dtlb_tag_ue]
  port :lsu_ifu_dcache_data_perror => [:errctl, :lsu_ifu_dcache_data_perror]
  port :lsu_ifu_dcache_tag_perror => [:errctl, :lsu_ifu_dcache_tag_perror]
  port :lsu_ifu_l2_unc_error => [:errctl, :lsu_ifu_l2_unc_error]
  port :lsu_ifu_l2_corr_error => [:errctl, :lsu_ifu_l2_corr_error]
  port :lsu_ifu_io_error => [:errctl, :lsu_ifu_io_error]
  port :lsu_ifu_error_tid => [:errctl, :lsu_ifu_error_tid]
  port :spu_ifu_unc_err_w1 => [:errctl, :spu_ifu_unc_err_w1]
  port :spu_ifu_mamem_err_w1 => [:errctl, :spu_ifu_mamem_err_w1]
  port :spu_ifu_corr_err_w2 => [:errctl, :spu_ifu_corr_err_w2]
  port :spu_ifu_int_w2 => [:errctl, :spu_ifu_int_w2]
  port :spu_ifu_ttype_tid_w2 => [:errctl, :spu_ifu_ttype_tid_w2]
  port :lsu_ifu_inj_ack => [:errctl, :lsu_ifu_inj_ack]
  port :ffu_ifu_ecc_ce_w2 => [:errctl, :ffu_ifu_ecc_ce_w2]
  port :ffu_ifu_ecc_ue_w2 => [:errctl, :ffu_ifu_ecc_ue_w2]
  port :ffu_ifu_inj_ack => [:errctl, :ffu_ifu_inj_ack]
  port :ffu_ifu_tid_w2 => [:errctl, :ffu_ifu_tid_w2]
  port :exu_ifu_ecc_ce_m => [:errctl, :exu_ifu_ecc_ce_m]
  port :exu_ifu_ecc_ue_m => [:errctl, :exu_ifu_ecc_ue_m]
  port :exu_ifu_inj_ack => [:errctl, :exu_ifu_inj_ack]
  port :ifq_erb_ue_rep => [:errctl, :ifq_erb_ue_rep]
  port :ifq_erb_ce_rep => [:errctl, :ifq_erb_ce_rep]
  port :ifq_erb_l2_ue => [:errctl, :ifq_erb_l2_ue]
  port :ifq_erb_io_ue => [:errctl, :ifq_erb_io_ue]
  port :ifq_erb_ifet_ce => [:errctl, :ifq_erb_ifet_ce]
  port :ifq_erb_l2err_tid => [:errctl, :ifq_erb_l2err_tid]
  port :ifq_erb_rdtag_f => [:errctl, :ifq_erb_rdtag_f]
  port :ifq_erb_rdinst_f => [:errctl, :ifq_erb_rdinst_f]
  port :ifq_erb_asi_erren_i2 => [:errctl, :ifq_erb_asi_erren_i2]
  port :ifq_erb_asi_errstat_i2 => [:errctl, :ifq_erb_asi_errstat_i2]
  port :ifq_erb_asi_errinj_i2 => [:errctl, :ifq_erb_asi_errinj_i2]
  port :ifq_erb_asi_erraddr_i2 => [:errctl, :ifq_erb_asi_erraddr_i2]
  port :ifq_erb_asi_imask_i2 => [:errctl, :ifq_erb_asi_imask_i2]
  port :ifq_erb_asiwr_i2 => [:errctl, :ifq_erb_asiwr_i2]
  port :ifq_fcl_asird_bf => [:errctl, :ifq_fcl_asird_bf]
  port :ifq_erb_fwdrd_bf => [:errctl, :ifq_erb_fwdrd_bf]
  port :errctl_ifq_erb_asidata_i2 => [:errctl, :ifq_erb_asidata_i2]
  port :ifq_erb_asiway_f => [:errctl, :ifq_erb_asiway_f]

  instance :mbist, SparcIfuMbist
  port [:mbist, :mbist_dcache_read] => :mbist_dcache_read
  port [:mbist, :mbist_dcache_write] => :mbist_dcache_write
  port [:mbist, :mbist_dcache_word] => :mbist_dcache_word
  port [:mbist, :mbist_dcache_index] => :mbist_mbist_dcache_index
  port [:mbist, :mbist_dcache_way] => :mbist_mbist_dcache_way
  port [:mbist, :mbist_icache_read] => :mbist_icache_read
  port [:mbist, :mbist_icache_write] => :mbist_icache_write
  port [:mbist, :mbist_icache_index] => :mbist_mbist_icache_index
  port [:mbist, :mbist_icache_word] => :mbist_icache_word
  port [:mbist, :mbist_icache_way] => :mbist_mbist_icache_way
  port [:mbist, :mbist_icache_wdata] => :mbist_mbist_icache_wdata
  port [:mbist, :mbist_dcache_wdata] => :mbist_mbist_dcache_wdata
  port [:mbist, :mbist_done] => :mbist_done
  port [:mbist, :mbist_dcache_fail] => :mbist_dcache_fail
  port [:mbist, :mbist_icache_fail] => :mbist_icache_fail
  port :rclk => [:mbist, :rclk]
  port :mbist_start => [:mbist, :mbist_start]
  port [:mbist, :mbist_ifq_run_bist] => :mbist_ifq_run_bist
  port :mbist_userdata_mode => [:mbist, :mbist_userdata_mode]
  port :mbist_bisi_mode => [:mbist, :mbist_bisi_mode]
  port :mbist_loop_mode => [:mbist, :mbist_loop_mode]
  port :mbist_loop_on_address => [:mbist, :mbist_loop_on_address]
  port :mbist_stop_on_fail => [:mbist, :mbist_stop_on_fail]
  port :mbist_stop_on_next_fail => [:mbist, :mbist_stop_on_next_fail]
  port :mbist_dcache_data_in => [:mbist, :mbist_dcache_data_in]
  port :wsel_mbist_icache_data => [:mbist, :mbist_icache_data_in]
  port :grst_l => [:mbist, :grst_l]
  port :arst_l => [:mbist, :arst_l]
  port :scan0_12 => [:mbist, :mbist_si]
  port [:mbist, :mbist_so] => :scan0_13
  port :se => [:mbist, :mbist_se]

  instance :sscan, SparcIfuSscan
  port :ctu_sscan_snap => [:sscan, :ctu_sscan_snap]
  port :ctu_sscan_se => [:sscan, :ctu_sscan_se]
  port :ctu_tck => [:sscan, :ctu_tck]
  port :lsu_sscan_data => [:sscan, :lsu_sscan_test_data]
  port :tlu_sscan_data => [:sscan, :tlu_sscan_test_data]
  port :swl_sscan_thrstate => [:sscan, :swl_sscan_thrstate]
  port :ifq_sscan_data => [:sscan, :ifq_sscan_test_data]
  port [:sscan, :sparc_sscan_so] => :sparc_sscan_so
  port :rclk => [:sscan, :rclk]
  port :scan0_13 => [:sscan, :si]
  port [:sscan, :so] => :so0
  port :se => [:sscan, :se]

  instance :s0, Sink, SIZE: 4
  port :s0_in => [:s0, :_in]

  instance :s1, Sink, SIZE: 4
  port :s1_in => [:s1, :_in]

  instance :s2, Sink, SIZE: 4
  port :s2_in => [:s2, :_in]

  instance :s3, Sink, SIZE: 4
  port :s3_in => [:s3, :_in]

  instance :s4, Sink59, SIZE: 2
  port :s4_in => [:s4, :_in]

  sequential clock: :rclk do
    obs_pcf <= fcl_fdp_nextpcs_sel_pcf_f_l
    obs_pcs <= fcl_fdp_nextpcs_sel_pcs_f_l
    obs_pcd <= fcl_fdp_nextpcs_sel_pcd_f_l
    obs_pce <= fcl_fdp_nextpcs_sel_pce_f_l
    obs_s0 <= mux((~obs_pcf[0]), observe_imiss_paddr_s, mux((~obs_pcs[0]), obs_s0, mux((~obs_pcd[0]), obs_e, mux((~obs_pce[0]), obs_m, obs_s0))))
    obs_s1 <= mux((~obs_pcf[1]), observe_imiss_paddr_s, mux((~obs_pcs[1]), obs_s1, mux((~obs_pcd[1]), obs_e, mux((~obs_pce[1]), obs_m, obs_s1))))
    obs_s2 <= mux((~obs_pcf[2]), observe_imiss_paddr_s, mux((~obs_pcs[2]), obs_s2, mux((~obs_pcd[2]), obs_e, mux((~obs_pce[2]), obs_m, obs_s2))))
    obs_s3 <= mux((~obs_pcf[3]), observe_imiss_paddr_s, mux((~obs_pcs[3]), obs_s3, mux((~obs_pcd[3]), obs_e, mux((~obs_pce[3]), obs_m, obs_s3))))
    _obs_d_1 = mux((~fcl_fdp_thr_s2_l[2]), mux(obs_pcf[2], obs_s2, observe_imiss_paddr_s), mux((~fcl_fdp_thr_s2_l[3]), mux(obs_pcf[3], obs_s3, observe_imiss_paddr_s), obs_d))
    obs_d <= mux((~fcl_fdp_thr_s2_l[0]), mux(obs_pcf[0], obs_s0, observe_imiss_paddr_s), mux((~fcl_fdp_thr_s2_l[1]), mux(obs_pcf[1], obs_s1, observe_imiss_paddr_s), _obs_d_1))
    obs_e <= obs_d
    obs_m <= obs_e
    retire_pa <= obs_m
  end

  behavior do
    ifu_exu_aluop_d <= dec_ifu_exu_aluop_d
    ifu_exu_shiftop_d <= dec_ifu_exu_shiftop_d
    ifu_exu_muldivop_d <= dec_ifu_exu_muldivop_d
    ifu_lsu_ldst_size_e <= dec_ifu_lsu_ldst_size_e
    dec_dcl_cctype_d <= dec_dec_dcl_cctype_d
    swl_sscan_thrstate <= swl_swl_sscan_thrstate
    dtu_fcl_thr_active <= swl_dtu_fcl_thr_active
    dtu_fcl_nextthr_bf <= swl_dtu_fcl_nextthr_bf
    swl_dcl_thr_d <= swl_swl_dcl_thr_d
    swl_dcl_thr_w2 <= swl_swl_dcl_thr_w2
    dtu_fdp_thrconf_e <= swl_dtu_fdp_thrconf_e
    swl_extra_longlat_compl <= lit(0, width: 4)
    dcl_fdp_dcl_op_s <= fdp_dtu_inst_s[31..30]
    dcl_fdp_dcl_op3_s <= fdp_dtu_inst_s[24..19]
    dcl_dtu_dcl_opf2_d <= dtu_inst_d[7]
    ifu_exu_imm_data_d <= imd_ifu_exu_imm_data_d
    dtu_inst_d <= imd_dtu_inst_d
    ifu_exu_rd_d <= imd_ifu_exu_rd_d
    ifu_lsu_rd_e <= imd_ifu_lsu_rd_e
    ifu_lsu_imm_asi_d <= imd_ifu_lsu_imm_asi_d
    ifu_tlu_imm_asi_d <= imd_ifu_tlu_imm_asi_d
    ifu_tlu_sraddr_d <= imd_ifu_tlu_sraddr_d
    ifu_tlu_sraddr_d_v2 <= imd_ifu_tlu_sraddr_d_v2
    imd_dcl_brcond_d <= imd_imd_dcl_brcond_d
    imd_dcl_mvcond_d <= imd_imd_dcl_mvcond_d
    ifu_ffu_frs1_d <= imd_ifu_ffu_frs1_d
    ifu_ffu_frs2_d <= imd_ifu_ffu_frs2_d
    ifu_ffu_frd_d <= imd_ifu_ffu_frd_d
    ifu_ffu_fpopcode_d <= imd_ifu_ffu_fpopcode_d
    ifu_ffu_fcc_num_d <= imd_ifu_ffu_fcc_num_d
    fdp_itlb_ctxt_bf <= fdp_fdp_itlb_ctxt_bf
    fdp_icd_vaddr_bf <= fdp_fdp_icd_vaddr_bf
    fdp_icv_index_bf <= fdp_fdp_icv_index_bf
    fdp_erb_pc_f <= fdp_fdp_erb_pc_f
    fdp_dtu_inst_s <= fdp_fdp_dtu_inst_s
    ifu_exu_pc_d <= fdp_ifu_exu_pc_d
    ifu_exu_rs1_s <= fdp_ifu_exu_rs1_s
    ifu_exu_rs2_s <= fdp_ifu_exu_rs2_s
    ifu_exu_rs3_s <= fdp_ifu_exu_rs3_s
    ifu_tlu_pc_m <= fdp_ifu_tlu_pc_m
    ifu_tlu_npc_m <= fdp_ifu_tlu_npc_m
    ifu_exu_pcver_e <= fdp_ifu_exu_pcver_e
    fdp_fcl_pc_oor_vec_f <= fdp_fdp_fcl_pc_oor_vec_f
    fdp_fcl_op_s <= fdp_fdp_fcl_op_s
    fdp_fcl_op3_s <= fdp_fdp_fcl_op3_s
    fdp_tlu_itlb_tte_tag_w2 <= tlu_itlb_tte_tag_w2[12..0]
    fdp_icd_fdp_fetdata_s1 <= wsel_fdp_fetdata_s1[32..0]
    fdp_icd_fdp_topdata_s1 <= wsel_fdp_topdata_s1[32..0]
    fcl_ifq_thr_s1 <= fcl_fcl_ifq_thr_s1
    fcl_ifq_canthr <= fcl_fcl_ifq_canthr
    fcl_itlb_cam_pid_bf <= fcl_fcl_itlb_cam_pid_bf
    ifu_lsu_thrid_s <= fcl_ifu_lsu_thrid_s
    fcl_erb_asi_tid_f <= fcl_fcl_erb_asi_tid_f
    fcl_erb_clear_iferr <= fcl_fcl_erb_clear_iferr
    fcl_swl_int_activate_i3 <= fcl_fcl_swl_int_activate_i3
    ifu_tlu_thrid_e <= fcl_ifu_tlu_thrid_e
    ifu_tlu_thrid_d <= fcl_ifu_tlu_thrid_d
    ifu_tlu_ttype_m <= fcl_ifu_tlu_ttype_m
    ifu_exu_tid_s2 <= fcl_ifu_exu_tid_s2
    fcl_dtu_thr_f <= fcl_fcl_dtu_thr_f
    fcl_fdp_pcoor_vec_f <= fcl_fcl_fdp_pcoor_vec_f
    fcl_fdp_tctxt_sel_prim <= fcl_fcl_fdp_tctxt_sel_prim
    fcl_fdp_rbinst_sel_inste_s <= fcl_fcl_fdp_rbinst_sel_inste_s
    fcl_fdp_thrtnpc_sel_tnpc_l <= fcl_fcl_fdp_thrtnpc_sel_tnpc_l
    fcl_fdp_thrtnpc_sel_npcw_l <= fcl_fcl_fdp_thrtnpc_sel_npcw_l
    fcl_fdp_thrtnpc_sel_pcf_l <= fcl_fcl_fdp_thrtnpc_sel_pcf_l
    fcl_fdp_thrtnpc_sel_old_l <= fcl_fcl_fdp_thrtnpc_sel_old_l
    fcl_fdp_thr_s1_l <= fcl_fcl_fdp_thr_s1_l
    fcl_fdp_next_thr_bf_l <= fcl_fcl_fdp_next_thr_bf_l
    fcl_fdp_next_ctxt_bf_l <= fcl_fcl_fdp_next_ctxt_bf_l
    fcl_fdp_nirthr_s1_l <= fcl_fcl_fdp_nirthr_s1_l
    fcl_fdp_thr_s2_l <= fcl_fcl_fdp_thr_s2_l
    fcl_fdp_tpcbf_sel_pcp4_bf_l <= fcl_fcl_fdp_tpcbf_sel_pcp4_bf_l
    fcl_fdp_tpcbf_sel_brpc_bf_l <= fcl_fcl_fdp_tpcbf_sel_brpc_bf_l
    fcl_fdp_tpcbf_sel_trap_bf_l <= fcl_fcl_fdp_tpcbf_sel_trap_bf_l
    fcl_fdp_tpcbf_sel_old_bf_l <= fcl_fcl_fdp_tpcbf_sel_old_bf_l
    fcl_fdp_trrbpc_sel_trap_bf_l <= fcl_fcl_fdp_trrbpc_sel_trap_bf_l
    fcl_fdp_trrbpc_sel_rb_bf_l <= fcl_fcl_fdp_trrbpc_sel_rb_bf_l
    fcl_fdp_trrbpc_sel_err_bf_l <= fcl_fcl_fdp_trrbpc_sel_err_bf_l
    fcl_fdp_trrbpc_sel_pcs_bf_l <= fcl_fcl_fdp_trrbpc_sel_pcs_bf_l
    fcl_fdp_nextpcs_sel_pce_f_l <= fcl_fcl_fdp_nextpcs_sel_pce_f_l
    fcl_fdp_nextpcs_sel_pcd_f_l <= fcl_fcl_fdp_nextpcs_sel_pcd_f_l
    fcl_fdp_nextpcs_sel_pcs_f_l <= fcl_fcl_fdp_nextpcs_sel_pcs_f_l
    fcl_fdp_nextpcs_sel_pcf_f_l <= fcl_fcl_fdp_nextpcs_sel_pcf_f_l
    fcl_fdp_tinst_sel_curr_s_l <= fcl_fcl_fdp_tinst_sel_curr_s_l
    fcl_fdp_tinst_sel_rb_s_l <= fcl_fcl_fdp_tinst_sel_rb_s_l
    fcl_fdp_tinst_sel_old_s_l <= fcl_fcl_fdp_tinst_sel_old_s_l
    fcl_fdp_tinst_sel_ifq_s_l <= fcl_fcl_fdp_tinst_sel_ifq_s_l
    fcl_fdp_dmpthr_l <= fcl_fcl_fdp_dmpthr_l
    fcl_fdp_fcl_va2_bf <= fdp_icd_vaddr_bf[0]
    fcl_itlb_fcl_priv_s1 <= itlb_rd_tte_data[4]
    fcl_itlb_fcl_cp_s1 <= itlb_rd_tte_data[7]
    fcl_tlu_fcl_dmp_pid_bf <= tlu_itlb_tte_tag_w2[58..56]
    fcl_tlu_fcl_dmp_real_bf <= tlu_itlb_tte_tag_w2[55]
    itlb_rd_tte_tag <= itlb_tlb_rd_tte_tag
    itlb_rd_tte_data <= itlb_tlb_rd_tte_data
    itlb_ifq_paddr_s <= itlb_tlb_pgnum
    itlb_wsel_waysel_s1 <= itlb_cache_way_hit
    itlb_tlb_cam_key <= cat(
      fdp_icd_vaddr_bf[45..26], lit(1, width: 1), fdp_icd_vaddr_bf[25..20], lit(1, width: 1),
      fdp_icd_vaddr_bf[19..14], lit(1, width: 1), fdp_icd_vaddr_bf[13..11], lit(1, width: 1),
      fcl_itlb_cam_real_bf, fcl_itlb_cam_real_bf
    )
    itlb_cache_ptag_w0 <= cat(ict_itlb_tag0_f[27..0], fdp_erb_pc_f[11..10])
    itlb_cache_ptag_w1 <= cat(ict_itlb_tag1_f[27..0], fdp_erb_pc_f[11..10])
    itlb_cache_ptag_w2 <= cat(ict_itlb_tag2_f[27..0], fdp_erb_pc_f[11..10])
    itlb_cache_ptag_w3 <= cat(ict_itlb_tag3_f[27..0], fdp_erb_pc_f[11..10])
    itlb_tlb_bypass_va <= fdp_icd_vaddr_bf[10..8]
    wsel_fdp_fetdata_s1 <= wseldp_wsel_fdp_fetdata_s1
    wsel_fdp_topdata_s1 <= wseldp_wsel_fdp_topdata_s1
    wsel_mbist_icache_data <= wseldp_wsel_mbist_icache_data
    fuse_icd_rid <= icdhdr_fuse_ary_rid
    fuse_icd_repair_value <= icdhdr_fuse_ary_repair_value
    fuse_icd_repair_en <= icdhdr_fuse_ary_repair_en
    icd_wsel_fetdata_s1 <= icd_icd_wsel_fetdata_s1
    icd_wsel_topdata_s1 <= icd_icd_wsel_topdata_s1
    icd_fuse_repair_value <= icd_icd_fuse_repair_value
    icd_fuse_repair_en <= icd_icd_fuse_repair_en
    icd_fdp_icd_index_bf <= fdp_icd_vaddr_bf[9..0]
    icd_fuse_icd_rid <= fuse_icd_rid[3..0]
    ict_itlb_tag0_f <= ict_rdtag_w0_y
    ict_itlb_tag1_f <= ict_rdtag_w1_y
    ict_itlb_tag2_f <= ict_rdtag_w2_y
    ict_itlb_tag3_f <= ict_rdtag_w3_y
    ict_index0_x <= fdp_icd_vaddr_bf[9..3]
    ict_index1_x <= ifq_icd_index_bf[9..3]
    ict_wrtag_w0_y <= cat(lit(0, width: 4), ifq_ict_wrtag_f)
    ict_wrtag_w1_y <= cat(lit(0, width: 4), ifq_ict_wrtag_f)
    ict_wrtag_w2_y <= cat(lit(0, width: 4), ifq_ict_wrtag_f)
    ict_wrtag_w3_y <= cat(lit(0, width: 4), ifq_ict_wrtag_f)
    icv_itlb_valid_f <= icv_dout
    icv_wr_adr <= ifq_icv_wrindex_bf[6..2]
    ifu_lsu_pcxpkt_e <= ifqdp_ifu_lsu_pcxpkt_e
    ifq_fdp_fill_inst <= ifqdp_ifq_fdp_fill_inst
    ifq_erb_asidata_i2 <= ifqdp_ifq_erb_asidata_i2
    ifd_inv_ifqop_i2 <= ifqdp_ifd_inv_ifqop_i2
    ifq_icd_index_bf <= ifqdp_ifq_icd_index_bf
    ifq_icd_wrdata_i2 <= ifqdp_ifq_icd_wrdata_i2
    ifq_ict_wrtag_f <= ifqdp_ifq_ict_wrtag_f
    ifq_erb_wrindex_f <= ifqdp_ifq_erb_wrindex_f
    ifq_icd_wrway_bf <= ifqdp_ifq_icd_wrway_bf
    ifd_ifc_milhit_s <= ifqdp_ifd_ifc_milhit_s
    ifd_ifc_instoffset0 <= ifqdp_ifd_ifc_instoffset0
    ifd_ifc_instoffset1 <= ifqdp_ifd_ifc_instoffset1
    ifd_ifc_instoffset2 <= ifqdp_ifd_ifc_instoffset2
    ifd_ifc_instoffset3 <= ifqdp_ifd_ifc_instoffset3
    ifd_ifc_cpxthr_nxt <= ifqdp_ifd_ifc_cpxthr_nxt
    ifd_ifc_cpxreq_nxt <= ifqdp_ifd_ifc_cpxreq_nxt
    ifd_ifc_cpxreq_i1 <= ifqdp_ifd_ifc_cpxreq_i1
    ifd_ifc_destid0 <= ifqdp_ifd_ifc_destid0
    ifd_ifc_destid1 <= ifqdp_ifd_ifc_destid1
    ifd_ifc_destid2 <= ifqdp_ifd_ifc_destid2
    ifd_ifc_destid3 <= ifqdp_ifd_ifc_destid3
    ifd_ifc_newdestid_s <= ifqdp_ifd_ifc_newdestid_s
    ifd_ifc_pcxline_d <= ifqdp_ifd_ifc_pcxline_d
    ifd_ifc_asiaddr_i2 <= ifqdp_ifd_ifc_asiaddr_i2
    ifd_ifc_miladdr4_i2 <= ifqdp_ifd_ifc_miladdr4_i2
    ifd_inv_wrway_i2 <= ifqdp_ifd_inv_wrway_i2
    ifqdp_fdp_ifq_paddr_f <= fdp_erb_pc_f[9..2]
    ifu_lsu_destid_s <= ifqctl_ifu_lsu_destid_s
    ifu_tlu_l2imiss <= ifqctl_ifu_tlu_l2imiss
    ifq_fcl_asi_tid_bf <= ifqctl_ifq_fcl_asi_tid_bf
    ifq_erb_l2err_tid <= ifqctl_ifq_erb_l2err_tid
    ifq_icd_worden_bf <= ifqctl_ifq_icd_worden_bf
    ifq_fcl_fill_thr <= ifqctl_ifq_fcl_fill_thr
    ifq_dtu_thrrdy <= ifqctl_ifq_dtu_thrrdy
    ifq_dtu_pred_rdy <= ifqctl_ifq_dtu_pred_rdy
    ifc_ifd_thrid_e <= ifqctl_ifc_ifd_thrid_e
    ifc_ifd_pcxline_adj_d <= ifqctl_ifc_ifd_pcxline_adj_d
    ifc_ifd_repway_s <= ifqctl_ifc_ifd_repway_s
    ifq_sscan_data <= ifqctl_ifq_sscan_data
    ifc_ifd_milfill_sel_i2_l <= ifqctl_ifc_ifd_milfill_sel_i2_l
    ifc_ifd_finst_sel_l <= ifqctl_ifc_ifd_finst_sel_l
    ifc_ifd_milreq_sel_d_l <= ifqctl_ifc_ifd_milreq_sel_d_l
    ifc_ifd_ldmil_sel_new <= ifqctl_ifc_ifd_ldmil_sel_new
    ifqctl_lsu_ifu_cpxpkt_wayvld_i1 <= lsu_ifu_cpxpkt_i1[133]
    ifqctl_ifd_ifc_cpxvalid_i1 <= lsu_ifu_cpxpkt_i1[144]
    ifq_icv_wrindex_bf <= invctl_ifq_icv_wrindex_bf
    ifq_icv_wren_bf <= invctl_ifq_icv_wren_bf
    ifq_ict_dec_wrway_bf <= invctl_ifq_ict_dec_wrway_bf
    ifq_erb_asiway_f <= invctl_ifq_erb_asiway_f
    invctl_const_cpuid <= const_cpuid[2..0]
    invctl_ifq_icd_index_bf <= ifq_icd_index_bf[9..3]
    ifu_lsu_ldxa_data_w2 <= errdp_ifu_lsu_ldxa_data_w2
    erb_dtu_imask <= errdp_erb_dtu_imask
    erd_erc_tlbt_pe_s1 <= errdp_erd_erc_tlbt_pe_s1
    erd_erc_tlbd_pe_s1 <= errdp_erd_erc_tlbd_pe_s1
    erd_erc_tagpe_s1 <= errdp_erd_erc_tagpe_s1
    erd_erc_tte_pgsz <= errdp_erd_erc_tte_pgsz
    errdp_wsel_erb_asidata_s <= cat(wsel_mbist_icache_data[65..64], wsel_mbist_icache_data[31..0])
    errdp_ict_itlb_tags_f <= cat(
      ict_itlb_tag3_f[28..0], ict_itlb_tag2_f[28..0], ict_itlb_tag1_f[28..0], ict_itlb_tag0_f[28..0]
    )
    errdp_ifq_erb_wrtag_f <= ifq_ict_wrtag_f[27..0]
    ifu_lsu_ldxa_tid_w2 <= errctl_ifu_lsu_ldxa_tid_w2
    ifu_lsu_error_inj <= errctl_ifu_lsu_error_inj
    ifu_exu_ecc_mask <= errctl_ifu_exu_ecc_mask
    ifu_lsu_nceen <= errctl_ifu_lsu_nceen
    ifu_spu_nceen <= errctl_ifu_spu_nceen
    erb_fcl_spu_uetrap <= errctl_erb_fcl_spu_uetrap
    erb_fcl_ce_trapvec <= errctl_erb_fcl_ce_trapvec
    erb_fcl_ue_trapvec <= errctl_erb_fcl_ue_trapvec
    erb_fcl_ifet_uevec_d1 <= errctl_erb_fcl_ifet_uevec_d1
    erc_erd_errstat_asidata <= errctl_erc_erd_errstat_asidata
    erc_erd_errinj_asidata <= errctl_erc_erd_errinj_asidata
    erc_erd_erren_asidata <= errctl_erc_erd_erren_asidata
    erc_erd_eadr0_sel_irf_l <= errctl_erc_erd_eadr0_sel_irf_l
    erc_erd_eadr0_sel_itlb_l <= errctl_erc_erd_eadr0_sel_itlb_l
    erc_erd_eadr0_sel_frf_l <= errctl_erc_erd_eadr0_sel_frf_l
    erc_erd_eadr0_sel_lsu_l <= errctl_erc_erd_eadr0_sel_lsu_l
    erc_erd_asiway_s1_l <= errctl_erc_erd_asiway_s1_l
    erc_erd_eadr1_sel_pcd1_l <= errctl_erc_erd_eadr1_sel_pcd1_l
    erc_erd_eadr1_sel_l1pa_l <= errctl_erc_erd_eadr1_sel_l1pa_l
    erc_erd_eadr1_sel_l2pa_l <= errctl_erc_erd_eadr1_sel_l2pa_l
    erc_erd_eadr1_sel_other_l <= errctl_erc_erd_eadr1_sel_other_l
    erc_erd_eadr2_sel_mx1_l <= errctl_erc_erd_eadr2_sel_mx1_l
    erc_erd_eadr2_sel_wrt_l <= errctl_erc_erd_eadr2_sel_wrt_l
    erc_erd_eadr2_sel_mx0_l <= errctl_erc_erd_eadr2_sel_mx0_l
    erc_erd_eadr2_sel_old_l <= errctl_erc_erd_eadr2_sel_old_l
    erc_erd_asi_thr_l <= errctl_erc_erd_asi_thr_l
    errctl_ifq_erb_asidata_i2 <= ifq_erb_asidata_i2[31..0]
    mbist_dcache_index <= mbist_mbist_dcache_index
    mbist_dcache_way <= mbist_mbist_dcache_way
    mbist_icache_index <= mbist_mbist_icache_index
    mbist_icache_way <= mbist_mbist_icache_way
    mbist_icache_wdata <= mbist_mbist_icache_wdata
    mbist_write_data <= mbist_mbist_dcache_wdata
    s0_in <= ict_itlb_tag0_f[32..29]
    s1_in <= ict_itlb_tag1_f[32..29]
    s2_in <= ict_itlb_tag2_f[32..29]
    s3_in <= ict_itlb_tag3_f[32..29]
    s4_in <= fuse_icd_rid[5..4]
  end
end
