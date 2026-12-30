# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: lsu_excpctl.v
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

# design/sys/iop/sparc/lsu/rtl/lsu_excpctl.v:27 (fixed configuration)
class LsuExcpctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_excpctl"
  end

  output :so
  output :lsu_exu_st_dtlb_perr_g
  output :lsu_ffu_st_dtlb_perr_g
  output :lsu_defr_trp_taken_g
  output :lsu_tlu_defr_trp_taken_g
  output :lsu_mmu_defr_trp_taken_g
  output :lsu_st_dtlb_perr_g, width: 4
  output :lsu_dmmu_sfsr_trp_wr, width: 4
  output :lsu_dsfsr_din_g, width: 24
  output :lsu_tlb_perr_ld_rq_kill_w
  output :lsu_spu_early_flush_g
  output :lsu_local_early_flush_g
  output :lsu_tlu_early_flush_w
  output :lsu_tlu_early_flush2_w
  output :lsu_ttype_vld_m2
  output :lsu_ttype_vld_m2_bf1
  output :lsu_ifu_flush_pipe_w
  output :lsu_exu_flush_pipe_w
  output :lsu_mmu_flush_pipe_w
  output :lsu_ffu_flush_pipe_w
  output :lsu_tlu_wtchpt_trp_g
  output :lsu_tlu_dmmu_miss_g
  output :lsu_tlu_misalign_addr_ldst_atm_m
  output :lsu_tlu_daccess_excptn_g
  output :lsu_tlu_daccess_prot_g
  output :lsu_tlu_priv_action_g
  output :lsu_ifu_tlb_data_su
  output :lsu_ifu_tlb_data_ue
  output :lsu_ifu_tlb_tag_ue
  output :lsu_tlu_ttype_m2, width: 9
  output :lsu_tlu_ttype_vld_m2
  output :stb_cam_sqsh_msk, width: 8
  output :stb_cam_hit_bf
  output :stb_cam_hit_bf1
  output :tte_data_perror_unc
  output :asi_tte_data_perror
  output :asi_tte_tag_perror
  input :rclk
  input :si
  input :se
  input :grst_l
  input :arst_l
  input :tlb_rd_tte_data_ebit
  input :tlb_rd_tte_data_pbit
  input :tlb_rd_tte_data_nfobit
  input :tlb_rd_tte_data_wbit
  input :tlb_cam_hit
  input :tlb_pgnum_b39
  input :lsu_ldst_va_b39_m
  input :lsu_sun4r_va_m_l
  input :lsu_sun4r_pgsz_b2t0_e, width: 3
  input :lsu_sun4v_pgsz_b2t0_e, width: 3
  input :tlu_early_flush_pipe_w
  input :ifu_lsu_flush_w
  input :ifu_lsu_nceen, width: 4
  input :lsu_tlb_asi_data_perr_g
  input :lsu_tlb_asi_tag_perr_g
  input :stb_state_vld0, width: 8
  input :stb_state_vld1, width: 8
  input :stb_state_vld2, width: 8
  input :stb_state_vld3, width: 8
  input :ifu_tlu_thrid_e, width: 2
  input :tlu_lsu_priv_trap_m
  input :tlu_lsu_pstate_priv, width: 4
  input :st_inst_vld_e
  input :ld_inst_vld_e
  input :ifu_lsu_alt_space_e
  input :lsu_ldst_va_m, width: 8
  input :hpv_priv_m
  input :hpstate_en_m
  input :stb_cam_hit
  input :dtlb_bypass_m
  input :lsu_alt_space_m
  input :atomic_m
  input :ldst_dbl_m
  input :fp_ldst_m
  input :lda_internal_m
  input :sta_internal_m
  input :cam_real_m
  input :data_rd_vld_g
  input :tag_rd_vld_g
  input :ldst_sz_m, width: 2
  input :asi_internal_m
  input :rd_only_ltlb_asi_e
  input :wr_only_ltlb_asi_e
  input :dfill_tlb_asi_e
  input :ifill_tlb_asi_e
  input :nofault_asi_m
  input :as_if_user_asi_m
  input :atomic_asi_m
  input :phy_use_ec_asi_m
  input :phy_byp_ec_asi_m
  input :quad_asi_m
  input :binit_quad_asi_m
  input :blk_asi_m
  input :recognized_asi_m
  input :strm_asi_m
  input :mmu_rd_only_asi_m
  input :rd_only_asi_m
  input :wr_only_asi_m
  input :unimp_asi_m
  input :lsu_nonalt_nucl_access_m
  input :va_wtchpt_cmp_en_m
  input :lsu_va_match_b47_b32_m
  input :lsu_va_match_b31_b3_m
  input :va_wtchpt_msk_match_m
  input :ifu_tlu_inst_vld_m
  input :exu_tlu_misalign_addr_jmpl_rtn_m
  input :exu_tlu_va_oor_m
  input :tlu_dsfsr_flt_vld, width: 4
  input :tlu_lsu_pstate_cle, width: 4
  input :tlu_lsu_pstate_am, width: 4
  input :lsu_excpctl_asi_state_m, width: 8
  input :lsu_tlu_nonalt_ldst_m
  input :lsu_squash_va_oor_m
  input :lsu_tlu_xslating_ldst_m
  input :lsu_tlu_ctxt_sel_m, width: 3
  input :lsu_tlu_write_op_m
  input :lsu_memref_m
  input :lsu_flsh_inst_m
  input :tte_data_parity_error
  input :tte_tag_parity_error

  wire :lsu_tlu_priv_violtn_g
  wire :ld_inst_vld_unflushed
  wire :st_inst_vld_unflushed
  wire :other_flush_pipe_w
  wire :defr_trp_taken
  wire :defr_trp_taken_m
  wire :defr_trp_taken_byp
  wire :defr_trp_taken_m_din
  wire :tlb_tte_vld_m
  wire :tlb_tte_vld_g
  wire :priv_pg_usr_mode_m
  wire :priv_pg_usr_mode_g
  wire :priv_pg_usr_mode
  wire :nfo_pg_nonnfo_asi_m
  wire :nfo_pg_nonnfo_asi_g
  wire :nfo_pg_nonnfo_asi
  wire :spec_access_epage_m
  wire :spec_access_epage_g
  wire :spec_access_epage
  wire :nonwr_pg_st_access
  wire :clk
  wire :reset
  wire :dbb_reset_l
  wire :ld_inst_vld_m
  wire :st_inst_vld_m
  wire :tlu_priv_trap_g
  wire :thrid_m, width: 2
  wire :thrid_g, width: 2
  wire :thread0_m
  wire :thread1_m
  wire :thread2_m
  wire :thread3_m
  wire :thread0_g
  wire :thread1_g
  wire :thread2_g
  wire :thread3_g
  wire :flush_w_inst_vld_m
  wire :lsu_inst_vld_w
  wire :lsu_flush_pipe_w
  wire :va_match_g
  wire :va_wtchpt_msk_match_g
  wire :va_wtchpt_en_m
  wire :lsu_va_match_m
  wire :pstate_am_m
  wire :va_wtchpt_en_g
  wire :va_wtchpt_match
  wire :tlb_daccess_excptn_e
  wire :tlb_daccess_excptn_m
  wire :tlb_daccess_excptn_e_d1
  wire :tlb_illgl_pgsz_m
  wire :pstate_priv_m
  wire :daccess_prot
  wire :as_if_usr_priv_pg_m
  wire :as_if_usr_priv_pg_g
  wire :as_if_usr_priv_pg
  wire :atm_access_w_nc
  wire :atomic_g
  wire :atm_access_unsup_asi_m
  wire :atm_access_unsup_asi
  wire :dmmu_va_oor_m
  wire :pg_with_ebit_m
  wire :pg_with_ebit_g
  wire :pg_with_ebit
  wire :quad_asi_non_ldstda_m
  wire :true_quad_non_ldda_m
  wire :blk_asi_non_ldstdfa_m
  wire :illegal_asi_trap_m
  wire :illegal_asi_trap_g
  wire :illegal_asi_trap_m_d1
  wire :wr_to_strm_sync_m
  wire :priv_action_m
  wire :priv_action
  wire :hpv_asi_range_m
  wire :spv_use_hpv_m
  wire :qw_align_addr
  wire :blk_align_addr
  wire :hw_align_addr
  wire :wd_align_addr
  wire :dw_align_addr
  wire :hw_size
  wire :wd_size
  wire :dw_size
  wire :mem_addr_not_align
  wire :stdf_maddr_not_align
  wire :lddf_maddr_not_align
  wire :asi_internal_non_xdw
  wire :mmu_rd_only_asi_wva_m
  wire :wr_to_rd_only_asi
  wire :rd_of_wr_only_asi
  wire :unimp_asi_used
  wire :asi_related_trap_m
  wire :pgszr_m, width: 3
  wire :pgszv_m, width: 3
  wire :pgsz_m, width: 3
  wire :illgl_pgsz_m
  wire :ifill_tlb_asi_m
  wire :dfill_tlb_asi_m
  wire :early_ttype_m, width: 9
  wire :early_ttype_g, width: 9
  wire :early_trap_vld_m
  wire :early_trap_vld_g
  wire :daccess_excptn_early_m
  wire :daccess_excptn_early_g
  wire :atm_access_w_nc_byp_m
  wire :atm_access_w_nc_byp_g
  wire :daccess_excptn
  wire :lsu_nceen_d1, width: 4
  wire :nceen_pipe_g
  wire :dmmu_miss_m
  wire :dmmu_miss_m_d1
  wire :dmmu_miss_g
  wire :dmiss_type, width: 9
  wire :cam_real_g
  wire :early_trap_vld_sel
  wire :priv_action_sel
  wire :va_wtchpt_match_sel
  wire :daccess_excptn_sel
  wire :dmmu_miss_sel
  wire :daccess_prot_sel
  wire :squash_priority_g
  wire :dmmu_va_oor_g
  wire :daccess_prot_g
  wire :lsu_tlu_tte_ebit_g
  wire :lsu_tlu_spec_access_epage_g
  wire :lsu_tlu_uncache_atomic_g
  wire :lsu_tlu_flt_ld_nfo_pg_g
  wire :illgl_asi_action_pre_m
  wire :illgl_asi_action_pre_g
  wire :lsu_tlu_illegal_asi_action_g
  wire :early_flush_m
  wire :st_dtlb_perror
  wire :cancel_err_flush
  wire :squash_err
  wire :tlb_data_su_g
  wire :ld_dtlb_perror
  wire :tlb_data_ue_g
  wire :st_noatom_dtlb_perr_en
  wire :st_dtlb_perr_en
  wire :st_defr_trp_en0
  wire :st_defr_trp_en1
  wire :st_defr_trp_en2
  wire :st_defr_trp_en3
  wire :st_defr_trp0
  wire :st_defr_trp1
  wire :st_defr_trp2
  wire :st_defr_trp3
  wire :stpend_rst0_m
  wire :stpend_rst1_m
  wire :stpend_rst2_m
  wire :stpend_rst3_m
  wire :stpend_rst0_w
  wire :stpend_rst1_w
  wire :stpend_rst2_w
  wire :stpend_rst3_w
  wire :stpend_rst0
  wire :stpend_rst1
  wire :stpend_rst2
  wire :stpend_rst3
  wire :pstate_cle, width: 4
  wire :pstate_am, width: 4
  wire :pstate_cle_m
  wire :dsfsr_asi_sel_m, width: 4
  wire :prim_asi_sel
  wire :asi_state_g, width: 8
  wire :dsfsr_asi_g, width: 8
  wire :dsfsr_asi_sel_g, width: 4
  wire :dsfsr_flt_vld, width: 4
  wire :dsfsr_flt_vld_m
  wire :ldst_xslate_g
  wire :flsh_inst_g
  wire :dsfsr_flt_vld_g
  wire :dsfsr_wr_op_g
  wire :misalign_addr_jmpl_rtn_g
  wire :misalign_addr_ldst_atm_g
  wire :dsfsr_ctxt_sel, width: 3
  wire :dsfsr_ftype_g, width: 7
  wire :dsfsr_side_effect_g
  wire :dsfsr_pe_ftype_g, width: 7
  wire :dsfsr_ftype_zero
  wire :dsfsr_ctxt_g, width: 2
  wire :dsfsr_trp_wr_g
  wire :dsfsr_trp_wr_pre_m
  wire :dsfsr_trp_wr_pre_g
  wire :rstff_si
  wire :inst_vld_stgm_din, width: 2
  wire :inst_vld_stgm_q, width: 2
  wire :inst_vld_stgm_si, width: 2
  wire :inst_vld_stgg_din, width: 2
  wire :inst_vld_stgg_q, width: 2
  wire :inst_vld_stgg_si, width: 2
  wire :tprivtrp_g_si
  wire :tid_stgm_q, width: 2
  wire :tid_stgm_si, width: 2
  wire :tid_stgg_din, width: 4
  wire :tid_stgg_q, width: 4
  wire :tid_stgg_si, width: 4
  wire :stgw_ivld_si
  wire :stbvld_mx_dout, width: 8
  wire :stbvld_mx_in0, width: 8
  wire :stbvld_mx_in1, width: 8
  wire :stbvld_mx_in2, width: 8
  wire :stbvld_mx_in3, width: 8
  wire :stgwtch_g_din, width: 3
  wire :stgwtch_g_q, width: 3
  wire :stgwtch_g_si, width: 3
  wire :tlbex_stgm_q
  wire :tlbex_stgm_si
  wire :pstate_priv_m_mux_in0
  wire :pstate_priv_m_mux_in1
  wire :pstate_priv_m_mux_in2
  wire :pstate_priv_m_mux_in3
  wire :priv_pg_usr_mode_stgg_si
  wire :nfo_pg_nonnfo_asi_stgg_si
  wire :as_if_usr_priv_pg_stgg_si
  wire :atm_stgg_si
  wire :atm_access_unsup_asi_stgg_si
  wire :tlb_tte_vld_stgg_si
  wire :pg_with_ebit_stgg_si
  wire :spec_access_epage_stgg_si
  wire :illegal_asi_trap_stgg_si
  wire :pact_stgg_si
  wire :pgsz_stgm_din, width: 6
  wire :pgsz_stgm_q, width: 6
  wire :pgsz_stgm_si, width: 6
  wire :idfill_stgm_din, width: 2
  wire :idfill_stgm_q, width: 2
  wire :idfill_stgm_si, width: 2
  wire :etrp_stgg_din, width: 10
  wire :etrp_stgg_q, width: 10
  wire :etrp_stgg_si, width: 10
  wire :atmbyp_stgg_si
  wire :dearly_stgg_si
  wire :nceen_d1_ff_q, width: 4
  wire :nceen_d1_ff_si, width: 4
  wire :dmmu_miss_stgg_si
  wire :cam_real_stgg_si
  wire :illglasi_g_si
  wire :eflushspu_g_si
  wire :eflushspu2_g_si
  wire :eflushtlu_g_si
  wire :eflushtlu2_g_si
  wire :terr_stgd1_din, width: 3
  wire :terr_stgd1_q, width: 3
  wire :terr_stgd1_si, width: 3
  wire :stpend_d1_din, width: 4
  wire :stpend_d1_q, width: 4
  wire :stpend_d1_si, width: 4
  wire :deftrp_t0_si
  wire :deftrp_t1_si
  wire :deftrp_t2_si
  wire :deftrp_t3_si
  wire :defr_trp_taken_stgg_si
  wire :cle_stg_din, width: 8
  wire :cle_stg_q, width: 8
  wire :cle_stg_si, width: 8
  wire :asistate_stgg_q, width: 8
  wire :asistate_stgg_si, width: 8
  wire :fltvld_stgd1_q, width: 4
  wire :fltvld_stgd1_si, width: 4
  wire :dsfsr_stgg_din, width: 14
  wire :dsfsr_stgg_q, width: 14
  wire :dsfsr_stgg_si, width: 14
  wire :dsfsrtrg_stgg_si
  wire :thrid_g_0_0
  wire :thrid_g_1_1
  wire :lsu_st_dtlb_perr_g_0_0
  wire :lsu_st_dtlb_perr_g_1_1
  wire :lsu_st_dtlb_perr_g_2_2
  wire :lsu_st_dtlb_perr_g_3_3
  wire :dsfsr_asi_sel_m_0_0
  wire :dsfsr_asi_sel_m_1_1
  wire :dsfsr_asi_sel_m_2_2
  wire :dsfsr_asi_sel_m_3_3
  wire :dsfsr_ftype_g_2_2
  wire :dsfsr_ftype_g_3_3
  wire :dsfsr_ftype_g_5_5
  wire :lsu_dmmu_sfsr_trp_wr_0_0
  wire :lsu_dmmu_sfsr_trp_wr_1_1
  wire :lsu_dmmu_sfsr_trp_wr_2_2
  wire :lsu_dmmu_sfsr_trp_wr_3_3

  instance :rstff, DffrlAsync, SIZE: 1
  port :grst_l => [:rstff, :din]
  port :clk => [:rstff, :clk]
  port :arst_l => [:rstff, :rst_l]
  port [:rstff, :q] => :dbb_reset_l
  port :se => [:rstff, :se]
  port :rstff_si => [:rstff, :si]

  instance :UZsize_stb_cam_hit_bf1, BwU1Buf30x
  port [:UZsize_stb_cam_hit_bf1, :z] => :stb_cam_hit_bf1
  port :stb_cam_hit => [:UZsize_stb_cam_hit_bf1, :a]

  instance :UZsize_stb_cam_hit_bf, BwU1Buf30x
  port [:UZsize_stb_cam_hit_bf, :z] => :stb_cam_hit_bf
  port :stb_cam_hit => [:UZsize_stb_cam_hit_bf, :a]

  instance :inst_vld_stgm, DffS76, SIZE: 2
  port :inst_vld_stgm_din => [:inst_vld_stgm, :din]
  port :clk => [:inst_vld_stgm, :clk]
  port [:inst_vld_stgm, :q] => :inst_vld_stgm_q
  port :se => [:inst_vld_stgm, :se]
  port :inst_vld_stgm_si => [:inst_vld_stgm, :si]

  instance :inst_vld_stgg, DffS76, SIZE: 2
  port :inst_vld_stgg_din => [:inst_vld_stgg, :din]
  port :clk => [:inst_vld_stgg, :clk]
  port [:inst_vld_stgg, :q] => :inst_vld_stgg_q
  port :se => [:inst_vld_stgg, :se]
  port :inst_vld_stgg_si => [:inst_vld_stgg, :si]

  instance :tprivtrp_g, DffS0, SIZE: 1
  port :tlu_lsu_priv_trap_m => [:tprivtrp_g, :din]
  port :clk => [:tprivtrp_g, :clk]
  port [:tprivtrp_g, :q] => :tlu_priv_trap_g
  port :se => [:tprivtrp_g, :se]
  port :tprivtrp_g_si => [:tprivtrp_g, :si]

  instance :tid_stgm, DffS76, SIZE: 2
  port :ifu_tlu_thrid_e => [:tid_stgm, :din]
  port :clk => [:tid_stgm, :clk]
  port [:tid_stgm, :q] => :tid_stgm_q
  port :se => [:tid_stgm, :se]
  port :tid_stgm_si => [:tid_stgm, :si]

  instance :tid_stgg, DffS73, SIZE: 4
  port :tid_stgg_din => [:tid_stgg, :din]
  port :clk => [:tid_stgg, :clk]
  port [:tid_stgg, :q] => :tid_stgg_q
  port :se => [:tid_stgg, :se]
  port :tid_stgg_si => [:tid_stgg, :si]

  instance :stgw_ivld, DffS0, SIZE: 1
  port :flush_w_inst_vld_m => [:stgw_ivld, :din]
  port :clk => [:stgw_ivld, :clk]
  port [:stgw_ivld, :q] => :lsu_inst_vld_w
  port :se => [:stgw_ivld, :se]
  port :stgw_ivld_si => [:stgw_ivld, :si]

  instance :stbvld_mx, Mux4ds139, SIZE: 8
  port [:stbvld_mx, :dout] => :stbvld_mx_dout
  port :stbvld_mx_in0 => [:stbvld_mx, :in0]
  port :stbvld_mx_in1 => [:stbvld_mx, :in1]
  port :stbvld_mx_in2 => [:stbvld_mx, :in2]
  port :stbvld_mx_in3 => [:stbvld_mx, :in3]
  port :thread0_g => [:stbvld_mx, :sel0]
  port :thread1_g => [:stbvld_mx, :sel1]
  port :thread2_g => [:stbvld_mx, :sel2]
  port :thread3_g => [:stbvld_mx, :sel3]

  instance :stgwtch_g, DffS67, SIZE: 3
  port :stgwtch_g_din => [:stgwtch_g, :din]
  port :clk => [:stgwtch_g, :clk]
  port [:stgwtch_g, :q] => :stgwtch_g_q
  port :se => [:stgwtch_g, :se]
  port :stgwtch_g_si => [:stgwtch_g, :si]

  instance :tlbex_stgm, DffS0, SIZE: 1
  port :tlb_daccess_excptn_e => [:tlbex_stgm, :din]
  port :clk => [:tlbex_stgm, :clk]
  port [:tlbex_stgm, :q] => :tlbex_stgm_q
  port :se => [:tlbex_stgm, :se]
  port :tlbex_stgm_si => [:tlbex_stgm, :si]

  instance :pstate_priv_m_mux, Mux4ds272, SIZE: 1
  port [:pstate_priv_m_mux, :dout] => :pstate_priv_m
  port :pstate_priv_m_mux_in0 => [:pstate_priv_m_mux, :in0]
  port :pstate_priv_m_mux_in1 => [:pstate_priv_m_mux, :in1]
  port :pstate_priv_m_mux_in2 => [:pstate_priv_m_mux, :in2]
  port :pstate_priv_m_mux_in3 => [:pstate_priv_m_mux, :in3]
  port :thread0_m => [:pstate_priv_m_mux, :sel0]
  port :thread1_m => [:pstate_priv_m_mux, :sel1]
  port :thread2_m => [:pstate_priv_m_mux, :sel2]
  port :thread3_m => [:pstate_priv_m_mux, :sel3]

  instance :priv_pg_usr_mode_stgg, DffS0, SIZE: 1
  port :priv_pg_usr_mode_m => [:priv_pg_usr_mode_stgg, :din]
  port :clk => [:priv_pg_usr_mode_stgg, :clk]
  port [:priv_pg_usr_mode_stgg, :q] => :priv_pg_usr_mode_g
  port :se => [:priv_pg_usr_mode_stgg, :se]
  port :priv_pg_usr_mode_stgg_si => [:priv_pg_usr_mode_stgg, :si]

  instance :nfo_pg_nonnfo_asi_stgg, DffS0, SIZE: 1
  port :nfo_pg_nonnfo_asi_m => [:nfo_pg_nonnfo_asi_stgg, :din]
  port :clk => [:nfo_pg_nonnfo_asi_stgg, :clk]
  port [:nfo_pg_nonnfo_asi_stgg, :q] => :nfo_pg_nonnfo_asi_g
  port :se => [:nfo_pg_nonnfo_asi_stgg, :se]
  port :nfo_pg_nonnfo_asi_stgg_si => [:nfo_pg_nonnfo_asi_stgg, :si]

  instance :as_if_usr_priv_pg_stgg, DffS0, SIZE: 1
  port :as_if_usr_priv_pg_m => [:as_if_usr_priv_pg_stgg, :din]
  port :clk => [:as_if_usr_priv_pg_stgg, :clk]
  port [:as_if_usr_priv_pg_stgg, :q] => :as_if_usr_priv_pg_g
  port :se => [:as_if_usr_priv_pg_stgg, :se]
  port :as_if_usr_priv_pg_stgg_si => [:as_if_usr_priv_pg_stgg, :si]

  instance :atm_stgg, DffS0, SIZE: 1
  port :atomic_m => [:atm_stgg, :din]
  port :clk => [:atm_stgg, :clk]
  port [:atm_stgg, :q] => :atomic_g
  port :se => [:atm_stgg, :se]
  port :atm_stgg_si => [:atm_stgg, :si]

  instance :atm_access_unsup_asi_stgg, DffS0, SIZE: 1
  port :atm_access_unsup_asi_m => [:atm_access_unsup_asi_stgg, :din]
  port :clk => [:atm_access_unsup_asi_stgg, :clk]
  port [:atm_access_unsup_asi_stgg, :q] => :atm_access_unsup_asi
  port :se => [:atm_access_unsup_asi_stgg, :se]
  port :atm_access_unsup_asi_stgg_si => [:atm_access_unsup_asi_stgg, :si]

  instance :tlb_tte_vld_stgg, DffS0, SIZE: 1
  port :tlb_tte_vld_m => [:tlb_tte_vld_stgg, :din]
  port :clk => [:tlb_tte_vld_stgg, :clk]
  port [:tlb_tte_vld_stgg, :q] => :tlb_tte_vld_g
  port :se => [:tlb_tte_vld_stgg, :se]
  port :tlb_tte_vld_stgg_si => [:tlb_tte_vld_stgg, :si]

  instance :pg_with_ebit_stgg, DffS0, SIZE: 1
  port :pg_with_ebit_m => [:pg_with_ebit_stgg, :din]
  port :clk => [:pg_with_ebit_stgg, :clk]
  port [:pg_with_ebit_stgg, :q] => :pg_with_ebit_g
  port :se => [:pg_with_ebit_stgg, :se]
  port :pg_with_ebit_stgg_si => [:pg_with_ebit_stgg, :si]

  instance :spec_access_epage_stgg, DffS0, SIZE: 1
  port :spec_access_epage_m => [:spec_access_epage_stgg, :din]
  port :clk => [:spec_access_epage_stgg, :clk]
  port [:spec_access_epage_stgg, :q] => :spec_access_epage_g
  port :se => [:spec_access_epage_stgg, :se]
  port :spec_access_epage_stgg_si => [:spec_access_epage_stgg, :si]

  instance :illegal_asi_trap_stgg, DffS0, SIZE: 1
  port :illegal_asi_trap_m => [:illegal_asi_trap_stgg, :din]
  port :clk => [:illegal_asi_trap_stgg, :clk]
  port [:illegal_asi_trap_stgg, :q] => :illegal_asi_trap_m_d1
  port :se => [:illegal_asi_trap_stgg, :se]
  port :illegal_asi_trap_stgg_si => [:illegal_asi_trap_stgg, :si]

  instance :pact_stgg, DffS0, SIZE: 1
  port :priv_action_m => [:pact_stgg, :din]
  port :clk => [:pact_stgg, :clk]
  port [:pact_stgg, :q] => :priv_action
  port :se => [:pact_stgg, :se]
  port :pact_stgg_si => [:pact_stgg, :si]

  instance :pgsz_stgm, DffS98, SIZE: 6
  port :pgsz_stgm_din => [:pgsz_stgm, :din]
  port :clk => [:pgsz_stgm, :clk]
  port [:pgsz_stgm, :q] => :pgsz_stgm_q
  port :se => [:pgsz_stgm, :se]
  port :pgsz_stgm_si => [:pgsz_stgm, :si]

  instance :idfill_stgm, DffS76, SIZE: 2
  port :idfill_stgm_din => [:idfill_stgm, :din]
  port :clk => [:idfill_stgm, :clk]
  port [:idfill_stgm, :q] => :idfill_stgm_q
  port :se => [:idfill_stgm, :se]
  port :idfill_stgm_si => [:idfill_stgm, :si]

  instance :etrp_stgg, DffS80, SIZE: 10
  port :etrp_stgg_din => [:etrp_stgg, :din]
  port :clk => [:etrp_stgg, :clk]
  port [:etrp_stgg, :q] => :etrp_stgg_q
  port :se => [:etrp_stgg, :se]
  port :etrp_stgg_si => [:etrp_stgg, :si]

  instance :atmbyp_stgg, DffS0, SIZE: 1
  port :atm_access_w_nc_byp_m => [:atmbyp_stgg, :din]
  port :clk => [:atmbyp_stgg, :clk]
  port [:atmbyp_stgg, :q] => :atm_access_w_nc_byp_g
  port :se => [:atmbyp_stgg, :se]
  port :atmbyp_stgg_si => [:atmbyp_stgg, :si]

  instance :dearly_stgg, DffS0, SIZE: 1
  port :daccess_excptn_early_m => [:dearly_stgg, :din]
  port :clk => [:dearly_stgg, :clk]
  port [:dearly_stgg, :q] => :daccess_excptn_early_g
  port :se => [:dearly_stgg, :se]
  port :dearly_stgg_si => [:dearly_stgg, :si]

  instance :nceen_d1_ff, DffS73, SIZE: 4
  port :ifu_lsu_nceen => [:nceen_d1_ff, :din]
  port :clk => [:nceen_d1_ff, :clk]
  port [:nceen_d1_ff, :q] => :nceen_d1_ff_q
  port :se => [:nceen_d1_ff, :se]
  port :nceen_d1_ff_si => [:nceen_d1_ff, :si]

  instance :dmmu_miss_stgg, DffS0, SIZE: 1
  port :dmmu_miss_m => [:dmmu_miss_stgg, :din]
  port :clk => [:dmmu_miss_stgg, :clk]
  port [:dmmu_miss_stgg, :q] => :dmmu_miss_m_d1
  port :se => [:dmmu_miss_stgg, :se]
  port :dmmu_miss_stgg_si => [:dmmu_miss_stgg, :si]

  instance :cam_real_stgg, DffS0, SIZE: 1
  port :cam_real_m => [:cam_real_stgg, :din]
  port :clk => [:cam_real_stgg, :clk]
  port [:cam_real_stgg, :q] => :cam_real_g
  port :se => [:cam_real_stgg, :se]
  port :cam_real_stgg_si => [:cam_real_stgg, :si]

  instance :illglasi_g, DffS0, SIZE: 1
  port :illgl_asi_action_pre_m => [:illglasi_g, :din]
  port :clk => [:illglasi_g, :clk]
  port [:illglasi_g, :q] => :illgl_asi_action_pre_g
  port :se => [:illglasi_g, :se]
  port :illglasi_g_si => [:illglasi_g, :si]

  instance :eflushspu_g, DffS0, SIZE: 1
  port :early_flush_m => [:eflushspu_g, :din]
  port :clk => [:eflushspu_g, :clk]
  port [:eflushspu_g, :q] => :lsu_spu_early_flush_g
  port :se => [:eflushspu_g, :se]
  port :eflushspu_g_si => [:eflushspu_g, :si]

  instance :eflushspu2_g, DffS0, SIZE: 1
  port :early_flush_m => [:eflushspu2_g, :din]
  port :clk => [:eflushspu2_g, :clk]
  port [:eflushspu2_g, :q] => :lsu_local_early_flush_g
  port :se => [:eflushspu2_g, :se]
  port :eflushspu2_g_si => [:eflushspu2_g, :si]

  instance :eflushtlu_g, DffS0, SIZE: 1
  port :early_flush_m => [:eflushtlu_g, :din]
  port :clk => [:eflushtlu_g, :clk]
  port [:eflushtlu_g, :q] => :lsu_tlu_early_flush_w
  port :se => [:eflushtlu_g, :se]
  port :eflushtlu_g_si => [:eflushtlu_g, :si]

  instance :eflushtlu2_g, DffS0, SIZE: 1
  port :early_flush_m => [:eflushtlu2_g, :din]
  port :clk => [:eflushtlu2_g, :clk]
  port [:eflushtlu2_g, :q] => :lsu_tlu_early_flush2_w
  port :se => [:eflushtlu2_g, :se]
  port :eflushtlu2_g_si => [:eflushtlu2_g, :si]

  instance :terr_stgd1, DffS67, SIZE: 3
  port :terr_stgd1_din => [:terr_stgd1, :din]
  port :clk => [:terr_stgd1, :clk]
  port [:terr_stgd1, :q] => :terr_stgd1_q
  port :se => [:terr_stgd1, :se]
  port :terr_stgd1_si => [:terr_stgd1, :si]

  instance :stpend_d1, DffS73, SIZE: 4
  port :stpend_d1_din => [:stpend_d1, :din]
  port :clk => [:stpend_d1, :clk]
  port [:stpend_d1, :q] => :stpend_d1_q
  port :se => [:stpend_d1, :se]
  port :stpend_d1_si => [:stpend_d1, :si]

  instance :deftrp_t0, DffreS107, SIZE: 1
  port :st_defr_trp_en0 => [:deftrp_t0, :din]
  port :stpend_rst0 => [:deftrp_t0, :rst]
  port :st_defr_trp_en0 => [:deftrp_t0, :en]
  port :clk => [:deftrp_t0, :clk]
  port [:deftrp_t0, :q] => :st_defr_trp0
  port :se => [:deftrp_t0, :se]
  port :deftrp_t0_si => [:deftrp_t0, :si]

  instance :deftrp_t1, DffreS107, SIZE: 1
  port :st_defr_trp_en1 => [:deftrp_t1, :din]
  port :stpend_rst1 => [:deftrp_t1, :rst]
  port :st_defr_trp_en1 => [:deftrp_t1, :en]
  port :clk => [:deftrp_t1, :clk]
  port [:deftrp_t1, :q] => :st_defr_trp1
  port :se => [:deftrp_t1, :se]
  port :deftrp_t1_si => [:deftrp_t1, :si]

  instance :deftrp_t2, DffreS107, SIZE: 1
  port :st_defr_trp_en2 => [:deftrp_t2, :din]
  port :stpend_rst2 => [:deftrp_t2, :rst]
  port :st_defr_trp_en2 => [:deftrp_t2, :en]
  port :clk => [:deftrp_t2, :clk]
  port [:deftrp_t2, :q] => :st_defr_trp2
  port :se => [:deftrp_t2, :se]
  port :deftrp_t2_si => [:deftrp_t2, :si]

  instance :deftrp_t3, DffreS107, SIZE: 1
  port :st_defr_trp_en3 => [:deftrp_t3, :din]
  port :stpend_rst3 => [:deftrp_t3, :rst]
  port :st_defr_trp_en3 => [:deftrp_t3, :en]
  port :clk => [:deftrp_t3, :clk]
  port [:deftrp_t3, :q] => :st_defr_trp3
  port :se => [:deftrp_t3, :se]
  port :deftrp_t3_si => [:deftrp_t3, :si]

  instance :defr_trp_taken_stgg, DffS0, SIZE: 1
  port :defr_trp_taken_m_din => [:defr_trp_taken_stgg, :din]
  port :clk => [:defr_trp_taken_stgg, :clk]
  port [:defr_trp_taken_stgg, :q] => :defr_trp_taken
  port :se => [:defr_trp_taken_stgg, :se]
  port :defr_trp_taken_stgg_si => [:defr_trp_taken_stgg, :si]

  instance :cle_stg, DffS99, SIZE: 8
  port :cle_stg_din => [:cle_stg, :din]
  port :clk => [:cle_stg, :clk]
  port [:cle_stg, :q] => :cle_stg_q
  port :se => [:cle_stg, :se]
  port :cle_stg_si => [:cle_stg, :si]

  instance :asistate_stgg, DffS99, SIZE: 8
  port :lsu_excpctl_asi_state_m => [:asistate_stgg, :din]
  port :clk => [:asistate_stgg, :clk]
  port [:asistate_stgg, :q] => :asistate_stgg_q
  port :se => [:asistate_stgg, :se]
  port :asistate_stgg_si => [:asistate_stgg, :si]

  instance :fltvld_stgd1, DffS73, SIZE: 4
  port :tlu_dsfsr_flt_vld => [:fltvld_stgd1, :din]
  port :clk => [:fltvld_stgd1, :clk]
  port [:fltvld_stgd1, :q] => :fltvld_stgd1_q
  port :se => [:fltvld_stgd1, :se]
  port :fltvld_stgd1_si => [:fltvld_stgd1, :si]

  instance :dsfsr_stgg, DffS298, SIZE: 14
  port :dsfsr_stgg_din => [:dsfsr_stgg, :din]
  port :clk => [:dsfsr_stgg, :clk]
  port [:dsfsr_stgg, :q] => :dsfsr_stgg_q
  port :se => [:dsfsr_stgg, :se]
  port :dsfsr_stgg_si => [:dsfsr_stgg, :si]

  instance :dsfsrtrg_stgg, DffS0, SIZE: 1
  port :dsfsr_trp_wr_pre_m => [:dsfsrtrg_stgg, :din]
  port :clk => [:dsfsrtrg_stgg, :clk]
  port [:dsfsrtrg_stgg, :q] => :dsfsr_trp_wr_pre_g
  port :se => [:dsfsrtrg_stgg, :se]
  port :dsfsrtrg_stgg_si => [:dsfsrtrg_stgg, :si]

  behavior do
    clk <= rclk
    reset <= (~dbb_reset_l)
    thread0_m <= ((~thrid_m[1]) & (~thrid_m[0]))
    thread1_m <= ((~thrid_m[1]) & thrid_m[0])
    thread2_m <= (thrid_m[1] & (~thrid_m[0]))
    thread3_m <= (thrid_m[1] & thrid_m[0])
    flush_w_inst_vld_m <= (ifu_tlu_inst_vld_m & (~(lsu_flush_pipe_w & (thrid_m == thrid_g))))
    _va_wtchpt_en_m_1 = (va_wtchpt_cmp_en_m & ((((~asi_internal_m) & recognized_asi_m) & lsu_alt_space_m) | (~lsu_alt_space_m)))
    va_wtchpt_en_m <= (((_va_wtchpt_en_m_1 & (ld_inst_vld_m | st_inst_vld_m)) & (~(hpv_priv_m & hpstate_en_m))) & (~cam_real_m))
    lsu_va_match_m <= (((lsu_va_match_b47_b32_m & lsu_va_match_b31_b3_m) & (~pstate_am_m)) | (lsu_va_match_b31_b3_m & pstate_am_m))
    va_wtchpt_match <= (((va_match_g & va_wtchpt_msk_match_g) & lsu_inst_vld_w) & va_wtchpt_en_g)
    lsu_tlu_wtchpt_trp_g <= va_wtchpt_match
    tlb_daccess_excptn_e <= (((rd_only_ltlb_asi_e & st_inst_vld_e) | (wr_only_ltlb_asi_e & ld_inst_vld_e)) & ifu_lsu_alt_space_e)
    tlb_daccess_excptn_m <= (tlb_daccess_excptn_e_d1 | tlb_illgl_pgsz_m)
    priv_pg_usr_mode_m <= ((ld_inst_vld_m | st_inst_vld_m) & (~(pstate_priv_m | hpv_priv_m)))
    priv_pg_usr_mode <= (priv_pg_usr_mode_g & tlb_rd_tte_data_pbit)
    nonwr_pg_st_access <= (((~tlb_rd_tte_data_wbit) & st_inst_vld_unflushed) & tlb_tte_vld_g)
    daccess_prot <= nonwr_pg_st_access
    nfo_pg_nonnfo_asi_m <= ((ld_inst_vld_m | st_inst_vld_m) & (((~nofault_asi_m) & lsu_alt_space_m) | (~lsu_alt_space_m)))
    nfo_pg_nonnfo_asi <= (nfo_pg_nonnfo_asi_g & tlb_rd_tte_data_nfobit)
    as_if_usr_priv_pg_m <= (((ld_inst_vld_m | st_inst_vld_m) & as_if_user_asi_m) & lsu_alt_space_m)
    as_if_usr_priv_pg <= (as_if_usr_priv_pg_g & tlb_rd_tte_data_pbit)
    atm_access_w_nc <= (atomic_g & tlb_pgnum_b39)
    atm_access_unsup_asi_m <= ((atomic_m & (~atomic_asi_m)) & lsu_alt_space_m)
    _tlb_tte_vld_m_2 = (((~dtlb_bypass_m) & tlb_cam_hit) & (~(((unimp_asi_m | asi_internal_m) | (~recognized_asi_m)) & lsu_alt_space_m)))
    tlb_tte_vld_m <= (_tlb_tte_vld_m_2 & (~dmmu_va_oor_m))
    _pg_with_ebit_m_3 = ((dtlb_bypass_m & (~(phy_use_ec_asi_m & lsu_alt_space_m))) & (lsu_ldst_va_b39_m & (~pstate_am_m)))
    pg_with_ebit_m <= (_pg_with_ebit_m_3 | (dtlb_bypass_m & (phy_byp_ec_asi_m & lsu_alt_space_m)))
    pg_with_ebit <= ((tlb_rd_tte_data_ebit & tlb_tte_vld_g) | pg_with_ebit_g)
    spec_access_epage_m <= (((ld_inst_vld_m & (~atomic_m)) & nofault_asi_m) & lsu_alt_space_m)
    spec_access_epage <= (spec_access_epage_g & pg_with_ebit)
    quad_asi_non_ldstda_m <= ((quad_asi_m & lsu_alt_space_m) & (((~ldst_dbl_m) & ld_inst_vld_m) | (fp_ldst_m & (ld_inst_vld_m | st_inst_vld_m))))
    true_quad_non_ldda_m <= (((quad_asi_m & (~binit_quad_asi_m)) & lsu_alt_space_m) & (((~ldst_dbl_m) & ld_inst_vld_m) | st_inst_vld_m))
    blk_asi_non_ldstdfa_m <= (((blk_asi_m & lsu_alt_space_m) & (~(ldst_dbl_m & fp_ldst_m))) & (ld_inst_vld_m | st_inst_vld_m))
    _illegal_asi_trap_m_4 = ((((ld_inst_vld_m | st_inst_vld_m) & lsu_alt_space_m) & (~recognized_asi_m)) | ((((ld_inst_vld_m | st_inst_vld_m) & asi_internal_m) & fp_ldst_m) & lsu_alt_space_m))
    illegal_asi_trap_m <= (((_illegal_asi_trap_m_4 | blk_asi_non_ldstdfa_m) | quad_asi_non_ldstda_m) | true_quad_non_ldda_m)
    illegal_asi_trap_g <= illegal_asi_trap_m_d1
    wr_to_strm_sync_m <= (((strm_asi_m & (lsu_ldst_va_m == lit(160, width: 8))) & st_inst_vld_m) & lsu_alt_space_m)
    _priv_action_m_5 = ((ld_inst_vld_m | st_inst_vld_m) & (((~lsu_excpctl_asi_state_m[7]) & lsu_alt_space_m) | lsu_nonalt_nucl_access_m))
    priv_action_m <= ((_priv_action_m_5 & (~pstate_priv_m)) & (~(hpv_priv_m & hpstate_en_m)))
    _hpv_asi_range_m_6 = ((((~lsu_excpctl_asi_state_m[6]) & lsu_excpctl_asi_state_m[5]) & lsu_excpctl_asi_state_m[4]) | lsu_excpctl_asi_state_m[6])
    hpv_asi_range_m <= ((~lsu_excpctl_asi_state_m[7]) & _hpv_asi_range_m_6)
    spv_use_hpv_m <= (((((ld_inst_vld_m | st_inst_vld_m) & hpv_asi_range_m) & pstate_priv_m) & (~hpv_priv_m)) & lsu_alt_space_m)
    hw_align_addr <= (~lsu_ldst_va_m[0])
    wd_align_addr <= ((~lsu_ldst_va_m[1]) & (~lsu_ldst_va_m[0]))
    dw_align_addr <= (((~lsu_ldst_va_m[2]) & (~lsu_ldst_va_m[1])) & (~lsu_ldst_va_m[0]))
    qw_align_addr <= ((((~lsu_ldst_va_m[3]) & (~lsu_ldst_va_m[2])) & (~lsu_ldst_va_m[1])) & (~lsu_ldst_va_m[0]))
    _blk_align_addr_7 = (((((~lsu_ldst_va_m[5]) & (~lsu_ldst_va_m[4])) & (~lsu_ldst_va_m[3])) & (~lsu_ldst_va_m[2])) & (~lsu_ldst_va_m[1]))
    blk_align_addr <= (_blk_align_addr_7 & (~lsu_ldst_va_m[0]))
    hw_size <= ((~ldst_sz_m[1]) & ldst_sz_m[0])
    wd_size <= (ldst_sz_m[1] & (~ldst_sz_m[0]))
    dw_size <= (ldst_sz_m[1] & ldst_sz_m[0])
    _mem_addr_not_align_8 = ((((hw_size & (~hw_align_addr)) | (wd_size & (~wd_align_addr))) | (dw_size & (~dw_align_addr))) | ((((blk_asi_m & lsu_alt_space_m) & fp_ldst_m) & ldst_dbl_m) & (~blk_align_addr)))
    _mem_addr_not_align_9 = (((((quad_asi_m | binit_quad_asi_m) & lsu_alt_space_m) & ldst_dbl_m) & (~qw_align_addr)) & ld_inst_vld_m)
    mem_addr_not_align <= ((_mem_addr_not_align_8 & (ld_inst_vld_m | st_inst_vld_m)) | _mem_addr_not_align_9)
    stdf_maddr_not_align <= (((((st_inst_vld_m & fp_ldst_m) & ldst_dbl_m) & wd_align_addr) & (~dw_align_addr)) & (~((blk_asi_m | quad_asi_m) & lsu_alt_space_m)))
    lddf_maddr_not_align <= (((((ld_inst_vld_m & fp_ldst_m) & ldst_dbl_m) & wd_align_addr) & (~dw_align_addr)) & (~((blk_asi_m | quad_asi_m) & lsu_alt_space_m)))
    asi_internal_non_xdw <= ((((st_inst_vld_m | ld_inst_vld_m) & lsu_alt_space_m) & asi_internal_m) & (~(dw_size & ((~ldst_dbl_m) | fp_ldst_m))))
    _mmu_rd_only_asi_wva_m_10 = ((lsu_excpctl_asi_state_m == lit(88, width: 8)) & ((lsu_ldst_va_m == lit(0, width: 8)) | (lsu_ldst_va_m == lit(32, width: 8))))
    mmu_rd_only_asi_wva_m <= (_mmu_rd_only_asi_wva_m_10 | ((lsu_excpctl_asi_state_m == lit(80, width: 8)) & (lsu_ldst_va_m == lit(0, width: 8))))
    _wr_to_rd_only_asi_11 = ((((mmu_rd_only_asi_wva_m | mmu_rd_only_asi_m) | rd_only_asi_m) & st_inst_vld_m) & lsu_alt_space_m)
    wr_to_rd_only_asi <= (_wr_to_rd_only_asi_11 | wr_to_strm_sync_m)
    rd_of_wr_only_asi <= ((wr_only_asi_m & ld_inst_vld_m) & lsu_alt_space_m)
    unimp_asi_used <= ((unimp_asi_m & (ld_inst_vld_m | st_inst_vld_m)) & lsu_alt_space_m)
    asi_related_trap_m <= (((wr_to_rd_only_asi | rd_of_wr_only_asi) | unimp_asi_used) | asi_internal_non_xdw)
    pgsz_m <= mux(lsu_sun4r_va_m_l, pgszv_m, pgszr_m)
    _illgl_pgsz_m_12 = (((((~pgsz_m[2]) & pgsz_m[1]) & (~pgsz_m[0])) | ((pgsz_m[2] & (~pgsz_m[1])) & (~pgsz_m[0]))) | ((pgsz_m[2] & pgsz_m[1]) & (~pgsz_m[0])))
    illgl_pgsz_m <= (_illgl_pgsz_m_12 | ((pgsz_m[2] & pgsz_m[1]) & pgsz_m[0]))
    tlb_illgl_pgsz_m <= ((((ifill_tlb_asi_m | dfill_tlb_asi_m) & st_inst_vld_m) & lsu_alt_space_m) & illgl_pgsz_m)
    early_trap_vld_m <= ((stdf_maddr_not_align | lddf_maddr_not_align) | mem_addr_not_align)
    lsu_tlu_misalign_addr_ldst_atm_m <= early_trap_vld_m
    _early_ttype_m_13 = mux(lddf_maddr_not_align, lit(53, width: 9), mux(mem_addr_not_align, lit(52, width: 9), lit(0, width: 9)))
    early_ttype_m <= mux(stdf_maddr_not_align, lit(54, width: 9), _early_ttype_m_13)
    atm_access_w_nc_byp_m <= ((atomic_m & dtlb_bypass_m) & (lsu_ldst_va_b39_m & (~pstate_am_m)))
    daccess_excptn_early_m <= (((asi_related_trap_m | tlb_daccess_excptn_m) | spv_use_hpv_m) | atm_access_w_nc_byp_m)
    _daccess_excptn_14 = ((((priv_pg_usr_mode | as_if_usr_priv_pg) | nfo_pg_nonnfo_asi) | atm_access_w_nc) & tlb_tte_vld_g)
    daccess_excptn <= ((((_daccess_excptn_14 | illegal_asi_trap_g) | daccess_excptn_early_g) | atm_access_unsup_asi) | spec_access_epage)
    _nceen_pipe_g_15 = (((thread0_g & lsu_nceen_d1[0]) | (thread1_g & lsu_nceen_d1[1])) | (thread2_g & lsu_nceen_d1[2]))
    nceen_pipe_g <= (_nceen_pipe_g_15 | (thread3_g & lsu_nceen_d1[3]))
    dmmu_miss_m <= ((((~tlb_cam_hit) & (~dtlb_bypass_m)) & (ld_inst_vld_m | st_inst_vld_m)) & (~((lda_internal_m | sta_internal_m) | early_trap_vld_m)))
    dmmu_miss_g <= (dmmu_miss_m_d1 & lsu_inst_vld_w)
    dmiss_type <= mux(cam_real_g, lit(63, width: 9), lit(104, width: 9))
    early_trap_vld_sel <= early_trap_vld_g
    priv_action_sel <= ((~early_trap_vld_sel) & priv_action)
    va_wtchpt_match_sel <= (((~early_trap_vld_sel) & (~priv_action_sel)) & va_wtchpt_match)
    daccess_excptn_sel <= ((((~early_trap_vld_sel) & (~priv_action_sel)) & (~va_wtchpt_match_sel)) & daccess_excptn)
    _dmmu_miss_sel_16 = ((((~early_trap_vld_sel) & (~priv_action_sel)) & (~va_wtchpt_match_sel)) & (~daccess_excptn_sel))
    dmmu_miss_sel <= (_dmmu_miss_sel_16 & dmmu_miss_g)
    daccess_prot_sel <= ((_dmmu_miss_sel_16 & (~dmmu_miss_sel)) & daccess_prot)
    _lsu_tlu_ttype_m2_17 = ((early_trap_vld_sel.replicate(9) & early_ttype_g) | (priv_action_sel.replicate(9) & lit(55, width: 9)))
    _lsu_tlu_ttype_m2_18 = ((_lsu_tlu_ttype_m2_17 | (va_wtchpt_match_sel.replicate(9) & lit(98, width: 9))) | (daccess_excptn_sel.replicate(9) & lit(48, width: 9)))
    lsu_tlu_ttype_m2 <= ((_lsu_tlu_ttype_m2_18 | (dmmu_miss_sel.replicate(9) & dmiss_type)) | (daccess_prot_sel.replicate(9) & lit(108, width: 9)))
    lsu_tlu_ttype_vld_m2 <= (((((dmmu_miss_g | daccess_excptn) | daccess_prot) | priv_action) | early_trap_vld_g) | va_wtchpt_match)
    lsu_ttype_vld_m2 <= (lsu_tlu_ttype_vld_m2 | defr_trp_taken)
    lsu_ttype_vld_m2_bf1 <= lsu_ttype_vld_m2
    squash_priority_g <= ((priv_action | early_trap_vld_g) | va_wtchpt_match)
    lsu_tlu_dmmu_miss_g <= (dmmu_miss_g & (~squash_priority_g))
    lsu_tlu_priv_violtn_g <= ((priv_pg_usr_mode | as_if_usr_priv_pg) & tlb_tte_vld_g)
    lsu_tlu_daccess_excptn_g <= (((daccess_excptn | dmmu_va_oor_g) | tlu_priv_trap_g) & (~squash_priority_g))
    daccess_prot_g <= (daccess_prot & (~((tlu_priv_trap_g | daccess_excptn) | squash_priority_g)))
    lsu_tlu_daccess_prot_g <= (daccess_prot & (~squash_priority_g))
    lsu_tlu_priv_action_g <= priv_action
    lsu_tlu_tte_ebit_g <= pg_with_ebit
    lsu_tlu_spec_access_epage_g <= spec_access_epage
    lsu_tlu_uncache_atomic_g <= ((atm_access_w_nc & tlb_tte_vld_g) | atm_access_w_nc_byp_g)
    lsu_tlu_flt_ld_nfo_pg_g <= (nfo_pg_nonnfo_asi & tlb_tte_vld_g)
    illgl_asi_action_pre_m <= (((asi_related_trap_m | tlb_daccess_excptn_m) | illegal_asi_trap_m) | spv_use_hpv_m)
    lsu_tlu_illegal_asi_action_g <= (atm_access_unsup_asi | (illgl_asi_action_pre_g & (~(lsu_tlu_spec_access_epage_g | lsu_tlu_uncache_atomic_g))))
    other_flush_pipe_w <= ((tlu_early_flush_pipe_w | (lsu_tlu_ttype_vld_m2 & lsu_inst_vld_w)) | defr_trp_taken)
    lsu_ifu_flush_pipe_w <= other_flush_pipe_w
    lsu_exu_flush_pipe_w <= other_flush_pipe_w
    lsu_mmu_flush_pipe_w <= other_flush_pipe_w
    lsu_ffu_flush_pipe_w <= other_flush_pipe_w
    lsu_flush_pipe_w <= (other_flush_pipe_w | ifu_lsu_flush_w)
    _early_flush_m_19 = (((((atomic_m & lsu_alt_space_m) | priv_action_m) | early_trap_vld_m) | illegal_asi_trap_m) | defr_trp_taken_m_din)
    early_flush_m <= (_early_flush_m_19 | daccess_excptn_early_m)
    lsu_tlb_perr_ld_rq_kill_w <= (tte_data_perror_unc & nceen_pipe_g)
    _tte_data_perror_unc_20 = (((tte_data_parity_error & tlb_tte_vld_g) & (ld_inst_vld_unflushed | st_inst_vld_unflushed)) & lsu_inst_vld_w)
    tte_data_perror_unc <= (_tte_data_perror_unc_20 & (~lsu_flush_pipe_w))
    asi_tte_data_perror <= (tte_data_parity_error & data_rd_vld_g)
    asi_tte_tag_perror <= ((tte_tag_parity_error & tag_rd_vld_g) & (~data_rd_vld_g))
    st_dtlb_perror <= (((tte_data_parity_error & tlb_tte_vld_g) & st_inst_vld_unflushed) & lsu_inst_vld_w)
    _cancel_err_flush_21 = ((((priv_pg_usr_mode | nfo_pg_nonnfo_asi) | atm_access_w_nc) & tlb_tte_vld_g) | spec_access_epage)
    cancel_err_flush <= (_cancel_err_flush_21 | nonwr_pg_st_access)
    _squash_err_22 = (((tlu_early_flush_pipe_w | defr_trp_taken) | ifu_lsu_flush_w) | (lsu_tlu_ttype_vld_m2 & (~(daccess_excptn_sel | daccess_prot_sel))))
    squash_err <= (_squash_err_22 | ((daccess_excptn_sel | daccess_prot_sel) & (~cancel_err_flush)))
    tlb_data_su_g <= ((st_dtlb_perror & (~atomic_g)) & (~squash_err))
    ld_dtlb_perror <= ((((tte_data_parity_error & tlb_tte_vld_g) & ld_inst_vld_unflushed) & lsu_inst_vld_w) & (~squash_err))
    tlb_data_ue_g <= (ld_dtlb_perror | lsu_tlb_asi_data_perr_g)
    st_noatom_dtlb_perr_en <= (st_dtlb_perr_en & (~atomic_g))
    st_dtlb_perr_en <= ((st_dtlb_perror & (~lsu_flush_pipe_w)) & nceen_pipe_g)
    lsu_exu_st_dtlb_perr_g <= st_noatom_dtlb_perr_en
    lsu_ffu_st_dtlb_perr_g <= st_noatom_dtlb_perr_en
    st_defr_trp_en0 <= (st_noatom_dtlb_perr_en & thread0_g)
    st_defr_trp_en1 <= (st_noatom_dtlb_perr_en & thread1_g)
    st_defr_trp_en2 <= (st_noatom_dtlb_perr_en & thread2_g)
    st_defr_trp_en3 <= (st_noatom_dtlb_perr_en & thread3_g)
    stpend_rst0_m <= (reset | (((st_defr_trp0 | st_defr_trp_en0) & thread0_m) & flush_w_inst_vld_m))
    stpend_rst1_m <= (reset | (((st_defr_trp1 | st_defr_trp_en1) & thread1_m) & flush_w_inst_vld_m))
    stpend_rst2_m <= (reset | (((st_defr_trp2 | st_defr_trp_en2) & thread2_m) & flush_w_inst_vld_m))
    stpend_rst3_m <= (reset | (((st_defr_trp3 | st_defr_trp_en3) & thread3_m) & flush_w_inst_vld_m))
    stpend_rst3 <= (stpend_rst3_w & (~ifu_lsu_flush_w))
    stpend_rst2 <= (stpend_rst2_w & (~ifu_lsu_flush_w))
    stpend_rst1 <= (stpend_rst1_w & (~ifu_lsu_flush_w))
    stpend_rst0 <= (stpend_rst0_w & (~ifu_lsu_flush_w))
    _defr_trp_taken_m_23 = ((((st_defr_trp0 & thread0_m) | (st_defr_trp1 & thread1_m)) | (st_defr_trp2 & thread2_m)) | (st_defr_trp3 & thread3_m))
    defr_trp_taken_m <= (flush_w_inst_vld_m & _defr_trp_taken_m_23)
    _defr_trp_taken_byp_24 = (((st_defr_trp_en0 & thread0_m) | (st_defr_trp_en1 & thread1_m)) | (st_defr_trp_en2 & thread2_m))
    defr_trp_taken_byp <= (flush_w_inst_vld_m & (_defr_trp_taken_byp_24 | (st_defr_trp_en3 & thread3_m)))
    defr_trp_taken_m_din <= (defr_trp_taken_m | defr_trp_taken_byp)
    lsu_defr_trp_taken_g <= defr_trp_taken
    lsu_tlu_defr_trp_taken_g <= defr_trp_taken
    lsu_mmu_defr_trp_taken_g <= defr_trp_taken
    pstate_cle_m <= ((((thread0_m & pstate_cle[0]) | (thread1_m & pstate_cle[1])) | (thread2_m & pstate_cle[2])) | (thread3_m & pstate_cle[3]))
    prim_asi_sel <= (exu_tlu_misalign_addr_jmpl_rtn_m | (lsu_tlu_nonalt_ldst_m & (~lsu_nonalt_nucl_access_m)))
    _dsfsr_asi_g_25 = mux(dsfsr_asi_sel_g[2], lit(4, width: 8), mux(dsfsr_asi_sel_g[3], lit(12, width: 8), asi_state_g))
    dsfsr_asi_g <= mux(dsfsr_asi_sel_g[0], lit(128, width: 8), mux(dsfsr_asi_sel_g[1], lit(136, width: 8), _dsfsr_asi_g_25))
    pstate_am_m <= ((((thread0_m & pstate_am[0]) | (thread1_m & pstate_am[1])) | (thread2_m & pstate_am[2])) | (thread3_m & pstate_am[3]))
    dmmu_va_oor_m <= (((exu_tlu_va_oor_m & (~pstate_am_m)) & lsu_memref_m) & (~lsu_squash_va_oor_m))
    _dsfsr_flt_vld_m_26 = (((thread0_m & dsfsr_flt_vld[0]) | (thread1_m & dsfsr_flt_vld[1])) | (thread2_m & dsfsr_flt_vld[2]))
    dsfsr_flt_vld_m <= (_dsfsr_flt_vld_m_26 | (thread3_m & dsfsr_flt_vld[3]))
    dsfsr_side_effect_g <= (lsu_tlu_tte_ebit_g & (ldst_xslate_g | flsh_inst_g))
    dsfsr_pe_ftype_g <= mux(dsfsr_ftype_zero, lit(0, width: 7), dsfsr_ftype_g)
    _dsfsr_ctxt_g_27 = mux(dsfsr_ctxt_sel[1], lit(1, width: 2), mux(dsfsr_ctxt_sel[2], lit(2, width: 2), lit(3, width: 2)))
    dsfsr_ctxt_g <= mux(dsfsr_ctxt_sel[0], lit(0, width: 2), _dsfsr_ctxt_g_27)
    lsu_dsfsr_din_g <= cat(
      dsfsr_asi_g, lit(0, width: 2), dsfsr_pe_ftype_g, dsfsr_side_effect_g, dsfsr_ctxt_g,
      lit(0, width: 1), dsfsr_wr_op_g, dsfsr_flt_vld_g, lit(1, width: 1)
    )
    dsfsr_trp_wr_pre_m <= (((spv_use_hpv_m | priv_action_m) | exu_tlu_misalign_addr_jmpl_rtn_m) | lsu_tlu_misalign_addr_ldst_atm_m)
    _dsfsr_trp_wr_g_28 = (((lsu_tlu_priv_violtn_g | lsu_tlu_spec_access_epage_g) | lsu_tlu_uncache_atomic_g) | lsu_tlu_illegal_asi_action_g)
    _dsfsr_trp_wr_g_29 = ((((_dsfsr_trp_wr_g_28 | lsu_tlu_flt_ld_nfo_pg_g) | dmmu_va_oor_g) | daccess_prot) | lsu_tlu_wtchpt_trp_g)
    dsfsr_trp_wr_g <= ((((_dsfsr_trp_wr_g_29 | dsfsr_trp_wr_pre_g) | tlu_priv_trap_g) & lsu_inst_vld_w) & (~(ifu_lsu_flush_w | defr_trp_taken)))
    dsfsr_ftype_zero <= ((((daccess_prot_g | lsu_tlu_priv_action_g) | lsu_tlu_wtchpt_trp_g) | misalign_addr_jmpl_rtn_g) | misalign_addr_ldst_atm_g)
    rstff_si <= lit(0, width: 1)
    inst_vld_stgm_din <= cat(ld_inst_vld_e, st_inst_vld_e)
    st_inst_vld_m <= inst_vld_stgm_q[0]
    ld_inst_vld_m <= inst_vld_stgm_q[1]
    inst_vld_stgm_si <= lit(0, width: 2)
    inst_vld_stgg_din <= cat(ld_inst_vld_m, st_inst_vld_m)
    st_inst_vld_unflushed <= inst_vld_stgg_q[0]
    ld_inst_vld_unflushed <= inst_vld_stgg_q[1]
    inst_vld_stgg_si <= lit(0, width: 2)
    tprivtrp_g_si <= lit(0, width: 1)
    thrid_m <= tid_stgm_q
    tid_stgm_si <= lit(0, width: 2)
    tid_stgg_din <= cat(thread0_m, thread1_m, thread2_m, thread3_m)
    thread3_g <= tid_stgg_q[0]
    thread2_g <= tid_stgg_q[1]
    thread1_g <= tid_stgg_q[2]
    thread0_g <= tid_stgg_q[3]
    tid_stgg_si <= lit(0, width: 4)
    stgw_ivld_si <= lit(0, width: 1)
    stb_cam_sqsh_msk <= stbvld_mx_dout
    stbvld_mx_in0 <= (~stb_state_vld0)
    stbvld_mx_in1 <= (~stb_state_vld1)
    stbvld_mx_in2 <= (~stb_state_vld2)
    stbvld_mx_in3 <= (~stb_state_vld3)
    stgwtch_g_din <= cat(va_wtchpt_en_m, lsu_va_match_m, va_wtchpt_msk_match_m)
    va_wtchpt_msk_match_g <= stgwtch_g_q[0]
    va_match_g <= stgwtch_g_q[1]
    va_wtchpt_en_g <= stgwtch_g_q[2]
    stgwtch_g_si <= lit(0, width: 3)
    tlb_daccess_excptn_e_d1 <= tlbex_stgm_q
    tlbex_stgm_si <= lit(0, width: 1)
    pstate_priv_m_mux_in0 <= tlu_lsu_pstate_priv[0]
    pstate_priv_m_mux_in1 <= tlu_lsu_pstate_priv[1]
    pstate_priv_m_mux_in2 <= tlu_lsu_pstate_priv[2]
    pstate_priv_m_mux_in3 <= tlu_lsu_pstate_priv[3]
    priv_pg_usr_mode_stgg_si <= lit(0, width: 1)
    nfo_pg_nonnfo_asi_stgg_si <= lit(0, width: 1)
    as_if_usr_priv_pg_stgg_si <= lit(0, width: 1)
    atm_stgg_si <= lit(0, width: 1)
    atm_access_unsup_asi_stgg_si <= lit(0, width: 1)
    tlb_tte_vld_stgg_si <= lit(0, width: 1)
    pg_with_ebit_stgg_si <= lit(0, width: 1)
    spec_access_epage_stgg_si <= lit(0, width: 1)
    illegal_asi_trap_stgg_si <= lit(0, width: 1)
    pact_stgg_si <= lit(0, width: 1)
    pgsz_stgm_din <= cat(lsu_sun4r_pgsz_b2t0_e, lsu_sun4v_pgsz_b2t0_e)
    pgszv_m <= pgsz_stgm_q[2..0]
    pgszr_m <= pgsz_stgm_q[5..3]
    pgsz_stgm_si <= lit(0, width: 6)
    idfill_stgm_din <= cat(ifill_tlb_asi_e, dfill_tlb_asi_e)
    dfill_tlb_asi_m <= idfill_stgm_q[0]
    ifill_tlb_asi_m <= idfill_stgm_q[1]
    idfill_stgm_si <= lit(0, width: 2)
    etrp_stgg_din <= cat(early_ttype_m, early_trap_vld_m)
    early_trap_vld_g <= etrp_stgg_q[0]
    early_ttype_g <= etrp_stgg_q[9..1]
    etrp_stgg_si <= lit(0, width: 10)
    atmbyp_stgg_si <= lit(0, width: 1)
    dearly_stgg_si <= lit(0, width: 1)
    lsu_nceen_d1 <= nceen_d1_ff_q
    nceen_d1_ff_si <= lit(0, width: 4)
    dmmu_miss_stgg_si <= lit(0, width: 1)
    cam_real_stgg_si <= lit(0, width: 1)
    illglasi_g_si <= lit(0, width: 1)
    eflushspu_g_si <= lit(0, width: 1)
    eflushspu2_g_si <= lit(0, width: 1)
    eflushtlu_g_si <= lit(0, width: 1)
    eflushtlu2_g_si <= lit(0, width: 1)
    terr_stgd1_din <= cat(tlb_data_su_g, tlb_data_ue_g, lsu_tlb_asi_tag_perr_g)
    lsu_ifu_tlb_tag_ue <= terr_stgd1_q[0]
    lsu_ifu_tlb_data_ue <= terr_stgd1_q[1]
    lsu_ifu_tlb_data_su <= terr_stgd1_q[2]
    terr_stgd1_si <= lit(0, width: 3)
    stpend_d1_din <= cat(stpend_rst3_m, stpend_rst2_m, stpend_rst1_m, stpend_rst0_m)
    stpend_rst0_w <= stpend_d1_q[0]
    stpend_rst1_w <= stpend_d1_q[1]
    stpend_rst2_w <= stpend_d1_q[2]
    stpend_rst3_w <= stpend_d1_q[3]
    stpend_d1_si <= lit(0, width: 4)
    deftrp_t0_si <= lit(0, width: 1)
    deftrp_t1_si <= lit(0, width: 1)
    deftrp_t2_si <= lit(0, width: 1)
    deftrp_t3_si <= lit(0, width: 1)
    defr_trp_taken_stgg_si <= lit(0, width: 1)
    cle_stg_din <= cat(tlu_lsu_pstate_cle, tlu_lsu_pstate_am)
    pstate_am <= cle_stg_q[3..0]
    pstate_cle <= cle_stg_q[7..4]
    cle_stg_si <= lit(0, width: 8)
    asi_state_g <= asistate_stgg_q
    asistate_stgg_si <= lit(0, width: 8)
    dsfsr_flt_vld <= fltvld_stgd1_q
    fltvld_stgd1_si <= lit(0, width: 4)
    dsfsr_stgg_din <= cat(
      dsfsr_asi_sel_m, dmmu_va_oor_m, lsu_tlu_xslating_ldst_m, lsu_flsh_inst_m, lsu_tlu_ctxt_sel_m,
      dsfsr_flt_vld_m, lsu_tlu_write_op_m, exu_tlu_misalign_addr_jmpl_rtn_m,
      lsu_tlu_misalign_addr_ldst_atm_m
    )
    misalign_addr_ldst_atm_g <= dsfsr_stgg_q[0]
    misalign_addr_jmpl_rtn_g <= dsfsr_stgg_q[1]
    dsfsr_wr_op_g <= dsfsr_stgg_q[2]
    dsfsr_flt_vld_g <= dsfsr_stgg_q[3]
    dsfsr_ctxt_sel <= dsfsr_stgg_q[6..4]
    flsh_inst_g <= dsfsr_stgg_q[7]
    ldst_xslate_g <= dsfsr_stgg_q[8]
    dmmu_va_oor_g <= dsfsr_stgg_q[9]
    dsfsr_asi_sel_g <= dsfsr_stgg_q[13..10]
    dsfsr_stgg_si <= lit(0, width: 14)
    dsfsrtrg_stgg_si <= lit(0, width: 1)
    thrid_g_0_0 <= (thread1_g | thread3_g)
    thrid_g_1_1 <= (thread2_g | thread3_g)
    thrid_g <= cat(thrid_g_1_1, thrid_g_0_0)
    lsu_st_dtlb_perr_g_0_0 <= (st_dtlb_perr_en & thread0_g)
    lsu_st_dtlb_perr_g_1_1 <= (st_dtlb_perr_en & thread1_g)
    lsu_st_dtlb_perr_g_2_2 <= (st_dtlb_perr_en & thread2_g)
    lsu_st_dtlb_perr_g_3_3 <= (st_dtlb_perr_en & thread3_g)
    lsu_st_dtlb_perr_g <= cat(
      lsu_st_dtlb_perr_g_3_3, lsu_st_dtlb_perr_g_2_2, lsu_st_dtlb_perr_g_1_1, lsu_st_dtlb_perr_g_0_0
    )
    dsfsr_asi_sel_m_0_0 <= (prim_asi_sel & (~pstate_cle_m))
    dsfsr_asi_sel_m_1_1 <= (prim_asi_sel & pstate_cle_m)
    dsfsr_asi_sel_m_2_2 <= (lsu_nonalt_nucl_access_m & (~pstate_cle_m))
    dsfsr_asi_sel_m_3_3 <= (lsu_nonalt_nucl_access_m & pstate_cle_m)
    dsfsr_asi_sel_m <= cat(dsfsr_asi_sel_m_3_3, dsfsr_asi_sel_m_2_2, dsfsr_asi_sel_m_1_1, dsfsr_asi_sel_m_0_0)
    dsfsr_ftype_g_2_2 <= (lsu_tlu_uncache_atomic_g & (~atm_access_unsup_asi))
    dsfsr_ftype_g_3_3 <= (lsu_tlu_illegal_asi_action_g | tlu_priv_trap_g)
    dsfsr_ftype_g_5_5 <= (dmmu_va_oor_g | lsu_tlu_wtchpt_trp_g)
    dsfsr_ftype_g <= cat(
      lit(0, width: 1), dsfsr_ftype_g_5_5, lsu_tlu_flt_ld_nfo_pg_g, dsfsr_ftype_g_3_3,
      dsfsr_ftype_g_2_2, lsu_tlu_spec_access_epage_g, lsu_tlu_priv_violtn_g
    )
    lsu_dmmu_sfsr_trp_wr_0_0 <= (dsfsr_trp_wr_g & thread0_g)
    lsu_dmmu_sfsr_trp_wr_1_1 <= (dsfsr_trp_wr_g & thread1_g)
    lsu_dmmu_sfsr_trp_wr_2_2 <= (dsfsr_trp_wr_g & thread2_g)
    lsu_dmmu_sfsr_trp_wr_3_3 <= (dsfsr_trp_wr_g & thread3_g)
    lsu_dmmu_sfsr_trp_wr <= cat(
      lsu_dmmu_sfsr_trp_wr_3_3, lsu_dmmu_sfsr_trp_wr_2_2, lsu_dmmu_sfsr_trp_wr_1_1,
      lsu_dmmu_sfsr_trp_wr_0_0
    )
    so <= lit(0, width: 1)
  end
end
