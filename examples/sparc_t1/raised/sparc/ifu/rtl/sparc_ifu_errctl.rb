# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ifu_errctl.v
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

# design/sys/iop/sparc/ifu/rtl/sparc_ifu_errctl.v:31 (fixed configuration)
class SparcIfuErrctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ifu_errctl"
  end

  output :erc_erd_pgsz_b0
  output :erc_erd_pgsz_b1
  output :ifu_lsu_asi_rd_unc
  output :ifu_lsu_ldxa_tid_w2, width: 2
  output :ifu_lsu_ldxa_data_vld_w2
  output :ifu_lsu_fwd_data_vld
  output :ifu_lsu_error_inj, width: 4
  output :ifu_exu_ecc_mask, width: 8
  output :ifu_exu_inj_irferr
  output :ifu_ffu_inj_frferr
  output :ifu_exu_nceen_e
  output :ifu_lsu_nceen, width: 4
  output :ifu_spu_nceen, width: 4
  output :erb_fcl_spu_uetrap, width: 4
  output :erb_ifq_itlberr_s1
  output :erb_ifq_ifeterr_d1
  output :erb_dtu_ifeterr_d1
  output :erb_fcl_itlb_ce_d1
  output :erb_fcl_ce_trapvec, width: 4
  output :erb_fcl_ue_trapvec, width: 4
  output :erb_fcl_ifet_uevec_d1, width: 4
  output :erc_erd_errstat_asidata, width: 23
  output :erc_erd_errinj_asidata, width: 32
  output :erc_erd_erren_asidata, width: 2
  output :erc_erd_eadr0_sel_irf_l, width: 4
  output :erc_erd_eadr0_sel_itlb_l, width: 4
  output :erc_erd_eadr0_sel_frf_l, width: 4
  output :erc_erd_eadr0_sel_lsu_l, width: 4
  output :erc_erd_asiway_s1_l, width: 4
  output :erc_erd_eadr1_sel_pcd1_l, width: 4
  output :erc_erd_eadr1_sel_l1pa_l, width: 4
  output :erc_erd_eadr1_sel_l2pa_l, width: 4
  output :erc_erd_eadr1_sel_other_l, width: 4
  output :erc_erd_eadr2_sel_mx1_l, width: 4
  output :erc_erd_eadr2_sel_wrt_l, width: 4
  output :erc_erd_eadr2_sel_mx0_l, width: 4
  output :erc_erd_eadr2_sel_old_l, width: 4
  output :erc_erd_asi_thr_l, width: 4
  output :erc_erd_asisrc_sel_icd_s_l
  output :erc_erd_asisrc_sel_misc_s_l
  output :erc_erd_asisrc_sel_err_s_l
  output :erc_erd_asisrc_sel_itlb_s_l
  output :erc_erd_errasi_sel_en_l
  output :erc_erd_errasi_sel_stat_l
  output :erc_erd_errasi_sel_inj_l
  output :erc_erd_errasi_sel_addr_l
  output :erc_erd_miscasi_sel_ict_l
  output :erc_erd_miscasi_sel_imask_l
  output :erc_erd_miscasi_sel_other_l
  output :erc_erd_ld_imask
  output :erb_reset
  output :so
  input :rclk
  input :se
  input :si
  input :arst_l
  input :grst_l
  input :erd_erc_tte_pgsz, width: 3
  input :icv_itlb_valid_f, width: 4
  input :fcl_erb_ievld_s1
  input :fcl_erb_tevld_s1
  input :fcl_erb_immuevld_s1
  input :fcl_erb_inst_issue_d
  input :fcl_erb_inst_vld_d1
  input :ifu_tlu_inst_vld_w
  input :ifu_lsu_thrid_s, width: 2
  input :fcl_erb_asi_tid_f, width: 2
  input :ifq_fcl_asi_tid_bf, width: 2
  input :fcl_erb_clear_iferr, width: 4
  input :fcl_erb_itlbrd_vld_s
  input :fcl_erb_itlbrd_data_s
  input :erd_erc_tagpe_s1, width: 4
  input :erd_erc_nirpe_s1
  input :erd_erc_fetpe_s1
  input :erd_erc_tlbt_pe_s1, width: 2
  input :erd_erc_tlbd_pe_s1, width: 2
  input :tlu_lsu_pstate_priv, width: 4
  input :tlu_hpstate_priv, width: 4
  input :lsu_ifu_dtlb_data_su
  input :lsu_ifu_dtlb_data_ue
  input :lsu_ifu_dtlb_tag_ue
  input :lsu_ifu_dcache_data_perror
  input :lsu_ifu_dcache_tag_perror
  input :lsu_ifu_l2_unc_error
  input :lsu_ifu_l2_corr_error
  input :lsu_ifu_io_error
  input :lsu_ifu_error_tid, width: 2
  input :spu_ifu_unc_err_w1
  input :spu_ifu_mamem_err_w1
  input :spu_ifu_corr_err_w2
  input :spu_ifu_int_w2
  input :spu_ifu_ttype_tid_w2, width: 2
  input :lsu_ifu_inj_ack, width: 4
  input :ffu_ifu_ecc_ce_w2
  input :ffu_ifu_ecc_ue_w2
  input :ffu_ifu_inj_ack
  input :ffu_ifu_tid_w2, width: 2
  input :exu_ifu_ecc_ce_m
  input :exu_ifu_ecc_ue_m
  input :exu_ifu_inj_ack
  input :ifq_erb_ue_rep
  input :ifq_erb_ce_rep
  input :ifq_erb_l2_ue
  input :ifq_erb_io_ue
  input :ifq_erb_ifet_ce
  input :ifq_erb_l2err_tid, width: 2
  input :ifq_erb_rdtag_f
  input :ifq_erb_rdinst_f
  input :ifq_erb_asi_erren_i2
  input :ifq_erb_asi_errstat_i2
  input :ifq_erb_asi_errinj_i2
  input :ifq_erb_asi_erraddr_i2
  input :ifq_erb_asi_imask_i2
  input :ifq_erb_asiwr_i2
  input :ifq_fcl_asird_bf
  input :ifq_erb_fwdrd_bf
  input :ifq_erb_asidata_i2, width: 32
  input :ifq_erb_asiway_f, width: 2

  wire :spu_unc_err_w2
  wire :spu_mamem_err_w2
  wire :lsu_dtlb_data_su
  wire :lsu_dtlb_data_ue
  wire :lsu_dtlb_tag_ue
  wire :lsu_dcache_data_perror
  wire :lsu_dcache_tag_perror
  wire :lsu_l2_unc_error
  wire :lsu_l2_corr_error
  wire :lsu_io_error
  wire :lsu_error_tid, width: 2
  wire :valid_s1, width: 4
  wire :tid_d, width: 2
  wire :ffu_tid_w3, width: 2
  wire :l2ierr_tid, width: 2
  wire :spu_tid_w2, width: 2
  wire :asi_tid_w2, width: 2
  wire :asi_tid_s1, width: 2
  wire :thr_e, width: 4
  wire :thr_d, width: 4
  wire :thr_d1, width: 4
  wire :thr_m, width: 4
  wire :thr_w, width: 4
  wire :ffu_thr_w3, width: 4
  wire :asi_thr_s, width: 4
  wire :asi_thr_w2, width: 4
  wire :asi_thr_i2, width: 4
  wire :thr_lsu_err, width: 4
  wire :thr_spu_err, width: 4
  wire :thr_l2ie, width: 4
  wire :itlb_feterr_s1
  wire :tlb_feterr_d1
  wire :itlb_errtr_s1_l
  wire :itlb_errtr_d1_l
  wire :tlb_fet_ce_d1
  wire :tlb_fet_ue_d1
  wire :alltag_err_s1, width: 4
  wire :itlb_tagerr_s1
  wire :itlb_dataerr_s1
  wire :insterr_d1
  wire :insterr_s1
  wire :insterr_qual_d1
  wire :ictagerr_s1
  wire :ictagerr_d1
  wire :ictagerr_qual_d1
  wire :asi_daterr_d1
  wire :asi_tagerr_d1
  wire :asi_rd_err_d1
  wire :asi_ttevld_s1
  wire :asi_tdevld_s1
  wire :any_tlbasi_err, width: 4
  wire :dmdu, width: 4
  wire :dmdu_nxt, width: 4
  wire :dmsu, width: 4
  wire :dmsu_nxt, width: 4
  wire :dmt, width: 4
  wire :dmt_nxt, width: 4
  wire :ddc, width: 4
  wire :ddc_nxt, width: 4
  wire :dtc, width: 4
  wire :dtc_nxt, width: 4
  wire :ldau, width: 4
  wire :ldau_nxt, width: 4
  wire :ncu, width: 4
  wire :ncu_nxt, width: 4
  wire :mau, width: 4
  wire :mau_nxt, width: 4
  wire :any_lsu_err, width: 4
  wire :any_lsu_ue, width: 4
  wire :any_lsu_ce, width: 4
  wire :any_spu_ce, width: 4
  wire :any_spu_ue, width: 4
  wire :imt, width: 4
  wire :imt_nxt, width: 4
  wire :frc, width: 4
  wire :frc_nxt, width: 4
  wire :irc, width: 4
  wire :irc_nxt, width: 4
  wire :fru, width: 4
  wire :fru_nxt, width: 4
  wire :iru, width: 4
  wire :iru_nxt, width: 4
  wire :any_rf_err, width: 4
  wire :any_rf_ce, width: 4
  wire :any_rf_ue, width: 4
  wire :any_irf_err, width: 4
  wire :any_frf_err, width: 4
  wire :idc, width: 4
  wire :idc_nxt, width: 4
  wire :itc, width: 4
  wire :itc_nxt, width: 4
  wire :imdu, width: 4
  wire :imdu_nxt, width: 4
  wire :any_err_vld, width: 4
  wire :any_ue_vld, width: 4
  wire :early_idc, width: 4
  wire :early_idc_nxt, width: 4
  wire :early_itc, width: 4
  wire :early_itc_nxt, width: 4
  wire :early_imdu, width: 4
  wire :early_imdu_nxt, width: 4
  wire :early_ldau, width: 4
  wire :early_ldau_nxt, width: 4
  wire :early_ncu, width: 4
  wire :early_ncu_nxt, width: 4
  wire :early_l2ce, width: 4
  wire :early_l2ce_nxt, width: 4
  wire :any_ifu_ce, width: 4
  wire :any_ifu_ue, width: 4
  wire :any_ifu_err, width: 4
  wire :any_iferr_vld, width: 4
  wire :meu, width: 4
  wire :meu_nxt, width: 4
  wire :mec, width: 4
  wire :mec_nxt, width: 4
  wire :priv, width: 4
  wire :priv_nxt, width: 4
  wire :early_meu, width: 4
  wire :early_meu_nxt, width: 4
  wire :early_mec, width: 4
  wire :early_mec_nxt, width: 4
  wire :early_priv, width: 4
  wire :early_priv_nxt, width: 4
  wire :err_stat0, width: 23
  wire :err_stat1, width: 23
  wire :err_stat2, width: 23
  wire :err_stat3, width: 23
  wire :ifet_ce_vld, width: 4
  wire :ifet_ue_vld, width: 4
  wire :l2if_unc_err, width: 4
  wire :l2if_corr_err, width: 4
  wire :ce_trapvec, width: 4
  wire :ue_trapvec, width: 4
  wire :ifu_ce_trap, width: 4
  wire :wrt_errinj_i2
  wire :ecc_mask, width: 8
  wire :ecc_mask_nxt, width: 8
  wire :errinj_ctl, width: 2
  wire :errinj_ctl_nxt, width: 2
  wire :errinj_vec, width: 6
  wire :errinj_vec_nxt, width: 6
  wire :corr_errinj_vec, width: 6
  wire :irf_ce_w
  wire :irf_ce_unq
  wire :irf_ue_w
  wire :irf_ue_unq
  wire :sel_lsu_err, width: 4
  wire :sel_ifuspu_err, width: 4
  wire :sel_rftlb_err, width: 4
  wire :clr_err_qual_e
  wire :clr_elyff_e
  wire :clr_elyff_m
  wire :clr_elyff_w
  wire :early_err_vec_e, width: 4
  wire :clear_ely_reg_w, width: 4
  wire :mov_ely_reg_w, width: 4
  wire :clear_iferr_d1, width: 4
  wire :asi_way_s1, width: 2
  wire :dec_asiway_s1, width: 4
  wire :asi_wrt_err_stat, width: 4
  wire :asi_wrt_err_en, width: 4
  wire :asi_wrt_err_addr, width: 4
  wire :dmdu_wrt_data
  wire :dmsu_wrt_data
  wire :imdu_wrt_data
  wire :idc_wrt_data
  wire :itc_wrt_data
  wire :ddc_wrt_data
  wire :dtc_wrt_data
  wire :imt_wrt_data
  wire :dmt_wrt_data
  wire :ldau_wrt_data
  wire :ncu_wrt_data
  wire :mau_wrt_data
  wire :fru_wrt_data
  wire :frc_wrt_data
  wire :iru_wrt_data
  wire :irc_wrt_data
  wire :meu_wrt_data
  wire :mec_wrt_data
  wire :priv_wrt_data
  wire :nceen_wrt_data
  wire :ceen_wrt_data
  wire :ceen, width: 4
  wire :ceen_nxt, width: 4
  wire :nceen, width: 4
  wire :nceen_nxt, width: 4
  wire :nceen_d
  wire :rdtag_s
  wire :rdinst_s
  wire :asi_erren_f
  wire :asi_errstat_f
  wire :asi_errinj_f
  wire :asi_erraddr_f
  wire :asi_imask_f
  wire :asi_erren_s
  wire :asi_errstat_s
  wire :asi_errinj_s
  wire :asi_erraddr_s
  wire :asi_imask_s
  wire :asird_f
  wire :asird_s
  wire :fwdrd_f
  wire :fwdrd_s
  wire :asifwd_rd_s
  wire :rdinst_f
  wire :fwdrd_d
  wire :ldxa_data_vld_s
  wire :ldxa_data_vld_d
  wire :err_asi_s
  wire :erb_reset_l
  wire :ffu_ce_w3
  wire :ffu_ue_w3
  wire :any_lsu_ue_priv_state, width: 4
  wire :any_priv_state, width: 4
  wire :clk
  wire :rstff_si
  wire :tidd_reg_si, width: 2
  wire :thre_reg_si, width: 4
  wire :thrm_reg_si, width: 4
  wire :thrw_reg_si, width: 4
  wire :lspipe_reg_din, width: 10
  wire :lspipe_reg_q, width: 10
  wire :lspipe_reg_si, width: 10
  wire :lsu_priv_reg_si, width: 4
  wire :sptid_reg_si, width: 2
  wire :spe1_reg_din, width: 2
  wire :spe1_reg_q, width: 2
  wire :spe1_reg_si, width: 2
  wire :ifqthr_reg_si, width: 2
  wire :itfete_ff_si
  wire :itume_ff_si
  wire :feterr_ff_si
  wire :vld_reg_si, width: 4
  wire :itagerr_ff_si
  wire :itdate_ff_si
  wire :ittage_ff_si
  wire :irfu_ff_si
  wire :irfc_ff_si
  wire :ffu_err_reg_din, width: 2
  wire :ffu_err_reg_q, width: 2
  wire :ffu_err_reg_si, width: 2
  wire :fptid_reg_q, width: 2
  wire :fptid_reg_si, width: 2
  wire :errvec_reg_din, width: 64
  wire :errvec_reg_q, width: 64
  wire :errvec_reg_si, width: 64
  wire :elyerr_reg_din, width: 24
  wire :elyerr_reg_q, width: 24
  wire :elyerr_reg_si, width: 24
  wire :me_reg_din, width: 12
  wire :me_reg_q, width: 12
  wire :me_reg_si, width: 12
  wire :elyme_reg_din, width: 12
  wire :elyme_reg_q, width: 12
  wire :elyme_reg_si, width: 12
  wire :clre_ff_si
  wire :clrm_ff_si
  wire :clrw_ff_si
  wire :clree_reg_si, width: 4
  wire :err_stat_asi_sel0
  wire :err_stat_asi_sel1
  wire :err_stat_asi_sel2
  wire :err_stat_asi_sel3
  wire :err_en_reg_din, width: 8
  wire :err_en_reg_q, width: 8
  wire :err_en_reg_si, width: 8
  wire :nce_ff_si
  wire :ceint_reg_si, width: 4
  wire :ueint_reg_si, width: 4
  wire :err_en_asi_in0, width: 2
  wire :err_en_asi_in1, width: 2
  wire :err_en_asi_in2, width: 2
  wire :err_en_asi_in3, width: 2
  wire :err_en_asi_sel0
  wire :err_en_asi_sel1
  wire :err_en_asi_sel2
  wire :err_en_asi_sel3
  wire :errinj_reg_din, width: 16
  wire :errinj_reg_q, width: 16
  wire :errinj_reg_si, width: 16
  wire :asiways_reg_si, width: 2
  wire :asi_tids_reg_si, width: 2
  wire :asi_tidw2_reg_si, width: 2
  wire :asi_en_ff_si
  wire :asi_stat_ff_si
  wire :asi_addr_ff_si
  wire :asi_inj_ff_si
  wire :asi_im_ff_si
  wire :asi_ens_ff_si
  wire :asi_stats_ff_si
  wire :asi_addrs_ff_si
  wire :asi_injs_ff_si
  wire :asi_ims_ff_si
  wire :asi_rdf_ff_si
  wire :asi_rds_ff_si
  wire :fwd_rdf_ff_si
  wire :fwd_rds_ff_si
  wire :fwd_rdd_ff_si
  wire :ic_rdts_ff_si
  wire :ic_rdds_ff_si
  wire :asirdd_ff_si
  wire :s0_in
  wire :s1_in
  wire :thr_d_0_0
  wire :thr_d_1_1
  wire :thr_d_2_2
  wire :thr_d_3_3
  wire :thr_lsu_err_0_0
  wire :thr_lsu_err_1_1
  wire :thr_lsu_err_2_2
  wire :thr_lsu_err_3_3
  wire :thr_spu_err_0_0
  wire :thr_spu_err_1_1
  wire :thr_spu_err_2_2
  wire :thr_spu_err_3_3
  wire :thr_l2ie_0_0
  wire :thr_l2ie_1_1
  wire :thr_l2ie_2_2
  wire :thr_l2ie_3_3
  wire :ffu_thr_w3_0_0
  wire :ffu_thr_w3_1_1
  wire :ffu_thr_w3_2_2
  wire :ffu_thr_w3_3_3
  wire :dec_asiway_s1_0_0
  wire :dec_asiway_s1_1_1
  wire :dec_asiway_s1_2_2
  wire :dec_asiway_s1_3_3
  wire :asi_thr_i2_0_0
  wire :asi_thr_i2_1_1
  wire :asi_thr_i2_2_2
  wire :asi_thr_i2_3_3
  wire :asi_thr_s_0_0
  wire :asi_thr_s_1_1
  wire :asi_thr_s_2_2
  wire :asi_thr_s_3_3
  wire :asi_thr_w2_0_0
  wire :asi_thr_w2_1_1
  wire :asi_thr_w2_2_2
  wire :asi_thr_w2_3_3

  instance :rstff, DffrlAsync, SIZE: 1
  port :grst_l => [:rstff, :din]
  port :clk => [:rstff, :clk]
  port :arst_l => [:rstff, :rst_l]
  port [:rstff, :q] => :erb_reset_l
  port :se => [:rstff, :se]
  port :rstff_si => [:rstff, :si]

  instance :tidd_reg, DffS76, SIZE: 2
  port :ifu_lsu_thrid_s => [:tidd_reg, :din]
  port :clk => [:tidd_reg, :clk]
  port [:tidd_reg, :q] => :tid_d
  port :se => [:tidd_reg, :se]
  port :tidd_reg_si => [:tidd_reg, :si]

  instance :thre_reg, DffS73, SIZE: 4
  port :thr_d => [:thre_reg, :din]
  port :clk => [:thre_reg, :clk]
  port [:thre_reg, :q] => :thr_e
  port :se => [:thre_reg, :se]
  port :thre_reg_si => [:thre_reg, :si]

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

  instance :lspipe_reg, DffS80, SIZE: 10
  port :lspipe_reg_din => [:lspipe_reg, :din]
  port :clk => [:lspipe_reg, :clk]
  port [:lspipe_reg, :q] => :lspipe_reg_q
  port :se => [:lspipe_reg, :se]
  port :lspipe_reg_si => [:lspipe_reg, :si]

  instance :lsu_priv_reg, DffS73, SIZE: 4
  port :any_priv_state => [:lsu_priv_reg, :din]
  port :clk => [:lsu_priv_reg, :clk]
  port [:lsu_priv_reg, :q] => :any_lsu_ue_priv_state
  port :se => [:lsu_priv_reg, :se]
  port :lsu_priv_reg_si => [:lsu_priv_reg, :si]

  instance :sptid_reg, DffS76, SIZE: 2
  port :spu_ifu_ttype_tid_w2 => [:sptid_reg, :din]
  port :clk => [:sptid_reg, :clk]
  port [:sptid_reg, :q] => :spu_tid_w2
  port :se => [:sptid_reg, :se]
  port :sptid_reg_si => [:sptid_reg, :si]

  instance :spe1_reg, DffS76, SIZE: 2
  port :spe1_reg_din => [:spe1_reg, :din]
  port :clk => [:spe1_reg, :clk]
  port [:spe1_reg, :q] => :spe1_reg_q
  port :se => [:spe1_reg, :se]
  port :spe1_reg_si => [:spe1_reg, :si]

  instance :ifqthr_reg, DffS76, SIZE: 2
  port :ifq_erb_l2err_tid => [:ifqthr_reg, :din]
  port :clk => [:ifqthr_reg, :clk]
  port [:ifqthr_reg, :q] => :l2ierr_tid
  port :se => [:ifqthr_reg, :se]
  port :ifqthr_reg_si => [:ifqthr_reg, :si]

  instance :itfete_ff, DffS0, SIZE: 1
  port :itlb_feterr_s1 => [:itfete_ff, :din]
  port :clk => [:itfete_ff, :clk]
  port [:itfete_ff, :q] => :tlb_feterr_d1
  port :se => [:itfete_ff, :se]
  port :itfete_ff_si => [:itfete_ff, :si]

  instance :itume_ff, DffS0, SIZE: 1
  port :itlb_errtr_s1_l => [:itume_ff, :din]
  port :clk => [:itume_ff, :clk]
  port [:itume_ff, :q] => :itlb_errtr_d1_l
  port :se => [:itume_ff, :se]
  port :itume_ff_si => [:itume_ff, :si]

  instance :feterr_ff, DffS0, SIZE: 1
  port :insterr_s1 => [:feterr_ff, :din]
  port :clk => [:feterr_ff, :clk]
  port [:feterr_ff, :q] => :insterr_d1
  port :se => [:feterr_ff, :se]
  port :feterr_ff_si => [:feterr_ff, :si]

  instance :vld_reg, DffS73, SIZE: 4
  port :icv_itlb_valid_f => [:vld_reg, :din]
  port :clk => [:vld_reg, :clk]
  port [:vld_reg, :q] => :valid_s1
  port :se => [:vld_reg, :se]
  port :vld_reg_si => [:vld_reg, :si]

  instance :itagerr_ff, DffS0, SIZE: 1
  port :ictagerr_s1 => [:itagerr_ff, :din]
  port :clk => [:itagerr_ff, :clk]
  port [:itagerr_ff, :q] => :ictagerr_d1
  port :se => [:itagerr_ff, :se]
  port :itagerr_ff_si => [:itagerr_ff, :si]

  instance :itdate_ff, DffS0, SIZE: 1
  port :itlb_dataerr_s1 => [:itdate_ff, :din]
  port :clk => [:itdate_ff, :clk]
  port [:itdate_ff, :q] => :asi_daterr_d1
  port :se => [:itdate_ff, :se]
  port :itdate_ff_si => [:itdate_ff, :si]

  instance :ittage_ff, DffS0, SIZE: 1
  port :itlb_tagerr_s1 => [:ittage_ff, :din]
  port :clk => [:ittage_ff, :clk]
  port [:ittage_ff, :q] => :asi_tagerr_d1
  port :se => [:ittage_ff, :se]
  port :ittage_ff_si => [:ittage_ff, :si]

  instance :irfu_ff, DffS0, SIZE: 1
  port :exu_ifu_ecc_ue_m => [:irfu_ff, :din]
  port :clk => [:irfu_ff, :clk]
  port [:irfu_ff, :q] => :irf_ue_unq
  port :se => [:irfu_ff, :se]
  port :irfu_ff_si => [:irfu_ff, :si]

  instance :irfc_ff, DffS0, SIZE: 1
  port :exu_ifu_ecc_ce_m => [:irfc_ff, :din]
  port :clk => [:irfc_ff, :clk]
  port [:irfc_ff, :q] => :irf_ce_unq
  port :se => [:irfc_ff, :se]
  port :irfc_ff_si => [:irfc_ff, :si]

  instance :ffu_err_reg, DffS76, SIZE: 2
  port :ffu_err_reg_din => [:ffu_err_reg, :din]
  port :clk => [:ffu_err_reg, :clk]
  port [:ffu_err_reg, :q] => :ffu_err_reg_q
  port :se => [:ffu_err_reg, :se]
  port :ffu_err_reg_si => [:ffu_err_reg, :si]

  instance :fptid_reg, DffS76, SIZE: 2
  port :ffu_ifu_tid_w2 => [:fptid_reg, :din]
  port :clk => [:fptid_reg, :clk]
  port [:fptid_reg, :q] => :fptid_reg_q
  port :se => [:fptid_reg, :se]
  port :fptid_reg_si => [:fptid_reg, :si]

  instance :errvec_reg, DffS79, SIZE: 64
  port :errvec_reg_din => [:errvec_reg, :din]
  port :clk => [:errvec_reg, :clk]
  port [:errvec_reg, :q] => :errvec_reg_q
  port :se => [:errvec_reg, :se]
  port :errvec_reg_si => [:errvec_reg, :si]

  instance :elyerr_reg, DffrS284, SIZE: 24
  port :elyerr_reg_din => [:elyerr_reg, :din]
  port :clk => [:elyerr_reg, :clk]
  port :erb_reset => [:elyerr_reg, :rst]
  port [:elyerr_reg, :q] => :elyerr_reg_q
  port :se => [:elyerr_reg, :se]
  port :elyerr_reg_si => [:elyerr_reg, :si]

  instance :me_reg, DffrS285, SIZE: 12
  port :me_reg_din => [:me_reg, :din]
  port :clk => [:me_reg, :clk]
  port :erb_reset => [:me_reg, :rst]
  port [:me_reg, :q] => :me_reg_q
  port :se => [:me_reg, :se]
  port :me_reg_si => [:me_reg, :si]

  instance :elyme_reg, DffrS285, SIZE: 12
  port :elyme_reg_din => [:elyme_reg, :din]
  port :clk => [:elyme_reg, :clk]
  port :erb_reset => [:elyme_reg, :rst]
  port [:elyme_reg, :q] => :elyme_reg_q
  port :se => [:elyme_reg, :se]
  port :elyme_reg_si => [:elyme_reg, :si]

  instance :clre_ff, DffS0, SIZE: 1
  port :fcl_erb_inst_issue_d => [:clre_ff, :din]
  port :clk => [:clre_ff, :clk]
  port [:clre_ff, :q] => :clr_elyff_e
  port :se => [:clre_ff, :se]
  port :clre_ff_si => [:clre_ff, :si]

  instance :clrm_ff, DffS0, SIZE: 1
  port :clr_err_qual_e => [:clrm_ff, :din]
  port :clk => [:clrm_ff, :clk]
  port [:clrm_ff, :q] => :clr_elyff_m
  port :se => [:clrm_ff, :se]
  port :clrm_ff_si => [:clrm_ff, :si]

  instance :clrw_ff, DffS0, SIZE: 1
  port :clr_elyff_m => [:clrw_ff, :din]
  port :clk => [:clrw_ff, :clk]
  port [:clrw_ff, :q] => :clr_elyff_w
  port :se => [:clrw_ff, :se]
  port :clrw_ff_si => [:clrw_ff, :si]

  instance :clree_reg, DffS73, SIZE: 4
  port :fcl_erb_clear_iferr => [:clree_reg, :din]
  port :clk => [:clree_reg, :clk]
  port [:clree_reg, :q] => :clear_iferr_d1
  port :se => [:clree_reg, :se]
  port :clree_reg_si => [:clree_reg, :si]

  instance :err_stat_asi, Mux4ds286, SIZE: 23
  port [:err_stat_asi, :dout] => :erc_erd_errstat_asidata
  port :err_stat0 => [:err_stat_asi, :in0]
  port :err_stat1 => [:err_stat_asi, :in1]
  port :err_stat2 => [:err_stat_asi, :in2]
  port :err_stat3 => [:err_stat_asi, :in3]
  port :err_stat_asi_sel0 => [:err_stat_asi, :sel0]
  port :err_stat_asi_sel1 => [:err_stat_asi, :sel1]
  port :err_stat_asi_sel2 => [:err_stat_asi, :sel2]
  port :err_stat_asi_sel3 => [:err_stat_asi, :sel3]

  instance :err_en_reg, DffrS249, SIZE: 8
  port :err_en_reg_din => [:err_en_reg, :din]
  port :clk => [:err_en_reg, :clk]
  port :erb_reset => [:err_en_reg, :rst]
  port [:err_en_reg, :q] => :err_en_reg_q
  port :se => [:err_en_reg, :se]
  port :err_en_reg_si => [:err_en_reg, :si]

  instance :nce_ff, DffS0, SIZE: 1
  port :nceen_d => [:nce_ff, :din]
  port :clk => [:nce_ff, :clk]
  port [:nce_ff, :q] => :ifu_exu_nceen_e
  port :se => [:nce_ff, :se]
  port :nce_ff_si => [:nce_ff, :si]

  instance :ceint_reg, DffS73, SIZE: 4
  port :ce_trapvec => [:ceint_reg, :din]
  port :clk => [:ceint_reg, :clk]
  port [:ceint_reg, :q] => :erb_fcl_ce_trapvec
  port :se => [:ceint_reg, :se]
  port :ceint_reg_si => [:ceint_reg, :si]

  instance :ueint_reg, DffS73, SIZE: 4
  port :ue_trapvec => [:ueint_reg, :din]
  port :clk => [:ueint_reg, :clk]
  port [:ueint_reg, :q] => :erb_fcl_ue_trapvec
  port :se => [:ueint_reg, :se]
  port :ueint_reg_si => [:ueint_reg, :si]

  instance :err_en_asi, Mux4ds90, SIZE: 2
  port [:err_en_asi, :dout] => :erc_erd_erren_asidata
  port :err_en_asi_in0 => [:err_en_asi, :in0]
  port :err_en_asi_in1 => [:err_en_asi, :in1]
  port :err_en_asi_in2 => [:err_en_asi, :in2]
  port :err_en_asi_in3 => [:err_en_asi, :in3]
  port :err_en_asi_sel0 => [:err_en_asi, :sel0]
  port :err_en_asi_sel1 => [:err_en_asi, :sel1]
  port :err_en_asi_sel2 => [:err_en_asi, :sel2]
  port :err_en_asi_sel3 => [:err_en_asi, :sel3]

  instance :errinj_reg, DffrS287, SIZE: 16
  port :errinj_reg_din => [:errinj_reg, :din]
  port :clk => [:errinj_reg, :clk]
  port :erb_reset => [:errinj_reg, :rst]
  port [:errinj_reg, :q] => :errinj_reg_q
  port :se => [:errinj_reg, :se]
  port :errinj_reg_si => [:errinj_reg, :si]

  instance :asiways_reg, DffS76, SIZE: 2
  port :ifq_erb_asiway_f => [:asiways_reg, :din]
  port :clk => [:asiways_reg, :clk]
  port [:asiways_reg, :q] => :asi_way_s1
  port :se => [:asiways_reg, :se]
  port :asiways_reg_si => [:asiways_reg, :si]

  instance :asi_tids_reg, DffS76, SIZE: 2
  port :fcl_erb_asi_tid_f => [:asi_tids_reg, :din]
  port :clk => [:asi_tids_reg, :clk]
  port [:asi_tids_reg, :q] => :asi_tid_s1
  port :se => [:asi_tids_reg, :se]
  port :asi_tids_reg_si => [:asi_tids_reg, :si]

  instance :asi_tidw2_reg, DffS76, SIZE: 2
  port :asi_tid_s1 => [:asi_tidw2_reg, :din]
  port :clk => [:asi_tidw2_reg, :clk]
  port [:asi_tidw2_reg, :q] => :asi_tid_w2
  port :se => [:asi_tidw2_reg, :se]
  port :asi_tidw2_reg_si => [:asi_tidw2_reg, :si]

  instance :asi_en_ff, DffS0, SIZE: 1
  port :ifq_erb_asi_erren_i2 => [:asi_en_ff, :din]
  port :clk => [:asi_en_ff, :clk]
  port [:asi_en_ff, :q] => :asi_erren_f
  port :se => [:asi_en_ff, :se]
  port :asi_en_ff_si => [:asi_en_ff, :si]

  instance :asi_stat_ff, DffS0, SIZE: 1
  port :ifq_erb_asi_errstat_i2 => [:asi_stat_ff, :din]
  port :clk => [:asi_stat_ff, :clk]
  port [:asi_stat_ff, :q] => :asi_errstat_f
  port :se => [:asi_stat_ff, :se]
  port :asi_stat_ff_si => [:asi_stat_ff, :si]

  instance :asi_addr_ff, DffS0, SIZE: 1
  port :ifq_erb_asi_erraddr_i2 => [:asi_addr_ff, :din]
  port :clk => [:asi_addr_ff, :clk]
  port [:asi_addr_ff, :q] => :asi_erraddr_f
  port :se => [:asi_addr_ff, :se]
  port :asi_addr_ff_si => [:asi_addr_ff, :si]

  instance :asi_inj_ff, DffS0, SIZE: 1
  port :ifq_erb_asi_errinj_i2 => [:asi_inj_ff, :din]
  port :clk => [:asi_inj_ff, :clk]
  port [:asi_inj_ff, :q] => :asi_errinj_f
  port :se => [:asi_inj_ff, :se]
  port :asi_inj_ff_si => [:asi_inj_ff, :si]

  instance :asi_im_ff, DffS0, SIZE: 1
  port :ifq_erb_asi_imask_i2 => [:asi_im_ff, :din]
  port :clk => [:asi_im_ff, :clk]
  port [:asi_im_ff, :q] => :asi_imask_f
  port :se => [:asi_im_ff, :se]
  port :asi_im_ff_si => [:asi_im_ff, :si]

  instance :asi_ens_ff, DffS0, SIZE: 1
  port :asi_erren_f => [:asi_ens_ff, :din]
  port :clk => [:asi_ens_ff, :clk]
  port [:asi_ens_ff, :q] => :asi_erren_s
  port :se => [:asi_ens_ff, :se]
  port :asi_ens_ff_si => [:asi_ens_ff, :si]

  instance :asi_stats_ff, DffS0, SIZE: 1
  port :asi_errstat_f => [:asi_stats_ff, :din]
  port :clk => [:asi_stats_ff, :clk]
  port [:asi_stats_ff, :q] => :asi_errstat_s
  port :se => [:asi_stats_ff, :se]
  port :asi_stats_ff_si => [:asi_stats_ff, :si]

  instance :asi_addrs_ff, DffS0, SIZE: 1
  port :asi_erraddr_f => [:asi_addrs_ff, :din]
  port :clk => [:asi_addrs_ff, :clk]
  port [:asi_addrs_ff, :q] => :asi_erraddr_s
  port :se => [:asi_addrs_ff, :se]
  port :asi_addrs_ff_si => [:asi_addrs_ff, :si]

  instance :asi_injs_ff, DffS0, SIZE: 1
  port :asi_errinj_f => [:asi_injs_ff, :din]
  port :clk => [:asi_injs_ff, :clk]
  port [:asi_injs_ff, :q] => :asi_errinj_s
  port :se => [:asi_injs_ff, :se]
  port :asi_injs_ff_si => [:asi_injs_ff, :si]

  instance :asi_ims_ff, DffS0, SIZE: 1
  port :asi_imask_f => [:asi_ims_ff, :din]
  port :clk => [:asi_ims_ff, :clk]
  port [:asi_ims_ff, :q] => :asi_imask_s
  port :se => [:asi_ims_ff, :se]
  port :asi_ims_ff_si => [:asi_ims_ff, :si]

  instance :asi_rdf_ff, DffS0, SIZE: 1
  port :ifq_fcl_asird_bf => [:asi_rdf_ff, :din]
  port :clk => [:asi_rdf_ff, :clk]
  port [:asi_rdf_ff, :q] => :asird_f
  port :se => [:asi_rdf_ff, :se]
  port :asi_rdf_ff_si => [:asi_rdf_ff, :si]

  instance :asi_rds_ff, DffS0, SIZE: 1
  port :asird_f => [:asi_rds_ff, :din]
  port :clk => [:asi_rds_ff, :clk]
  port [:asi_rds_ff, :q] => :asird_s
  port :se => [:asi_rds_ff, :se]
  port :asi_rds_ff_si => [:asi_rds_ff, :si]

  instance :fwd_rdf_ff, DffS0, SIZE: 1
  port :ifq_erb_fwdrd_bf => [:fwd_rdf_ff, :din]
  port :clk => [:fwd_rdf_ff, :clk]
  port [:fwd_rdf_ff, :q] => :fwdrd_f
  port :se => [:fwd_rdf_ff, :se]
  port :fwd_rdf_ff_si => [:fwd_rdf_ff, :si]

  instance :fwd_rds_ff, DffS0, SIZE: 1
  port :fwdrd_f => [:fwd_rds_ff, :din]
  port :clk => [:fwd_rds_ff, :clk]
  port [:fwd_rds_ff, :q] => :fwdrd_s
  port :se => [:fwd_rds_ff, :se]
  port :fwd_rds_ff_si => [:fwd_rds_ff, :si]

  instance :fwd_rdd_ff, DffS0, SIZE: 1
  port :fwdrd_s => [:fwd_rdd_ff, :din]
  port :clk => [:fwd_rdd_ff, :clk]
  port [:fwd_rdd_ff, :q] => :fwdrd_d
  port :se => [:fwd_rdd_ff, :se]
  port :fwd_rdd_ff_si => [:fwd_rdd_ff, :si]

  instance :ic_rdts_ff, DffS0, SIZE: 1
  port :ifq_erb_rdtag_f => [:ic_rdts_ff, :din]
  port :clk => [:ic_rdts_ff, :clk]
  port [:ic_rdts_ff, :q] => :rdtag_s
  port :se => [:ic_rdts_ff, :se]
  port :ic_rdts_ff_si => [:ic_rdts_ff, :si]

  instance :ic_rdds_ff, DffS0, SIZE: 1
  port :rdinst_f => [:ic_rdds_ff, :din]
  port :clk => [:ic_rdds_ff, :clk]
  port [:ic_rdds_ff, :q] => :rdinst_s
  port :se => [:ic_rdds_ff, :se]
  port :ic_rdds_ff_si => [:ic_rdds_ff, :si]

  instance :asirdd_ff, DffS0, SIZE: 1
  port :ldxa_data_vld_s => [:asirdd_ff, :din]
  port :clk => [:asirdd_ff, :clk]
  port [:asirdd_ff, :q] => :ldxa_data_vld_d
  port :se => [:asirdd_ff, :se]
  port :asirdd_ff_si => [:asirdd_ff, :si]

  instance :s0, Sink267, SIZE: 1
  port :s0_in => [:s0, :_in]

  instance :s1, Sink267, SIZE: 1
  port :s1_in => [:s1, :_in]

  behavior do
    clk <= rclk
    erb_reset <= (~erb_reset_l)
    erc_erd_pgsz_b0 <= ((erd_erc_tte_pgsz[2] | erd_erc_tte_pgsz[1]) | erd_erc_tte_pgsz[0])
    erc_erd_pgsz_b1 <= ((~erd_erc_tte_pgsz[2]) & erd_erc_tte_pgsz[1])
    thr_d1 <= thr_e
    any_priv_state <= (tlu_lsu_pstate_priv | tlu_hpstate_priv)
    itlb_feterr_s1 <= ((erd_erc_tlbd_pe_s1[0] ^ erd_erc_tlbd_pe_s1[1]) & fcl_erb_immuevld_s1)
    erb_ifq_itlberr_s1 <= (itlb_feterr_s1 & nceen_d)
    itlb_errtr_s1_l <= (~erb_ifq_itlberr_s1)
    tlb_fet_ce_d1 <= lit(0, width: 1)
    tlb_fet_ue_d1 <= tlb_feterr_d1
    insterr_s1 <= ((erd_erc_fetpe_s1 | erd_erc_nirpe_s1) & fcl_erb_ievld_s1)
    insterr_qual_d1 <= (insterr_d1 & (~tlb_feterr_d1))
    alltag_err_s1 <= (erd_erc_tagpe_s1 & valid_s1)
    ictagerr_s1 <= (reduce_or(alltag_err_s1) & fcl_erb_tevld_s1)
    ictagerr_qual_d1 <= ((ictagerr_d1 & (~insterr_d1)) & (~tlb_feterr_d1))
    erb_ifq_ifeterr_d1 <= ((ictagerr_d1 | insterr_d1) & itlb_errtr_d1_l)
    erb_dtu_ifeterr_d1 <= erb_ifq_ifeterr_d1
    erb_fcl_itlb_ce_d1 <= tlb_fet_ce_d1
    _erb_fcl_ifet_uevec_d1_1 = (((tlb_fet_ue_d1 & fcl_erb_inst_vld_d1).replicate(4) & thr_d1) | ((ifq_erb_l2_ue | ifq_erb_io_ue).replicate(4) & thr_l2ie))
    erb_fcl_ifet_uevec_d1 <= (_erb_fcl_ifet_uevec_d1_1 & nceen)
    l2if_unc_err <= ((ifq_erb_l2_ue | ifq_erb_io_ue).replicate(4) & thr_l2ie)
    l2if_corr_err <= (ifq_erb_ifet_ce.replicate(4) & thr_l2ie)
    itlb_tagerr_s1 <= ((erd_erc_tlbt_pe_s1[0] ^ erd_erc_tlbt_pe_s1[1]) & asi_ttevld_s1)
    itlb_dataerr_s1 <= ((erd_erc_tlbd_pe_s1[0] ^ erd_erc_tlbd_pe_s1[1]) & asi_tdevld_s1)
    asi_rd_err_d1 <= (asi_daterr_d1 | asi_tagerr_d1)
    ifu_lsu_asi_rd_unc <= asi_rd_err_d1
    any_tlbasi_err <= (asi_rd_err_d1.replicate(4) & asi_thr_w2)
    irf_ce_w <= (irf_ce_unq & ifu_tlu_inst_vld_w)
    irf_ue_w <= (irf_ue_unq & ifu_tlu_inst_vld_w)
    dmdu_nxt <= ((((lsu_dtlb_data_ue & (~erb_reset)).replicate(4) & thr_lsu_err) & (~any_ue_vld)) | (dmdu & (~(dmdu_wrt_data.replicate(4) & asi_wrt_err_stat))))
    dmsu_nxt <= ((((lsu_dtlb_data_su & (~erb_reset)).replicate(4) & thr_lsu_err) & (~any_ue_vld)) | (dmsu & (~(dmsu_wrt_data.replicate(4) & asi_wrt_err_stat))))
    dmt_nxt <= ((((lsu_dtlb_tag_ue & (~erb_reset)).replicate(4) & thr_lsu_err) & (~any_ue_vld)) | (dmt & (~(dmt_wrt_data.replicate(4) & asi_wrt_err_stat))))
    ddc_nxt <= ((((lsu_dcache_data_perror & (~erb_reset)).replicate(4) & thr_lsu_err) & (~any_err_vld)) | (ddc & (~(ddc_wrt_data.replicate(4) & asi_wrt_err_stat))))
    dtc_nxt <= ((((lsu_dcache_tag_perror & (~erb_reset)).replicate(4) & thr_lsu_err) & (~any_err_vld)) | (dtc & (~(dtc_wrt_data.replicate(4) & asi_wrt_err_stat))))
    _ldau_nxt_2 = (((mov_ely_reg_w & early_ldau) | (lsu_l2_unc_error.replicate(4) & thr_lsu_err)) | (spu_unc_err_w2.replicate(4) & thr_spu_err))
    ldau_nxt <= ((_ldau_nxt_2 & (~any_ue_vld)) | (ldau & (~(ldau_wrt_data.replicate(4) & asi_wrt_err_stat))))
    ncu_nxt <= ((((mov_ely_reg_w & early_ncu) | (lsu_io_error.replicate(4) & thr_lsu_err)) & (~any_ue_vld)) | (ncu & (~(ncu_wrt_data.replicate(4) & asi_wrt_err_stat))))
    _any_lsu_ue_3 = ((((lsu_dtlb_data_ue | lsu_dtlb_data_su) | lsu_dtlb_tag_ue) | lsu_l2_unc_error) | lsu_io_error).replicate(4)
    any_lsu_ue <= (thr_lsu_err & _any_lsu_ue_3)
    _any_lsu_ce_4 = ((((lsu_dcache_data_perror | lsu_dcache_tag_perror) | lsu_l2_corr_error) & (~lsu_dtlb_data_ue)) & (~lsu_dtlb_data_su))
    any_lsu_ce <= (thr_lsu_err & _any_lsu_ce_4.replicate(4))
    any_lsu_err <= (any_lsu_ue | (thr_lsu_err & (lsu_dcache_data_perror | lsu_dcache_tag_perror).replicate(4)))
    mau_nxt <= (((spu_mamem_err_w2.replicate(4) & thr_spu_err) & (~any_ue_vld)) | (mau & (~(mau_wrt_data.replicate(4) & asi_wrt_err_stat))))
    any_spu_ce <= ((spu_ifu_corr_err_w2 & (~spu_unc_err_w2)).replicate(4) & thr_spu_err)
    any_spu_ue <= ((spu_unc_err_w2 | spu_mamem_err_w2).replicate(4) & thr_spu_err)
    imt_nxt <= ((((asi_tagerr_d1 & (~erb_reset)).replicate(4) & asi_thr_w2) & (~any_ue_vld)) | (imt & (~(imt_wrt_data.replicate(4) & asi_wrt_err_stat))))
    frc_nxt <= (((((ffu_ce_w3 & (~erb_reset)).replicate(4) & ffu_thr_w3) & (~any_err_vld)) & (~any_lsu_err)) | (frc & (~(frc_wrt_data.replicate(4) & asi_wrt_err_stat))))
    fru_nxt <= (((((ffu_ue_w3 & (~erb_reset)).replicate(4) & ffu_thr_w3) & (~any_ue_vld)) & (~any_lsu_ue)) | (fru & (~(fru_wrt_data.replicate(4) & asi_wrt_err_stat))))
    irc_nxt <= (((((irf_ce_w & (~erb_reset)).replicate(4) & thr_w) & (~any_err_vld)) & (~any_lsu_err)) | (irc & (~(irc_wrt_data.replicate(4) & asi_wrt_err_stat))))
    iru_nxt <= (((((irf_ue_w & (~erb_reset)).replicate(4) & thr_w) & (~any_ue_vld)) & (~any_lsu_ue)) | (iru & (~(iru_wrt_data.replicate(4) & asi_wrt_err_stat))))
    any_irf_err <= (thr_w & (irf_ce_w | irf_ue_w).replicate(4))
    any_frf_err <= (ffu_thr_w3 & (ffu_ce_w3 | ffu_ue_w3).replicate(4))
    any_rf_ce <= ((thr_w & irf_ce_w.replicate(4)) | (ffu_thr_w3 & ffu_ce_w3.replicate(4)))
    any_rf_ue <= ((thr_w & irf_ue_w.replicate(4)) | (ffu_thr_w3 & ffu_ue_w3.replicate(4)))
    any_rf_err <= (any_irf_err | any_frf_err)
    idc_nxt <= (((mov_ely_reg_w & (~any_err_vld)) & early_idc) | (idc & (~(idc_wrt_data.replicate(4) & asi_wrt_err_stat))))
    itc_nxt <= (((mov_ely_reg_w & (~any_err_vld)) & early_itc) | (itc & (~(itc_wrt_data.replicate(4) & asi_wrt_err_stat))))
    _imdu_nxt_5 = (((mov_ely_reg_w & early_imdu) | ((asi_daterr_d1 & (~erb_reset)).replicate(4) & asi_thr_w2)) & (~any_ue_vld))
    imdu_nxt <= (_imdu_nxt_5 | (imdu & (~(imdu_wrt_data.replicate(4) & asi_wrt_err_stat))))
    _any_err_vld_6 = ((((((((((((imt | imdu) | idc) | itc) | iru) | irc) | fru) | frc) | dmt) | dmdu) | dmsu) | ddc) | dtc)
    any_err_vld <= (((_any_err_vld_6 | ldau) | ncu) | mau)
    any_ue_vld <= (((((((((imt | imdu) | iru) | fru) | dmt) | dmdu) | dmsu) | ldau) | ncu) | mau)
    any_ifu_ue <= ((((ifq_erb_l2_ue | ifq_erb_io_ue) & (~erb_reset)).replicate(4) & thr_l2ie) | ((tlb_fet_ue_d1 & (~erb_reset)).replicate(4) & thr_d1))
    any_ifu_ce <= (((ifq_erb_ifet_ce & (~erb_reset)).replicate(4) & thr_l2ie) | ((((tlb_fet_ce_d1 | insterr_qual_d1) | ictagerr_qual_d1) & (~erb_reset)).replicate(4) & thr_d1))
    any_ifu_err <= (any_ifu_ce | any_ifu_ue)
    ifet_ce_vld <= ((early_idc | early_itc) | early_l2ce)
    ifet_ue_vld <= ((early_imdu | early_ldau) | early_ncu)
    any_iferr_vld <= ((ifet_ue_vld | early_idc) | early_itc)
    _early_idc_nxt_7 = ((((insterr_qual_d1.replicate(4) & thr_d1) & (~any_iferr_vld)) & (~any_rf_err)) & (~any_lsu_err))
    early_idc_nxt <= (_early_idc_nxt_7 | ((early_idc & (~clear_iferr_d1)) & (~mov_ely_reg_w)))
    _early_itc_nxt_8 = ((((ictagerr_qual_d1.replicate(4) & thr_d1) & (~any_iferr_vld)) & (~any_rf_err)) & (~any_lsu_err))
    early_itc_nxt <= (_early_itc_nxt_8 | ((early_itc & (~clear_iferr_d1)) & (~mov_ely_reg_w)))
    early_imdu_nxt <= (((((tlb_fet_ue_d1.replicate(4) & thr_d1) & (~ifet_ue_vld)) & (~any_rf_ue)) & (~any_lsu_ue)) | ((early_imdu & (~clear_iferr_d1)) & (~mov_ely_reg_w)))
    _early_ldau_nxt_9 = (((((ifq_erb_l2_ue & (~erb_reset)).replicate(4) & thr_l2ie) & (~ifet_ue_vld)) & (~any_rf_ue)) & (~any_lsu_ue))
    early_ldau_nxt <= (_early_ldau_nxt_9 | ((early_ldau & (~clear_iferr_d1)) & (~mov_ely_reg_w)))
    _early_ncu_nxt_10 = (((((ifq_erb_io_ue & (~erb_reset)).replicate(4) & thr_l2ie) & (~ifet_ue_vld)) & (~any_rf_ue)) & (~any_lsu_ue))
    early_ncu_nxt <= (_early_ncu_nxt_10 | ((early_ncu & (~clear_iferr_d1)) & (~mov_ely_reg_w)))
    _early_l2ce_nxt_11 = ((((ifq_erb_ifet_ce.replicate(4) & thr_l2ie) & (~any_iferr_vld)) & (~any_rf_err)) & (~any_lsu_err))
    early_l2ce_nxt <= (_early_l2ce_nxt_11 | ((early_l2ce & (~clear_iferr_d1)) & (~mov_ely_reg_w)))
    _meu_nxt_12 = (any_ue_vld & ((((any_lsu_ue | any_rf_ue) | any_tlbasi_err) | any_spu_ue) | (mov_ely_reg_w & ifet_ue_vld)))
    meu_nxt <= (_meu_nxt_12 | (meu & (~(meu_wrt_data.replicate(4) & asi_wrt_err_stat))))
    mec_nxt <= ((any_err_vld & ((any_lsu_ce | any_rf_ce) | (mov_ely_reg_w & ifet_ce_vld))) | (mec & (~(mec_wrt_data.replicate(4) & asi_wrt_err_stat))))
    _priv_nxt_13 = ((any_lsu_ue_priv_state & any_lsu_ue) | (any_priv_state & ((any_lsu_ce | any_rf_err) | any_tlbasi_err)))
    priv_nxt <= (((~any_err_vld) & (_priv_nxt_13 | (mov_ely_reg_w & early_priv))) | (priv & (~(priv_wrt_data.replicate(4) & asi_wrt_err_stat))))
    early_meu_nxt <= ((any_ifu_ue & ifet_ue_vld) | ((early_meu & (~clear_iferr_d1)) & (~mov_ely_reg_w)))
    early_mec_nxt <= ((any_ifu_ce & any_iferr_vld) | ((early_mec & (~clear_iferr_d1)) & (~mov_ely_reg_w)))
    early_priv_nxt <= (((((any_priv_state & (~any_iferr_vld)) & (~any_rf_err)) & (~any_lsu_err)) & any_ifu_err) | ((early_priv & (~clear_iferr_d1)) & (~mov_ely_reg_w)))
    early_err_vec_e <= ((any_iferr_vld | early_l2ce) & thr_e)
    clr_err_qual_e <= (reduce_or(early_err_vec_e) & clr_elyff_e)
    clear_ely_reg_w <= ((clr_elyff_w.replicate(4) & thr_w) & (any_iferr_vld | early_l2ce))
    mov_ely_reg_w <= (clear_ely_reg_w & (ifu_tlu_inst_vld_w & (~erb_reset)).replicate(4))
    err_stat0 <= cat(
      meu[0], mec[0], priv[0], lit(4, width: 3), imdu[0], imt[0], dmdu[0], dmt[0], idc[0], itc[0],
      ddc[0], dtc[0], irc[0], iru[0], frc[0], fru[0], ldau[0], ncu[0], dmsu[0], lit(0, width: 1),
      mau[0]
    )
    err_stat1 <= cat(
      meu[1], mec[1], priv[1], lit(4, width: 3), imdu[1], imt[1], dmdu[1], dmt[1], idc[1], itc[1],
      ddc[1], dtc[1], irc[1], iru[1], frc[1], fru[1], ldau[1], ncu[1], dmsu[1], lit(0, width: 1),
      mau[1]
    )
    err_stat2 <= cat(
      meu[2], mec[2], priv[2], lit(4, width: 3), imdu[2], imt[2], dmdu[2], dmt[2], idc[2], itc[2],
      ddc[2], dtc[2], irc[2], iru[2], frc[2], fru[2], ldau[2], ncu[2], dmsu[2], lit(0, width: 1),
      mau[2]
    )
    err_stat3 <= cat(
      meu[3], mec[3], priv[3], lit(4, width: 3), imdu[3], imt[3], dmdu[3], dmt[3], idc[3], itc[3],
      ddc[3], dtc[3], irc[3], iru[3], frc[3], fru[3], ldau[3], ncu[3], dmsu[3], lit(0, width: 1),
      mau[3]
    )
    erc_erd_eadr0_sel_lsu_l <= (~sel_lsu_err)
    erc_erd_eadr0_sel_irf_l <= (~((~sel_lsu_err) & any_irf_err))
    erc_erd_eadr0_sel_itlb_l <= (~(((~sel_lsu_err) & (~any_irf_err)) & any_tlbasi_err))
    erc_erd_eadr0_sel_frf_l <= (~(((~sel_lsu_err) & (~any_irf_err)) & (~any_tlbasi_err)))
    erc_erd_eadr1_sel_other_l <= (~any_spu_ue)
    erc_erd_eadr1_sel_l2pa_l <= (~((~any_spu_ue) & (l2if_unc_err | l2if_corr_err)))
    _erc_erd_eadr1_sel_pcd1_l_14 = (((((~l2if_unc_err) & (~l2if_corr_err)) & (~any_spu_ue)) & thr_d1) & tlb_feterr_d1.replicate(4))
    erc_erd_eadr1_sel_pcd1_l <= (~_erc_erd_eadr1_sel_pcd1_l_14)
    _erc_erd_eadr1_sel_l1pa_l_15 = ((((~l2if_unc_err) & (~l2if_corr_err)) & ((~tlb_feterr_d1).replicate(4) | (~thr_d1))) & (~any_spu_ue))
    erc_erd_eadr1_sel_l1pa_l <= (~_erc_erd_eadr1_sel_l1pa_l_15)
    sel_lsu_err <= (((~any_err_vld) & any_lsu_err) | ((~any_ue_vld) & any_lsu_ue))
    sel_ifuspu_err <= (((((~any_err_vld) & (~any_iferr_vld)) & any_ifu_err) | ((~any_ue_vld) & any_spu_ue)) | (((~any_ue_vld) & (~ifet_ue_vld)) & any_ifu_ue))
    sel_rftlb_err <= (((~any_ue_vld) & (any_rf_ue | any_tlbasi_err)) | ((~any_err_vld) & any_rf_ce))
    erc_erd_eadr2_sel_wrt_l <= (~asi_wrt_err_addr)
    erc_erd_eadr2_sel_mx0_l <= (~((~asi_wrt_err_addr) & (sel_lsu_err | sel_rftlb_err)))
    erc_erd_eadr2_sel_mx1_l <= (~((((~sel_lsu_err) & (~asi_wrt_err_addr)) & (~sel_rftlb_err)) & sel_ifuspu_err))
    erc_erd_eadr2_sel_old_l <= (~((((~sel_lsu_err) & (~asi_wrt_err_addr)) & (~sel_rftlb_err)) & (~sel_ifuspu_err)))
    nceen_nxt <= ((asi_wrt_err_en & nceen_wrt_data.replicate(4)) | ((~asi_wrt_err_en) & nceen))
    ceen_nxt <= ((asi_wrt_err_en & ceen_wrt_data.replicate(4)) | ((~asi_wrt_err_en) & ceen))
    nceen_d <= ((((thr_d_0_0 & nceen[0]) | (thr_d_1_1 & nceen[1])) | (thr_d_2_2 & nceen[2])) | (thr_d_3_3 & nceen[3]))
    ifu_lsu_nceen <= nceen
    ifu_spu_nceen <= nceen
    ifu_ce_trap <= (mov_ely_reg_w & ifet_ce_vld)
    _ce_trapvec_16 = ((((ifu_ce_trap | any_rf_ce) | (ifq_erb_ce_rep.replicate(4) & thr_l2ie)) | any_spu_ce) | any_lsu_ce)
    ce_trapvec <= (_ce_trapvec_16 & ceen)
    ue_trapvec <= (((ifq_erb_ue_rep.replicate(4) & thr_l2ie) | (any_spu_ue & spu_ifu_int_w2.replicate(4))) & nceen)
    erb_fcl_spu_uetrap <= (any_spu_ue & nceen)
    wrt_errinj_i2 <= (ifq_erb_asi_errinj_i2 & ifq_erb_asiwr_i2)
    ecc_mask_nxt <= mux(wrt_errinj_i2, ifq_erb_asidata_i2[7..0], ecc_mask)
    errinj_ctl_nxt <= mux(wrt_errinj_i2, ifq_erb_asidata_i2[31..30], errinj_ctl)
    errinj_vec_nxt <= mux(wrt_errinj_i2, ifq_erb_asidata_i2[29..24], mux(errinj_ctl[0], corr_errinj_vec, errinj_vec))
    ifu_exu_ecc_mask <= ecc_mask
    ifu_exu_inj_irferr <= (errinj_vec[1] & errinj_ctl[1])
    ifu_ffu_inj_frferr <= (errinj_vec[0] & errinj_ctl[1])
    ifu_lsu_error_inj <= (errinj_vec[5..2] & errinj_ctl[1].replicate(4))
    corr_errinj_vec <= (errinj_vec & (~cat(lsu_ifu_inj_ack, exu_ifu_inj_ack, ffu_ifu_inj_ack)))
    erc_erd_errinj_asidata <= cat(errinj_ctl, errinj_vec, lit(0, width: 16), ecc_mask)
    erc_erd_asiway_s1_l <= (~dec_asiway_s1)
    ifu_lsu_ldxa_tid_w2 <= asi_tid_w2
    erc_erd_asi_thr_l <= (~asi_thr_s)
    ifu_lsu_fwd_data_vld <= fwdrd_d
    asifwd_rd_s <= (asird_s | fwdrd_s)
    rdinst_f <= (fwdrd_f | ifq_erb_rdinst_f)
    erc_erd_errasi_sel_en_l <= (~asi_erren_s)
    erc_erd_errasi_sel_stat_l <= ((~asi_errstat_s) | asi_erren_s)
    erc_erd_errasi_sel_inj_l <= (((~asi_errinj_s) | asi_errstat_s) | asi_erren_s)
    erc_erd_errasi_sel_addr_l <= ((asi_erren_s | asi_errstat_s) | asi_errinj_s)
    err_asi_s <= (((asi_erren_s | asi_errstat_s) | asi_errinj_s) | asi_erraddr_s)
    erc_erd_miscasi_sel_ict_l <= (~rdtag_s)
    erc_erd_miscasi_sel_imask_l <= ((~asi_imask_s) | rdtag_s)
    erc_erd_miscasi_sel_other_l <= (rdtag_s | asi_imask_s)
    erc_erd_asisrc_sel_icd_s_l <= (~(asifwd_rd_s & rdinst_s))
    erc_erd_asisrc_sel_err_s_l <= (~((asifwd_rd_s & (~rdinst_s)) & err_asi_s))
    erc_erd_asisrc_sel_misc_s_l <= (~((asifwd_rd_s & (~rdinst_s)) & (~err_asi_s)))
    erc_erd_asisrc_sel_itlb_s_l <= asifwd_rd_s
    asi_ttevld_s1 <= (fcl_erb_itlbrd_vld_s & (~fcl_erb_itlbrd_data_s))
    asi_tdevld_s1 <= (fcl_erb_itlbrd_vld_s & fcl_erb_itlbrd_data_s)
    ldxa_data_vld_s <= (fcl_erb_itlbrd_vld_s | asird_s)
    ifu_lsu_ldxa_data_vld_w2 <= ldxa_data_vld_d
    asi_wrt_err_en <= (asi_thr_i2 & (ifq_erb_asiwr_i2 & ifq_erb_asi_erren_i2).replicate(4))
    asi_wrt_err_stat <= (asi_thr_i2 & (ifq_erb_asiwr_i2 & ifq_erb_asi_errstat_i2).replicate(4))
    asi_wrt_err_addr <= (asi_thr_i2 & (ifq_erb_asiwr_i2 & ifq_erb_asi_erraddr_i2).replicate(4))
    erc_erd_ld_imask <= (ifq_erb_asiwr_i2 & ifq_erb_asi_imask_i2)
    meu_wrt_data <= ifq_erb_asidata_i2[31]
    mec_wrt_data <= ifq_erb_asidata_i2[30]
    priv_wrt_data <= ifq_erb_asidata_i2[29]
    imdu_wrt_data <= ifq_erb_asidata_i2[25]
    imt_wrt_data <= ifq_erb_asidata_i2[24]
    dmdu_wrt_data <= ifq_erb_asidata_i2[23]
    dmt_wrt_data <= ifq_erb_asidata_i2[22]
    idc_wrt_data <= ifq_erb_asidata_i2[21]
    itc_wrt_data <= ifq_erb_asidata_i2[20]
    ddc_wrt_data <= ifq_erb_asidata_i2[19]
    dtc_wrt_data <= ifq_erb_asidata_i2[18]
    irc_wrt_data <= ifq_erb_asidata_i2[17]
    iru_wrt_data <= ifq_erb_asidata_i2[16]
    frc_wrt_data <= ifq_erb_asidata_i2[15]
    fru_wrt_data <= ifq_erb_asidata_i2[14]
    ldau_wrt_data <= ifq_erb_asidata_i2[13]
    ncu_wrt_data <= ifq_erb_asidata_i2[12]
    dmsu_wrt_data <= ifq_erb_asidata_i2[11]
    mau_wrt_data <= ifq_erb_asidata_i2[9]
    nceen_wrt_data <= ifq_erb_asidata_i2[1]
    ceen_wrt_data <= ifq_erb_asidata_i2[0]
    rstff_si <= lit(0, width: 1)
    tidd_reg_si <= lit(0, width: 2)
    thre_reg_si <= lit(0, width: 4)
    thrm_reg_si <= lit(0, width: 4)
    thrw_reg_si <= lit(0, width: 4)
    lspipe_reg_din <= cat(
      lsu_ifu_dtlb_data_su, lsu_ifu_dtlb_data_ue, lsu_ifu_dtlb_tag_ue, lsu_ifu_dcache_data_perror,
      lsu_ifu_dcache_tag_perror, lsu_ifu_l2_unc_error, lsu_ifu_l2_corr_error, lsu_ifu_io_error,
      lsu_ifu_error_tid
    )
    lsu_error_tid <= lspipe_reg_q[1..0]
    lsu_io_error <= lspipe_reg_q[2]
    lsu_l2_corr_error <= lspipe_reg_q[3]
    lsu_l2_unc_error <= lspipe_reg_q[4]
    lsu_dcache_tag_perror <= lspipe_reg_q[5]
    lsu_dcache_data_perror <= lspipe_reg_q[6]
    lsu_dtlb_tag_ue <= lspipe_reg_q[7]
    lsu_dtlb_data_ue <= lspipe_reg_q[8]
    lsu_dtlb_data_su <= lspipe_reg_q[9]
    lspipe_reg_si <= lit(0, width: 10)
    lsu_priv_reg_si <= lit(0, width: 4)
    sptid_reg_si <= lit(0, width: 2)
    spe1_reg_din <= cat(spu_ifu_unc_err_w1, spu_ifu_mamem_err_w1)
    spu_mamem_err_w2 <= spe1_reg_q[0]
    spu_unc_err_w2 <= spe1_reg_q[1]
    spe1_reg_si <= lit(0, width: 2)
    ifqthr_reg_si <= lit(0, width: 2)
    itfete_ff_si <= lit(0, width: 1)
    itume_ff_si <= lit(0, width: 1)
    feterr_ff_si <= lit(0, width: 1)
    vld_reg_si <= lit(0, width: 4)
    itagerr_ff_si <= lit(0, width: 1)
    itdate_ff_si <= lit(0, width: 1)
    ittage_ff_si <= lit(0, width: 1)
    irfu_ff_si <= lit(0, width: 1)
    irfc_ff_si <= lit(0, width: 1)
    ffu_err_reg_din <= cat(ffu_ifu_ecc_ce_w2, ffu_ifu_ecc_ue_w2)
    ffu_ue_w3 <= ffu_err_reg_q[0]
    ffu_ce_w3 <= ffu_err_reg_q[1]
    ffu_err_reg_si <= lit(0, width: 2)
    ffu_tid_w3 <= fptid_reg_q
    fptid_reg_si <= lit(0, width: 2)
    errvec_reg_din <= cat(
      imt_nxt, imdu_nxt, idc_nxt, itc_nxt, iru_nxt, irc_nxt, fru_nxt, frc_nxt, dmt_nxt, dmdu_nxt,
      dmsu_nxt, ddc_nxt, dtc_nxt, ldau_nxt, ncu_nxt, mau_nxt
    )
    mau <= errvec_reg_q[3..0]
    ncu <= errvec_reg_q[7..4]
    ldau <= errvec_reg_q[11..8]
    dtc <= errvec_reg_q[15..12]
    ddc <= errvec_reg_q[19..16]
    dmsu <= errvec_reg_q[23..20]
    dmdu <= errvec_reg_q[27..24]
    dmt <= errvec_reg_q[31..28]
    frc <= errvec_reg_q[35..32]
    fru <= errvec_reg_q[39..36]
    irc <= errvec_reg_q[43..40]
    iru <= errvec_reg_q[47..44]
    itc <= errvec_reg_q[51..48]
    idc <= errvec_reg_q[55..52]
    imdu <= errvec_reg_q[59..56]
    imt <= errvec_reg_q[63..60]
    errvec_reg_si <= lit(0, width: 64)
    elyerr_reg_din <= cat(
      early_idc_nxt, early_itc_nxt, early_imdu_nxt, early_ldau_nxt, early_ncu_nxt, early_l2ce_nxt
    )
    early_l2ce <= elyerr_reg_q[3..0]
    early_ncu <= elyerr_reg_q[7..4]
    early_ldau <= elyerr_reg_q[11..8]
    early_imdu <= elyerr_reg_q[15..12]
    early_itc <= elyerr_reg_q[19..16]
    early_idc <= elyerr_reg_q[23..20]
    elyerr_reg_si <= lit(0, width: 24)
    me_reg_din <= cat(meu_nxt, mec_nxt, priv_nxt)
    priv <= me_reg_q[3..0]
    mec <= me_reg_q[7..4]
    meu <= me_reg_q[11..8]
    me_reg_si <= lit(0, width: 12)
    elyme_reg_din <= cat(early_meu_nxt, early_mec_nxt, early_priv_nxt)
    early_priv <= elyme_reg_q[3..0]
    early_mec <= elyme_reg_q[7..4]
    early_meu <= elyme_reg_q[11..8]
    elyme_reg_si <= lit(0, width: 12)
    clre_ff_si <= lit(0, width: 1)
    clrm_ff_si <= lit(0, width: 1)
    clrw_ff_si <= lit(0, width: 1)
    clree_reg_si <= lit(0, width: 4)
    err_stat_asi_sel0 <= asi_thr_s_0_0
    err_stat_asi_sel1 <= asi_thr_s_1_1
    err_stat_asi_sel2 <= asi_thr_s_2_2
    err_stat_asi_sel3 <= asi_thr_s_3_3
    err_en_reg_din <= cat(nceen_nxt, ceen_nxt)
    ceen <= err_en_reg_q[3..0]
    nceen <= err_en_reg_q[7..4]
    err_en_reg_si <= lit(0, width: 8)
    nce_ff_si <= lit(0, width: 1)
    ceint_reg_si <= lit(0, width: 4)
    ueint_reg_si <= lit(0, width: 4)
    err_en_asi_in0 <= cat(nceen[0], ceen[0])
    err_en_asi_in1 <= cat(nceen[1], ceen[1])
    err_en_asi_in2 <= cat(nceen[2], ceen[2])
    err_en_asi_in3 <= cat(nceen[3], ceen[3])
    err_en_asi_sel0 <= asi_thr_s_0_0
    err_en_asi_sel1 <= asi_thr_s_1_1
    err_en_asi_sel2 <= asi_thr_s_2_2
    err_en_asi_sel3 <= asi_thr_s_3_3
    errinj_reg_din <= cat(errinj_ctl_nxt, errinj_vec_nxt, ecc_mask_nxt)
    ecc_mask <= errinj_reg_q[7..0]
    errinj_vec <= errinj_reg_q[13..8]
    errinj_ctl <= errinj_reg_q[15..14]
    errinj_reg_si <= lit(0, width: 16)
    asiways_reg_si <= lit(0, width: 2)
    asi_tids_reg_si <= lit(0, width: 2)
    asi_tidw2_reg_si <= lit(0, width: 2)
    asi_en_ff_si <= lit(0, width: 1)
    asi_stat_ff_si <= lit(0, width: 1)
    asi_addr_ff_si <= lit(0, width: 1)
    asi_inj_ff_si <= lit(0, width: 1)
    asi_im_ff_si <= lit(0, width: 1)
    asi_ens_ff_si <= lit(0, width: 1)
    asi_stats_ff_si <= lit(0, width: 1)
    asi_addrs_ff_si <= lit(0, width: 1)
    asi_injs_ff_si <= lit(0, width: 1)
    asi_ims_ff_si <= lit(0, width: 1)
    asi_rdf_ff_si <= lit(0, width: 1)
    asi_rds_ff_si <= lit(0, width: 1)
    fwd_rdf_ff_si <= lit(0, width: 1)
    fwd_rds_ff_si <= lit(0, width: 1)
    fwd_rdd_ff_si <= lit(0, width: 1)
    ic_rdts_ff_si <= lit(0, width: 1)
    ic_rdds_ff_si <= lit(0, width: 1)
    asirdd_ff_si <= lit(0, width: 1)
    s0_in <= ifq_erb_asidata_i2[8]
    s1_in <= ifq_erb_asidata_i2[10]
    thr_d_0_0 <= ((~tid_d[1]) & (~tid_d[0]))
    thr_d_1_1 <= ((~tid_d[1]) & tid_d[0])
    thr_d_2_2 <= (tid_d[1] & (~tid_d[0]))
    thr_d_3_3 <= (tid_d[1] & tid_d[0])
    thr_d <= cat(thr_d_3_3, thr_d_2_2, thr_d_1_1, thr_d_0_0)
    thr_lsu_err_0_0 <= ((~lsu_error_tid[1]) & (~lsu_error_tid[0]))
    thr_lsu_err_1_1 <= ((~lsu_error_tid[1]) & lsu_error_tid[0])
    thr_lsu_err_2_2 <= (lsu_error_tid[1] & (~lsu_error_tid[0]))
    thr_lsu_err_3_3 <= (lsu_error_tid[1] & lsu_error_tid[0])
    thr_lsu_err <= cat(thr_lsu_err_3_3, thr_lsu_err_2_2, thr_lsu_err_1_1, thr_lsu_err_0_0)
    thr_spu_err_0_0 <= ((~spu_tid_w2[1]) & (~spu_tid_w2[0]))
    thr_spu_err_1_1 <= ((~spu_tid_w2[1]) & spu_tid_w2[0])
    thr_spu_err_2_2 <= (spu_tid_w2[1] & (~spu_tid_w2[0]))
    thr_spu_err_3_3 <= (spu_tid_w2[1] & spu_tid_w2[0])
    thr_spu_err <= cat(thr_spu_err_3_3, thr_spu_err_2_2, thr_spu_err_1_1, thr_spu_err_0_0)
    thr_l2ie_0_0 <= ((~l2ierr_tid[1]) & (~l2ierr_tid[0]))
    thr_l2ie_1_1 <= ((~l2ierr_tid[1]) & l2ierr_tid[0])
    thr_l2ie_2_2 <= (l2ierr_tid[1] & (~l2ierr_tid[0]))
    thr_l2ie_3_3 <= (l2ierr_tid[1] & l2ierr_tid[0])
    thr_l2ie <= cat(thr_l2ie_3_3, thr_l2ie_2_2, thr_l2ie_1_1, thr_l2ie_0_0)
    ffu_thr_w3_0_0 <= ((~ffu_tid_w3[1]) & (~ffu_tid_w3[0]))
    ffu_thr_w3_1_1 <= ((~ffu_tid_w3[1]) & ffu_tid_w3[0])
    ffu_thr_w3_2_2 <= (ffu_tid_w3[1] & (~ffu_tid_w3[0]))
    ffu_thr_w3_3_3 <= (ffu_tid_w3[1] & ffu_tid_w3[0])
    ffu_thr_w3 <= cat(ffu_thr_w3_3_3, ffu_thr_w3_2_2, ffu_thr_w3_1_1, ffu_thr_w3_0_0)
    dec_asiway_s1_0_0 <= ((~asi_way_s1[1]) & (~asi_way_s1[0]))
    dec_asiway_s1_1_1 <= ((~asi_way_s1[1]) & asi_way_s1[0])
    dec_asiway_s1_2_2 <= (asi_way_s1[1] & (~asi_way_s1[0]))
    dec_asiway_s1_3_3 <= (asi_way_s1[1] & asi_way_s1[0])
    dec_asiway_s1 <= cat(dec_asiway_s1_3_3, dec_asiway_s1_2_2, dec_asiway_s1_1_1, dec_asiway_s1_0_0)
    asi_thr_i2_0_0 <= ((~ifq_fcl_asi_tid_bf[1]) & (~ifq_fcl_asi_tid_bf[0]))
    asi_thr_i2_1_1 <= ((~ifq_fcl_asi_tid_bf[1]) & ifq_fcl_asi_tid_bf[0])
    asi_thr_i2_2_2 <= (ifq_fcl_asi_tid_bf[1] & (~ifq_fcl_asi_tid_bf[0]))
    asi_thr_i2_3_3 <= (ifq_fcl_asi_tid_bf[1] & ifq_fcl_asi_tid_bf[0])
    asi_thr_i2 <= cat(asi_thr_i2_3_3, asi_thr_i2_2_2, asi_thr_i2_1_1, asi_thr_i2_0_0)
    asi_thr_s_0_0 <= ((~asi_tid_s1[1]) & (~asi_tid_s1[0]))
    asi_thr_s_1_1 <= ((~asi_tid_s1[1]) & asi_tid_s1[0])
    asi_thr_s_2_2 <= (asi_tid_s1[1] & (~asi_tid_s1[0]))
    asi_thr_s_3_3 <= (asi_tid_s1[1] & asi_tid_s1[0])
    asi_thr_s <= cat(asi_thr_s_3_3, asi_thr_s_2_2, asi_thr_s_1_1, asi_thr_s_0_0)
    asi_thr_w2_0_0 <= ((~asi_tid_w2[1]) & (~asi_tid_w2[0]))
    asi_thr_w2_1_1 <= ((~asi_tid_w2[1]) & asi_tid_w2[0])
    asi_thr_w2_2_2 <= (asi_tid_w2[1] & (~asi_tid_w2[0]))
    asi_thr_w2_3_3 <= (asi_tid_w2[1] & asi_tid_w2[0])
    asi_thr_w2 <= cat(asi_thr_w2_3_3, asi_thr_w2_2_2, asi_thr_w2_1_1, asi_thr_w2_0_0)
    so <= lit(0, width: 1)
  end
end
