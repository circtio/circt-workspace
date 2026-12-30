# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ifu_fcl.v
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

# design/sys/iop/sparc/ifu/rtl/sparc_ifu_fcl.v:44 (fixed configuration)
class SparcIfuFcl < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "sparc_ifu_fcl"
  end

  output :retire_valid
  output :retire_strand, width: 2
  output :fcl_icd_rdreq_bf
  output :fcl_icv_rdreq_bf
  output :fcl_icd_wrreq_bf
  output :fcl_ict_wrreq_bf
  output :fcl_icv_wrreq_bf
  output :fcl_icd_index_sel_ifq_bf
  output :fcl_ifq_grant_bf
  output :fcl_ifq_icmiss_s1
  output :fcl_ifq_rdreq_s1
  output :fcl_ifq_icache_en_s_l
  output :fcl_ifq_thr_s1, width: 2
  output :fcl_ifq_canthr, width: 4
  output :fcl_itlb_cam_vld_bf
  output :fcl_itlb_cam_bypass_bf
  output :fcl_itlb_addr_mask_l
  output :fcl_itlb_cam_real_bf
  output :fcl_itlb_cam_pid_bf, width: 3
  output :fcl_itlb_wr_vld_bf
  output :fcl_itlb_dmp_vld_bf
  output :fcl_itlb_dmp_all_bf
  output :fcl_itlb_tag_rd_vld_bf
  output :fcl_itlb_invall_f_l
  output :fcl_itlb_data_rd_vld_bf
  output :fcl_erb_ievld_s1
  output :fcl_erb_tevld_s1
  output :fcl_erb_immuevld_s1
  output :ifu_lsu_thrid_s, width: 2
  output :fcl_erb_asi_tid_f, width: 2
  output :fcl_erb_clear_iferr, width: 4
  output :fcl_erb_itlbrd_vld_s
  output :fcl_erb_itlbrd_data_s
  output :fcl_dec_dslot_s
  output :fcl_dtu_inst_vld_e
  output :fcl_dtu_intr_vld_e
  output :fcl_dtu_inst_vld_d
  output :fcl_dtu_ely_inst_vld_d
  output :fcl_dec_intr_vld_d
  output :fcl_erb_inst_issue_d
  output :fcl_erb_inst_vld_d1
  output :ifu_tlu_inst_vld_m
  output :ifu_exu_inst_vld_e
  output :ifu_exu_inst_vld_w
  output :ifu_spu_inst_vld_w
  output :ifu_tlu_inst_vld_w
  output :ifu_tlu_flush_w
  output :ifu_tlu_flush_m
  output :fcl_swl_int_activate_i3, width: 4
  output :fcl_swl_flush_wake_w
  output :fcl_swl_flush_w
  output :fcl_dcl_regz_e
  output :ifu_tlu_thrid_e, width: 2
  output :ifu_tlu_thrid_d, width: 2
  output :ifu_tlu_immu_miss_m
  output :ifu_tlu_priv_violtn_m
  output :ifu_tlu_icmiss_e
  output :ifu_tlu_ttype_vld_m
  output :ifu_exu_ttype_vld_m
  output :ifu_mmu_trap_m
  output :ifu_tlu_trap_m
  output :ifu_tlu_ttype_m, width: 9
  output :ifu_tlu_hwint_m
  output :ifu_tlu_sftint_m
  output :ifu_tlu_rstint_m
  output :fcl_dtu_rst_thr_w
  output :fcl_dtu_resum_thr_w
  output :ifu_tlu_itlb_done
  output :ifu_spu_trap_ack
  output :ifu_exu_tid_s2, width: 2
  output :ifu_exu_ren1_s
  output :ifu_exu_ren2_s
  output :ifu_exu_ren3_s
  output :ifu_exu_disable_ce_e
  output :fcl_dtu_sync_intr_d
  output :fcl_dtu_tlzero_d
  output :fcl_dtu_privmode_d
  output :fcl_dtu_hprivmode_d
  output :fcl_dtu_hprivmode_w2
  output :fcl_dtu_nuke_thr_w
  output :fcl_swl_swout_f
  output :fcl_dtu_stall_bf
  output :fcl_swl_swcvld_s
  output :fcl_dtu_thr_f, width: 4
  output :fcl_imd_oddwin_d
  output :fcl_fdp_oddwin_s
  output :fcl_fdp_pcoor_vec_f, width: 4
  output :fcl_fdp_pcoor_f
  output :fcl_fdp_mask32b_f
  output :fcl_fdp_addr_mask_d
  output :fcl_fdp_tctxt_sel_prim, width: 4
  output :fcl_fdp_usenir_sel_nir_s1
  output :fcl_fdp_rbinst_sel_inste_s, width: 4
  output :fcl_fdp_thrtnpc_sel_tnpc_l, width: 4
  output :fcl_fdp_thrtnpc_sel_npcw_l, width: 4
  output :fcl_fdp_thrtnpc_sel_pcf_l, width: 4
  output :fcl_fdp_thrtnpc_sel_old_l, width: 4
  output :fcl_fdp_thr_s1_l, width: 4
  output :fcl_fdp_next_thr_bf_l, width: 4
  output :fcl_fdp_next_ctxt_bf_l, width: 4
  output :fcl_fdp_nirthr_s1_l, width: 4
  output :fcl_fdp_thr_s2_l, width: 4
  output :fcl_fdp_tpcbf_sel_pcp4_bf_l, width: 4
  output :fcl_fdp_tpcbf_sel_brpc_bf_l, width: 4
  output :fcl_fdp_tpcbf_sel_trap_bf_l, width: 4
  output :fcl_fdp_tpcbf_sel_old_bf_l, width: 4
  output :fcl_fdp_pcbf_sel_nosw_bf_l
  output :fcl_fdp_pcbf_sel_swpc_bf_l
  output :fcl_fdp_pcbf_sel_br_bf_l
  output :fcl_fdp_trrbpc_sel_trap_bf_l, width: 4
  output :fcl_fdp_trrbpc_sel_rb_bf_l, width: 4
  output :fcl_fdp_trrbpc_sel_err_bf_l, width: 4
  output :fcl_fdp_trrbpc_sel_pcs_bf_l, width: 4
  output :fcl_fdp_noswpc_sel_tnpc_l_bf
  output :fcl_fdp_noswpc_sel_old_l_bf
  output :fcl_fdp_noswpc_sel_inc_l_bf
  output :fcl_fdp_nextpcs_sel_pce_f_l, width: 4
  output :fcl_fdp_nextpcs_sel_pcd_f_l, width: 4
  output :fcl_fdp_nextpcs_sel_pcs_f_l, width: 4
  output :fcl_fdp_nextpcs_sel_pcf_f_l, width: 4
  output :fcl_fdp_inst_sel_curr_s_l
  output :fcl_fdp_inst_sel_switch_s_l
  output :fcl_fdp_inst_sel_nir_s_l
  output :fcl_fdp_inst_sel_nop_s_l
  output :fcl_fdp_tinst_sel_curr_s_l, width: 4
  output :fcl_fdp_tinst_sel_rb_s_l, width: 4
  output :fcl_fdp_tinst_sel_old_s_l, width: 4
  output :fcl_fdp_tinst_sel_ifq_s_l, width: 4
  output :fcl_fdp_dmpthr_l, width: 4
  output :fcl_fdp_ctxt_sel_dmp_bf_l
  output :fcl_fdp_ctxt_sel_sw_bf_l
  output :fcl_fdp_ctxt_sel_curr_bf_l
  output :fcl_fdp_rdsr_sel_pc_e_l
  output :fcl_fdp_rdsr_sel_thr_e_l
  output :fcl_fdp_rdsr_sel_ver_e_l
  output :so
  output :ifu_reset_l
  input :rclk
  input :grst_l
  input :arst_l
  input :se
  input :sehold
  input :si
  input :rst_tri_en
  input :tlu_ifu_flush_pipe_w
  input :exu_ifu_va_oor_m
  input :exu_ifu_oddwin_s, width: 4
  input :spu_ifu_ttype_tid_w2, width: 2
  input :spu_ifu_ttype_vld_w2
  input :spu_ifu_ttype_w2
  input :erb_fcl_spu_uetrap, width: 4
  input :exu_ifu_regz_e
  input :dcl_fcl_bcregz0_e
  input :dcl_fcl_bcregz1_e
  input :dtu_fcl_rollback_g
  input :dtu_fcl_retract_d
  input :dtu_fcl_br_inst_d
  input :dtu_fcl_sir_inst_e
  input :dtu_fcl_privop_e
  input :dtu_fcl_fpdis_e
  input :dtu_fcl_imask_hit_e
  input :dtu_fcl_illinst_e
  input :dtu_fcl_thr_active, width: 4
  input :dec_fcl_rdsr_sel_pc_d
  input :dec_fcl_rdsr_sel_thr_d
  input :ifq_fcl_wrreq_bf
  input :ifq_fcl_icd_wrreq_bf
  input :ifq_fcl_ictv_wrreq_bf
  input :ifq_fcl_rdreq_bf
  input :ifq_fcl_asi_tid_bf, width: 2
  input :ifq_fcl_asird_bf
  input :ifq_fcl_invreq_bf
  input :erb_fcl_itlb_ce_d1
  input :erb_dtu_ifeterr_d1
  input :erb_fcl_ifet_uevec_d1, width: 4
  input :erb_fcl_ue_trapvec, width: 4
  input :erb_fcl_ce_trapvec, width: 4
  input :dtu_fcl_nextthr_bf, width: 4
  input :dtu_fcl_ntr_s
  input :dtu_fcl_running_s
  input :dtu_fcl_flush_sonly_e
  input :fdp_fcl_swc_s2
  input :fdp_fcl_va2_bf
  input :itlb_fcl_tlbmiss_f_l
  input :itlb_fcl_priv_s1
  input :itlb_fcl_cp_s1
  input :itlb_fcl_imiss_s_l
  input :fdp_fcl_pc_oor_vec_f, width: 4
  input :fdp_fcl_pc_oor_e
  input :fdp_fcl_op_s, width: 2
  input :fdp_fcl_op3_s, width: 4
  input :fdp_fcl_ibit_s
  input :lsu_ifu_stallreq
  input :ffu_ifu_stallreq
  input :ifq_fcl_stallreq
  input :dtu_inst_anull_e
  input :ifq_fcl_fill_thr, width: 4
  input :ifq_fcl_flush_sonly_e
  input :tlu_ifu_trap_tid_w1, width: 2
  input :tlu_ifu_trappc_vld_w1
  input :tlu_ifu_trapnpc_vld_w1
  input :tlu_lsu_pstate_priv, width: 4
  input :tlu_lsu_pstate_am, width: 4
  input :tlu_hpstate_priv, width: 4
  input :tlu_lsu_redmode, width: 4
  input :tlu_hpstate_enb, width: 4
  input :lsu_ifu_addr_real_l, width: 4
  input :lsu_pid_state0, width: 3
  input :lsu_pid_state1, width: 3
  input :lsu_pid_state2, width: 3
  input :lsu_pid_state3, width: 3
  input :lsu_ifu_icache_en, width: 4
  input :lsu_ifu_dc_parity_error_w2
  input :lsu_ifu_t0_tlz
  input :lsu_ifu_t1_tlz
  input :lsu_ifu_t2_tlz
  input :lsu_ifu_t3_tlz
  input :tlu_ifu_hwint_i3, width: 4
  input :tlu_ifu_pstate_ie, width: 4
  input :tlu_ifu_sftint_vld, width: 4
  input :tlu_ifu_hintp_vld, width: 4
  input :tlu_ifu_rerr_vld, width: 4
  input :tlu_ifu_rstthr_i2, width: 4
  input :tlu_ifu_rstint_i2
  input :tlu_ifu_resumint_i2
  input :tlu_ifu_nukeint_i2
  input :tlu_itlb_wr_vld_g
  input :tlu_itlb_dmp_vld_g
  input :tlu_itlb_dmp_all_g
  input :tlu_itlb_data_rd_g
  input :tlu_itlb_tag_rd_g
  input :tlu_itlb_invalidate_all_g
  input :tlu_fcl_dmp_pid_bf, width: 3
  input :tlu_fcl_dmp_real_bf
  input :tlu_idtlb_dmp_thrid_g, width: 2
  input :exu_ifu_ecc_ce_m
  input :ffu_ifu_fst_ce_w

  wire :sw_itlb_real
  wire :sw_itlb_am
  wire :this_itlb_real
  wire :itlb_on
  wire :xlate_en, width: 4
  wire :xlate_en_d1, width: 4
  wire :sw_pid_bf, width: 3
  wire :curr_pid_bf, width: 3
  wire :pid_sel_sw
  wire :pid_sel_curr
  wire :pid_sel_dmp
  wire :itlb_access_gnt
  wire :itlb_access_en
  wire :itlb_write_en
  wire :ctxt_sel_dmp
  wire :itlb_access_done
  wire :itlb_write_done
  wire :itlb_rd_access_done
  wire :itlb_rd_access_done_d1
  wire :itlb_rd_access_done_d2
  wire :itlb_rd_req_bf
  wire :itlb_rd_req_f
  wire :itlb_data_rd_f
  wire :itlb_data_rd_s
  wire :asi_tid_bf, width: 2
  wire :spu_tid_w2, width: 2
  wire :fetch_bf
  wire :allow_ifq_access_icd_bf
  wire :inst_access_bf
  wire :ia1_bf
  wire :ia0_bf
  wire :no_instacc_bf
  wire :cam_vld_bf
  wire :tlb_invall_bf
  wire :tlb_invall_f
  wire :inst_vld_bf
  wire :rdreq_bf
  wire :rdreq_f
  wire :ic_wrreq_bf
  wire :running_s2
  wire :valid_s
  wire :running_s1
  wire :ely_running_s1
  wire :running_d
  wire :running_e
  wire :running_m
  wire :inst_vld_f
  wire :inst_vld_s
  wire :inst_vld_s_crit
  wire :inst_vld_s1
  wire :inst_vld_s2
  wire :inst_vld_d
  wire :inst_vld_d_crit
  wire :inst_vld_d1
  wire :inst_vld_e
  wire :inst_vld_qual_e
  wire :inst_vld_m
  wire :inst_vld_w
  wire :inst_vld_w_crit
  wire :no_iftrap_m
  wire :no_iftrap_w
  wire :stall_f
  wire :stall_s1
  wire :stall_s1_nxt
  wire :ely_stall_thisthr_f
  wire :part_stall_thisthr_f
  wire :stall_thisthr_f
  wire :rdreq_s1
  wire :usenir_bf
  wire :usenir_f
  wire :usenir_s1
  wire :tinst_vld_s, width: 4
  wire :tinst_vld_nxt, width: 4
  wire :val_thr_s1, width: 4
  wire :val_thr_f, width: 4
  wire :thr_e_v2, width: 4
  wire :val_thr_e, width: 4
  wire :flush_sonly_qual_e
  wire :flush_sonly_all_m
  wire :flush_sonly_qual_m
  wire :ims_flush_sonly_m
  wire :ims_flush_sonly_w
  wire :ims_flush_coll_m
  wire :ims_flush_coll_w
  wire :flush_sonly_m
  wire :flush_pipe_w
  wire :kill_thread_d
  wire :kill_thread_m
  wire :kill_local_m
  wire :ely_kill_thread_s2
  wire :ely_kill_thread_m
  wire :kill_thread_s2
  wire :clear_s_d1, width: 4
  wire :flush_thr_w, width: 4
  wire :late_flush_w2, width: 4
  wire :utrap_flush_w
  wire :utrap_flush_m
  wire :flush_pipe_w2
  wire :kill_curr_f
  wire :kill_curr_d
  wire :kill_curr_e
  wire :kill_curr_m
  wire :canthr_f, width: 4
  wire :canthr_s_early, width: 4
  wire :canthr_s, width: 4
  wire :canthr_sw
  wire :canthr_sm
  wire :canthr_sd
  wire :forcemiss_f
  wire :forcemiss_s1
  wire :icmiss_for_perf
  wire :ic_miss_s1
  wire :icache_en_d1, width: 4
  wire :icache_on_bf
  wire :icache_on_f
  wire :icache_on_s1
  wire :uncached_page_s1
  wire :imsto_thisthr_s1
  wire :iferrto_thisthr_d1
  wire :retract_iferr_d1
  wire :retract_iferr_qual_d1
  wire :retract_inst_d
  wire :retract_iferr_e
  wire :mark4rb_w
  wire :mark4rb_m
  wire :mark4rb_e
  wire :mark4rb_d
  wire :mark4rb_s
  wire :tlbmiss_s2, width: 4
  wire :tlbmiss_d, width: 4
  wire :nir_tlbmiss_vec, width: 4
  wire :nir_tlbmiss_next, width: 4
  wire :delay_slot_vec, width: 4
  wire :delay_slot_vec_nxt, width: 4
  wire :tlb_cam_miss_f
  wire :tlb_cam_miss_s1
  wire :nir_tlbmiss_s1
  wire :tlbmiss_s1_crit
  wire :tlbmiss_s1
  wire :cam_vld_f
  wire :cam_vld_s1
  wire :immu_fault_f
  wire :immu_miss_d
  wire :immu_miss_crit_d
  wire :immu_miss_qual_d
  wire :immu_miss_e
  wire :immu_miss_m
  wire :addr_real_e
  wire :itlb_addr_real_l, width: 4
  wire :itlb_addr_real, width: 4
  wire :pstate_am_d1, width: 4
  wire :pc_oor_s1
  wire :pc_oor_s2
  wire :pc_oor_s
  wire :pc_oor_f
  wire :set_oor_m
  wire :addr_mask_32b_m
  wire :priv_mode_s1
  wire :priv_mode_f
  wire :hpriv_mode_s1
  wire :hpriv_mode_w
  wire :hpriv_mode_w2
  wire :hpriv_mode_f
  wire :inst_acc_exc_s1
  wire :inst_acc_exc_d
  wire :inst_acc_exc_e
  wire :inst_acc_vec_s2, width: 4
  wire :inst_acc_vec_d, width: 4
  wire :priv_violtn_e
  wire :priv_violtn_m
  wire :trap_e
  wire :trap_m
  wire :ttype_sel_spuma_e
  wire :ttype_sel_spuenc_e
  wire :ttype_sel_corr_err_e
  wire :ttype_sel_unc_err_e
  wire :ttype_sel_res_err_e
  wire :ttype_sel_hstk_cmp_e
  wire :ttype_sel_pcoor_e
  wire :ttype_sel_immu_miss_e
  wire :ttype_sel_real_trans_e
  wire :ttype_sel_icache_err_e
  wire :ttype_sel_priv_viol_e
  wire :ttype_sel_privop_e
  wire :ttype_sel_illinst_e
  wire :ttype_sel_ibe_e
  wire :ttype_sel_sir_e
  wire :ttype_sel_fpdis_e
  wire :ttype_e, width: 9
  wire :next_nir_privvec, width: 4
  wire :nir_privvec, width: 4
  wire :nir_priv_s1
  wire :priv_inst_s1
  wire :tlzero_s2
  wire :tlzero_vec_d1, width: 4
  wire :nuke_thr_w
  wire :resum_thr_w
  wire :rst_thr_w
  wire :spu_thr, width: 4
  wire :async_rst_i3, width: 4
  wire :async_rst_i4, width: 4
  wire :next_rst_i2, width: 4
  wire :rstint_i2, width: 4
  wire :rstint_i3, width: 4
  wire :resumint_i2, width: 4
  wire :resumint_i3, width: 4
  wire :next_resum_i2, width: 4
  wire :nuke_thr_i2, width: 4
  wire :next_nuke_i2, width: 4
  wire :nuke_thr_i3, width: 4
  wire :next_sftint_i2, width: 4
  wire :next_hintp_i2, width: 4
  wire :next_rerr_i2, width: 4
  wire :next_hwint_i3, width: 4
  wire :sftint_i3, width: 4
  wire :hintp_i3, width: 4
  wire :rerr_i3, width: 4
  wire :hwint_i4, width: 4
  wire :next_ceint_i2, width: 4
  wire :ceint_i3, width: 4
  wire :next_ueint_i2, width: 4
  wire :ueint_i3, width: 4
  wire :next_spuint0_i2, width: 4
  wire :spuint0_i3, width: 4
  wire :next_spuint1_i2, width: 4
  wire :spuint1_i3, width: 4
  wire :intr_in_pipe, width: 4
  wire :hypv_int_en, width: 4
  wire :hypv_int_en_d1, width: 4
  wire :supv_int_en, width: 4
  wire :supv_int_en_d1, width: 4
  wire :ifet_ue_vec_d1, width: 4
  wire :ifet_ue_vec_e, width: 4
  wire :ifet_ue_e
  wire :any_intr_vec_f, width: 4
  wire :any_intr_vec_s, width: 4
  wire :intr_pending_nxt, width: 4
  wire :intr_pending_s, width: 4
  wire :supv_masked_intr_s, width: 4
  wire :hypv_masked_intr_s, width: 4
  wire :spuint0_m
  wire :spuint0_trap_m
  wire :spuint0_e
  wire :spuint0_qual_e
  wire :spuint0_w
  wire :spuint0_trap_w
  wire :spuint1_m
  wire :spuint1_trap_m
  wire :spuint1_e
  wire :spuint1_qual_e
  wire :spuint1_w
  wire :spuint1_trap_w
  wire :hwint_m
  wire :hwint_e
  wire :rstint_m
  wire :resumint_m
  wire :resumint_qual_m
  wire :sftint_m
  wire :sftint_e
  wire :sftint_qual_e
  wire :hintp_e
  wire :hintp_qual_e
  wire :hintp_m
  wire :rerr_e
  wire :rerr_qual_e
  wire :rerr_m
  wire :nuke_thr_m
  wire :nuke_thr_qual_m
  wire :ceint_m
  wire :ceint_trap_m
  wire :ceint_trap_w
  wire :ceint_qual_w
  wire :ceint_e
  wire :ceint_qual_e
  wire :ueint_m
  wire :ueint_trap_m
  wire :ueint_trap_w
  wire :ueint_qual_w
  wire :ueint_qual_e
  wire :ueint_e
  wire :disr_trap_m
  wire :rb_intr_m
  wire :rb_intr_w
  wire :any_intr_m
  wire :force_intr_s
  wire :intr_vld_s
  wire :intr_vld_d
  wire :intr_vld_e
  wire :intr_vld_m
  wire :intr_vld_w
  wire :intr_vld_qual_s
  wire :intr_vld_qual_d
  wire :intr_vld_qual_e
  wire :intr_vld_qual_m
  wire :kill_intr_f
  wire :kill_intr_d
  wire :kill_intr_e
  wire :rst_stallreq
  wire :rst_stallreq_l
  wire :all_stallreq
  wire :rst_itlb_stv_l
  wire :arst_vld_f
  wire :arst_vld_f_l
  wire :arst_vld_s
  wire :arst_vld_s_l
  wire :async_intr_vld_s
  wire :itlb_starv_alert
  wire :rst_sw_bf
  wire :rst_sw_bf_l
  wire :sw_for_real_rst_bf
  wire :rst_stallreq_d0
  wire :rst_stallreq_d1
  wire :rst_stallreq_d2
  wire :lsu_stallreq_d1
  wire :ffu_stallreq_d1
  wire :rstint_penc, width: 4
  wire :usep_bf
  wire :set_usen_bf
  wire :usen_iso_bf
  wire :usen_bf
  wire :va2_f
  wire :ntpc_thisthr
  wire :thr_usen_nxt, width: 4
  wire :thr_usen_bf, width: 4
  wire :brto_nxtthr_bf_l
  wire :sw_match_ne_norst
  wire :brtaken_buf_e
  wire :brtaken_unq_e
  wire :brtaken_e
  wire :brtaken_m
  wire :switch_bf
  wire :switch_qual_bf
  wire :switch_s2
  wire :rstt
  wire :swt
  wire :samet
  wire :thr_f_crit, width: 4
  wire :thr_f_dec, width: 4
  wire :thr_f_flop, width: 4
  wire :thr_f, width: 4
  wire :thr_bf, width: 4
  wire :thr_s1, width: 4
  wire :thr_s1_next, width: 4
  wire :dec_thr_s1_l, width: 4
  wire :thr_d, width: 4
  wire :thr_e, width: 4
  wire :thr_m, width: 4
  wire :thr_w2, width: 4
  wire :thr_w, width: 4
  wire :tm_fd_l
  wire :thr_match_fw
  wire :thr_match_fw2
  wire :thr_match_dw
  wire :thr_match_dw2
  wire :thr_match_em
  wire :thr_match_ew
  wire :thr_match_ew2
  wire :same_thr_mw2
  wire :thr_match_mw
  wire :thr_match_fm
  wire :thr_match_de
  wire :thr_match_dm
  wire :thr_match_fe
  wire :thr_match_fd
  wire :thr_match_fs1
  wire :thr_match_nw
  wire :thr_match_nd
  wire :thr_match_ne
  wire :rb2_inst_d
  wire :rb2_inst_e
  wire :rb1_inst_s
  wire :rb1_inst_d
  wire :rb0_inst_bf
  wire :rb0_inst_s
  wire :rt2_inst_e
  wire :rt1_inst_s
  wire :rt1_inst_d
  wire :rt0_inst_bf
  wire :rt0_inst_s
  wire :rb_w2, width: 4
  wire :rb_for_iferr_e, width: 4
  wire :rb_froms, width: 4
  wire :rb_frome, width: 4
  wire :rb_fromd, width: 4
  wire :rb_stg_s
  wire :rb_stg_d
  wire :rb_stg_d_crit
  wire :rb_stg_e
  wire :icadr_selbr_l
  wire :icadr_selsw_l
  wire :sw_or_async_stall
  wire :trap_thr, width: 4
  wire :load_tpc, width: 4
  wire :load_bpc, width: 4
  wire :load_pcp4, width: 4
  wire :irf_ce_w
  wire :irf_ce_m
  wire :any_ce_w
  wire :rb_stg_w
  wire :ce_cnt0, width: 4
  wire :ce_cnt0_nxt, width: 4
  wire :ce_cnt1, width: 4
  wire :ce_cnt1_nxt, width: 4
  wire :ce_cnt_rst, width: 4
  wire :ce_val0_d
  wire :ce_val1_d
  wire :disable_ce_e
  wire :disable_ce_d
  wire :ntpc_vld, width: 4
  wire :ntpc_vld_nxt, width: 4
  wire :sas_thrid_w, width: 2
  wire :rdsr_sel_pc_e
  wire :rdsr_sel_thr_e
  wire :trap_tid_w2, width: 2
  wire :trappc_vld_w2
  wire :trapnpc_vld_w2
  wire :fcl_reset
  wire :fcl_reset_l
  wire :clk
  wire :nextthr_bf_buf, width: 4
  wire :nextthr_final_bf, width: 4
  wire :tmne_10
  wire :tmne_32
  wire :brtaken_e_l
  wire :sw_or_async_stall_l
  wire :next_thr_bf_l, width: 4
  wire :nt_sel_rst
  wire :nextthr_final_bf_l, width: 4
  wire :rstff_si
  wire :real_reg_si, width: 4
  wire :xlate_reg_si, width: 4
  wire :swpid_mux_dout, width: 3
  wire :swpid_mux_sel0
  wire :swpid_mux_sel1
  wire :swpid_mux_sel2
  wire :swpid_mux_sel3
  wire :currpid_mux_dout, width: 3
  wire :currpid_mux_sel0
  wire :currpid_mux_sel1
  wire :currpid_mux_sel2
  wire :currpid_mux_sel3
  wire :ipid_mx_dout, width: 3
  wire :am_reg_si, width: 4
  wire :tlz_reg_din, width: 4
  wire :tlz_reg_q, width: 4
  wire :tlz_reg_si, width: 4
  wire :itlb_onf_ff_si
  wire :itlb_ons1_ff_si
  wire :itlbrstf_ff_si
  wire :tlb_gnt1_ff_si
  wire :tlb_rd_ff_si
  wire :tlb_wrt1_ff_si
  wire :tlb_rd1_ff_si
  wire :tlb_rd2_ff_si
  wire :asi_tid_reg_si, width: 2
  wire :tlb_rddf_ff_si
  wire :tlb_rdds_ff_si
  wire :ic_en_reg_si, width: 4
  wire :icef_ff_si
  wire :ices_ff_si
  wire :rdreq_ff_si
  wire :rdreqs1_ff_si
  wire :unf_ff_si
  wire :uns1_ff_si
  wire :inst_vld_ff_si
  wire :stalld_ff_si
  wire :tinst_reg_si, width: 4
  wire :rund_ff_si
  wire :eivd_ff_si
  wire :rune_ff_si
  wire :runm_ff_si
  wire :runw_ff_si
  wire :iw_ff_si
  wire :flshm_ff_si
  wire :imflshm_ff_si
  wire :imflshw_ff_si
  wire :fp_ff_si
  wire :cm_reg_si, width: 4
  wire :fpw2_reg_si, width: 4
  wire :miss_ff_si
  wire :icmd1_ff_si
  wire :tlbmsf_ff_si
  wire :tlbmiss_reg_si, width: 4
  wire :immu_misse_ff_si
  wire :immu_msm_ff_si
  wire :nirtlbm_reg_si, width: 4
  wire :amd_ff_si
  wire :oors1_ff_si
  wire :priv_ff_si
  wire :hprivd_ff_si
  wire :hprivw2_ff_si
  wire :instaccd_reg_si, width: 4
  wire :instacce_ff_si
  wire :privm_ff_si
  wire :nir_priv_reg_si, width: 4
  wire :d1vld_ff_si
  wire :ifuerr_reg_si, width: 4
  wire :tlzd_ff_si
  wire :trapm_ff_si
  wire :trapw_ff_si
  wire :ttype_reg_q, width: 9
  wire :ttype_reg_si, width: 9
  wire :asyrst4_reg_si, width: 4
  wire :stlreq_reg_din, width: 2
  wire :stlreq_reg_q, width: 2
  wire :stlreq_reg_si, width: 2
  wire :asyncr1_ff_si
  wire :asyncr2_ff_si
  wire :rstvlds_ff_si
  wire :sptid_reg_si, width: 2
  wire :rst_reg_si, width: 4
  wire :resum_reg_si, width: 4
  wire :nuke_reg_si, width: 4
  wire :sfti_reg_si, width: 4
  wire :hstki_reg_si, width: 4
  wire :reri_reg_si, width: 4
  wire :hwi_reg_si, width: 4
  wire :spui0_reg_si, width: 4
  wire :spui1_reg_si, width: 4
  wire :cei_reg_si, width: 4
  wire :uei_reg_si, width: 4
  wire :spvie_ff_si, width: 4
  wire :hpvie_ff_si, width: 4
  wire :ipend_reg_si, width: 4
  wire :anyints_reg_si, width: 4
  wire :any_intrd_ff_si
  wire :intr_vlde_ff_si
  wire :intr_vldm_ff_si
  wire :intr_vldw_ff_si
  wire :rstw_ff_si
  wire :resumw_ff_si
  wire :nukw_ff_si
  wire :uem_ff_si
  wire :ueintw_ff_si
  wire :hintpm_ff_si
  wire :hwe_ff_si
  wire :spu1m_ff_si
  wire :spiw1_ff_si
  wire :spu0m_ff_si
  wire :spiw0_ff_si
  wire :swm_ff_si
  wire :cem_ff_si
  wire :ceintw_ff_si
  wire :rem_ff_si
  wire :rbint_ff_si
  wire :ds_reg_si, width: 4
  wire :va2_ff_si
  wire :thr_usen_reg_si, width: 4
  wire :sw_ff_si
  wire :tmfn_ff_si
  wire :nxttthr_mux_dout, width: 4
  wire :UZsize_tmne10_b1
  wire :UZsize_tmne10_b2
  wire :UZsize_tmne10_a1
  wire :UZsize_tmne10_a2
  wire :UZsize_tmne32_b1
  wire :UZsize_tmne32_b2
  wire :UZsize_tmne32_a1
  wire :UZsize_tmne32_a2
  wire :thrf_reg_si, width: 4
  wire :UZsize_tfcrit0_z
  wire :UZsize_tfcrit0_a
  wire :UZsize_tfcrit1_z
  wire :UZsize_tfcrit1_a
  wire :UZsize_tfcrit2_z
  wire :UZsize_tfcrit2_a
  wire :UZsize_tfcrit3_z
  wire :UZsize_tfcrit3_a
  wire :UZsize_tfncr0_z
  wire :UZsize_tfncr0_a
  wire :UZsize_tfncr1_z
  wire :UZsize_tfncr1_a
  wire :UZsize_tfncr2_z
  wire :UZsize_tfncr2_a
  wire :UZsize_tfncr3_z
  wire :UZsize_tfncr3_a
  wire :thrs1_reg_si, width: 4
  wire :thrd_reg_si, width: 4
  wire :thre_reg_si, width: 4
  wire :thre2_reg_si, width: 4
  wire :thrm_reg_si, width: 4
  wire :thrw_reg_si, width: 4
  wire :stmw2_ff_si
  wire :thrw2_reg_si, width: 4
  wire :rbe_ff_si
  wire :rte_ff_si
  wire :rbd_ff_si
  wire :rtd_ff_si
  wire :rbs_ff_si
  wire :rts_ff_si
  wire :rtiferr_ff_si
  wire :br_ff_si
  wire :UZfix_nthr_mx0_z
  wire :UZfix_nthr_mx0_d0
  wire :UZfix_nthr_mx0_d1
  wire :UZfix_nthr_mx1_z
  wire :UZfix_nthr_mx1_d0
  wire :UZfix_nthr_mx1_d1
  wire :UZfix_nthr_mx2_z
  wire :UZfix_nthr_mx2_d0
  wire :UZfix_nthr_mx2_d1
  wire :UZfix_nthr_mx3_z
  wire :UZfix_nthr_mx3_d0
  wire :UZfix_nthr_mx3_d1
  wire :UZsize_ntbf0_z
  wire :UZsize_ntbf0_a
  wire :UZsize_ntbf1_z
  wire :UZsize_ntbf1_a
  wire :UZsize_ntbf2_z
  wire :UZsize_ntbf2_a
  wire :UZsize_ntbf3_z
  wire :UZsize_ntbf3_a
  wire :UZfix_ntfmux0_z
  wire :UZfix_ntfmux0_d0
  wire :UZfix_ntfmux0_d1
  wire :UZsize_ntfin_buf0_z
  wire :UZsize_ntfin_buf0_a
  wire :UZfix_ntfmux1_z
  wire :UZfix_ntfmux1_d0
  wire :UZfix_ntfmux1_d1
  wire :UZsize_ntfin_buf1_z
  wire :UZsize_ntfin_buf1_a
  wire :UZfix_ntfmux2_z
  wire :UZfix_ntfmux2_d0
  wire :UZfix_ntfmux2_d1
  wire :UZsize_ntfin_buf2_z
  wire :UZsize_ntfin_buf2_a
  wire :UZfix_ntfmux3_z
  wire :UZfix_ntfmux3_d0
  wire :UZfix_ntfmux3_d1
  wire :UZsize_ntfin_buf3_z
  wire :UZsize_ntfin_buf3_a
  wire :ld_trp_reg_din, width: 2
  wire :ld_trp_reg_q, width: 2
  wire :ld_trp_reg_si, width: 2
  wire :trp_tid_reg_q, width: 2
  wire :trp_tid_reg_si, width: 2
  wire :irfcew_ff_si
  wire :markrb_reg_din, width: 2
  wire :markrb_reg_q, width: 2
  wire :markrb_reg_si, width: 2
  wire :flw_ff_si
  wire :cecnt_reg_din, width: 8
  wire :cecnt_reg_q, width: 8
  wire :cecnt_reg_si, width: 8
  wire :disce_ff_si
  wire :ntpcv_reg_si, width: 4
  wire :pcrsr_ff_si
  wire :thrrsr_ff_si
  wire :oddwin_ff_si
  wire :fcl_fdp_dmpthr_l_0_0
  wire :fcl_fdp_dmpthr_l_1_1
  wire :fcl_fdp_dmpthr_l_2_2
  wire :fcl_fdp_dmpthr_l_3_3
  wire :rstint_penc_0_0
  wire :rstint_penc_1_1
  wire :rstint_penc_2_2
  wire :rstint_penc_3_3
  wire :spu_thr_0_0
  wire :spu_thr_1_1
  wire :spu_thr_2_2
  wire :spu_thr_3_3
  wire :ifu_exu_tid_s2_0_0
  wire :ifu_exu_tid_s2_1_1
  wire :thr_s1_next_0_0
  wire :thr_s1_next_1_1
  wire :thr_s1_next_2_2
  wire :thr_s1_next_3_3
  wire :fcl_ifq_thr_s1_0_0
  wire :fcl_ifq_thr_s1_1_1
  wire :ifu_tlu_thrid_d_0_0
  wire :ifu_tlu_thrid_d_1_1
  wire :ifu_tlu_thrid_e_0_0
  wire :ifu_tlu_thrid_e_1_1
  wire :sas_thrid_w_0_0
  wire :sas_thrid_w_1_1
  wire :fcl_fdp_next_ctxt_bf_l_2_0, width: 3
  wire :fcl_fdp_next_ctxt_bf_l_3_3
  wire :trap_thr_0_0
  wire :trap_thr_1_1
  wire :trap_thr_2_2
  wire :trap_thr_3_3
  wire :thr_f_dec_0_0
  wire :thr_f_dec_3_1, width: 3
  wire :dec_thr_s1_l_0_0
  wire :dec_thr_s1_l_3_1, width: 3

  instance :rstff, DffrlAsync, SIZE: 1
  port :grst_l => [:rstff, :din]
  port :clk => [:rstff, :clk]
  port :arst_l => [:rstff, :rst_l]
  port [:rstff, :q] => :fcl_reset_l
  port :se => [:rstff, :se]
  port :rstff_si => [:rstff, :si]

  instance :real_reg, DffS73, SIZE: 4
  port :lsu_ifu_addr_real_l => [:real_reg, :din]
  port :clk => [:real_reg, :clk]
  port [:real_reg, :q] => :itlb_addr_real_l
  port :se => [:real_reg, :se]
  port :real_reg_si => [:real_reg, :si]

  instance :xlate_reg, DffS73, SIZE: 4
  port :xlate_en => [:xlate_reg, :din]
  port :clk => [:xlate_reg, :clk]
  port [:xlate_reg, :q] => :xlate_en_d1
  port :se => [:xlate_reg, :se]
  port :xlate_reg_si => [:xlate_reg, :si]

  instance :creal_mx, Mux3ds260, SIZE: 1
  port [:creal_mx, :dout] => :fcl_itlb_cam_real_bf
  port :sw_itlb_real => [:creal_mx, :in0]
  port :this_itlb_real => [:creal_mx, :in1]
  port :tlu_fcl_dmp_real_bf => [:creal_mx, :in2]
  port :pid_sel_sw => [:creal_mx, :sel0]
  port :pid_sel_curr => [:creal_mx, :sel1]
  port :pid_sel_dmp => [:creal_mx, :sel2]

  instance :swpid_mux, Mux4ds115, SIZE: 3
  port [:swpid_mux, :dout] => :swpid_mux_dout
  port :lsu_pid_state0 => [:swpid_mux, :in0]
  port :lsu_pid_state1 => [:swpid_mux, :in1]
  port :lsu_pid_state2 => [:swpid_mux, :in2]
  port :lsu_pid_state3 => [:swpid_mux, :in3]
  port :swpid_mux_sel0 => [:swpid_mux, :sel0]
  port :swpid_mux_sel1 => [:swpid_mux, :sel1]
  port :swpid_mux_sel2 => [:swpid_mux, :sel2]
  port :swpid_mux_sel3 => [:swpid_mux, :sel3]

  instance :currpid_mux, Mux4ds115, SIZE: 3
  port [:currpid_mux, :dout] => :currpid_mux_dout
  port :lsu_pid_state0 => [:currpid_mux, :in0]
  port :lsu_pid_state1 => [:currpid_mux, :in1]
  port :lsu_pid_state2 => [:currpid_mux, :in2]
  port :lsu_pid_state3 => [:currpid_mux, :in3]
  port :currpid_mux_sel0 => [:currpid_mux, :sel0]
  port :currpid_mux_sel1 => [:currpid_mux, :sel1]
  port :currpid_mux_sel2 => [:currpid_mux, :sel2]
  port :currpid_mux_sel3 => [:currpid_mux, :sel3]

  instance :ipid_mx, Mux3ds93, SIZE: 3
  port [:ipid_mx, :dout] => :ipid_mx_dout
  port :sw_pid_bf => [:ipid_mx, :in0]
  port :curr_pid_bf => [:ipid_mx, :in1]
  port :tlu_fcl_dmp_pid_bf => [:ipid_mx, :in2]
  port :pid_sel_sw => [:ipid_mx, :sel0]
  port :pid_sel_curr => [:ipid_mx, :sel1]
  port :pid_sel_dmp => [:ipid_mx, :sel2]

  instance :am_reg, DffS73, SIZE: 4
  port :tlu_lsu_pstate_am => [:am_reg, :din]
  port :clk => [:am_reg, :clk]
  port [:am_reg, :q] => :pstate_am_d1
  port :se => [:am_reg, :se]
  port :am_reg_si => [:am_reg, :si]

  instance :tlz_reg, DffS73, SIZE: 4
  port :tlz_reg_din => [:tlz_reg, :din]
  port :clk => [:tlz_reg, :clk]
  port [:tlz_reg, :q] => :tlz_reg_q
  port :se => [:tlz_reg, :se]
  port :tlz_reg_si => [:tlz_reg, :si]

  instance :itlb_onf_ff, DffS0, SIZE: 1
  port :cam_vld_bf => [:itlb_onf_ff, :din]
  port :clk => [:itlb_onf_ff, :clk]
  port [:itlb_onf_ff, :q] => :cam_vld_f
  port :se => [:itlb_onf_ff, :se]
  port :itlb_onf_ff_si => [:itlb_onf_ff, :si]

  instance :itlb_ons1_ff, DffS0, SIZE: 1
  port :cam_vld_f => [:itlb_ons1_ff, :din]
  port :clk => [:itlb_ons1_ff, :clk]
  port [:itlb_ons1_ff, :q] => :cam_vld_s1
  port :se => [:itlb_ons1_ff, :se]
  port :itlb_ons1_ff_si => [:itlb_ons1_ff, :si]

  instance :itlbrstf_ff, DffS0, SIZE: 1
  port :tlb_invall_bf => [:itlbrstf_ff, :din]
  port :clk => [:itlbrstf_ff, :clk]
  port [:itlbrstf_ff, :q] => :tlb_invall_f
  port :se => [:itlbrstf_ff, :se]
  port :itlbrstf_ff_si => [:itlbrstf_ff, :si]

  instance :starv_ctr, SparcIfuCtr5
  port [:starv_ctr, :limit] => :itlb_starv_alert
  port [:starv_ctr, :so] => :so
  port :clk => [:starv_ctr, :clk]
  port :se => [:starv_ctr, :se]
  port :si => [:starv_ctr, :si]
  port :rst_itlb_stv_l => [:starv_ctr, :rst_ctr_l]

  instance :tlb_gnt1_ff, DffS0, SIZE: 1
  port :itlb_access_gnt => [:tlb_gnt1_ff, :din]
  port :clk => [:tlb_gnt1_ff, :clk]
  port [:tlb_gnt1_ff, :q] => :itlb_access_done
  port :se => [:tlb_gnt1_ff, :se]
  port :tlb_gnt1_ff_si => [:tlb_gnt1_ff, :si]

  instance :tlb_rd_ff, DffS0, SIZE: 1
  port :itlb_rd_req_bf => [:tlb_rd_ff, :din]
  port :clk => [:tlb_rd_ff, :clk]
  port [:tlb_rd_ff, :q] => :itlb_rd_req_f
  port :se => [:tlb_rd_ff, :se]
  port :tlb_rd_ff_si => [:tlb_rd_ff, :si]

  instance :tlb_wrt1_ff, DffS0, SIZE: 1
  port :fcl_itlb_wr_vld_bf => [:tlb_wrt1_ff, :din]
  port :clk => [:tlb_wrt1_ff, :clk]
  port [:tlb_wrt1_ff, :q] => :itlb_write_done
  port :se => [:tlb_wrt1_ff, :se]
  port :tlb_wrt1_ff_si => [:tlb_wrt1_ff, :si]

  instance :tlb_rd1_ff, DffS0, SIZE: 1
  port :itlb_rd_access_done => [:tlb_rd1_ff, :din]
  port :clk => [:tlb_rd1_ff, :clk]
  port [:tlb_rd1_ff, :q] => :itlb_rd_access_done_d1
  port :se => [:tlb_rd1_ff, :se]
  port :tlb_rd1_ff_si => [:tlb_rd1_ff, :si]

  instance :tlb_rd2_ff, DffS0, SIZE: 1
  port :itlb_rd_access_done_d1 => [:tlb_rd2_ff, :din]
  port :clk => [:tlb_rd2_ff, :clk]
  port [:tlb_rd2_ff, :q] => :itlb_rd_access_done_d2
  port :se => [:tlb_rd2_ff, :se]
  port :tlb_rd2_ff_si => [:tlb_rd2_ff, :si]

  instance :asi_tid_reg, DffS76, SIZE: 2
  port :asi_tid_bf => [:asi_tid_reg, :din]
  port :clk => [:asi_tid_reg, :clk]
  port [:asi_tid_reg, :q] => :fcl_erb_asi_tid_f
  port :se => [:asi_tid_reg, :se]
  port :asi_tid_reg_si => [:asi_tid_reg, :si]

  instance :tlb_rddf_ff, DffS0, SIZE: 1
  port :fcl_itlb_data_rd_vld_bf => [:tlb_rddf_ff, :din]
  port :clk => [:tlb_rddf_ff, :clk]
  port [:tlb_rddf_ff, :q] => :itlb_data_rd_f
  port :se => [:tlb_rddf_ff, :se]
  port :tlb_rddf_ff_si => [:tlb_rddf_ff, :si]

  instance :tlb_rdds_ff, DffS0, SIZE: 1
  port :itlb_data_rd_f => [:tlb_rdds_ff, :din]
  port :clk => [:tlb_rdds_ff, :clk]
  port [:tlb_rdds_ff, :q] => :itlb_data_rd_s
  port :se => [:tlb_rdds_ff, :se]
  port :tlb_rdds_ff_si => [:tlb_rdds_ff, :si]

  instance :ic_en_reg, DffS73, SIZE: 4
  port :lsu_ifu_icache_en => [:ic_en_reg, :din]
  port :clk => [:ic_en_reg, :clk]
  port [:ic_en_reg, :q] => :icache_en_d1
  port :se => [:ic_en_reg, :se]
  port :ic_en_reg_si => [:ic_en_reg, :si]

  instance :icef_ff, DffS0, SIZE: 1
  port :icache_on_bf => [:icef_ff, :din]
  port :clk => [:icef_ff, :clk]
  port [:icef_ff, :q] => :icache_on_f
  port :se => [:icef_ff, :se]
  port :icef_ff_si => [:icef_ff, :si]

  instance :ices_ff, DffS0, SIZE: 1
  port :icache_on_f => [:ices_ff, :din]
  port :clk => [:ices_ff, :clk]
  port [:ices_ff, :q] => :icache_on_s1
  port :se => [:ices_ff, :se]
  port :ices_ff_si => [:ices_ff, :si]

  instance :rdreq_ff, DffrS246, SIZE: 1
  port :rdreq_bf => [:rdreq_ff, :din]
  port :clk => [:rdreq_ff, :clk]
  port :fcl_reset => [:rdreq_ff, :rst]
  port [:rdreq_ff, :q] => :rdreq_f
  port :se => [:rdreq_ff, :se]
  port :rdreq_ff_si => [:rdreq_ff, :si]

  instance :rdreqs1_ff, DffS0, SIZE: 1
  port :rdreq_f => [:rdreqs1_ff, :din]
  port :clk => [:rdreqs1_ff, :clk]
  port [:rdreqs1_ff, :q] => :rdreq_s1
  port :se => [:rdreqs1_ff, :se]
  port :rdreqs1_ff_si => [:rdreqs1_ff, :si]

  instance :unf_ff, DffrS246, SIZE: 1
  port :usenir_bf => [:unf_ff, :din]
  port :clk => [:unf_ff, :clk]
  port :fcl_reset => [:unf_ff, :rst]
  port [:unf_ff, :q] => :usenir_f
  port :se => [:unf_ff, :se]
  port :unf_ff_si => [:unf_ff, :si]

  instance :uns1_ff, DffS0, SIZE: 1
  port :usenir_f => [:uns1_ff, :din]
  port :clk => [:uns1_ff, :clk]
  port [:uns1_ff, :q] => :usenir_s1
  port :se => [:uns1_ff, :se]
  port :uns1_ff_si => [:uns1_ff, :si]

  instance :inst_vld_ff, DffS0, SIZE: 1
  port :inst_vld_bf => [:inst_vld_ff, :din]
  port :clk => [:inst_vld_ff, :clk]
  port [:inst_vld_ff, :q] => :inst_vld_f
  port :se => [:inst_vld_ff, :se]
  port :inst_vld_ff_si => [:inst_vld_ff, :si]

  instance :stalld_ff, DffS0, SIZE: 1
  port :stall_s1_nxt => [:stalld_ff, :din]
  port :clk => [:stalld_ff, :clk]
  port [:stalld_ff, :q] => :stall_s1
  port :se => [:stalld_ff, :se]
  port :stalld_ff_si => [:stalld_ff, :si]

  instance :tinst_reg, DffrS247, SIZE: 4
  port :tinst_vld_nxt => [:tinst_reg, :din]
  port :clk => [:tinst_reg, :clk]
  port :fcl_reset => [:tinst_reg, :rst]
  port [:tinst_reg, :q] => :tinst_vld_s
  port :se => [:tinst_reg, :se]
  port :tinst_reg_si => [:tinst_reg, :si]

  instance :rund_ff, DffS0, SIZE: 1
  port :running_s2 => [:rund_ff, :din]
  port :clk => [:rund_ff, :clk]
  port [:rund_ff, :q] => :inst_vld_d
  port :se => [:rund_ff, :se]
  port :rund_ff_si => [:rund_ff, :si]

  instance :eivd_ff, DffS0, SIZE: 1
  port :running_s2 => [:eivd_ff, :din]
  port :clk => [:eivd_ff, :clk]
  port [:eivd_ff, :q] => :inst_vld_d_crit
  port :se => [:eivd_ff, :se]
  port :eivd_ff_si => [:eivd_ff, :si]

  instance :rune_ff, DffS0, SIZE: 1
  port :running_d => [:rune_ff, :din]
  port :clk => [:rune_ff, :clk]
  port [:rune_ff, :q] => :inst_vld_e
  port :se => [:rune_ff, :se]
  port :rune_ff_si => [:rune_ff, :si]

  instance :runm_ff, DffS0, SIZE: 1
  port :running_e => [:runm_ff, :din]
  port :clk => [:runm_ff, :clk]
  port [:runm_ff, :q] => :inst_vld_m
  port :se => [:runm_ff, :se]
  port :runm_ff_si => [:runm_ff, :si]

  instance :runw_ff, DffS0, SIZE: 1
  port :running_m => [:runw_ff, :din]
  port :clk => [:runw_ff, :clk]
  port [:runw_ff, :q] => :inst_vld_w
  port :se => [:runw_ff, :se]
  port :runw_ff_si => [:runw_ff, :si]

  instance :iw_ff, DffS0, SIZE: 1
  port :running_m => [:iw_ff, :din]
  port :clk => [:iw_ff, :clk]
  port [:iw_ff, :q] => :inst_vld_w_crit
  port :se => [:iw_ff, :se]
  port :iw_ff_si => [:iw_ff, :si]

  instance :flshm_ff, DffS0, SIZE: 1
  port :flush_sonly_qual_e => [:flshm_ff, :din]
  port :clk => [:flshm_ff, :clk]
  port [:flshm_ff, :q] => :flush_sonly_m
  port :se => [:flshm_ff, :se]
  port :flshm_ff_si => [:flshm_ff, :si]

  instance :imflshm_ff, DffS0, SIZE: 1
  port :ifq_fcl_flush_sonly_e => [:imflshm_ff, :din]
  port :clk => [:imflshm_ff, :clk]
  port [:imflshm_ff, :q] => :ims_flush_sonly_m
  port :se => [:imflshm_ff, :se]
  port :imflshm_ff_si => [:imflshm_ff, :si]

  instance :imflshw_ff, DffS0, SIZE: 1
  port :ims_flush_coll_m => [:imflshw_ff, :din]
  port :clk => [:imflshw_ff, :clk]
  port [:imflshw_ff, :q] => :ims_flush_sonly_w
  port :se => [:imflshw_ff, :se]
  port :imflshw_ff_si => [:imflshw_ff, :si]

  instance :fp_ff, DffS0, SIZE: 1
  port :flush_pipe_w => [:fp_ff, :din]
  port :clk => [:fp_ff, :clk]
  port [:fp_ff, :q] => :flush_pipe_w2
  port :se => [:fp_ff, :se]
  port :fp_ff_si => [:fp_ff, :si]

  instance :cm_reg, DffS73, SIZE: 4
  port :canthr_f => [:cm_reg, :din]
  port :clk => [:cm_reg, :clk]
  port [:cm_reg, :q] => :canthr_s_early
  port :se => [:cm_reg, :se]
  port :cm_reg_si => [:cm_reg, :si]

  instance :fpw2_reg, DffS73, SIZE: 4
  port :flush_thr_w => [:fpw2_reg, :din]
  port :clk => [:fpw2_reg, :clk]
  port [:fpw2_reg, :q] => :late_flush_w2
  port :se => [:fpw2_reg, :se]
  port :fpw2_reg_si => [:fpw2_reg, :si]

  instance :miss_ff, DffrS246, SIZE: 1
  port :forcemiss_f => [:miss_ff, :din]
  port :clk => [:miss_ff, :clk]
  port :fcl_reset => [:miss_ff, :rst]
  port [:miss_ff, :q] => :forcemiss_s1
  port :se => [:miss_ff, :se]
  port :miss_ff_si => [:miss_ff, :si]

  instance :icmd1_ff, DffS0, SIZE: 1
  port :icmiss_for_perf => [:icmd1_ff, :din]
  port :clk => [:icmd1_ff, :clk]
  port [:icmd1_ff, :q] => :ifu_tlu_icmiss_e
  port :se => [:icmd1_ff, :se]
  port :icmd1_ff_si => [:icmd1_ff, :si]

  instance :tlbmsf_ff, DffS0, SIZE: 1
  port :tlb_cam_miss_f => [:tlbmsf_ff, :din]
  port :clk => [:tlbmsf_ff, :clk]
  port [:tlbmsf_ff, :q] => :tlb_cam_miss_s1
  port :se => [:tlbmsf_ff, :se]
  port :tlbmsf_ff_si => [:tlbmsf_ff, :si]

  instance :tlbmiss_reg, DffrS247, SIZE: 4
  port :tlbmiss_s2 => [:tlbmiss_reg, :din]
  port :clk => [:tlbmiss_reg, :clk]
  port :fcl_reset => [:tlbmiss_reg, :rst]
  port [:tlbmiss_reg, :q] => :tlbmiss_d
  port :se => [:tlbmiss_reg, :se]
  port :tlbmiss_reg_si => [:tlbmiss_reg, :si]

  instance :immu_misse_ff, DffS0, SIZE: 1
  port :immu_miss_qual_d => [:immu_misse_ff, :din]
  port :clk => [:immu_misse_ff, :clk]
  port [:immu_misse_ff, :q] => :immu_miss_e
  port :se => [:immu_misse_ff, :se]
  port :immu_misse_ff_si => [:immu_misse_ff, :si]

  instance :immu_msm_ff, DffS0, SIZE: 1
  port :immu_miss_e => [:immu_msm_ff, :din]
  port :clk => [:immu_msm_ff, :clk]
  port [:immu_msm_ff, :q] => :immu_miss_m
  port :se => [:immu_msm_ff, :se]
  port :immu_msm_ff_si => [:immu_msm_ff, :si]

  instance :nirtlbm_reg, DffrS247, SIZE: 4
  port :nir_tlbmiss_next => [:nirtlbm_reg, :din]
  port :clk => [:nirtlbm_reg, :clk]
  port :fcl_reset => [:nirtlbm_reg, :rst]
  port [:nirtlbm_reg, :q] => :nir_tlbmiss_vec
  port :se => [:nirtlbm_reg, :se]
  port :nirtlbm_reg_si => [:nirtlbm_reg, :si]

  instance :amd_ff, DffS0, SIZE: 1
  port :fcl_fdp_mask32b_f => [:amd_ff, :din]
  port :clk => [:amd_ff, :clk]
  port [:amd_ff, :q] => :fcl_fdp_addr_mask_d
  port :se => [:amd_ff, :se]
  port :amd_ff_si => [:amd_ff, :si]

  instance :oors1_ff, DffS0, SIZE: 1
  port :pc_oor_f => [:oors1_ff, :din]
  port :clk => [:oors1_ff, :clk]
  port [:oors1_ff, :q] => :pc_oor_s1
  port :se => [:oors1_ff, :se]
  port :oors1_ff_si => [:oors1_ff, :si]

  instance :priv_ff, DffS0, SIZE: 1
  port :priv_mode_f => [:priv_ff, :din]
  port :clk => [:priv_ff, :clk]
  port [:priv_ff, :q] => :priv_mode_s1
  port :se => [:priv_ff, :se]
  port :priv_ff_si => [:priv_ff, :si]

  instance :hprivd_ff, DffS0, SIZE: 1
  port :hpriv_mode_f => [:hprivd_ff, :din]
  port :clk => [:hprivd_ff, :clk]
  port [:hprivd_ff, :q] => :hpriv_mode_s1
  port :se => [:hprivd_ff, :se]
  port :hprivd_ff_si => [:hprivd_ff, :si]

  instance :hprivw2_ff, DffS0, SIZE: 1
  port :hpriv_mode_w => [:hprivw2_ff, :din]
  port :clk => [:hprivw2_ff, :clk]
  port [:hprivw2_ff, :q] => :hpriv_mode_w2
  port :se => [:hprivw2_ff, :se]
  port :hprivw2_ff_si => [:hprivw2_ff, :si]

  instance :instaccd_reg, DffrS247, SIZE: 4
  port :inst_acc_vec_s2 => [:instaccd_reg, :din]
  port :clk => [:instaccd_reg, :clk]
  port :fcl_reset => [:instaccd_reg, :rst]
  port [:instaccd_reg, :q] => :inst_acc_vec_d
  port :se => [:instaccd_reg, :se]
  port :instaccd_reg_si => [:instaccd_reg, :si]

  instance :instacce_ff, DffS0, SIZE: 1
  port :inst_acc_exc_d => [:instacce_ff, :din]
  port :clk => [:instacce_ff, :clk]
  port [:instacce_ff, :q] => :inst_acc_exc_e
  port :se => [:instacce_ff, :se]
  port :instacce_ff_si => [:instacce_ff, :si]

  instance :privm_ff, DffS0, SIZE: 1
  port :priv_violtn_e => [:privm_ff, :din]
  port :clk => [:privm_ff, :clk]
  port [:privm_ff, :q] => :priv_violtn_m
  port :se => [:privm_ff, :se]
  port :privm_ff_si => [:privm_ff, :si]

  instance :nir_priv_reg, DffrS247, SIZE: 4
  port :next_nir_privvec => [:nir_priv_reg, :din]
  port :clk => [:nir_priv_reg, :clk]
  port :fcl_reset => [:nir_priv_reg, :rst]
  port [:nir_priv_reg, :q] => :nir_privvec
  port :se => [:nir_priv_reg, :se]
  port :nir_priv_reg_si => [:nir_priv_reg, :si]

  instance :d1vld_ff, DffS0, SIZE: 1
  port :running_s1 => [:d1vld_ff, :din]
  port :clk => [:d1vld_ff, :clk]
  port [:d1vld_ff, :q] => :inst_vld_d1
  port :se => [:d1vld_ff, :se]
  port :d1vld_ff_si => [:d1vld_ff, :si]

  instance :ifuerr_reg, DffrS247, SIZE: 4
  port :ifet_ue_vec_d1 => [:ifuerr_reg, :din]
  port :clk => [:ifuerr_reg, :clk]
  port :fcl_reset => [:ifuerr_reg, :rst]
  port [:ifuerr_reg, :q] => :ifet_ue_vec_e
  port :se => [:ifuerr_reg, :se]
  port :ifuerr_reg_si => [:ifuerr_reg, :si]

  instance :tlzd_ff, DffS0, SIZE: 1
  port :tlzero_s2 => [:tlzd_ff, :din]
  port :clk => [:tlzd_ff, :clk]
  port [:tlzd_ff, :q] => :fcl_dtu_tlzero_d
  port :se => [:tlzd_ff, :se]
  port :tlzd_ff_si => [:tlzd_ff, :si]

  instance :trapm_ff, DffS0, SIZE: 1
  port :trap_e => [:trapm_ff, :din]
  port :clk => [:trapm_ff, :clk]
  port [:trapm_ff, :q] => :trap_m
  port :se => [:trapm_ff, :se]
  port :trapm_ff_si => [:trapm_ff, :si]

  instance :trapw_ff, DffS0, SIZE: 1
  port :no_iftrap_m => [:trapw_ff, :din]
  port :clk => [:trapw_ff, :clk]
  port [:trapw_ff, :q] => :no_iftrap_w
  port :se => [:trapw_ff, :se]
  port :trapw_ff_si => [:trapw_ff, :si]

  instance :ttype_reg, DffS82, SIZE: 9
  port :ttype_e => [:ttype_reg, :din]
  port :clk => [:ttype_reg, :clk]
  port [:ttype_reg, :q] => :ttype_reg_q
  port :se => [:ttype_reg, :se]
  port :ttype_reg_si => [:ttype_reg, :si]

  instance :asyrst4_reg, DffS73, SIZE: 4
  port :async_rst_i3 => [:asyrst4_reg, :din]
  port :clk => [:asyrst4_reg, :clk]
  port [:asyrst4_reg, :q] => :async_rst_i4
  port :se => [:asyrst4_reg, :se]
  port :asyrst4_reg_si => [:asyrst4_reg, :si]

  instance :stlreq_reg, DffS76, SIZE: 2
  port :stlreq_reg_din => [:stlreq_reg, :din]
  port :clk => [:stlreq_reg, :clk]
  port [:stlreq_reg, :q] => :stlreq_reg_q
  port :se => [:stlreq_reg, :se]
  port :stlreq_reg_si => [:stlreq_reg, :si]

  instance :asyncr1_ff, DffS0, SIZE: 1
  port :rst_stallreq_d0 => [:asyncr1_ff, :din]
  port :clk => [:asyncr1_ff, :clk]
  port [:asyncr1_ff, :q] => :rst_stallreq_d1
  port :se => [:asyncr1_ff, :se]
  port :asyncr1_ff_si => [:asyncr1_ff, :si]

  instance :UZsize_rstsw_n3, BwU1Nand34x
  port [:UZsize_rstsw_n3, :z] => :rst_sw_bf_l
  port :arst_vld_f_l => [:UZsize_rstsw_n3, :a]
  port :arst_vld_s_l => [:UZsize_rstsw_n3, :b]
  port :rst_stallreq_d1 => [:UZsize_rstsw_n3, :c]

  instance :asyncr2_ff, DffS0, SIZE: 1
  port :sw_for_real_rst_bf => [:asyncr2_ff, :din]
  port :clk => [:asyncr2_ff, :clk]
  port [:asyncr2_ff, :q] => :rst_stallreq_d2
  port :se => [:asyncr2_ff, :se]
  port :asyncr2_ff_si => [:asyncr2_ff, :si]

  instance :rstvlds_ff, DffS0, SIZE: 1
  port :arst_vld_f => [:rstvlds_ff, :din]
  port :clk => [:rstvlds_ff, :clk]
  port [:rstvlds_ff, :q] => :arst_vld_s
  port :se => [:rstvlds_ff, :se]
  port :rstvlds_ff_si => [:rstvlds_ff, :si]

  instance :sptid_reg, DffS76, SIZE: 2
  port :spu_ifu_ttype_tid_w2 => [:sptid_reg, :din]
  port :clk => [:sptid_reg, :clk]
  port [:sptid_reg, :q] => :spu_tid_w2
  port :se => [:sptid_reg, :se]
  port :sptid_reg_si => [:sptid_reg, :si]

  instance :rst_reg, DffrS247, SIZE: 4
  port :next_rst_i2 => [:rst_reg, :din]
  port :clk => [:rst_reg, :clk]
  port :fcl_reset => [:rst_reg, :rst]
  port [:rst_reg, :q] => :rstint_i3
  port :se => [:rst_reg, :se]
  port :rst_reg_si => [:rst_reg, :si]

  instance :resum_reg, DffrS247, SIZE: 4
  port :next_resum_i2 => [:resum_reg, :din]
  port :clk => [:resum_reg, :clk]
  port :fcl_reset => [:resum_reg, :rst]
  port [:resum_reg, :q] => :resumint_i3
  port :se => [:resum_reg, :se]
  port :resum_reg_si => [:resum_reg, :si]

  instance :nuke_reg, DffrS247, SIZE: 4
  port :next_nuke_i2 => [:nuke_reg, :din]
  port :clk => [:nuke_reg, :clk]
  port :fcl_reset => [:nuke_reg, :rst]
  port [:nuke_reg, :q] => :nuke_thr_i3
  port :se => [:nuke_reg, :se]
  port :nuke_reg_si => [:nuke_reg, :si]

  instance :sfti_reg, DffrS247, SIZE: 4
  port :next_sftint_i2 => [:sfti_reg, :din]
  port :clk => [:sfti_reg, :clk]
  port :fcl_reset => [:sfti_reg, :rst]
  port [:sfti_reg, :q] => :sftint_i3
  port :se => [:sfti_reg, :se]
  port :sfti_reg_si => [:sfti_reg, :si]

  instance :hstki_reg, DffrS247, SIZE: 4
  port :next_hintp_i2 => [:hstki_reg, :din]
  port :clk => [:hstki_reg, :clk]
  port :fcl_reset => [:hstki_reg, :rst]
  port [:hstki_reg, :q] => :hintp_i3
  port :se => [:hstki_reg, :se]
  port :hstki_reg_si => [:hstki_reg, :si]

  instance :reri_reg, DffrS247, SIZE: 4
  port :next_rerr_i2 => [:reri_reg, :din]
  port :clk => [:reri_reg, :clk]
  port :fcl_reset => [:reri_reg, :rst]
  port [:reri_reg, :q] => :rerr_i3
  port :se => [:reri_reg, :se]
  port :reri_reg_si => [:reri_reg, :si]

  instance :hwi_reg, DffrS247, SIZE: 4
  port :next_hwint_i3 => [:hwi_reg, :din]
  port :clk => [:hwi_reg, :clk]
  port :fcl_reset => [:hwi_reg, :rst]
  port [:hwi_reg, :q] => :hwint_i4
  port :se => [:hwi_reg, :se]
  port :hwi_reg_si => [:hwi_reg, :si]

  instance :spui0_reg, DffrS247, SIZE: 4
  port :next_spuint0_i2 => [:spui0_reg, :din]
  port :clk => [:spui0_reg, :clk]
  port :fcl_reset => [:spui0_reg, :rst]
  port [:spui0_reg, :q] => :spuint0_i3
  port :se => [:spui0_reg, :se]
  port :spui0_reg_si => [:spui0_reg, :si]

  instance :spui1_reg, DffrS247, SIZE: 4
  port :next_spuint1_i2 => [:spui1_reg, :din]
  port :clk => [:spui1_reg, :clk]
  port :fcl_reset => [:spui1_reg, :rst]
  port [:spui1_reg, :q] => :spuint1_i3
  port :se => [:spui1_reg, :se]
  port :spui1_reg_si => [:spui1_reg, :si]

  instance :cei_reg, DffrS247, SIZE: 4
  port :next_ceint_i2 => [:cei_reg, :din]
  port :clk => [:cei_reg, :clk]
  port :fcl_reset => [:cei_reg, :rst]
  port [:cei_reg, :q] => :ceint_i3
  port :se => [:cei_reg, :se]
  port :cei_reg_si => [:cei_reg, :si]

  instance :uei_reg, DffrS247, SIZE: 4
  port :next_ueint_i2 => [:uei_reg, :din]
  port :clk => [:uei_reg, :clk]
  port :fcl_reset => [:uei_reg, :rst]
  port [:uei_reg, :q] => :ueint_i3
  port :se => [:uei_reg, :se]
  port :uei_reg_si => [:uei_reg, :si]

  instance :spvie_ff, DffS73, SIZE: 4
  port :supv_int_en => [:spvie_ff, :din]
  port :clk => [:spvie_ff, :clk]
  port [:spvie_ff, :q] => :supv_int_en_d1
  port :se => [:spvie_ff, :se]
  port :spvie_ff_si => [:spvie_ff, :si]

  instance :hpvie_ff, DffS73, SIZE: 4
  port :hypv_int_en => [:hpvie_ff, :din]
  port :clk => [:hpvie_ff, :clk]
  port [:hpvie_ff, :q] => :hypv_int_en_d1
  port :se => [:hpvie_ff, :se]
  port :hpvie_ff_si => [:hpvie_ff, :si]

  instance :ipend_reg, DffrS247, SIZE: 4
  port :intr_pending_nxt => [:ipend_reg, :din]
  port :clk => [:ipend_reg, :clk]
  port :fcl_reset => [:ipend_reg, :rst]
  port [:ipend_reg, :q] => :intr_pending_s
  port :se => [:ipend_reg, :se]
  port :ipend_reg_si => [:ipend_reg, :si]

  instance :anyints_reg, DffS73, SIZE: 4
  port :any_intr_vec_f => [:anyints_reg, :din]
  port :clk => [:anyints_reg, :clk]
  port [:anyints_reg, :q] => :any_intr_vec_s
  port :se => [:anyints_reg, :se]
  port :anyints_reg_si => [:anyints_reg, :si]

  instance :any_intrd_ff, DffS0, SIZE: 1
  port :intr_vld_qual_s => [:any_intrd_ff, :din]
  port :clk => [:any_intrd_ff, :clk]
  port [:any_intrd_ff, :q] => :intr_vld_d
  port :se => [:any_intrd_ff, :se]
  port :any_intrd_ff_si => [:any_intrd_ff, :si]

  instance :intr_vlde_ff, DffS0, SIZE: 1
  port :intr_vld_qual_d => [:intr_vlde_ff, :din]
  port :clk => [:intr_vlde_ff, :clk]
  port [:intr_vlde_ff, :q] => :intr_vld_e
  port :se => [:intr_vlde_ff, :se]
  port :intr_vlde_ff_si => [:intr_vlde_ff, :si]

  instance :intr_vldm_ff, DffS0, SIZE: 1
  port :intr_vld_qual_e => [:intr_vldm_ff, :din]
  port :clk => [:intr_vldm_ff, :clk]
  port [:intr_vldm_ff, :q] => :intr_vld_m
  port :se => [:intr_vldm_ff, :se]
  port :intr_vldm_ff_si => [:intr_vldm_ff, :si]

  instance :intr_vldw_ff, DffS0, SIZE: 1
  port :intr_vld_qual_m => [:intr_vldw_ff, :din]
  port :clk => [:intr_vldw_ff, :clk]
  port [:intr_vldw_ff, :q] => :intr_vld_w
  port :se => [:intr_vldw_ff, :se]
  port :intr_vldw_ff_si => [:intr_vldw_ff, :si]

  instance :rstw_ff, DffS0, SIZE: 1
  port :rstint_m => [:rstw_ff, :din]
  port :clk => [:rstw_ff, :clk]
  port [:rstw_ff, :q] => :rst_thr_w
  port :se => [:rstw_ff, :se]
  port :rstw_ff_si => [:rstw_ff, :si]

  instance :resumw_ff, DffS0, SIZE: 1
  port :resumint_qual_m => [:resumw_ff, :din]
  port :clk => [:resumw_ff, :clk]
  port [:resumw_ff, :q] => :resum_thr_w
  port :se => [:resumw_ff, :se]
  port :resumw_ff_si => [:resumw_ff, :si]

  instance :nukw_ff, DffS0, SIZE: 1
  port :nuke_thr_qual_m => [:nukw_ff, :din]
  port :clk => [:nukw_ff, :clk]
  port [:nukw_ff, :q] => :nuke_thr_w
  port :se => [:nukw_ff, :se]
  port :nukw_ff_si => [:nukw_ff, :si]

  instance :uem_ff, DffS0, SIZE: 1
  port :ueint_qual_e => [:uem_ff, :din]
  port :clk => [:uem_ff, :clk]
  port [:uem_ff, :q] => :ueint_m
  port :se => [:uem_ff, :se]
  port :uem_ff_si => [:uem_ff, :si]

  instance :ueintw_ff, DffS0, SIZE: 1
  port :ueint_trap_m => [:ueintw_ff, :din]
  port :clk => [:ueintw_ff, :clk]
  port [:ueintw_ff, :q] => :ueint_trap_w
  port :se => [:ueintw_ff, :se]
  port :ueintw_ff_si => [:ueintw_ff, :si]

  instance :hintpm_ff, DffS0, SIZE: 1
  port :hintp_qual_e => [:hintpm_ff, :din]
  port :clk => [:hintpm_ff, :clk]
  port [:hintpm_ff, :q] => :hintp_m
  port :se => [:hintpm_ff, :se]
  port :hintpm_ff_si => [:hintpm_ff, :si]

  instance :hwe_ff, DffS0, SIZE: 1
  port :hwint_e => [:hwe_ff, :din]
  port :clk => [:hwe_ff, :clk]
  port [:hwe_ff, :q] => :hwint_m
  port :se => [:hwe_ff, :se]
  port :hwe_ff_si => [:hwe_ff, :si]

  instance :spu1m_ff, DffS0, SIZE: 1
  port :spuint1_qual_e => [:spu1m_ff, :din]
  port :clk => [:spu1m_ff, :clk]
  port [:spu1m_ff, :q] => :spuint1_m
  port :se => [:spu1m_ff, :se]
  port :spu1m_ff_si => [:spu1m_ff, :si]

  instance :spiw1_ff, DffS0, SIZE: 1
  port :spuint1_trap_m => [:spiw1_ff, :din]
  port :clk => [:spiw1_ff, :clk]
  port [:spiw1_ff, :q] => :spuint1_trap_w
  port :se => [:spiw1_ff, :se]
  port :spiw1_ff_si => [:spiw1_ff, :si]

  instance :spu0m_ff, DffS0, SIZE: 1
  port :spuint0_qual_e => [:spu0m_ff, :din]
  port :clk => [:spu0m_ff, :clk]
  port [:spu0m_ff, :q] => :spuint0_m
  port :se => [:spu0m_ff, :se]
  port :spu0m_ff_si => [:spu0m_ff, :si]

  instance :spiw0_ff, DffS0, SIZE: 1
  port :spuint0_trap_m => [:spiw0_ff, :din]
  port :clk => [:spiw0_ff, :clk]
  port [:spiw0_ff, :q] => :spuint0_trap_w
  port :se => [:spiw0_ff, :se]
  port :spiw0_ff_si => [:spiw0_ff, :si]

  instance :swm_ff, DffS0, SIZE: 1
  port :sftint_qual_e => [:swm_ff, :din]
  port :clk => [:swm_ff, :clk]
  port [:swm_ff, :q] => :sftint_m
  port :se => [:swm_ff, :se]
  port :swm_ff_si => [:swm_ff, :si]

  instance :cem_ff, DffS0, SIZE: 1
  port :ceint_qual_e => [:cem_ff, :din]
  port :clk => [:cem_ff, :clk]
  port [:cem_ff, :q] => :ceint_m
  port :se => [:cem_ff, :se]
  port :cem_ff_si => [:cem_ff, :si]

  instance :ceintw_ff, DffS0, SIZE: 1
  port :ceint_trap_m => [:ceintw_ff, :din]
  port :clk => [:ceintw_ff, :clk]
  port [:ceintw_ff, :q] => :ceint_trap_w
  port :se => [:ceintw_ff, :se]
  port :ceintw_ff_si => [:ceintw_ff, :si]

  instance :rem_ff, DffS0, SIZE: 1
  port :rerr_qual_e => [:rem_ff, :din]
  port :clk => [:rem_ff, :clk]
  port [:rem_ff, :q] => :rerr_m
  port :se => [:rem_ff, :se]
  port :rem_ff_si => [:rem_ff, :si]

  instance :rbint_ff, DffS0, SIZE: 1
  port :rb_intr_m => [:rbint_ff, :din]
  port :clk => [:rbint_ff, :clk]
  port [:rbint_ff, :q] => :rb_intr_w
  port :se => [:rbint_ff, :se]
  port :rbint_ff_si => [:rbint_ff, :si]

  instance :ds_reg, DffrS247, SIZE: 4
  port :delay_slot_vec_nxt => [:ds_reg, :din]
  port :clk => [:ds_reg, :clk]
  port :fcl_reset => [:ds_reg, :rst]
  port [:ds_reg, :q] => :delay_slot_vec
  port :se => [:ds_reg, :se]
  port :ds_reg_si => [:ds_reg, :si]

  instance :va2_ff, DffS0, SIZE: 1
  port :fdp_fcl_va2_bf => [:va2_ff, :din]
  port :clk => [:va2_ff, :clk]
  port [:va2_ff, :q] => :va2_f
  port :se => [:va2_ff, :se]
  port :va2_ff_si => [:va2_ff, :si]

  instance :thr_usen_reg, DffrS247, SIZE: 4
  port :thr_usen_nxt => [:thr_usen_reg, :din]
  port :clk => [:thr_usen_reg, :clk]
  port :fcl_reset => [:thr_usen_reg, :rst]
  port [:thr_usen_reg, :q] => :thr_usen_bf
  port :se => [:thr_usen_reg, :se]
  port :thr_usen_reg_si => [:thr_usen_reg, :si]

  instance :UZsize_swbuf, BwU1Buf20x
  port [:UZsize_swbuf, :z] => :switch_bf
  port :dtu_fcl_ntr_s => [:UZsize_swbuf, :a]

  instance :sw_ff, DffS0, SIZE: 1
  port :switch_qual_bf => [:sw_ff, :din]
  port :clk => [:sw_ff, :clk]
  port [:sw_ff, :q] => :switch_s2
  port :se => [:sw_ff, :se]
  port :sw_ff_si => [:sw_ff, :si]

  instance :tmfn_ff, DffS0, SIZE: 1
  port :switch_bf => [:tmfn_ff, :din]
  port :clk => [:tmfn_ff, :clk]
  port [:tmfn_ff, :q] => :tm_fd_l
  port :se => [:tmfn_ff, :se]
  port :tmfn_ff_si => [:tmfn_ff, :si]

  instance :nxttthr_mux, Mux3ds92, SIZE: 4
  port [:nxttthr_mux, :dout] => :nxttthr_mux_dout
  port :thr_f => [:nxttthr_mux, :in0]
  port :nextthr_bf_buf => [:nxttthr_mux, :in1]
  port :rstint_penc => [:nxttthr_mux, :in2]
  port :samet => [:nxttthr_mux, :sel0]
  port :swt => [:nxttthr_mux, :sel1]
  port :rstt => [:nxttthr_mux, :sel2]

  instance :UZsize_tmne10, BwU1Aoi222x
  port [:UZsize_tmne10, :z] => :tmne_10
  port :UZsize_tmne10_b1 => [:UZsize_tmne10, :b1]
  port :UZsize_tmne10_b2 => [:UZsize_tmne10, :b2]
  port :UZsize_tmne10_a1 => [:UZsize_tmne10, :a1]
  port :UZsize_tmne10_a2 => [:UZsize_tmne10, :a2]

  instance :UZsize_tmne32, BwU1Aoi222x
  port [:UZsize_tmne32, :z] => :tmne_32
  port :UZsize_tmne32_b1 => [:UZsize_tmne32, :b1]
  port :UZsize_tmne32_b2 => [:UZsize_tmne32, :b2]
  port :UZsize_tmne32_a1 => [:UZsize_tmne32, :a1]
  port :UZsize_tmne32_a2 => [:UZsize_tmne32, :a2]

  instance :UZsize_tmne30, BwU1Nand24x
  port [:UZsize_tmne30, :z] => :thr_match_ne
  port :tmne_10 => [:UZsize_tmne30, :a]
  port :tmne_32 => [:UZsize_tmne30, :b]

  instance :thrf_reg, DffS73, SIZE: 4
  port :thr_bf => [:thrf_reg, :din]
  port :clk => [:thrf_reg, :clk]
  port [:thrf_reg, :q] => :thr_f_flop
  port :se => [:thrf_reg, :se]
  port :thrf_reg_si => [:thrf_reg, :si]

  instance :UZsize_tfcrit0, BwU1Buf10x
  port [:UZsize_tfcrit0, :z] => :UZsize_tfcrit0_z
  port :UZsize_tfcrit0_a => [:UZsize_tfcrit0, :a]

  instance :UZsize_tfcrit1, BwU1Buf10x
  port [:UZsize_tfcrit1, :z] => :UZsize_tfcrit1_z
  port :UZsize_tfcrit1_a => [:UZsize_tfcrit1, :a]

  instance :UZsize_tfcrit2, BwU1Buf10x
  port [:UZsize_tfcrit2, :z] => :UZsize_tfcrit2_z
  port :UZsize_tfcrit2_a => [:UZsize_tfcrit2, :a]

  instance :UZsize_tfcrit3, BwU1Buf10x
  port [:UZsize_tfcrit3, :z] => :UZsize_tfcrit3_z
  port :UZsize_tfcrit3_a => [:UZsize_tfcrit3, :a]

  instance :UZsize_tfncr0, BwU1Buf10x
  port [:UZsize_tfncr0, :z] => :UZsize_tfncr0_z
  port :UZsize_tfncr0_a => [:UZsize_tfncr0, :a]

  instance :UZsize_tfncr1, BwU1Buf10x
  port [:UZsize_tfncr1, :z] => :UZsize_tfncr1_z
  port :UZsize_tfncr1_a => [:UZsize_tfncr1, :a]

  instance :UZsize_tfncr2, BwU1Buf10x
  port [:UZsize_tfncr2, :z] => :UZsize_tfncr2_z
  port :UZsize_tfncr2_a => [:UZsize_tfncr2, :a]

  instance :UZsize_tfncr3, BwU1Buf10x
  port [:UZsize_tfncr3, :z] => :UZsize_tfncr3_z
  port :UZsize_tfncr3_a => [:UZsize_tfncr3, :a]

  instance :thrs1_reg, DffS73, SIZE: 4
  port :thr_s1_next => [:thrs1_reg, :din]
  port :clk => [:thrs1_reg, :clk]
  port [:thrs1_reg, :q] => :thr_s1
  port :se => [:thrs1_reg, :se]
  port :thrs1_reg_si => [:thrs1_reg, :si]

  instance :thrd_reg, DffS73, SIZE: 4
  port :thr_s1_next => [:thrd_reg, :din]
  port :clk => [:thrd_reg, :clk]
  port [:thrd_reg, :q] => :thr_d
  port :se => [:thrd_reg, :se]
  port :thrd_reg_si => [:thrd_reg, :si]

  instance :thre_reg, DffrS247, SIZE: 4
  port :thr_d => [:thre_reg, :din]
  port :clk => [:thre_reg, :clk]
  port :fcl_reset => [:thre_reg, :rst]
  port [:thre_reg, :q] => :thr_e
  port :se => [:thre_reg, :se]
  port :thre_reg_si => [:thre_reg, :si]

  instance :thre2_reg, DffrS247, SIZE: 4
  port :thr_d => [:thre2_reg, :din]
  port :clk => [:thre2_reg, :clk]
  port :fcl_reset => [:thre2_reg, :rst]
  port [:thre2_reg, :q] => :thr_e_v2
  port :se => [:thre2_reg, :se]
  port :thre2_reg_si => [:thre2_reg, :si]

  instance :thrm_reg, DffS73, SIZE: 4
  port :thr_e => [:thrm_reg, :din]
  port :clk => [:thrm_reg, :clk]
  port [:thrm_reg, :q] => :thr_m
  port :se => [:thrm_reg, :se]
  port :thrm_reg_si => [:thrm_reg, :si]

  instance :thrw_reg, DffS73, SIZE: 4
  port :thr_m => [:thrw_reg, :din]
  port :clk => [:thrw_reg, :clk]
  port [:thrw_reg, :q] => :thr_w
  port :se => [:thrw_reg, :se]
  port :thrw_reg_si => [:thrw_reg, :si]

  instance :stmw2_ff, DffS0, SIZE: 1
  port :thr_match_ew => [:stmw2_ff, :din]
  port :clk => [:stmw2_ff, :clk]
  port [:stmw2_ff, :q] => :same_thr_mw2
  port :se => [:stmw2_ff, :se]
  port :stmw2_ff_si => [:stmw2_ff, :si]

  instance :thrw2_reg, DffS73, SIZE: 4
  port :thr_w => [:thrw2_reg, :din]
  port :clk => [:thrw2_reg, :clk]
  port [:thrw2_reg, :q] => :thr_w2
  port :se => [:thrw2_reg, :se]
  port :thrw2_reg_si => [:thrw2_reg, :si]

  instance :rbe_ff, DffS0, SIZE: 1
  port :rb2_inst_d => [:rbe_ff, :din]
  port :clk => [:rbe_ff, :clk]
  port [:rbe_ff, :q] => :rb2_inst_e
  port :se => [:rbe_ff, :se]
  port :rbe_ff_si => [:rbe_ff, :si]

  instance :rte_ff, DffS0, SIZE: 1
  port :retract_inst_d => [:rte_ff, :din]
  port :clk => [:rte_ff, :clk]
  port [:rte_ff, :q] => :rt2_inst_e
  port :se => [:rte_ff, :se]
  port :rte_ff_si => [:rte_ff, :si]

  instance :rbd_ff, DffS0, SIZE: 1
  port :rb1_inst_s => [:rbd_ff, :din]
  port :clk => [:rbd_ff, :clk]
  port [:rbd_ff, :q] => :rb1_inst_d
  port :se => [:rbd_ff, :se]
  port :rbd_ff_si => [:rbd_ff, :si]

  instance :rtd_ff, DffS0, SIZE: 1
  port :rt1_inst_s => [:rtd_ff, :din]
  port :clk => [:rtd_ff, :clk]
  port [:rtd_ff, :q] => :rt1_inst_d
  port :se => [:rtd_ff, :se]
  port :rtd_ff_si => [:rtd_ff, :si]

  instance :rbs_ff, DffS0, SIZE: 1
  port :rb0_inst_bf => [:rbs_ff, :din]
  port :clk => [:rbs_ff, :clk]
  port [:rbs_ff, :q] => :rb0_inst_s
  port :se => [:rbs_ff, :se]
  port :rbs_ff_si => [:rbs_ff, :si]

  instance :rts_ff, DffS0, SIZE: 1
  port :rt0_inst_bf => [:rts_ff, :din]
  port :clk => [:rts_ff, :clk]
  port [:rts_ff, :q] => :rt0_inst_s
  port :se => [:rts_ff, :se]
  port :rts_ff_si => [:rts_ff, :si]

  instance :rtiferr_ff, DffS0, SIZE: 1
  port :retract_iferr_qual_d1 => [:rtiferr_ff, :din]
  port :clk => [:rtiferr_ff, :clk]
  port [:rtiferr_ff, :q] => :retract_iferr_e
  port :se => [:rtiferr_ff, :se]
  port :rtiferr_ff_si => [:rtiferr_ff, :si]

  instance :UZsize_rbd_buf, BwU1Buf5x
  port [:UZsize_rbd_buf, :z] => :rb_stg_d
  port :rb_stg_d_crit => [:UZsize_rbd_buf, :a]

  instance :UZsize_bcbf, BwU1Buf20x
  port [:UZsize_bcbf, :z] => :fcl_dcl_regz_e
  port :exu_ifu_regz_e => [:UZsize_bcbf, :a]

  instance :UZsize_bcmux, BwU1Muxi216x
  port [:UZsize_bcmux, :z] => :brtaken_e_l
  port :dcl_fcl_bcregz0_e => [:UZsize_bcmux, :d0]
  port :dcl_fcl_bcregz1_e => [:UZsize_bcmux, :d1]
  port :exu_ifu_regz_e => [:UZsize_bcmux, :s]

  instance :UZsize_bcinv, BwU1Inv15x
  port [:UZsize_bcinv, :z] => :brtaken_e
  port :brtaken_e_l => [:UZsize_bcinv, :a]

  instance :UZsize_btbuf, BwU1Buf5x
  port [:UZsize_btbuf, :z] => :brtaken_unq_e
  port :brtaken_e => [:UZsize_btbuf, :a]

  instance :UZsize_btkn_ntl, BwU1Nand24x
  port [:UZsize_btkn_ntl, :z] => :brto_nxtthr_bf_l
  port :brtaken_e => [:UZsize_btkn_ntl, :a]
  port :thr_match_ne => [:UZsize_btkn_ntl, :b]

  instance :br_ff, DffS0, SIZE: 1
  port :brtaken_buf_e => [:br_ff, :din]
  port :clk => [:br_ff, :clk]
  port [:br_ff, :q] => :brtaken_m
  port :se => [:br_ff, :se]
  port :br_ff_si => [:br_ff, :si]

  instance :UZsize_swstl_aoi, BwU1Aoi214x
  port [:UZsize_swstl_aoi, :z] => :sw_or_async_stall_l
  port :switch_bf => [:UZsize_swstl_aoi, :b1]
  port :rst_stallreq_l => [:UZsize_swstl_aoi, :b2]
  port :rst_sw_bf => [:UZsize_swstl_aoi, :a]

  instance :UZfix_icad_br, BwU1Nand210x
  port [:UZfix_icad_br, :z] => :icadr_selbr_l
  port :brtaken_e => [:UZfix_icad_br, :a]
  port :sw_match_ne_norst => [:UZfix_icad_br, :b]

  instance :UZfix_icad_sw, BwU1Nand215x
  port [:UZfix_icad_sw, :z] => :icadr_selsw_l
  port :brto_nxtthr_bf_l => [:UZfix_icad_sw, :a]
  port :sw_or_async_stall => [:UZfix_icad_sw, :b]

  instance :UZfix_nthr_mx0, BwU1Muxi212x
  port [:UZfix_nthr_mx0, :z] => :UZfix_nthr_mx0_z
  port :UZfix_nthr_mx0_d0 => [:UZfix_nthr_mx0, :d0]
  port :UZfix_nthr_mx0_d1 => [:UZfix_nthr_mx0, :d1]
  port :nt_sel_rst => [:UZfix_nthr_mx0, :s]

  instance :UZfix_nthr_mx1, BwU1Muxi212x
  port [:UZfix_nthr_mx1, :z] => :UZfix_nthr_mx1_z
  port :UZfix_nthr_mx1_d0 => [:UZfix_nthr_mx1, :d0]
  port :UZfix_nthr_mx1_d1 => [:UZfix_nthr_mx1, :d1]
  port :nt_sel_rst => [:UZfix_nthr_mx1, :s]

  instance :UZfix_nthr_mx2, BwU1Muxi212x
  port [:UZfix_nthr_mx2, :z] => :UZfix_nthr_mx2_z
  port :UZfix_nthr_mx2_d0 => [:UZfix_nthr_mx2, :d0]
  port :UZfix_nthr_mx2_d1 => [:UZfix_nthr_mx2, :d1]
  port :nt_sel_rst => [:UZfix_nthr_mx2, :s]

  instance :UZfix_nthr_mx3, BwU1Muxi212x
  port [:UZfix_nthr_mx3, :z] => :UZfix_nthr_mx3_z
  port :UZfix_nthr_mx3_d0 => [:UZfix_nthr_mx3, :d0]
  port :UZfix_nthr_mx3_d1 => [:UZfix_nthr_mx3, :d1]
  port :nt_sel_rst => [:UZfix_nthr_mx3, :s]

  instance :UZsize_ntbf0, BwU1Buf20x
  port [:UZsize_ntbf0, :z] => :UZsize_ntbf0_z
  port :UZsize_ntbf0_a => [:UZsize_ntbf0, :a]

  instance :UZsize_ntbf1, BwU1Buf20x
  port [:UZsize_ntbf1, :z] => :UZsize_ntbf1_z
  port :UZsize_ntbf1_a => [:UZsize_ntbf1, :a]

  instance :UZsize_ntbf2, BwU1Buf20x
  port [:UZsize_ntbf2, :z] => :UZsize_ntbf2_z
  port :UZsize_ntbf2_a => [:UZsize_ntbf2, :a]

  instance :UZsize_ntbf3, BwU1Buf20x
  port [:UZsize_ntbf3, :z] => :UZsize_ntbf3_z
  port :UZsize_ntbf3_a => [:UZsize_ntbf3, :a]

  instance :UZfix_ntfmux0, BwU1Muxi212x
  port [:UZfix_ntfmux0, :z] => :UZfix_ntfmux0_z
  port :UZfix_ntfmux0_d0 => [:UZfix_ntfmux0, :d0]
  port :UZfix_ntfmux0_d1 => [:UZfix_ntfmux0, :d1]
  port :switch_bf => [:UZfix_ntfmux0, :s]

  instance :UZsize_ntfin_buf0, BwU1Inv8x
  port [:UZsize_ntfin_buf0, :z] => :UZsize_ntfin_buf0_z
  port :UZsize_ntfin_buf0_a => [:UZsize_ntfin_buf0, :a]

  instance :UZfix_ntfmux1, BwU1Muxi212x
  port [:UZfix_ntfmux1, :z] => :UZfix_ntfmux1_z
  port :UZfix_ntfmux1_d0 => [:UZfix_ntfmux1, :d0]
  port :UZfix_ntfmux1_d1 => [:UZfix_ntfmux1, :d1]
  port :switch_bf => [:UZfix_ntfmux1, :s]

  instance :UZsize_ntfin_buf1, BwU1Inv8x
  port [:UZsize_ntfin_buf1, :z] => :UZsize_ntfin_buf1_z
  port :UZsize_ntfin_buf1_a => [:UZsize_ntfin_buf1, :a]

  instance :UZfix_ntfmux2, BwU1Muxi212x
  port [:UZfix_ntfmux2, :z] => :UZfix_ntfmux2_z
  port :UZfix_ntfmux2_d0 => [:UZfix_ntfmux2, :d0]
  port :UZfix_ntfmux2_d1 => [:UZfix_ntfmux2, :d1]
  port :switch_bf => [:UZfix_ntfmux2, :s]

  instance :UZsize_ntfin_buf2, BwU1Inv8x
  port [:UZsize_ntfin_buf2, :z] => :UZsize_ntfin_buf2_z
  port :UZsize_ntfin_buf2_a => [:UZsize_ntfin_buf2, :a]

  instance :UZfix_ntfmux3, BwU1Muxi212x
  port [:UZfix_ntfmux3, :z] => :UZfix_ntfmux3_z
  port :UZfix_ntfmux3_d0 => [:UZfix_ntfmux3, :d0]
  port :UZfix_ntfmux3_d1 => [:UZfix_ntfmux3, :d1]
  port :switch_bf => [:UZfix_ntfmux3, :s]

  instance :UZsize_ntfin_buf3, BwU1Inv8x
  port [:UZsize_ntfin_buf3, :z] => :UZsize_ntfin_buf3_z
  port :UZsize_ntfin_buf3_a => [:UZsize_ntfin_buf3, :a]

  instance :ld_trp_reg, DffS76, SIZE: 2
  port :ld_trp_reg_din => [:ld_trp_reg, :din]
  port :clk => [:ld_trp_reg, :clk]
  port [:ld_trp_reg, :q] => :ld_trp_reg_q
  port :se => [:ld_trp_reg, :se]
  port :ld_trp_reg_si => [:ld_trp_reg, :si]

  instance :trp_tid_reg, DffS76, SIZE: 2
  port :tlu_ifu_trap_tid_w1 => [:trp_tid_reg, :din]
  port :clk => [:trp_tid_reg, :clk]
  port [:trp_tid_reg, :q] => :trp_tid_reg_q
  port :se => [:trp_tid_reg, :se]
  port :trp_tid_reg_si => [:trp_tid_reg, :si]

  instance :irfcew_ff, DffS0, SIZE: 1
  port :irf_ce_m => [:irfcew_ff, :din]
  port :clk => [:irfcew_ff, :clk]
  port [:irfcew_ff, :q] => :irf_ce_w
  port :se => [:irfcew_ff, :se]
  port :irfcew_ff_si => [:irfcew_ff, :si]

  instance :markrb_reg, DffS76, SIZE: 2
  port :markrb_reg_din => [:markrb_reg, :din]
  port :clk => [:markrb_reg, :clk]
  port [:markrb_reg, :q] => :markrb_reg_q
  port :se => [:markrb_reg, :se]
  port :markrb_reg_si => [:markrb_reg, :si]

  instance :flw_ff, DffS0, SIZE: 1
  port :utrap_flush_m => [:flw_ff, :din]
  port :clk => [:flw_ff, :clk]
  port [:flw_ff, :q] => :utrap_flush_w
  port :se => [:flw_ff, :se]
  port :flw_ff_si => [:flw_ff, :si]

  instance :cecnt_reg, DffS99, SIZE: 8
  port :cecnt_reg_din => [:cecnt_reg, :din]
  port :clk => [:cecnt_reg, :clk]
  port [:cecnt_reg, :q] => :cecnt_reg_q
  port :se => [:cecnt_reg, :se]
  port :cecnt_reg_si => [:cecnt_reg, :si]

  instance :disce_ff, DffS0, SIZE: 1
  port :disable_ce_d => [:disce_ff, :din]
  port :clk => [:disce_ff, :clk]
  port [:disce_ff, :q] => :disable_ce_e
  port :se => [:disce_ff, :se]
  port :disce_ff_si => [:disce_ff, :si]

  instance :ntpcv_reg, DffrS247, SIZE: 4
  port :ntpc_vld_nxt => [:ntpcv_reg, :din]
  port :clk => [:ntpcv_reg, :clk]
  port :fcl_reset => [:ntpcv_reg, :rst]
  port [:ntpcv_reg, :q] => :ntpc_vld
  port :se => [:ntpcv_reg, :se]
  port :ntpcv_reg_si => [:ntpcv_reg, :si]

  instance :pcrsr_ff, DffS0, SIZE: 1
  port :dec_fcl_rdsr_sel_pc_d => [:pcrsr_ff, :din]
  port :clk => [:pcrsr_ff, :clk]
  port [:pcrsr_ff, :q] => :rdsr_sel_pc_e
  port :se => [:pcrsr_ff, :se]
  port :pcrsr_ff_si => [:pcrsr_ff, :si]

  instance :thrrsr_ff, DffS0, SIZE: 1
  port :dec_fcl_rdsr_sel_thr_d => [:thrrsr_ff, :din]
  port :clk => [:thrrsr_ff, :clk]
  port [:thrrsr_ff, :q] => :rdsr_sel_thr_e
  port :se => [:thrrsr_ff, :se]
  port :thrrsr_ff_si => [:thrrsr_ff, :si]

  instance :oddwin_ff, DffS0, SIZE: 1
  port :fcl_fdp_oddwin_s => [:oddwin_ff, :din]
  port :clk => [:oddwin_ff, :clk]
  port [:oddwin_ff, :q] => :fcl_imd_oddwin_d
  port :se => [:oddwin_ff, :se]
  port :oddwin_ff_si => [:oddwin_ff, :si]

  instance :s0, Sink59, SIZE: 2
  port :sas_thrid_w => [:s0, :_in]

  sequential clock: :clk do
    retire_valid <= ((inst_vld_m & (~kill_thread_m)) & (~((exu_ifu_ecc_ce_m & inst_vld_m) & (~trap_m))))
  end

  behavior do
    clk <= rclk
    fcl_reset <= (~fcl_reset_l)
    ifu_reset_l <= fcl_reset_l
    itlb_addr_real <= (~itlb_addr_real_l)
    xlate_en <= ((((~tlu_hpstate_enb) & lsu_ifu_addr_real_l) | (tlu_hpstate_enb & (~tlu_hpstate_priv))) & (~tlu_lsu_redmode))
    _itlb_on_1 = (((self.UZsize_ntfin_buf0_z & xlate_en_d1[0]) | (self.UZsize_ntfin_buf1_z & xlate_en_d1[1])) | (self.UZsize_ntfin_buf2_z & xlate_en_d1[2]))
    itlb_on <= (_itlb_on_1 | (self.UZsize_ntfin_buf3_z & xlate_en_d1[3]))
    sw_itlb_real <= (~((nextthr_bf_buf & itlb_addr_real) == lit(0, width: 4)))
    this_itlb_real <= (~((thr_f & itlb_addr_real) == lit(0, width: 4)))
    pid_sel_dmp <= ctxt_sel_dmp
    pid_sel_curr <= ((~pid_sel_dmp) & (~switch_bf))
    pid_sel_sw <= ((~pid_sel_dmp) & switch_bf)
    sw_itlb_am <= (~((nextthr_bf_buf & pstate_am_d1) == lit(0, width: 4)))
    fcl_itlb_addr_mask_l <= mux(switch_bf, (~sw_itlb_am), (~fcl_fdp_mask32b_f))
    fcl_fdp_tctxt_sel_prim <= (tlzero_vec_d1 & itlb_addr_real_l)
    cam_vld_bf <= (itlb_on & inst_access_bf)
    fcl_itlb_cam_vld_bf <= cam_vld_bf
    fcl_itlb_cam_bypass_bf <= (~cam_vld_bf)
    itlb_write_en <= (((no_instacc_bf & (~ifq_fcl_asird_bf)) & (~itlb_write_done)) & ((~tlu_itlb_dmp_vld_g) | itlb_access_done))
    itlb_access_en <= ((no_instacc_bf & (~ifq_fcl_asird_bf)) & (~itlb_access_done))
    tlb_invall_bf <= mux(sehold, tlb_invall_f, (tlu_itlb_invalidate_all_g & itlb_access_en))
    fcl_itlb_wr_vld_bf <= (tlu_itlb_wr_vld_g & itlb_write_en)
    fcl_itlb_dmp_vld_bf <= (tlu_itlb_dmp_vld_g & itlb_access_en)
    fcl_itlb_dmp_all_bf <= ((tlu_itlb_dmp_all_g & tlu_itlb_dmp_vld_g) & itlb_access_en)
    fcl_itlb_invall_f_l <= (~tlb_invall_f)
    fcl_itlb_data_rd_vld_bf <= (((tlu_itlb_data_rd_g & itlb_access_en) & (~itlb_rd_access_done_d2)) & (~itlb_rd_access_done_d1))
    fcl_itlb_tag_rd_vld_bf <= (((tlu_itlb_tag_rd_g & itlb_access_en) & (~itlb_rd_access_done_d2)) & (~itlb_rd_access_done_d1))
    _rst_itlb_stv_l_2 = ((((tlu_itlb_invalidate_all_g | tlu_itlb_dmp_vld_g) | tlu_itlb_data_rd_g) | tlu_itlb_tag_rd_g) & (~itlb_access_done))
    rst_itlb_stv_l <= ((_rst_itlb_stv_l_2 | (tlu_itlb_wr_vld_g & (~itlb_write_done))) & (~fcl_reset))
    itlb_rd_req_bf <= (fcl_itlb_data_rd_vld_bf | fcl_itlb_tag_rd_vld_bf)
    itlb_access_gnt <= (((fcl_itlb_data_rd_vld_bf | fcl_itlb_tag_rd_vld_bf) | tlb_invall_bf) | fcl_itlb_dmp_vld_bf)
    itlb_rd_access_done <= (itlb_rd_req_f & itlb_access_done)
    ifu_tlu_itlb_done <= ((((~itlb_rd_req_f) & itlb_access_done) | itlb_write_done) | itlb_rd_access_done_d2)
    fcl_erb_itlbrd_vld_s <= itlb_rd_access_done_d1
    asi_tid_bf <= mux(ifq_fcl_asird_bf, ifq_fcl_asi_tid_bf, tlu_idtlb_dmp_thrid_g)
    fcl_erb_itlbrd_data_s <= itlb_data_rd_s
    ctxt_sel_dmp <= (no_instacc_bf & (~itlb_access_done))
    fcl_fdp_ctxt_sel_dmp_bf_l <= (~ctxt_sel_dmp)
    fcl_fdp_ctxt_sel_sw_bf_l <= (ctxt_sel_dmp | (~switch_bf))
    fcl_fdp_ctxt_sel_curr_bf_l <= (ctxt_sel_dmp | switch_bf)
    fetch_bf <= ((((~all_stallreq) & (~fcl_reset)) & (~rst_stallreq)) & (switch_bf | (~(part_stall_thisthr_f | fdp_fcl_swc_s2))))
    _ia0_bf_3 = (switch_bf | ((((~ely_stall_thisthr_f) & dtu_fcl_running_s) & (~ely_kill_thread_s2)) & (~usep_bf)))
    ia0_bf <= ((((~all_stallreq) & (~fcl_reset)) & (~rst_stallreq)) & _ia0_bf_3)
    _ia1_bf_4 = (((((~switch_bf) & (~ely_stall_thisthr_f)) & dtu_fcl_running_s) & (~ely_kill_thread_s2)) & (~usep_bf))
    ia1_bf <= ((((~all_stallreq) & (~fcl_reset)) & (~rst_stallreq)) & _ia1_bf_4)
    inst_access_bf <= mux(usen_iso_bf, ia1_bf, ia0_bf)
    allow_ifq_access_icd_bf <= (~inst_access_bf)
    no_instacc_bf <= (((all_stallreq | fcl_reset) | rst_stallreq) | ((~dtu_fcl_ntr_s) & (ely_stall_thisthr_f | usep_bf)))
    _icache_on_bf_5 = (((self.UZsize_ntfin_buf0_z & icache_en_d1[0]) | (self.UZsize_ntfin_buf1_z & icache_en_d1[1])) | (self.UZsize_ntfin_buf2_z & icache_en_d1[2]))
    icache_on_bf <= (_icache_on_bf_5 | (self.UZsize_ntfin_buf3_z & icache_en_d1[3]))
    uncached_page_s1 <= ((~itlb_fcl_cp_s1) & cam_vld_s1)
    fcl_ifq_icache_en_s_l <= ((~icache_on_s1) | uncached_page_s1)
    rdreq_bf <= (icache_on_bf & inst_access_bf)
    fcl_icd_rdreq_bf <= (rdreq_bf | ifq_fcl_rdreq_bf)
    fcl_icv_rdreq_bf <= (rdreq_bf | ifq_fcl_rdreq_bf)
    fcl_ifq_rdreq_s1 <= (~stall_s1)
    usenir_bf <= mux(switch_bf, usen_bf, usep_bf)
    ic_wrreq_bf <= (allow_ifq_access_icd_bf & ifq_fcl_wrreq_bf)
    fcl_icd_wrreq_bf <= (ic_wrreq_bf | ifq_fcl_icd_wrreq_bf)
    fcl_ict_wrreq_bf <= (ic_wrreq_bf | ifq_fcl_ictv_wrreq_bf)
    fcl_icv_wrreq_bf <= ((ic_wrreq_bf | ifq_fcl_ictv_wrreq_bf) | ifq_fcl_invreq_bf)
    inst_vld_bf <= fetch_bf
    stall_f <= ((~inst_vld_f) | kill_curr_f)
    stall_thisthr_f <= (((((stall_f | imsto_thisthr_s1) | kill_thread_s2) | rb_stg_s) | (~dtu_fcl_running_s)) | iferrto_thisthr_d1)
    part_stall_thisthr_f <= ((((stall_f | imsto_thisthr_s1) | (~dtu_fcl_running_s)) | ely_kill_thread_s2) | rb_stg_s)
    ely_stall_thisthr_f <= (stall_f | rb_stg_s)
    stall_s1_nxt <= stall_thisthr_f
    inst_vld_s1 <= (((~stall_s1) & (~ic_miss_s1)) & (~kill_curr_d))
    val_thr_s1 <= (thr_s1 & inst_vld_s1.replicate(4))
    val_thr_f <= (thr_f & (((~stall_f) & (~rb_stg_s)) & dtu_fcl_running_s).replicate(4))
    _tinst_vld_nxt_6 = (((ifq_fcl_fill_thr | (rb_w2 & (~rb_for_iferr_e))) | (val_thr_s1 & (~val_thr_f))) | (tinst_vld_s & (~val_thr_f)))
    tinst_vld_nxt <= (_tinst_vld_nxt_6 & (~(clear_s_d1 | (((erb_dtu_ifeterr_d1 & inst_vld_d1) & (~rb_stg_e)).replicate(4) & thr_e))))
    inst_vld_s2 <= (~((thr_f_crit & tinst_vld_s) == lit(0, width: 4)))
    inst_vld_s <= (((~switch_s2) & inst_vld_s1) | (switch_s2 & inst_vld_s2))
    inst_vld_s_crit <= ((((~switch_s2) & (~stall_s1)) & (~kill_curr_d)) | (switch_s2 & inst_vld_s2))
    valid_s <= (((inst_vld_s & (~stall_f)) & dtu_fcl_running_s) & (~(ely_kill_thread_s2 | rb_stg_s)))
    running_s2 <= (inst_vld_s & (~stall_thisthr_f))
    fcl_erb_inst_issue_d <= (inst_vld_d & (~intr_vld_d))
    running_d <= (((inst_vld_d & (~kill_thread_d)) & (~rb_stg_d)) & (~intr_vld_d))
    running_e <= ((((inst_vld_e & (~dtu_inst_anull_e)) & (~kill_curr_e)) & (~rb_stg_e)) & (~(thr_match_em & ifu_tlu_flush_m)))
    inst_vld_qual_e <= (inst_vld_e & (~rb_stg_e))
    val_thr_e <= (((thr_e_v2 & inst_vld_qual_e.replicate(4)) & (~late_flush_w2)) & (~(thr_w & utrap_flush_w.replicate(4))))
    running_m <= ((inst_vld_m | intr_vld_m) & (~kill_thread_m))
    ifu_tlu_inst_vld_m <= ((inst_vld_m | intr_vld_m) & (~kill_curr_m))
    fcl_dtu_inst_vld_e <= ((inst_vld_e & (~rb_stg_e)) & (~kill_curr_e))
    fcl_dtu_intr_vld_e <= ((intr_vld_e & (~rb_stg_e)) & (~kill_curr_e))
    fcl_dtu_inst_vld_d <= (((inst_vld_d & (~kill_curr_d)) & (~rb_stg_d_crit)) & (~immu_miss_crit_d))
    fcl_dtu_ely_inst_vld_d <= inst_vld_d_crit
    ifu_tlu_inst_vld_w <= inst_vld_w
    ifu_exu_inst_vld_w <= inst_vld_w_crit
    ifu_spu_inst_vld_w <= inst_vld_w
    ifu_exu_inst_vld_e <= fcl_dtu_inst_vld_e
    flush_sonly_qual_e <= ((((dtu_fcl_flush_sonly_e & inst_vld_e) & (~rb_stg_e)) & (~dtu_inst_anull_e)) & (~kill_curr_e))
    ims_flush_coll_m <= ((ims_flush_sonly_m & (~canthr_sm)) & retract_iferr_e)
    ims_flush_coll_w <= (ims_flush_sonly_w & (~canthr_sw))
    flush_sonly_qual_m <= (((ims_flush_sonly_m & (~canthr_sm)) & (~retract_iferr_e)) | (((flush_sonly_m & inst_vld_m) & (~kill_local_m)) & (~kill_curr_m)))
    flush_sonly_all_m <= ((ims_flush_sonly_m & (~canthr_sm)) | (flush_sonly_m & inst_vld_m))
    kill_thread_s2 <= (((thr_match_fw & rb_stg_w) | (thr_match_fm & flush_sonly_all_m)) | kill_curr_f)
    ely_kill_thread_s2 <= (((thr_match_fw & utrap_flush_w) | (thr_match_fm & flush_sonly_all_m)) | kill_curr_f)
    kill_thread_d <= (((thr_match_dw & rb_stg_w) | (thr_match_dm & flush_sonly_all_m)) | kill_curr_d)
    ely_kill_thread_m <= ((thr_match_mw & utrap_flush_w) | kill_curr_m)
    kill_thread_m <= (ely_kill_thread_m | (thr_match_mw & tlu_ifu_flush_pipe_w))
    kill_local_m <= (thr_match_mw & (utrap_flush_w | intr_vld_w))
    flush_pipe_w <= (rb_stg_w | tlu_ifu_flush_pipe_w)
    flush_thr_w <= (thr_w & flush_pipe_w.replicate(4))
    canthr_f <= (((thr_e & flush_sonly_qual_e.replicate(4)) | (rb_w2 & (~rb_for_iferr_e))) | rb_froms)
    clear_s_d1 <= (((thr_m & flush_sonly_all_m.replicate(4)) | late_flush_w2) | (trap_thr & trappc_vld_w2.replicate(4)))
    fcl_erb_clear_iferr <= (((thr_m & (ims_flush_sonly_m | flush_sonly_m).replicate(4)) | late_flush_w2) | (trap_thr & trappc_vld_w2.replicate(4)))
    canthr_s <= ((canthr_s_early | late_flush_w2) | (trap_thr & trappc_vld_w2.replicate(4)))
    fcl_ifq_canthr <= canthr_s
    canthr_sm <= ((((canthr_s[0] & thr_m[0]) | (canthr_s[1] & thr_m[1])) | (canthr_s[2] & thr_m[2])) | (canthr_s[3] & thr_m[3]))
    canthr_sw <= ((((canthr_s[0] & thr_w[0]) | (canthr_s[1] & thr_w[1])) | (canthr_s[2] & thr_w[2])) | (canthr_s[3] & thr_w[3]))
    _canthr_sd_7 = ((((canthr_s[0] & thr_d[0]) | (canthr_s[1] & thr_d[1])) | (canthr_s[2] & thr_d[2])) | (canthr_s[3] & thr_d[3]))
    canthr_sd <= (_canthr_sd_7 | (thr_match_dw & utrap_flush_w))
    _kill_curr_f_8 = (((self.UZsize_tfcrit0_z & late_flush_w2[0]) | (self.UZsize_tfcrit1_z & late_flush_w2[1])) | (self.UZsize_tfcrit2_z & late_flush_w2[2]))
    kill_curr_f <= (_kill_curr_f_8 | (self.UZsize_tfcrit3_z & late_flush_w2[3]))
    _kill_curr_d_9 = (((thr_d[0] & late_flush_w2[0]) | (thr_d[1] & late_flush_w2[1])) | (thr_d[2] & late_flush_w2[2]))
    kill_curr_d <= (_kill_curr_d_9 | (thr_d[3] & late_flush_w2[3]))
    _kill_curr_e_10 = (((thr_e_v2[0] & late_flush_w2[0]) | (thr_e_v2[1] & late_flush_w2[1])) | (thr_e_v2[2] & late_flush_w2[2]))
    kill_curr_e <= ((_kill_curr_e_10 | (thr_e_v2[3] & late_flush_w2[3])) | (thr_match_ew & utrap_flush_w))
    kill_curr_m <= (same_thr_mw2 & flush_pipe_w2)
    forcemiss_f <= (inst_vld_f & (~icache_on_f))
    _ic_miss_s1_11 = ((((((~itlb_fcl_imiss_s_l) & rdreq_s1) | forcemiss_s1) & (~stall_s1)) & (~tlbmiss_s1_crit)) & (~pc_oor_s1))
    ic_miss_s1 <= ((_ic_miss_s1_11 & (~rb_stg_d_crit)) & (~canthr_sd))
    _icmiss_for_perf_12 = ((((((~itlb_fcl_imiss_s_l) & rdreq_s1) & (~stall_s1)) & (~tlbmiss_s1_crit)) & (~pc_oor_s1)) & (~rb_stg_d))
    icmiss_for_perf <= (_icmiss_for_perf_12 & (~canthr_sd))
    fcl_ifq_icmiss_s1 <= ic_miss_s1
    imsto_thisthr_s1 <= (thr_match_fd & ic_miss_s1)
    iferrto_thisthr_d1 <= ((thr_match_fe & erb_dtu_ifeterr_d1) & inst_vld_d1)
    tlb_cam_miss_f <= ((~itlb_fcl_tlbmiss_f_l) & cam_vld_f)
    _tlbmiss_s2_13 = ((((erb_fcl_itlb_ce_d1 & inst_vld_d1) & (~rb_stg_e)).replicate(4) & thr_e) & ((~thr_d) | ((~inst_vld_d) | (~thr_match_de)).replicate(4)))
    _tlbmiss_s2_14 = (((((tlbmiss_s1 & (~pc_oor_s1)) & (~rb_stg_d)).replicate(4) & thr_s1) | _tlbmiss_s2_13) | (immu_miss_e.replicate(4) & rb_frome))
    _tlbmiss_s2_15 = ((_tlbmiss_s2_14 | ((immu_miss_d.replicate(4) & rb_fromd) & (~rb_frome))) | ((tlbmiss_d & ((~thr_d) | (~inst_vld_d).replicate(4))) & (~rb_w2)))
    tlbmiss_s2 <= (_tlbmiss_s2_15 & (~clear_s_d1))
    _immu_fault_f_16 = ((self.UZsize_tfcrit0_z & (tlbmiss_d[0] | inst_acc_vec_d[0])) | (self.UZsize_tfcrit1_z & (tlbmiss_d[1] | inst_acc_vec_d[1])))
    _immu_fault_f_17 = ((_immu_fault_f_16 | (self.UZsize_tfcrit2_z & (tlbmiss_d[2] | inst_acc_vec_d[2]))) | (self.UZsize_tfcrit3_z & (tlbmiss_d[3] | inst_acc_vec_d[3])))
    immu_fault_f <= ((_immu_fault_f_17 & switch_s2) | ((tlbmiss_s1 | pc_oor_s1) & thr_match_fs1))
    immu_miss_crit_d <= ((((thr_d[0] & tlbmiss_d[0]) | (thr_d[1] & tlbmiss_d[1])) | (thr_d[2] & tlbmiss_d[2])) | (thr_d[3] & tlbmiss_d[3]))
    immu_miss_d <= ((immu_miss_crit_d & inst_vld_d) | ((thr_match_de & erb_fcl_itlb_ce_d1) & inst_vld_d1))
    _immu_miss_qual_d_18 = (((((immu_miss_e & thr_match_de) & inst_vld_e) & (~dtu_inst_anull_e)) & (~rb_stg_e)) & (~kill_curr_e))
    immu_miss_qual_d <= ((immu_miss_d & (~kill_thread_d)) & (~_immu_miss_qual_d_18))
    ifu_tlu_immu_miss_m <= ((immu_miss_m & inst_vld_m) & (~kill_curr_m))
    _addr_real_e_19 = (((itlb_addr_real[0] & thr_e[0]) | (itlb_addr_real[1] & thr_e[1])) | (itlb_addr_real[2] & thr_e[2]))
    addr_real_e <= (_addr_real_e_19 | (itlb_addr_real[3] & thr_e[3]))
    nir_tlbmiss_next <= (((tlb_cam_miss_s1 & (~stall_s1)).replicate(4) & thr_s1) | (nir_tlbmiss_vec & ((~thr_s1) | stall_s1.replicate(4))))
    _nir_tlbmiss_s1_20 = (((nir_tlbmiss_vec[0] & thr_s1[0]) | (nir_tlbmiss_vec[1] & thr_s1[1])) | (nir_tlbmiss_vec[2] & thr_s1[2]))
    nir_tlbmiss_s1 <= (_nir_tlbmiss_s1_20 | (nir_tlbmiss_vec[3] & thr_s1[3]))
    tlbmiss_s1_crit <= mux((~usenir_s1), tlb_cam_miss_s1, nir_tlbmiss_s1)
    tlbmiss_s1 <= (tlbmiss_s1_crit & (~stall_s1))
    addr_mask_32b_m <= ((((thr_m[0] & pstate_am_d1[0]) | (thr_m[1] & pstate_am_d1[1])) | (thr_m[2] & pstate_am_d1[2])) | (thr_m[3] & pstate_am_d1[3]))
    _fcl_fdp_mask32b_f_21 = (((self.UZsize_tfncr0_z & pstate_am_d1[0]) | (self.UZsize_tfncr1_z & pstate_am_d1[1])) | (self.UZsize_tfncr2_z & pstate_am_d1[2]))
    fcl_fdp_mask32b_f <= (_fcl_fdp_mask32b_f_21 | (self.UZsize_tfncr3_z & pstate_am_d1[3]))
    set_oor_m <= ((exu_ifu_va_oor_m & brtaken_m) & (~addr_mask_32b_m))
    fcl_fdp_pcoor_vec_f <= (fdp_fcl_pc_oor_vec_f | (set_oor_m.replicate(4) & thr_m))
    _fcl_fdp_pcoor_f_22 = ((self.UZsize_tfncr0_z & fcl_fdp_pcoor_vec_f[0]) | (self.UZsize_tfncr1_z & fcl_fdp_pcoor_vec_f[1]))
    fcl_fdp_pcoor_f <= ((_fcl_fdp_pcoor_f_22 | (self.UZsize_tfncr2_z & fcl_fdp_pcoor_vec_f[2])) | (self.UZsize_tfncr3_z & fcl_fdp_pcoor_vec_f[3]))
    pc_oor_f <= (fcl_fdp_pcoor_f & (~part_stall_thisthr_f))
    _priv_mode_f_23 = ((self.UZsize_tfncr0_z & tlu_lsu_pstate_priv[0]) | (self.UZsize_tfncr1_z & tlu_lsu_pstate_priv[1]))
    priv_mode_f <= ((_priv_mode_f_23 | (self.UZsize_tfncr2_z & tlu_lsu_pstate_priv[2])) | (self.UZsize_tfncr3_z & tlu_lsu_pstate_priv[3]))
    fcl_dtu_privmode_d <= priv_mode_s1
    _hpriv_mode_f_24 = (((self.UZsize_tfncr0_z & tlu_hpstate_priv[0]) | (self.UZsize_tfncr1_z & tlu_hpstate_priv[1])) | (self.UZsize_tfncr2_z & tlu_hpstate_priv[2]))
    hpriv_mode_f <= (_hpriv_mode_f_24 | (self.UZsize_tfncr3_z & tlu_hpstate_priv[3]))
    _hpriv_mode_w_25 = (((thr_w[0] & tlu_hpstate_priv[0]) | (thr_w[1] & tlu_hpstate_priv[1])) | (thr_w[2] & tlu_hpstate_priv[2]))
    hpriv_mode_w <= (_hpriv_mode_w_25 | (thr_w[3] & tlu_hpstate_priv[3]))
    fcl_dtu_hprivmode_d <= hpriv_mode_s1
    fcl_dtu_hprivmode_w2 <= hpriv_mode_w2
    _inst_acc_exc_s1_26 = ((((priv_inst_s1 & (~(priv_mode_s1 | hpriv_mode_s1))) & (~tlbmiss_s1_crit)) & cam_vld_s1) | pc_oor_s1)
    inst_acc_exc_s1 <= ((_inst_acc_exc_s1_26 & (~stall_s1)) & (~rb_stg_d))
    _pc_oor_s2_27 = (((self.UZsize_tfncr0_z & inst_acc_vec_d[0]) | (self.UZsize_tfncr1_z & inst_acc_vec_d[1])) | (self.UZsize_tfncr2_z & inst_acc_vec_d[2]))
    pc_oor_s2 <= (_pc_oor_s2_27 | (self.UZsize_tfncr3_z & inst_acc_vec_d[3]))
    pc_oor_s <= mux(tm_fd_l, pc_oor_s2, pc_oor_s1)
    _inst_acc_vec_s2_28 = (((inst_acc_exc_s1.replicate(4) & thr_s1) | (inst_acc_exc_e.replicate(4) & rb_frome)) | ((inst_acc_exc_d.replicate(4) & rb_fromd) & (~rb_frome)))
    inst_acc_vec_s2 <= ((_inst_acc_vec_s2_28 | ((inst_acc_vec_d & ((~thr_d) | (~inst_vld_d).replicate(4))) & (~rb_w2))) & (~clear_s_d1))
    _inst_acc_exc_d_29 = (((thr_d[0] & inst_acc_vec_d[0]) | (thr_d[1] & inst_acc_vec_d[1])) | (thr_d[2] & inst_acc_vec_d[2]))
    inst_acc_exc_d <= (_inst_acc_exc_d_29 | (thr_d[3] & inst_acc_vec_d[3]))
    priv_violtn_e <= (inst_acc_exc_e & (~fdp_fcl_pc_oor_e))
    ifu_tlu_priv_violtn_m <= ((priv_violtn_m & inst_vld_m) & (~kill_curr_m))
    next_nir_privvec <= ((((itlb_fcl_priv_s1 & (~stall_s1)) & cam_vld_s1).replicate(4) & thr_s1) | (nir_privvec & ((~thr_s1) | stall_s1.replicate(4))))
    nir_priv_s1 <= ((((nir_privvec[0] & thr_s1[0]) | (nir_privvec[1] & thr_s1[1])) | (nir_privvec[2] & thr_s1[2])) | (nir_privvec[3] & thr_s1[3]))
    priv_inst_s1 <= mux((~usenir_s1), (itlb_fcl_priv_s1 & cam_vld_s1), nir_priv_s1)
    running_s1 <= ((((((~stall_s1) & (~kill_thread_d)) & (~rb_stg_d)) & (~pc_oor_s1)) & (~tlb_cam_miss_s1)) & (~retract_inst_d))
    ely_running_s1 <= (((((~stall_s1) & (~rb_stg_d_crit)) & (~pc_oor_s1)) & (~tlb_cam_miss_s1)) & (~kill_curr_d))
    fcl_erb_ievld_s1 <= ((ely_running_s1 & rdreq_s1) & itlb_fcl_imiss_s_l)
    fcl_erb_tevld_s1 <= (ely_running_s1 & rdreq_s1)
    fcl_erb_immuevld_s1 <= (ely_running_s1 & cam_vld_s1)
    fcl_erb_inst_vld_d1 <= inst_vld_d1
    ifet_ue_vec_d1 <= ((erb_fcl_ifet_uevec_d1 | (ifet_ue_vec_e & (~val_thr_e))) & (~clear_s_d1))
    _ifet_ue_e_30 = (((ifet_ue_vec_e[0] & thr_e[0]) | (ifet_ue_vec_e[1] & thr_e[1])) | (ifet_ue_vec_e[2] & thr_e[2]))
    ifet_ue_e <= (_ifet_ue_e_30 | (ifet_ue_vec_e[3] & thr_e[3]))
    _tlzero_s2_31 = (((self.UZsize_tfncr0_z & tlzero_vec_d1[0]) | (self.UZsize_tfncr1_z & tlzero_vec_d1[1])) | (self.UZsize_tfncr2_z & tlzero_vec_d1[2]))
    tlzero_s2 <= (_tlzero_s2_31 | (self.UZsize_tfncr3_z & tlzero_vec_d1[3]))
    _trap_e_32 = (((((immu_miss_e | inst_acc_exc_e) | dtu_fcl_illinst_e) | dtu_fcl_fpdis_e) | dtu_fcl_privop_e) | ifet_ue_e)
    trap_e <= (((_trap_e_32 | dtu_fcl_imask_hit_e) | dtu_fcl_sir_inst_e) & inst_vld_e)
    no_iftrap_m <= (~ifu_tlu_ttype_vld_m)
    ifu_tlu_ttype_vld_m <= ((((trap_m & inst_vld_m) | disr_trap_m) & (~kill_curr_m)) & (~kill_local_m))
    ifu_exu_ttype_vld_m <= (trap_m & inst_vld_m)
    ifu_mmu_trap_m <= trap_m
    ifu_tlu_trap_m <= trap_m
    ttype_sel_spuma_e <= spuint1_qual_e
    ttype_sel_spuenc_e <= spuint0_qual_e
    ttype_sel_corr_err_e <= ceint_qual_e
    ttype_sel_unc_err_e <= ueint_qual_e
    ttype_sel_res_err_e <= rerr_qual_e
    ttype_sel_hstk_cmp_e <= hintp_qual_e
    ttype_sel_pcoor_e <= (fdp_fcl_pc_oor_e & inst_acc_exc_e)
    ttype_sel_icache_err_e <= ifet_ue_e
    ttype_sel_immu_miss_e <= (((~fdp_fcl_pc_oor_e) & immu_miss_e) & (~addr_real_e))
    ttype_sel_real_trans_e <= (((~fdp_fcl_pc_oor_e) & immu_miss_e) & addr_real_e)
    ttype_sel_priv_viol_e <= (((~fdp_fcl_pc_oor_e) & (~immu_miss_e)) & inst_acc_exc_e)
    ttype_sel_ibe_e <= ((((~fdp_fcl_pc_oor_e) & (~immu_miss_e)) & (~inst_acc_exc_e)) & dtu_fcl_imask_hit_e)
    ttype_sel_privop_e <= ((((~fdp_fcl_pc_oor_e) & (~immu_miss_e)) & (~inst_acc_exc_e)) & dtu_fcl_privop_e)
    ttype_sel_illinst_e <= ((((~fdp_fcl_pc_oor_e) & (~immu_miss_e)) & (~inst_acc_exc_e)) & dtu_fcl_illinst_e)
    ttype_sel_sir_e <= (((((~fdp_fcl_pc_oor_e) & (~immu_miss_e)) & (~inst_acc_exc_e)) & (~dtu_fcl_illinst_e)) & dtu_fcl_sir_inst_e)
    ttype_sel_fpdis_e <= (((((~fdp_fcl_pc_oor_e) & (~immu_miss_e)) & (~inst_acc_exc_e)) & (~dtu_fcl_illinst_e)) & dtu_fcl_fpdis_e)
    _ttype_e_33 = mux(ttype_sel_sir_e, lit(4, width: 9), mux(ttype_sel_fpdis_e, lit(32, width: 9), lit(0x1ff, width: 9)))
    _ttype_e_34 = mux(ttype_sel_privop_e, lit(17, width: 9), mux(ttype_sel_illinst_e, lit(16, width: 9), _ttype_e_33))
    _ttype_e_35 = mux(ttype_sel_priv_viol_e, lit(8, width: 9), mux(ttype_sel_ibe_e, lit(118, width: 9), _ttype_e_34))
    _ttype_e_36 = mux(ttype_sel_real_trans_e, lit(62, width: 9), mux(ttype_sel_icache_err_e, lit(10, width: 9), _ttype_e_35))
    _ttype_e_37 = mux(ttype_sel_pcoor_e, lit(8, width: 9), mux(ttype_sel_immu_miss_e, lit(100, width: 9), _ttype_e_36))
    _ttype_e_38 = mux(ttype_sel_corr_err_e, lit(99, width: 9), mux(ttype_sel_res_err_e, lit(126, width: 9), _ttype_e_37))
    _ttype_e_39 = mux(ttype_sel_spuma_e, lit(116, width: 9), mux(ttype_sel_spuenc_e, lit(112, width: 9), _ttype_e_38))
    ttype_e <= mux(ttype_sel_unc_err_e, lit(120, width: 9), mux(ttype_sel_hstk_cmp_e, lit(94, width: 9), _ttype_e_39))
    _intr_in_pipe_40 = (((intr_vld_d.replicate(4) & thr_d) | (intr_vld_e.replicate(4) & thr_e)) | (intr_vld_m.replicate(4) & thr_m))
    intr_in_pipe <= (_intr_in_pipe_40 | (intr_vld_w.replicate(4) & thr_w))
    async_rst_i3 <= ((((rstint_i3 | nuke_thr_i3) | resumint_i3) & (~dtu_fcl_thr_active)) & (~intr_in_pipe))
    rst_stallreq_d0 <= reduce_or(async_rst_i4)
    rst_stallreq <= ((rst_stallreq_d0 | rst_stallreq_d1) | rst_stallreq_d2)
    all_stallreq <= (((ifq_fcl_stallreq | lsu_stallreq_d1) | ffu_stallreq_d1) | itlb_starv_alert)
    fcl_dtu_stall_bf <= (((lsu_stallreq_d1 | ffu_stallreq_d1) | itlb_starv_alert) | rst_stallreq)
    arst_vld_f_l <= (~arst_vld_f)
    arst_vld_s_l <= (~arst_vld_s)
    rst_sw_bf <= (~rst_sw_bf_l)
    sw_for_real_rst_bf <= (rst_sw_bf & rst_stallreq_d0)
    arst_vld_f <= rst_stallreq_d2
    async_intr_vld_s <= (arst_vld_s & (~kill_intr_f))
    rstint_i2 <= (tlu_ifu_rstint_i2.replicate(4) & tlu_ifu_rstthr_i2)
    resumint_i2 <= (tlu_ifu_resumint_i2.replicate(4) & tlu_ifu_rstthr_i2)
    nuke_thr_i2 <= (tlu_ifu_nukeint_i2.replicate(4) & tlu_ifu_rstthr_i2)
    next_rst_i2 <= (rstint_i2 | (rstint_i3 & (~(thr_w & fcl_dtu_rst_thr_w.replicate(4)))))
    next_resum_i2 <= (resumint_i2 | ((resumint_i3 & (~(thr_w & fcl_dtu_resum_thr_w.replicate(4)))) & (~rstint_i2)))
    next_nuke_i2 <= (((nuke_thr_i2 | nuke_thr_i3) & (~(thr_w & fcl_dtu_nuke_thr_w.replicate(4)))) & (~(rstint_i2 | resumint_i2)))
    next_sftint_i2 <= tlu_ifu_sftint_vld
    next_hwint_i3 <= tlu_ifu_hwint_i3
    next_hintp_i2 <= tlu_ifu_hintp_vld
    next_rerr_i2 <= tlu_ifu_rerr_vld
    next_ceint_i2 <= (erb_fcl_ce_trapvec | (ceint_i3 & (~(thr_w & ceint_qual_w.replicate(4)))))
    next_ueint_i2 <= (erb_fcl_ue_trapvec | (ueint_i3 & (~(thr_w & ueint_qual_w.replicate(4)))))
    next_spuint1_i2 <= ((((spu_ifu_ttype_vld_w2 & spu_ifu_ttype_w2).replicate(4) & spu_thr) & (~erb_fcl_spu_uetrap)) | (spuint1_i3 & (~(spuint1_w.replicate(4) & thr_w))))
    next_spuint0_i2 <= ((((spu_ifu_ttype_vld_w2 & (~spu_ifu_ttype_w2)).replicate(4) & spu_thr) & (~erb_fcl_spu_uetrap)) | (spuint0_i3 & (~(spuint0_w.replicate(4) & thr_w))))
    supv_int_en <= ((((~tlu_hpstate_priv) | (~tlu_hpstate_enb)) & tlu_ifu_pstate_ie) & dtu_fcl_thr_active)
    hypv_int_en <= (((~tlu_hpstate_priv) & tlu_hpstate_enb) | (tlu_ifu_pstate_ie & dtu_fcl_thr_active))
    supv_masked_intr_s <= (sftint_i3 | rerr_i3)
    hypv_masked_intr_s <= (((((hwint_i4 | hintp_i3) | ceint_i3) | ueint_i3) | spuint0_i3) | spuint1_i3)
    fcl_swl_int_activate_i3 <= (hypv_masked_intr_s | supv_masked_intr_s)
    _intr_pending_nxt_41 = (((intr_vld_e.replicate(4) & rb_frome) | ((intr_vld_d.replicate(4) & rb_fromd) & (~rb_frome))) | intr_pending_s)
    intr_pending_nxt <= (_intr_pending_nxt_41 & (~clear_s_d1))
    _any_intr_vec_f_42 = (((supv_masked_intr_s & supv_int_en_d1) | (hypv_masked_intr_s & hypv_int_en_d1)) | intr_pending_s)
    any_intr_vec_f <= (((_any_intr_vec_f_42 | rstint_i3) | resumint_i3) | nuke_thr_i3)
    _force_intr_s_43 = (((self.UZsize_tfcrit0_z & any_intr_vec_s[0]) | (self.UZsize_tfcrit1_z & any_intr_vec_s[1])) | (self.UZsize_tfcrit2_z & any_intr_vec_s[2]))
    force_intr_s <= ((_force_intr_s_43 | (self.UZsize_tfcrit3_z & any_intr_vec_s[3])) & (~kill_intr_f))
    intr_vld_s <= (force_intr_s & ((valid_s & (~pc_oor_s)) | async_intr_vld_s))
    intr_vld_qual_s <= (intr_vld_s & (~iferrto_thisthr_d1))
    fcl_dec_intr_vld_d <= intr_vld_d
    intr_vld_qual_d <= (((intr_vld_d & (~kill_intr_d)) & (~kill_thread_d)) & (~rb_stg_d))
    intr_vld_qual_e <= (((((intr_vld_e & (~kill_curr_e)) & (~rb_stg_e)) & (~kill_intr_e)) & (~dtu_inst_anull_e)) & (~(thr_match_em & ifu_tlu_flush_m)))
    intr_vld_qual_m <= ((intr_vld_m & (~kill_thread_m)) & (~mark4rb_m))
    rstint_m <= ((((rstint_i3[0] & thr_m[0]) | (rstint_i3[1] & thr_m[1])) | (rstint_i3[2] & thr_m[2])) | (rstint_i3[3] & thr_m[3]))
    ifu_tlu_rstint_m <= (((rstint_m & intr_vld_m) & (~kill_local_m)) & (~kill_curr_m))
    fcl_dtu_rst_thr_w <= (rst_thr_w & intr_vld_w)
    resumint_m <= ((((resumint_i3[0] & thr_m[0]) | (resumint_i3[1] & thr_m[1])) | (resumint_i3[2] & thr_m[2])) | (resumint_i3[3] & thr_m[3]))
    resumint_qual_m <= (resumint_m & (~rstint_m))
    fcl_dtu_resum_thr_w <= (resum_thr_w & intr_vld_w)
    nuke_thr_m <= ((((nuke_thr_i3[0] & thr_m[0]) | (nuke_thr_i3[1] & thr_m[1])) | (nuke_thr_i3[2] & thr_m[2])) | (nuke_thr_i3[3] & thr_m[3]))
    nuke_thr_qual_m <= ((nuke_thr_m & (~rstint_m)) & (~resumint_m))
    fcl_dtu_nuke_thr_w <= (nuke_thr_w & intr_vld_w)
    _ueint_e_44 = (((ueint_i3[0] & thr_e[0]) & hypv_int_en_d1[0]) | ((ueint_i3[1] & thr_e[1]) & hypv_int_en_d1[1]))
    ueint_e <= ((_ueint_e_44 | ((ueint_i3[2] & thr_e[2]) & hypv_int_en_d1[2])) | ((ueint_i3[3] & thr_e[3]) & hypv_int_en_d1[3]))
    ueint_qual_e <= (ueint_e & intr_vld_e)
    ueint_trap_m <= ((ueint_m & intr_vld_m) & (~((rstint_m | resumint_m) | nuke_thr_m)))
    ueint_qual_w <= (ueint_trap_w & intr_vld_w)
    _hintp_e_45 = (((hintp_i3[0] & thr_e[0]) & hypv_int_en_d1[0]) | ((hintp_i3[1] & thr_e[1]) & hypv_int_en_d1[1]))
    hintp_e <= ((_hintp_e_45 | ((hintp_i3[2] & thr_e[2]) & hypv_int_en_d1[2])) | ((hintp_i3[3] & thr_e[3]) & hypv_int_en_d1[3]))
    hintp_qual_e <= ((hintp_e & intr_vld_e) & (~ueint_e))
    _hwint_e_46 = (((hwint_i4[0] & thr_e[0]) & hypv_int_en_d1[0]) | ((hwint_i4[1] & thr_e[1]) & hypv_int_en_d1[1]))
    hwint_e <= ((_hwint_e_46 | ((hwint_i4[2] & thr_e[2]) & hypv_int_en_d1[2])) | ((hwint_i4[3] & thr_e[3]) & hypv_int_en_d1[3]))
    ifu_tlu_hwint_m <= ((((hwint_m & intr_vld_m) & (~kill_local_m)) & (~kill_curr_m)) & (~((((rstint_m | resumint_m) | nuke_thr_m) | ueint_m) | hintp_m)))
    _spuint1_e_47 = (((spuint1_i3[0] & thr_e[0]) & hypv_int_en_d1[0]) | ((spuint1_i3[1] & thr_e[1]) & hypv_int_en_d1[1]))
    spuint1_e <= ((_spuint1_e_47 | ((spuint1_i3[2] & thr_e[2]) & hypv_int_en_d1[2])) | ((spuint1_i3[3] & thr_e[3]) & hypv_int_en_d1[3]))
    spuint1_qual_e <= (((spuint1_e & intr_vld_e) & (~ueint_e)) & (~hintp_e))
    spuint1_trap_m <= ((spuint1_m & intr_vld_m) & (~(((rstint_m | resumint_m) | nuke_thr_m) | hwint_m)))
    spuint1_w <= (spuint1_trap_w & intr_vld_w)
    _spuint0_e_48 = (((spuint0_i3[0] & thr_e[0]) & hypv_int_en_d1[0]) | ((spuint0_i3[1] & thr_e[1]) & hypv_int_en_d1[1]))
    spuint0_e <= ((_spuint0_e_48 | ((spuint0_i3[2] & thr_e[2]) & hypv_int_en_d1[2])) | ((spuint0_i3[3] & thr_e[3]) & hypv_int_en_d1[3]))
    spuint0_qual_e <= ((((spuint0_e & intr_vld_e) & (~ueint_e)) & (~spuint1_e)) & (~hintp_e))
    spuint0_trap_m <= ((spuint0_m & intr_vld_m) & (~(((rstint_m | nuke_thr_m) | resumint_m) | hwint_m)))
    spuint0_w <= (spuint0_trap_w & intr_vld_w)
    ifu_spu_trap_ack <= spuint1_w
    _sftint_e_49 = (((sftint_i3[0] & thr_e[0]) & supv_int_en_d1[0]) | ((sftint_i3[1] & thr_e[1]) & supv_int_en_d1[1]))
    sftint_e <= ((_sftint_e_49 | ((sftint_i3[2] & thr_e[2]) & supv_int_en_d1[2])) | ((sftint_i3[3] & thr_e[3]) & supv_int_en_d1[3]))
    sftint_qual_e <= (((((sftint_e & (~spuint0_e)) & intr_vld_e) & (~ueint_e)) & (~spuint1_e)) & (~hintp_e))
    _ifu_tlu_sftint_m_50 = (((((((rstint_m | nuke_thr_m) | hintp_m) | resumint_m) | hwint_m) | spuint1_m) | spuint0_m) | ueint_m)
    ifu_tlu_sftint_m <= ((((sftint_m & (~_ifu_tlu_sftint_m_50)) & (~kill_local_m)) & (~kill_curr_m)) & intr_vld_m)
    _ceint_e_51 = (((ceint_i3[0] & thr_e[0]) & hypv_int_en_d1[0]) | ((ceint_i3[1] & thr_e[1]) & hypv_int_en_d1[1]))
    ceint_e <= ((_ceint_e_51 | ((ceint_i3[2] & thr_e[2]) & hypv_int_en_d1[2])) | ((ceint_i3[3] & thr_e[3]) & hypv_int_en_d1[3]))
    ceint_qual_e <= (((((ceint_e & intr_vld_e) & (~ueint_e)) & (~spuint1_e)) & (~spuint0_e)) & (~hintp_e))
    ceint_trap_m <= ((ceint_m & intr_vld_m) & (~((((rstint_m | nuke_thr_m) | resumint_m) | sftint_m) | hwint_m)))
    ceint_qual_w <= (ceint_trap_w & intr_vld_w)
    _rerr_e_52 = ((((rerr_i3[0] & thr_e[0]) & supv_int_en_d1[0]) | ((rerr_i3[1] & thr_e[1]) & supv_int_en_d1[1])) | ((rerr_i3[2] & thr_e[2]) & supv_int_en_d1[2]))
    rerr_e <= (_rerr_e_52 | ((rerr_i3[3] & thr_e[3]) & supv_int_en_d1[3]))
    rerr_qual_e <= ((((((rerr_e & intr_vld_e) & (~ueint_e)) & (~ceint_e)) & (~spuint1_e)) & (~spuint0_e)) & (~hintp_e))
    _disr_trap_m_53 = (((((((ueint_m | hintp_m) | spuint0_m) | spuint1_m) | ceint_m) | rerr_m) & (~rstint_m)) & (~nuke_thr_m))
    disr_trap_m <= ((_disr_trap_m_53 & (~resumint_m)) & intr_vld_m)
    _any_intr_m_54 = ((((((((ueint_m | ceint_m) | spuint0_m) | spuint1_m) | hintp_m) | rerr_m) | sftint_m) | hwint_m) | rstint_m)
    any_intr_m <= ((_any_intr_m_54 | nuke_thr_m) | resumint_m)
    rb_intr_m <= ((~any_intr_m) & intr_vld_m)
    fcl_dtu_sync_intr_d <= (intr_vld_d & (~rb_stg_d_crit))
    kill_intr_e <= mux(((thr_e & thr_w) == lit(0, width: 4)), lit(0, width: 1), intr_vld_w)
    kill_intr_d <= mux(((thr_d & thr_w) == lit(0, width: 4)), lit(0, width: 1), intr_vld_w)
    kill_intr_f <= mux(((thr_f & thr_w) == lit(0, width: 4)), lit(0, width: 1), intr_vld_w)
    _delay_slot_vec_nxt_55 = ((((dtu_fcl_br_inst_d & inst_vld_d) & (~rb_stg_d)).replicate(4) & thr_d) | (delay_slot_vec & (~(thr_d & ((inst_vld_d & (~rb_stg_d)) & (~intr_vld_d)).replicate(4)))))
    delay_slot_vec_nxt <= (_delay_slot_vec_nxt_55 & (~(trap_thr & trappc_vld_w2.replicate(4))))
    _fcl_dec_dslot_s_56 = (((delay_slot_vec[0] & self.UZsize_tfncr0_z) | (delay_slot_vec[1] & self.UZsize_tfncr1_z)) | (delay_slot_vec[2] & self.UZsize_tfncr2_z))
    fcl_dec_dslot_s <= (_fcl_dec_dslot_s_56 | (delay_slot_vec[3] & self.UZsize_tfncr3_z))
    usep_bf <= (((rdreq_f & (~va2_f)) & (~ntpc_thisthr)) & (~stall_f))
    set_usen_bf <= ((usep_bf & (~ely_stall_thisthr_f)) & dtu_fcl_running_s)
    _thr_usen_nxt_57 = (((thr_d & dtu_fcl_br_inst_d.replicate(4)) | (thr_s1 & ic_miss_s1.replicate(4))) | (thr_e & (erb_dtu_ifeterr_d1 & inst_vld_d1).replicate(4)))
    thr_usen_nxt <= (((set_usen_bf.replicate(4) & thr_f) | (thr_usen_bf & (~val_thr_f))) & (~(((_thr_usen_nxt_57 | clear_s_d1) | ntpc_vld) | (rb_w2 | rb_froms))))
    _usen_iso_bf_58 = (((thr_usen_bf[0] & self.UZsize_ntbf0_z) | (thr_usen_bf[1] & self.UZsize_ntbf1_z)) | (thr_usen_bf[2] & self.UZsize_ntbf2_z))
    usen_iso_bf <= (_usen_iso_bf_58 | (thr_usen_bf[3] & self.UZsize_ntbf3_z))
    usen_bf <= usen_iso_bf
    fcl_swl_swout_f <= stall_f
    switch_qual_bf <= (switch_bf & (~rst_stallreq))
    fcl_swl_swcvld_s <= (((inst_vld_s_crit & (~immu_fault_f)) & (~imsto_thisthr_s1)) & (~rb_stg_s))
    rstt <= (((~fcl_reset) & (rst_stallreq_d1 & (~arst_vld_f))) | rst_tri_en)
    swt <= (((((~rst_stallreq_d1) & (~arst_vld_f)) & switch_bf) | fcl_reset) & (~rst_tri_en))
    samet <= (((((~rst_stallreq_d1) & (~switch_bf)) | arst_vld_f) & (~fcl_reset)) & (~rst_tri_en))
    _thr_match_nw_59 = (((thr_w[0] & self.UZsize_ntbf0_z) | (thr_w[1] & self.UZsize_ntbf1_z)) | (thr_w[2] & self.UZsize_ntbf2_z))
    thr_match_nw <= (_thr_match_nw_59 | (thr_w[3] & self.UZsize_ntbf3_z))
    _thr_match_nd_60 = (((thr_d[0] & self.UZsize_ntbf0_z) | (thr_d[1] & self.UZsize_ntbf1_z)) | (thr_d[2] & self.UZsize_ntbf2_z))
    thr_match_nd <= (_thr_match_nd_60 | (thr_d[3] & self.UZsize_ntbf3_z))
    ifu_lsu_thrid_s <= ifu_exu_tid_s2
    fcl_dtu_thr_f <= thr_f
    _thr_match_fs1_61 = (((thr_d[0] & self.UZsize_tfcrit0_z) | (thr_d[1] & self.UZsize_tfcrit1_z)) | (thr_d[2] & self.UZsize_tfcrit2_z))
    thr_match_fs1 <= (_thr_match_fs1_61 | (thr_d[3] & self.UZsize_tfcrit3_z))
    thr_match_fd <= thr_match_fs1
    _thr_match_fe_62 = (((thr_e[0] & self.UZsize_tfncr0_z) | (thr_e[1] & self.UZsize_tfncr1_z)) | (thr_e[2] & self.UZsize_tfncr2_z))
    thr_match_fe <= (_thr_match_fe_62 | (thr_e[3] & self.UZsize_tfncr3_z))
    _thr_match_fm_63 = (((thr_m[0] & self.UZsize_tfncr0_z) | (thr_m[1] & self.UZsize_tfncr1_z)) | (thr_m[2] & self.UZsize_tfncr2_z))
    thr_match_fm <= (_thr_match_fm_63 | (thr_m[3] & self.UZsize_tfncr3_z))
    thr_match_de <= ((((thr_d[0] & thr_e[0]) | (thr_d[1] & thr_e[1])) | (thr_d[2] & thr_e[2])) | (thr_d[3] & thr_e[3]))
    thr_match_dm <= ((((thr_d[0] & thr_m[0]) | (thr_d[1] & thr_m[1])) | (thr_d[2] & thr_m[2])) | (thr_d[3] & thr_m[3]))
    _thr_match_fw_64 = (((self.UZsize_tfncr0_z & thr_w[0]) | (self.UZsize_tfncr1_z & thr_w[1])) | (self.UZsize_tfncr2_z & thr_w[2]))
    thr_match_fw <= (_thr_match_fw_64 | (self.UZsize_tfncr3_z & thr_w[3]))
    _thr_match_fw2_65 = (((self.UZsize_tfncr0_z & thr_w2[0]) | (self.UZsize_tfncr1_z & thr_w2[1])) | (self.UZsize_tfncr2_z & thr_w2[2]))
    thr_match_fw2 <= (_thr_match_fw2_65 | (self.UZsize_tfncr3_z & thr_w2[3]))
    thr_match_dw <= ((((thr_d[0] & thr_w[0]) | (thr_d[1] & thr_w[1])) | (thr_d[2] & thr_w[2])) | (thr_d[3] & thr_w[3]))
    thr_match_dw2 <= ((((thr_d[0] & thr_w2[0]) | (thr_d[1] & thr_w2[1])) | (thr_d[2] & thr_w2[2])) | (thr_d[3] & thr_w2[3]))
    thr_match_em <= ((((thr_e[0] & thr_m[0]) | (thr_e[1] & thr_m[1])) | (thr_e[2] & thr_m[2])) | (thr_e[3] & thr_m[3]))
    thr_match_ew <= ((((thr_e_v2[0] & thr_w[0]) | (thr_e_v2[1] & thr_w[1])) | (thr_e_v2[2] & thr_w[2])) | (thr_e_v2[3] & thr_w[3]))
    thr_match_ew2 <= ((((thr_e[0] & thr_w2[0]) | (thr_e[1] & thr_w2[1])) | (thr_e[2] & thr_w2[2])) | (thr_e[3] & thr_w2[3]))
    thr_match_mw <= ((((thr_m[0] & thr_w[0]) | (thr_m[1] & thr_w[1])) | (thr_m[2] & thr_w[2])) | (thr_m[3] & thr_w[3]))
    rb2_inst_d <= ((thr_match_dw & inst_vld_d) & dtu_fcl_rollback_g)
    rb1_inst_s <= ((thr_match_fw & inst_vld_s) & dtu_fcl_rollback_g)
    rb0_inst_bf <= ((thr_match_nw & switch_bf) & dtu_fcl_rollback_g)
    retract_iferr_d1 <= (erb_dtu_ifeterr_d1 & inst_vld_d1)
    retract_inst_d <= ((((retract_iferr_d1 & thr_match_de) & fcl_dtu_inst_vld_d) | mark4rb_d) | dtu_fcl_retract_d)
    rt1_inst_s <= (((thr_match_fd & inst_vld_s) & dtu_fcl_retract_d) | mark4rb_s)
    rt0_inst_bf <= ((thr_match_nd & switch_bf) & dtu_fcl_retract_d)
    retract_iferr_qual_d1 <= (((retract_iferr_d1 & thr_match_de) & fcl_dtu_inst_vld_d) & (~(dtu_fcl_rollback_g & thr_match_ew)))
    rb_stg_s <= (((rb0_inst_s | rt0_inst_s) & tm_fd_l) | ((rb1_inst_d | rt1_inst_d) & (~tm_fd_l)))
    rb_stg_d_crit <= (rb1_inst_d | rt1_inst_d)
    rb_stg_e <= (rb2_inst_e | rt2_inst_e)
    rb_frome <= (((rb2_inst_e | rt2_inst_e) & (inst_vld_e | intr_vld_e)).replicate(4) & thr_e)
    rb_fromd <= (((rb1_inst_d | rt1_inst_d) & (inst_vld_d | intr_vld_d)).replicate(4) & thr_d)
    rb_froms <= ((rb_stg_s & inst_vld_s_crit).replicate(4) & thr_f)
    rb_w2 <= (rb_frome | rb_fromd)
    rb_for_iferr_e <= (retract_iferr_e.replicate(4) & thr_e)
    brtaken_buf_e <= ((brtaken_unq_e & inst_vld_qual_e) & (~kill_curr_e))
    fcl_icd_index_sel_ifq_bf <= allow_ifq_access_icd_bf
    fcl_ifq_grant_bf <= allow_ifq_access_icd_bf
    rst_stallreq_l <= (~rst_stallreq)
    sw_or_async_stall <= (~sw_or_async_stall_l)
    sw_match_ne_norst <= (sw_or_async_stall & thr_match_ne)
    fcl_fdp_pcbf_sel_br_bf_l <= icadr_selbr_l
    fcl_fdp_pcbf_sel_swpc_bf_l <= icadr_selsw_l
    fcl_fdp_pcbf_sel_nosw_bf_l <= (~sw_or_async_stall_l)
    nt_sel_rst <= (rst_stallreq_d1 | rst_tri_en)
    fcl_fdp_next_thr_bf_l <= next_thr_bf_l
    _load_tpc_66 = (((trappc_vld_w2.replicate(4) & trap_thr) | rb_w2) | ((rb_stg_w | ims_flush_coll_w).replicate(4) & thr_w))
    load_tpc <= (_load_tpc_66 | (flush_sonly_qual_m.replicate(4) & thr_m))
    load_bpc <= (brtaken_buf_e.replicate(4) & thr_e)
    _load_pcp4_67 = ((((~part_stall_thisthr_f) & (~iferrto_thisthr_d1)) | arst_vld_f) | async_intr_vld_s).replicate(4)
    load_pcp4 <= (_load_pcp4_67 & thr_f)
    fcl_fdp_tpcbf_sel_old_bf_l <= ((load_bpc | load_tpc) | load_pcp4)
    fcl_fdp_tpcbf_sel_brpc_bf_l <= (((~load_bpc) | load_tpc) | load_pcp4)
    fcl_fdp_tpcbf_sel_pcp4_bf_l <= ((~load_pcp4) | load_tpc)
    fcl_fdp_tpcbf_sel_trap_bf_l <= (~load_tpc)
    irf_ce_m <= (((exu_ifu_ecc_ce_m & (~trap_m)) & inst_vld_m) & (~kill_curr_m))
    mark4rb_d <= ((lsu_ifu_dc_parity_error_w2 & thr_match_dw2) & (inst_vld_d | intr_vld_d))
    mark4rb_s <= ((lsu_ifu_dc_parity_error_w2 & thr_match_fw2) & (inst_vld_s | intr_vld_s))
    _mark4rb_e_68 = (((lsu_ifu_dc_parity_error_w2 & thr_match_ew2) & (inst_vld_e | intr_vld_e)) & (~dtu_inst_anull_e))
    mark4rb_e <= (_mark4rb_e_68 & (~kill_curr_e))
    _rb_stg_w_69 = ((((irf_ce_w & inst_vld_w) & no_iftrap_w) | ((ffu_ifu_fst_ce_w & inst_vld_w) & no_iftrap_w)) | (rb_intr_w & intr_vld_w))
    rb_stg_w <= (((_rb_stg_w_69 | mark4rb_w) | fcl_dtu_resum_thr_w) | fcl_dtu_nuke_thr_w)
    _ifu_tlu_flush_m_70 = (((exu_ifu_ecc_ce_m & inst_vld_m) & (~trap_m)) | (((resumint_m | nuke_thr_m) & intr_vld_m) & (~rstint_m)))
    ifu_tlu_flush_m <= ((_ifu_tlu_flush_m_70 | rb_intr_m) | mark4rb_m)
    utrap_flush_m <= (ifu_tlu_flush_m & (~kill_local_m))
    ifu_tlu_flush_w <= utrap_flush_w
    _fcl_swl_flush_w_71 = (((((irf_ce_w & inst_vld_w) & no_iftrap_w) | (rb_intr_w & intr_vld_w)) | mark4rb_w) | fcl_dtu_resum_thr_w)
    fcl_swl_flush_w <= (_fcl_swl_flush_w_71 | fcl_dtu_nuke_thr_w)
    fcl_swl_flush_wake_w <= (fcl_swl_flush_w & (~mark4rb_w))
    any_ce_w <= (ffu_ifu_fst_ce_w | irf_ce_w)
    ce_cnt1_nxt <= (((((any_ce_w & inst_vld_w).replicate(4) & thr_w) & ce_cnt0) ^ ce_cnt1) & (~ce_cnt_rst))
    ce_cnt0_nxt <= ((((any_ce_w & inst_vld_w).replicate(4) & thr_w) ^ ce_cnt0) & (~ce_cnt_rst))
    ce_cnt_rst <= ((thr_w & (inst_vld_w & (~any_ce_w)).replicate(4)) | fcl_reset.replicate(4))
    ce_val1_d <= ((((thr_d[0] & ce_cnt1[0]) | (thr_d[1] & ce_cnt1[1])) | (thr_d[2] & ce_cnt1[2])) | (thr_d[3] & ce_cnt1[3]))
    ce_val0_d <= ((((thr_d[0] & ce_cnt0[0]) | (thr_d[1] & ce_cnt0[1])) | (thr_d[2] & ce_cnt0[2])) | (thr_d[3] & ce_cnt0[3]))
    disable_ce_d <= (ce_val1_d & ce_val0_d)
    ifu_exu_disable_ce_e <= disable_ce_e
    fcl_fdp_trrbpc_sel_trap_bf_l <= (~(trappc_vld_w2.replicate(4) & trap_thr))
    fcl_fdp_trrbpc_sel_err_bf_l <= ((trappc_vld_w2.replicate(4) & trap_thr) | (~(rb_stg_w.replicate(4) & thr_w)))
    fcl_fdp_trrbpc_sel_rb_bf_l <= (((trappc_vld_w2.replicate(4) & trap_thr) | (rb_stg_w.replicate(4) & thr_w)) | (~(rb_frome & rb_fromd)))
    fcl_fdp_trrbpc_sel_pcs_bf_l <= (((trappc_vld_w2.replicate(4) & trap_thr) | (rb_stg_w.replicate(4) & thr_w)) | (rb_frome & rb_fromd))
    fcl_fdp_nextpcs_sel_pce_f_l <= (~rb_frome)
    fcl_fdp_nextpcs_sel_pcd_f_l <= (rb_frome | (~rb_fromd))
    fcl_fdp_nextpcs_sel_pcf_f_l <= ((rb_frome | rb_fromd) | (~(thr_f & _load_pcp4_67)))
    fcl_fdp_nextpcs_sel_pcs_f_l <= ((rb_frome | rb_fromd) | (thr_f & _load_pcp4_67))
    fcl_fdp_thr_s2_l <= (~thr_f_dec)
    fcl_fdp_thrtnpc_sel_tnpc_l <= (~(trapnpc_vld_w2.replicate(4) & trap_thr))
    fcl_fdp_thrtnpc_sel_npcw_l <= ((trapnpc_vld_w2.replicate(4) & trap_thr) | (~(rb_stg_w.replicate(4) & thr_w)))
    fcl_fdp_thrtnpc_sel_pcf_l <= (((trapnpc_vld_w2.replicate(4) & trap_thr) | (rb_stg_w.replicate(4) & thr_w)) | ((~(ims_flush_coll_w.replicate(4) & thr_w)) & (~(flush_sonly_qual_m.replicate(4) & thr_m))))
    _fcl_fdp_thrtnpc_sel_old_l_72 = (((trapnpc_vld_w2.replicate(4) & trap_thr) | (rb_stg_w.replicate(4) & thr_w)) | (ims_flush_coll_w.replicate(4) & thr_w))
    fcl_fdp_thrtnpc_sel_old_l <= (_fcl_fdp_thrtnpc_sel_old_l_72 | (flush_sonly_qual_m.replicate(4) & thr_m))
    _ntpc_vld_nxt_73 = (((part_stall_thisthr_f | iferrto_thisthr_d1) & (~arst_vld_f)) & (~async_intr_vld_s)).replicate(4)
    ntpc_vld_nxt <= (fcl_fdp_thrtnpc_sel_old_l | ((ntpc_vld & (_ntpc_vld_nxt_73 | (~thr_f))) & (~(trappc_vld_w2.replicate(4) & trap_thr))))
    _ntpc_thisthr_74 = (((self.UZsize_tfncr0_z & ntpc_vld[0]) | (self.UZsize_tfncr1_z & ntpc_vld[1])) | (self.UZsize_tfncr2_z & ntpc_vld[2]))
    ntpc_thisthr <= (_ntpc_thisthr_74 | (self.UZsize_tfncr3_z & ntpc_vld[3]))
    fcl_fdp_noswpc_sel_tnpc_l_bf <= (~ntpc_thisthr)
    fcl_fdp_noswpc_sel_old_l_bf <= ((ntpc_thisthr | inst_vld_f) | arst_vld_f)
    fcl_fdp_noswpc_sel_inc_l_bf <= (ntpc_thisthr | ((~inst_vld_f) & (~arst_vld_f)))
    fcl_fdp_usenir_sel_nir_s1 <= usenir_s1
    fcl_fdp_inst_sel_nop_s_l <= (~(((ely_stall_thisthr_f | (~inst_vld_s_crit)) | force_intr_s) | immu_fault_f))
    fcl_fdp_inst_sel_switch_s_l <= ((~switch_s2) | (((ely_stall_thisthr_f | (~inst_vld_s_crit)) | force_intr_s) | immu_fault_f))
    fcl_fdp_inst_sel_nir_s_l <= ((~usenir_s1) | ((((switch_s2 | ely_stall_thisthr_f) | (~inst_vld_s_crit)) | force_intr_s) | immu_fault_f))
    fcl_fdp_inst_sel_curr_s_l <= (((((usenir_s1 | switch_s2) | ely_stall_thisthr_f) | (~inst_vld_s_crit)) | force_intr_s) | immu_fault_f)
    fcl_fdp_tinst_sel_rb_s_l <= (~rb_w2)
    fcl_fdp_tinst_sel_ifq_s_l <= (rb_w2 | (~ifq_fcl_fill_thr))
    fcl_fdp_tinst_sel_curr_s_l <= (((~val_thr_s1) | rb_w2) | ifq_fcl_fill_thr)
    fcl_fdp_tinst_sel_old_s_l <= ((val_thr_s1 | rb_w2) | ifq_fcl_fill_thr)
    fcl_fdp_rbinst_sel_inste_s <= ((rb2_inst_e | rt2_inst_e).replicate(4) & thr_e)
    fcl_fdp_thr_s1_l <= ((~thr_s1) | stall_s1.replicate(4))
    fcl_fdp_nirthr_s1_l <= dec_thr_s1_l
    fcl_fdp_rdsr_sel_pc_e_l <= (~rdsr_sel_pc_e)
    fcl_fdp_rdsr_sel_thr_e_l <= (~((~rdsr_sel_pc_e) & rdsr_sel_thr_e))
    fcl_fdp_rdsr_sel_ver_e_l <= (~((~rdsr_sel_pc_e) & (~rdsr_sel_thr_e)))
    ifu_exu_ren3_s <= (((inst_vld_f & fdp_fcl_op_s[1]) & fdp_fcl_op3_s[0]) & (fdp_fcl_op_s[0] | fdp_fcl_op3_s[3]))
    ifu_exu_ren2_s <= ((inst_vld_f & fdp_fcl_op_s[1]) & ((~fdp_fcl_ibit_s) | (fdp_fcl_op_s[0] & fdp_fcl_op3_s[3])))
    ifu_exu_ren1_s <= (inst_vld_f & (fdp_fcl_op_s[1] | (fdp_fcl_op3_s[2] & fdp_fcl_op3_s[1])))
    _fcl_fdp_oddwin_s_75 = (((exu_ifu_oddwin_s[0] & self.UZsize_tfncr0_z) | (exu_ifu_oddwin_s[1] & self.UZsize_tfncr1_z)) | (exu_ifu_oddwin_s[2] & self.UZsize_tfncr2_z))
    fcl_fdp_oddwin_s <= (_fcl_fdp_oddwin_s_75 | (exu_ifu_oddwin_s[3] & self.UZsize_tfncr3_z))
    retire_strand <= sas_thrid_w
    rstff_si <= lit(0, width: 1)
    real_reg_si <= lit(0, width: 4)
    xlate_reg_si <= lit(0, width: 4)
    sw_pid_bf <= swpid_mux_dout
    swpid_mux_sel0 <= self.UZsize_ntbf0_z
    swpid_mux_sel1 <= self.UZsize_ntbf1_z
    swpid_mux_sel2 <= self.UZsize_ntbf2_z
    swpid_mux_sel3 <= self.UZsize_ntbf3_z
    curr_pid_bf <= currpid_mux_dout
    currpid_mux_sel0 <= self.UZsize_tfncr0_z
    currpid_mux_sel1 <= self.UZsize_tfncr1_z
    currpid_mux_sel2 <= self.UZsize_tfncr2_z
    currpid_mux_sel3 <= self.UZsize_tfncr3_z
    fcl_itlb_cam_pid_bf <= ipid_mx_dout
    am_reg_si <= lit(0, width: 4)
    tlz_reg_din <= cat(lsu_ifu_t3_tlz, lsu_ifu_t2_tlz, lsu_ifu_t1_tlz, lsu_ifu_t0_tlz)
    tlzero_vec_d1 <= tlz_reg_q
    tlz_reg_si <= lit(0, width: 4)
    itlb_onf_ff_si <= lit(0, width: 1)
    itlb_ons1_ff_si <= lit(0, width: 1)
    itlbrstf_ff_si <= lit(0, width: 1)
    tlb_gnt1_ff_si <= lit(0, width: 1)
    tlb_rd_ff_si <= lit(0, width: 1)
    tlb_wrt1_ff_si <= lit(0, width: 1)
    tlb_rd1_ff_si <= lit(0, width: 1)
    tlb_rd2_ff_si <= lit(0, width: 1)
    asi_tid_reg_si <= lit(0, width: 2)
    tlb_rddf_ff_si <= lit(0, width: 1)
    tlb_rdds_ff_si <= lit(0, width: 1)
    ic_en_reg_si <= lit(0, width: 4)
    icef_ff_si <= lit(0, width: 1)
    ices_ff_si <= lit(0, width: 1)
    rdreq_ff_si <= lit(0, width: 1)
    rdreqs1_ff_si <= lit(0, width: 1)
    unf_ff_si <= lit(0, width: 1)
    uns1_ff_si <= lit(0, width: 1)
    inst_vld_ff_si <= lit(0, width: 1)
    stalld_ff_si <= lit(0, width: 1)
    tinst_reg_si <= lit(0, width: 4)
    rund_ff_si <= lit(0, width: 1)
    eivd_ff_si <= lit(0, width: 1)
    rune_ff_si <= lit(0, width: 1)
    runm_ff_si <= lit(0, width: 1)
    runw_ff_si <= lit(0, width: 1)
    iw_ff_si <= lit(0, width: 1)
    flshm_ff_si <= lit(0, width: 1)
    imflshm_ff_si <= lit(0, width: 1)
    imflshw_ff_si <= lit(0, width: 1)
    fp_ff_si <= lit(0, width: 1)
    cm_reg_si <= lit(0, width: 4)
    fpw2_reg_si <= lit(0, width: 4)
    miss_ff_si <= lit(0, width: 1)
    icmd1_ff_si <= lit(0, width: 1)
    tlbmsf_ff_si <= lit(0, width: 1)
    tlbmiss_reg_si <= lit(0, width: 4)
    immu_misse_ff_si <= lit(0, width: 1)
    immu_msm_ff_si <= lit(0, width: 1)
    nirtlbm_reg_si <= lit(0, width: 4)
    amd_ff_si <= lit(0, width: 1)
    oors1_ff_si <= lit(0, width: 1)
    priv_ff_si <= lit(0, width: 1)
    hprivd_ff_si <= lit(0, width: 1)
    hprivw2_ff_si <= lit(0, width: 1)
    instaccd_reg_si <= lit(0, width: 4)
    instacce_ff_si <= lit(0, width: 1)
    privm_ff_si <= lit(0, width: 1)
    nir_priv_reg_si <= lit(0, width: 4)
    d1vld_ff_si <= lit(0, width: 1)
    ifuerr_reg_si <= lit(0, width: 4)
    tlzd_ff_si <= lit(0, width: 1)
    trapm_ff_si <= lit(0, width: 1)
    trapw_ff_si <= lit(0, width: 1)
    ifu_tlu_ttype_m <= ttype_reg_q
    ttype_reg_si <= lit(0, width: 9)
    asyrst4_reg_si <= lit(0, width: 4)
    stlreq_reg_din <= cat(lsu_ifu_stallreq, ffu_ifu_stallreq)
    ffu_stallreq_d1 <= stlreq_reg_q[0]
    lsu_stallreq_d1 <= stlreq_reg_q[1]
    stlreq_reg_si <= lit(0, width: 2)
    asyncr1_ff_si <= lit(0, width: 1)
    asyncr2_ff_si <= lit(0, width: 1)
    rstvlds_ff_si <= lit(0, width: 1)
    sptid_reg_si <= lit(0, width: 2)
    rst_reg_si <= lit(0, width: 4)
    resum_reg_si <= lit(0, width: 4)
    nuke_reg_si <= lit(0, width: 4)
    sfti_reg_si <= lit(0, width: 4)
    hstki_reg_si <= lit(0, width: 4)
    reri_reg_si <= lit(0, width: 4)
    hwi_reg_si <= lit(0, width: 4)
    spui0_reg_si <= lit(0, width: 4)
    spui1_reg_si <= lit(0, width: 4)
    cei_reg_si <= lit(0, width: 4)
    uei_reg_si <= lit(0, width: 4)
    spvie_ff_si <= lit(0, width: 4)
    hpvie_ff_si <= lit(0, width: 4)
    ipend_reg_si <= lit(0, width: 4)
    anyints_reg_si <= lit(0, width: 4)
    any_intrd_ff_si <= lit(0, width: 1)
    intr_vlde_ff_si <= lit(0, width: 1)
    intr_vldm_ff_si <= lit(0, width: 1)
    intr_vldw_ff_si <= lit(0, width: 1)
    rstw_ff_si <= lit(0, width: 1)
    resumw_ff_si <= lit(0, width: 1)
    nukw_ff_si <= lit(0, width: 1)
    uem_ff_si <= lit(0, width: 1)
    ueintw_ff_si <= lit(0, width: 1)
    hintpm_ff_si <= lit(0, width: 1)
    hwe_ff_si <= lit(0, width: 1)
    spu1m_ff_si <= lit(0, width: 1)
    spiw1_ff_si <= lit(0, width: 1)
    spu0m_ff_si <= lit(0, width: 1)
    spiw0_ff_si <= lit(0, width: 1)
    swm_ff_si <= lit(0, width: 1)
    cem_ff_si <= lit(0, width: 1)
    ceintw_ff_si <= lit(0, width: 1)
    rem_ff_si <= lit(0, width: 1)
    rbint_ff_si <= lit(0, width: 1)
    ds_reg_si <= lit(0, width: 4)
    va2_ff_si <= lit(0, width: 1)
    thr_usen_reg_si <= lit(0, width: 4)
    sw_ff_si <= lit(0, width: 1)
    tmfn_ff_si <= lit(0, width: 1)
    thr_bf <= nxttthr_mux_dout
    self.UZsize_tmne10_b1 <= dtu_fcl_nextthr_bf[1]
    self.UZsize_tmne10_b2 <= val_thr_e[1]
    self.UZsize_tmne10_a1 <= dtu_fcl_nextthr_bf[0]
    self.UZsize_tmne10_a2 <= val_thr_e[0]
    self.UZsize_tmne32_b1 <= dtu_fcl_nextthr_bf[3]
    self.UZsize_tmne32_b2 <= val_thr_e[3]
    self.UZsize_tmne32_a1 <= dtu_fcl_nextthr_bf[2]
    self.UZsize_tmne32_a2 <= val_thr_e[2]
    thrf_reg_si <= lit(0, width: 4)
    self.UZsize_tfcrit0_a <= thr_f_flop[0]
    self.UZsize_tfcrit1_a <= thr_f_flop[1]
    self.UZsize_tfcrit2_a <= thr_f_flop[2]
    self.UZsize_tfcrit3_a <= thr_f_flop[3]
    self.UZsize_tfncr0_a <= thr_f_flop[0]
    self.UZsize_tfncr1_a <= thr_f_flop[1]
    self.UZsize_tfncr2_a <= thr_f_flop[2]
    self.UZsize_tfncr3_a <= thr_f_flop[3]
    thrs1_reg_si <= lit(0, width: 4)
    thrd_reg_si <= lit(0, width: 4)
    thre_reg_si <= lit(0, width: 4)
    thre2_reg_si <= lit(0, width: 4)
    thrm_reg_si <= lit(0, width: 4)
    thrw_reg_si <= lit(0, width: 4)
    stmw2_ff_si <= lit(0, width: 1)
    thrw2_reg_si <= lit(0, width: 4)
    rbe_ff_si <= lit(0, width: 1)
    rte_ff_si <= lit(0, width: 1)
    rbd_ff_si <= lit(0, width: 1)
    rtd_ff_si <= lit(0, width: 1)
    rbs_ff_si <= lit(0, width: 1)
    rts_ff_si <= lit(0, width: 1)
    rtiferr_ff_si <= lit(0, width: 1)
    br_ff_si <= lit(0, width: 1)
    self.UZfix_nthr_mx0_d0 <= dtu_fcl_nextthr_bf[0]
    self.UZfix_nthr_mx0_d1 <= rstint_penc_0_0
    self.UZfix_nthr_mx1_d0 <= dtu_fcl_nextthr_bf[1]
    self.UZfix_nthr_mx1_d1 <= rstint_penc_1_1
    self.UZfix_nthr_mx2_d0 <= dtu_fcl_nextthr_bf[2]
    self.UZfix_nthr_mx2_d1 <= rstint_penc_2_2
    self.UZfix_nthr_mx3_d0 <= dtu_fcl_nextthr_bf[3]
    self.UZfix_nthr_mx3_d1 <= rstint_penc_3_3
    self.UZsize_ntbf0_a <= dtu_fcl_nextthr_bf[0]
    self.UZsize_ntbf1_a <= dtu_fcl_nextthr_bf[1]
    self.UZsize_ntbf2_a <= dtu_fcl_nextthr_bf[2]
    self.UZsize_ntbf3_a <= dtu_fcl_nextthr_bf[3]
    self.UZfix_ntfmux0_d0 <= self.UZsize_tfncr0_z
    self.UZfix_ntfmux0_d1 <= dtu_fcl_nextthr_bf[0]
    self.UZsize_ntfin_buf0_a <= self.UZfix_ntfmux0_z
    self.UZfix_ntfmux1_d0 <= self.UZsize_tfncr1_z
    self.UZfix_ntfmux1_d1 <= dtu_fcl_nextthr_bf[1]
    self.UZsize_ntfin_buf1_a <= self.UZfix_ntfmux1_z
    self.UZfix_ntfmux2_d0 <= self.UZsize_tfncr2_z
    self.UZfix_ntfmux2_d1 <= dtu_fcl_nextthr_bf[2]
    self.UZsize_ntfin_buf2_a <= self.UZfix_ntfmux2_z
    self.UZfix_ntfmux3_d0 <= self.UZsize_tfncr3_z
    self.UZfix_ntfmux3_d1 <= dtu_fcl_nextthr_bf[3]
    self.UZsize_ntfin_buf3_a <= self.UZfix_ntfmux3_z
    ld_trp_reg_din <= cat(tlu_ifu_trappc_vld_w1, tlu_ifu_trapnpc_vld_w1)
    trapnpc_vld_w2 <= ld_trp_reg_q[0]
    trappc_vld_w2 <= ld_trp_reg_q[1]
    ld_trp_reg_si <= lit(0, width: 2)
    trap_tid_w2 <= trp_tid_reg_q
    trp_tid_reg_si <= lit(0, width: 2)
    irfcew_ff_si <= lit(0, width: 1)
    markrb_reg_din <= cat(mark4rb_m, mark4rb_e)
    mark4rb_m <= markrb_reg_q[0]
    mark4rb_w <= markrb_reg_q[1]
    markrb_reg_si <= lit(0, width: 2)
    flw_ff_si <= lit(0, width: 1)
    cecnt_reg_din <= cat(ce_cnt1_nxt, ce_cnt0_nxt)
    ce_cnt0 <= cecnt_reg_q[3..0]
    ce_cnt1 <= cecnt_reg_q[7..4]
    cecnt_reg_si <= lit(0, width: 8)
    disce_ff_si <= lit(0, width: 1)
    ntpcv_reg_si <= lit(0, width: 4)
    pcrsr_ff_si <= lit(0, width: 1)
    thrrsr_ff_si <= lit(0, width: 1)
    oddwin_ff_si <= lit(0, width: 1)
    fcl_fdp_dmpthr_l_0_0 <= (~((~tlu_idtlb_dmp_thrid_g[1]) & (~tlu_idtlb_dmp_thrid_g[0])))
    fcl_fdp_dmpthr_l_1_1 <= (~((~tlu_idtlb_dmp_thrid_g[1]) & tlu_idtlb_dmp_thrid_g[0]))
    fcl_fdp_dmpthr_l_2_2 <= (~(tlu_idtlb_dmp_thrid_g[1] & (~tlu_idtlb_dmp_thrid_g[0])))
    fcl_fdp_dmpthr_l_3_3 <= (~(tlu_idtlb_dmp_thrid_g[1] & tlu_idtlb_dmp_thrid_g[0]))
    fcl_fdp_dmpthr_l <= cat(fcl_fdp_dmpthr_l_3_3, fcl_fdp_dmpthr_l_2_2, fcl_fdp_dmpthr_l_1_1, fcl_fdp_dmpthr_l_0_0)
    rstint_penc_0_0 <= async_rst_i4[0]
    rstint_penc_1_1 <= ((~async_rst_i4[0]) & async_rst_i4[1])
    rstint_penc_2_2 <= (((~async_rst_i4[0]) & (~async_rst_i4[1])) & async_rst_i4[2])
    rstint_penc_3_3 <= (((~async_rst_i4[0]) & (~async_rst_i4[1])) & (~async_rst_i4[2]))
    rstint_penc <= cat(rstint_penc_3_3, rstint_penc_2_2, rstint_penc_1_1, rstint_penc_0_0)
    spu_thr_0_0 <= ((~spu_tid_w2[1]) & (~spu_tid_w2[0]))
    spu_thr_1_1 <= ((~spu_tid_w2[1]) & spu_tid_w2[0])
    spu_thr_2_2 <= (spu_tid_w2[1] & (~spu_tid_w2[0]))
    spu_thr_3_3 <= (spu_tid_w2[1] & spu_tid_w2[0])
    spu_thr <= cat(spu_thr_3_3, spu_thr_2_2, spu_thr_1_1, spu_thr_0_0)
    ifu_exu_tid_s2_0_0 <= (self.UZsize_tfncr3_z | self.UZsize_tfncr1_z)
    ifu_exu_tid_s2_1_1 <= (self.UZsize_tfncr3_z | self.UZsize_tfncr2_z)
    ifu_exu_tid_s2 <= cat(ifu_exu_tid_s2_1_1, ifu_exu_tid_s2_0_0)
    thr_s1_next_0_0 <= self.UZsize_tfncr0_z
    thr_s1_next_1_1 <= ((~self.UZsize_tfncr0_z) & self.UZsize_tfncr1_z)
    thr_s1_next_2_2 <= (((~self.UZsize_tfncr0_z) & (~self.UZsize_tfncr1_z)) & self.UZsize_tfncr2_z)
    thr_s1_next_3_3 <= (((~self.UZsize_tfncr0_z) & (~self.UZsize_tfncr1_z)) & (~self.UZsize_tfncr2_z))
    thr_s1_next <= cat(thr_s1_next_3_3, thr_s1_next_2_2, thr_s1_next_1_1, thr_s1_next_0_0)
    fcl_ifq_thr_s1_0_0 <= (thr_s1[3] | thr_s1[1])
    fcl_ifq_thr_s1_1_1 <= (thr_s1[3] | thr_s1[2])
    fcl_ifq_thr_s1 <= cat(fcl_ifq_thr_s1_1_1, fcl_ifq_thr_s1_0_0)
    ifu_tlu_thrid_d_0_0 <= (thr_d[3] | thr_d[1])
    ifu_tlu_thrid_d_1_1 <= (thr_d[3] | thr_d[2])
    ifu_tlu_thrid_d <= cat(ifu_tlu_thrid_d_1_1, ifu_tlu_thrid_d_0_0)
    ifu_tlu_thrid_e_0_0 <= (thr_e[3] | thr_e[1])
    ifu_tlu_thrid_e_1_1 <= (thr_e[3] | thr_e[2])
    ifu_tlu_thrid_e <= cat(ifu_tlu_thrid_e_1_1, ifu_tlu_thrid_e_0_0)
    sas_thrid_w_0_0 <= (thr_w[3] | thr_w[1])
    sas_thrid_w_1_1 <= (thr_w[3] | thr_w[2])
    sas_thrid_w <= cat(sas_thrid_w_1_1, sas_thrid_w_0_0)
    fcl_fdp_next_ctxt_bf_l_2_0 <= ((~cat(self.UZsize_ntbf2_z, self.UZsize_ntbf1_z, self.UZsize_ntbf0_z)) | rst_tri_en.replicate(3))
    fcl_fdp_next_ctxt_bf_l_3_3 <= ((~self.UZsize_ntbf3_z) & (~rst_tri_en))
    fcl_fdp_next_ctxt_bf_l <= cat(fcl_fdp_next_ctxt_bf_l_3_3, fcl_fdp_next_ctxt_bf_l_2_0)
    trap_thr_0_0 <= ((~trap_tid_w2[1]) & (~trap_tid_w2[0]))
    trap_thr_1_1 <= ((~trap_tid_w2[1]) & trap_tid_w2[0])
    trap_thr_2_2 <= (trap_tid_w2[1] & (~trap_tid_w2[0]))
    trap_thr_3_3 <= (trap_tid_w2[1] & trap_tid_w2[0])
    trap_thr <= cat(trap_thr_3_3, trap_thr_2_2, trap_thr_1_1, trap_thr_0_0)
    thr_f_dec_0_0 <= (self.UZsize_tfcrit0_z | rst_tri_en)
    thr_f_dec_3_1 <= (cat(self.UZsize_tfcrit3_z, self.UZsize_tfcrit2_z, self.UZsize_tfcrit1_z) & (~rst_tri_en).replicate(3))
    thr_f_dec <= cat(thr_f_dec_3_1, thr_f_dec_0_0)
    dec_thr_s1_l_0_0 <= (~(thr_s1[0] | rst_tri_en))
    dec_thr_s1_l_3_1 <= (~(thr_s1[3..1] & (~rst_tri_en).replicate(3)))
    dec_thr_s1_l <= cat(dec_thr_s1_l_3_1, dec_thr_s1_l_0_0)
    thr_f_crit <= cat(self.UZsize_tfcrit3_z, self.UZsize_tfcrit2_z, self.UZsize_tfcrit1_z, self.UZsize_tfcrit0_z)
    thr_f <= cat(self.UZsize_tfncr3_z, self.UZsize_tfncr2_z, self.UZsize_tfncr1_z, self.UZsize_tfncr0_z)
    next_thr_bf_l <= cat(self.UZfix_nthr_mx3_z, self.UZfix_nthr_mx2_z, self.UZfix_nthr_mx1_z, self.UZfix_nthr_mx0_z)
    nextthr_bf_buf <= cat(self.UZsize_ntbf3_z, self.UZsize_ntbf2_z, self.UZsize_ntbf1_z, self.UZsize_ntbf0_z)
    nextthr_final_bf_l <= cat(self.UZfix_ntfmux3_z, self.UZfix_ntfmux2_z, self.UZfix_ntfmux1_z, self.UZfix_ntfmux0_z)
    nextthr_final_bf <= cat(
      self.UZsize_ntfin_buf3_z, self.UZsize_ntfin_buf2_z, self.UZsize_ntfin_buf1_z,
      self.UZsize_ntfin_buf0_z
    )
  end
end
