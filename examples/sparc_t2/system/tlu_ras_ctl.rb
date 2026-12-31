# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: tlu_ras_ctl.v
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

# design/sys/iop/spc/tlu/rtl/tlu_ras_ctl.v:35 (fixed configuration)
class TluRasCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_ras_ctl"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :spc_aclk_wmr
  input :wmr_scan_in
  input :lsu_tlu_pmen
  input :ftu_excp_way_d, width: 3
  input :ftu_excp_tid_d, width: 3
  input :ftu_excp_way_valid_d
  input :dec_exc0_m, width: 5
  input :dec_exc1_m, width: 5
  input :dec_icache_perr_m, width: 2
  input :dec_tid0_m, width: 2
  input :dec_tid1_m, width: 2
  input :dec_inst_valid_m, width: 2
  input :dec_fgu_inst_m, width: 2
  input :dec_lsu_inst_m, width: 2
  input :dec_flush_b, width: 2
  input :fls_irf_cecc_b, width: 2
  input :fls_irf_uecc_b, width: 2
  input :fls_kill_irf_ecc_w, width: 2
  input :exu0_ecc_addr_m, width: 5
  input :exu1_ecc_addr_m, width: 5
  input :exu0_ecc_check_m, width: 8
  input :exu1_ecc_check_m, width: 8
  input :fls_f_cecc_w
  input :fls_f_uecc_w
  input :fgu_ecc_addr_fx2, width: 6
  input :fgu_ecc_check_fx2, width: 14
  input :fgu_pdist_beat2_fx1
  input :lsu_tlu_twocycle_m
  input :lsu_block_store_b, width: 8
  input :fls_load_dsfar, width: 8
  input :fls_ipe_dme_request, width: 2
  input :lsu_dttp_err_b
  input :lsu_dtdp_err_b
  input :lsu_dtmh_err_b
  input :lsu_dcmh_err_g
  input :lsu_dcvp_err_g
  input :lsu_dctp_err_g
  input :lsu_dcdp_err_g
  input :lsu_dcl2c_err_g
  input :lsu_dcl2u_err_g
  input :lsu_dcl2nd_err_g
  input :lsu_dcsoc_err_g
  input :lsu_dcerr_tid_g, width: 3
  input :lsu_dcerr_sfar_g, width: 9
  input :lsu_sbdlc_err_g
  input :lsu_sbdlu_err_g
  input :lsu_sbdpc_err_g
  input :lsu_sbdpu_err_g
  input :lsu_sbapp_err_g
  input :lsu_sbdiou_err_g
  input :lsu_stberr_tid_g, width: 3
  input :lsu_stberr_index_g, width: 3
  input :lsu_stberr_priv_g, width: 2
  input :lsu_stb_flush_g
  input :cel_tccp
  input :cel_tcup
  input :cel_syndrome, width: 8
  input :tlu_tca_tid, width: 3
  input :tlu_tca_index, width: 2
  input :tlu_tsac, width: 8
  input :tlu_tsau, width: 8
  input :asi_tsac
  input :asi_tsau
  input :asi_tsacu_tid, width: 3
  input :tlu_tccd, width: 8
  input :tlu_tcud, width: 8
  input :tlu_tca_index_0, width: 2
  input :tlu_tca_index_1, width: 2
  input :tsd_pc_0_w, width: 6
  input :tsd_pc_1_w, width: 6
  input :fls_flush, width: 8
  input :fls_disrupting_flush_w, width: 2
  input :trl_gl0, width: 2
  input :trl_gl1, width: 2
  input :trl_gl2, width: 2
  input :trl_gl3, width: 2
  input :trl_gl4, width: 2
  input :trl_gl5, width: 2
  input :trl_gl6, width: 2
  input :trl_gl7, width: 2
  input :mmu_asi_cecc
  input :mmu_asi_uecc
  input :mmu_asi_index, width: 11
  input :mmu_asi_mra_not_sca
  input :mmu_i_l2cerr, width: 8
  input :mmu_d_l2cerr, width: 8
  input :mmu_i_eccerr, width: 8
  input :mmu_d_eccerr, width: 8
  input :mmu_thr0_err_type, width: 3
  input :mmu_thr1_err_type, width: 3
  input :mmu_thr2_err_type, width: 3
  input :mmu_thr3_err_type, width: 3
  input :mmu_thr4_err_type, width: 3
  input :mmu_thr5_err_type, width: 3
  input :mmu_thr6_err_type, width: 3
  input :mmu_thr7_err_type, width: 3
  input :mmu_thr0_err_index, width: 3
  input :mmu_thr1_err_index, width: 3
  input :mmu_thr2_err_index, width: 3
  input :mmu_thr3_err_index, width: 3
  input :mmu_thr4_err_index, width: 3
  input :mmu_thr5_err_index, width: 3
  input :mmu_thr6_err_index, width: 3
  input :mmu_thr7_err_index, width: 3
  input :spu_tlu_mamu_err_req_v
  input :spu_tlu_mamu_err_req, width: 11
  input :spu_tlu_ma_int_req, width: 3
  input :spu_tlu_cwq_int_req, width: 3
  input :spu_tlu_l2_error, width: 6
  input :cxi_l2_soc_sre
  input :cxi_l2_soc_err_type, width: 2
  input :cxi_l2_soc_tid, width: 3
  input :cxi_l2_err
  input :cxi_soc_err
  input :asi_rd_isfsr
  input :asi_rd_dsfsr
  input :asi_rd_dsfar
  input :asi_rd_desr
  input :asi_rd_fesr
  input :asi_rd_tid, width: 3
  input :asi_wr_isfsr, width: 8
  input :asi_wr_dsfsr, width: 8
  input :asi_wr_data, width: 4
  input :dfd_desr_f, width: 8
  input :dfd_desr_s, width: 8
  input :dfd_fesr_f, width: 8
  input :dfd_fesr_priv_0, width: 2
  input :dfd_fesr_priv_1, width: 2
  input :dfd_fesr_priv_2, width: 2
  input :dfd_fesr_priv_3, width: 2
  input :dfd_fesr_priv_4, width: 2
  input :dfd_fesr_priv_5, width: 2
  input :dfd_fesr_priv_6, width: 2
  input :dfd_fesr_priv_7, width: 2
  output :wmr_scan_out
  output :scan_out
  output :ras_asi_data, width: 4
  output :ras_dsfar_0, width: 20
  output :ras_dsfar_1, width: 20
  output :ras_dsfar_2, width: 20
  output :ras_dsfar_3, width: 20
  output :ras_dsfar_4, width: 20
  output :ras_dsfar_5, width: 20
  output :ras_dsfar_6, width: 20
  output :ras_dsfar_7, width: 20
  output :ras_dsfar_sel_lsu_va, width: 8
  output :ras_dsfar_sel_ras, width: 8
  output :ras_dsfar_sel_tsa, width: 8
  output :ras_rd_dsfar, width: 8
  output :ras_desr_et_0, width: 6
  output :ras_desr_et_1, width: 6
  output :ras_desr_et_2, width: 6
  output :ras_desr_et_3, width: 6
  output :ras_desr_et_4, width: 6
  output :ras_desr_et_5, width: 6
  output :ras_desr_et_6, width: 6
  output :ras_desr_et_7, width: 6
  output :ras_desr_ea_0, width: 11
  output :ras_desr_ea_1, width: 11
  output :ras_desr_ea_2, width: 11
  output :ras_desr_ea_3, width: 11
  output :ras_desr_ea_4, width: 11
  output :ras_desr_ea_5, width: 11
  output :ras_desr_ea_6, width: 11
  output :ras_desr_ea_7, width: 11
  output :ras_desr_me_0
  output :ras_desr_me_1
  output :ras_desr_me_2
  output :ras_desr_me_3
  output :ras_desr_me_4
  output :ras_desr_me_5
  output :ras_desr_me_6
  output :ras_desr_me_7
  output :ras_desr_en, width: 8
  output :ras_write_desr_1st, width: 8
  output :ras_write_desr_2nd, width: 8
  output :ras_rd_desr, width: 8
  output :ras_fesr_et_0, width: 2
  output :ras_fesr_et_1, width: 2
  output :ras_fesr_et_2, width: 2
  output :ras_fesr_et_3, width: 2
  output :ras_fesr_et_4, width: 2
  output :ras_fesr_et_5, width: 2
  output :ras_fesr_et_6, width: 2
  output :ras_fesr_et_7, width: 2
  output :ras_fesr_ea_0, width: 5
  output :ras_fesr_ea_1, width: 5
  output :ras_fesr_ea_2, width: 5
  output :ras_fesr_ea_3, width: 5
  output :ras_fesr_ea_4, width: 5
  output :ras_fesr_ea_5, width: 5
  output :ras_fesr_ea_6, width: 5
  output :ras_fesr_ea_7, width: 5
  output :ras_fesr_en, width: 8
  output :ras_write_fesr, width: 8
  output :ras_fesr_priv, width: 2
  output :ras_update_priv, width: 8
  output :ras_rd_fesr, width: 8
  output :ras_precise_error, width: 8
  output :ras_disrupting_error, width: 8
  output :ras_deferred_error, width: 8

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :l1clk
  wire :l1en_any_b2w
  wire :inst_valid_b, width: 2
  wire :w_en
  wire :w1_en
  wire :l1clk_pm1
  wire :l1en_pm2
  wire :excp_way_valid
  wire :l1clk_pm2
  wire :twocycle_inst_m, width: 2
  wire :twocycle_inst_b_lat_scanin
  wire :twocycle_inst_b_lat_scanout
  wire :ptwocycle_inst_b, width: 2
  wire :twocycle_inst_b, width: 2
  wire :fgu_inst_b, width: 2
  wire :inst_valid_m, width: 2
  wire :inst_valid_b_lat_scanin
  wire :inst_valid_b_lat_scanout
  wire :w_en_in
  wire :w_en_lat_scanin
  wire :w_en_lat_scanout
  wire :w1_en_lat_scanin
  wire :w1_en_lat_scanout
  wire :flush_b, width: 2
  wire :tid_dec_b, width: 8
  wire :inst_valid_w_in, width: 2
  wire :inst_valid_w_lat_scanin
  wire :inst_valid_w_lat_scanout
  wire :pre_inst_valid_w, width: 2
  wire :block_store_w_in, width: 8
  wire :block_store_w_lat_scanin
  wire :block_store_w_lat_scanout
  wire :pblock_store_w, width: 8
  wire :block_store_w, width: 8
  wire :seen_bsee
  wire :inst_valid_w, width: 2
  wire :tid1_m, width: 2
  wire :tid1_b, width: 2
  wire :tid1_b_lat_scanin
  wire :tid1_b_lat_scanout
  wire :tid0_m, width: 2
  wire :tid0_b, width: 2
  wire :tid0_b_lat_scanin
  wire :tid0_b_lat_scanout
  wire :tid1_w_lat_scanin
  wire :tid1_w_lat_scanout
  wire :tid1_w, width: 2
  wire :tid0_w_lat_scanin
  wire :tid0_w_lat_scanout
  wire :tid0_w, width: 2
  wire :tid_dec_w, width: 8
  wire :fgu_inst_m, width: 2
  wire :fgu_inst_b_lat_scanin
  wire :fgu_inst_b_lat_scanout
  wire :fgu_inst_w_lat_scanin
  wire :fgu_inst_w_lat_scanout
  wire :pfgu_inst_w, width: 2
  wire :fgu_inst_w, width: 2
  wire :lsu_inst_m, width: 2
  wire :lsu_inst_b_lat_scanin
  wire :lsu_inst_b_lat_scanout
  wire :lsu_inst_b, width: 2
  wire :ittp_m, width: 2
  wire :ittm_m, width: 2
  wire :itdp_m, width: 2
  wire :icl2u_m, width: 2
  wire :icl2nd_m, width: 2
  wire :i_isfsr1_m, width: 3
  wire :i_isfsr0_m, width: 3
  wire :i_isfsr1_b_lat_scanin
  wire :i_isfsr1_b_lat_scanout
  wire :i_isfsr1_b, width: 3
  wire :i_isfsr0_b_lat_scanin
  wire :i_isfsr0_b_lat_scanout
  wire :i_isfsr0_b, width: 3
  wire :icvp_m, width: 2
  wire :ictp_m, width: 2
  wire :ictm_m, width: 2
  wire :icl2c_m, width: 2
  wire :icdp_m, width: 2
  wire :i_desr1_m, width: 4
  wire :i_desr0_m, width: 4
  wire :i_desr1_b_lat_scanin
  wire :i_desr1_b_lat_scanout
  wire :i_desr1_b, width: 4
  wire :i_desr0_b_lat_scanin
  wire :i_desr0_b_lat_scanout
  wire :i_desr0_b, width: 4
  wire :irf0_ecc_addr_b_lat_scanin
  wire :irf0_ecc_addr_b_lat_scanout
  wire :irf0_ecc_addr_b, width: 5
  wire :irf1_ecc_addr_b_lat_scanin
  wire :irf1_ecc_addr_b_lat_scanout
  wire :irf1_ecc_addr_b, width: 5
  wire :irf0_ecc_check_b_lat_scanin
  wire :irf0_ecc_check_b_lat_scanout
  wire :irf0_ecc_check_b, width: 8
  wire :irf1_ecc_check_b_lat_scanin
  wire :irf1_ecc_check_b_lat_scanout
  wire :irf1_ecc_check_b, width: 8
  wire :i_isfsr1_w_lat_scanin
  wire :i_isfsr1_w_lat_scanout
  wire :i_isfsr1_w, width: 3
  wire :i_isfsr0_w_lat_scanin
  wire :i_isfsr0_w_lat_scanout
  wire :i_isfsr0_w, width: 3
  wire :i_desr1_w_lat_scanin
  wire :i_desr1_w_lat_scanout
  wire :i_desr1_w, width: 4
  wire :i_desr0_w_lat_scanin
  wire :i_desr0_w_lat_scanout
  wire :i_desr0_w, width: 4
  wire :irfu_b, width: 2
  wire :irfc_b, width: 2
  wire :dtmh_b, width: 2
  wire :dttp_b, width: 2
  wire :dtdp_b, width: 2
  wire :irfu_w_lat_scanin
  wire :irfu_w_lat_scanout
  wire :pirfu_w, width: 2
  wire :irfu_w, width: 2
  wire :irfc_w_lat_scanin
  wire :irfc_w_lat_scanout
  wire :pirfc_w, width: 2
  wire :irfc_w, width: 2
  wire :pfrfu_w, width: 2
  wire :pfrfc_w, width: 2
  wire :frfu_w, width: 2
  wire :frfc_w, width: 2
  wire :seen_bsee_in
  wire :seen_bsee_lat_scanin
  wire :seen_bsee_lat_scanout
  wire :dttp_w_lat_scanin
  wire :dttp_w_lat_scanout
  wire :pdttp_w, width: 2
  wire :dttp_w, width: 2
  wire :dtmh_w_lat_scanin
  wire :dtmh_w_lat_scanout
  wire :pdtmh_w, width: 2
  wire :dtmh_w, width: 2
  wire :dtdp_w_lat_scanin
  wire :dtdp_w_lat_scanout
  wire :pdtdp_w, width: 2
  wire :dtdp_w, width: 2
  wire :irf0_ecc_addr_w_lat_scanin
  wire :irf0_ecc_addr_w_lat_scanout
  wire :irf0_ecc_addr_w, width: 5
  wire :irf1_ecc_addr_w_lat_scanin
  wire :irf1_ecc_addr_w_lat_scanout
  wire :irf1_ecc_addr_w, width: 5
  wire :irf0_ecc_check_w_lat_scanin
  wire :irf0_ecc_check_w_lat_scanout
  wire :irf0_ecc_check_w, width: 8
  wire :irf1_ecc_check_w_lat_scanin
  wire :irf1_ecc_check_w_lat_scanout
  wire :irf1_ecc_check_w, width: 8
  wire :frf_ecc_addr_w_lat_scanin
  wire :frf_ecc_addr_w_lat_scanout
  wire :frf_ecc_addr_w, width: 6
  wire :frf_ecc_check_w_lat_scanin
  wire :frf_ecc_check_w_lat_scanout
  wire :frf_ecc_check_w, width: 14
  wire :pipe_isfsr_7, width: 3
  wire :pipe_isfsr_6, width: 3
  wire :pipe_isfsr_5, width: 3
  wire :pipe_isfsr_4, width: 3
  wire :pipe_isfsr_3, width: 3
  wire :pipe_isfsr_2, width: 3
  wire :pipe_isfsr_1, width: 3
  wire :pipe_isfsr_0, width: 3
  wire :pipe_dsfsr1_w, width: 3
  wire :pipe_dsfsr0_w, width: 3
  wire :gl1_w, width: 2
  wire :gl0_w, width: 2
  wire :pipe_dsfar1_w, width: 20
  wire :pipe_dsfar0_w, width: 20
  wire :ecc_w, width: 2
  wire :ecc_w1_lat_scanin
  wire :ecc_w1_lat_scanout
  wire :ecc_w1, width: 2
  wire :tid1_w1_in, width: 2
  wire :tid1_w1_lat_scanin
  wire :tid1_w1_lat_scanout
  wire :tid1_w1, width: 2
  wire :tid0_w1_in, width: 2
  wire :tid0_w1_lat_scanin
  wire :tid0_w1_lat_scanout
  wire :tid0_w1, width: 2
  wire :pipe_dsfsr1_lat_scanin
  wire :pipe_dsfsr1_lat_scanout
  wire :pipe_dsfsr1, width: 3
  wire :pipe_dsfsr0_lat_scanin
  wire :pipe_dsfsr0_lat_scanout
  wire :pipe_dsfsr0, width: 3
  wire :pipe_dsfar1_lat_scanin
  wire :pipe_dsfar1_lat_scanout
  wire :pipe_dsfar1, width: 20
  wire :pipe_dsfar0_lat_scanin
  wire :pipe_dsfar0_lat_scanout
  wire :pipe_dsfar0, width: 20
  wire :tid_dec_w1, width: 8
  wire :pipe_dsfsr_7, width: 3
  wire :pipe_dsfsr_6, width: 3
  wire :pipe_dsfsr_5, width: 3
  wire :pipe_dsfsr_4, width: 3
  wire :pipe_dsfsr_3, width: 3
  wire :pipe_dsfsr_2, width: 3
  wire :pipe_dsfsr_1, width: 3
  wire :pipe_dsfsr_0, width: 3
  wire :pipe_dsfar_7, width: 20
  wire :pipe_dsfar_6, width: 20
  wire :pipe_dsfar_5, width: 20
  wire :pipe_dsfar_4, width: 20
  wire :pipe_dsfar_3, width: 20
  wire :pipe_dsfar_2, width: 20
  wire :pipe_dsfar_1, width: 20
  wire :pipe_dsfar_0, width: 20
  wire :dsfar_sel_lsu_va_for_error, width: 8
  wire :load_dsfar_lat_scanin
  wire :load_dsfar_lat_scanout
  wire :load_dsfar, width: 8
  wire :i_desr1_w1_in, width: 4
  wire :i_desr0_w1_in, width: 4
  wire :i_desr1_w1_lat_scanin
  wire :i_desr1_w1_lat_scanout
  wire :i_desr1_w1, width: 4
  wire :i_desr0_w1_lat_scanin
  wire :i_desr0_w1_lat_scanout
  wire :i_desr0_w1, width: 4
  wire :pipe_desr_et_7, width: 6
  wire :pipe_desr_et_6, width: 6
  wire :pipe_desr_et_5, width: 6
  wire :pipe_desr_et_4, width: 6
  wire :pipe_desr_et_3, width: 6
  wire :pipe_desr_et_2, width: 6
  wire :pipe_desr_et_1, width: 6
  wire :pipe_desr_et_0, width: 6
  wire :excp_way_lat_scanin
  wire :excp_way_lat_scanout
  wire :excp_tid, width: 3
  wire :excp_way, width: 3
  wire :sel_ftu_excp_way, width: 8
  wire :ic_way7_in, width: 3
  wire :ic_way7, width: 3
  wire :ic_way6_in, width: 3
  wire :ic_way6, width: 3
  wire :ic_way5_in, width: 3
  wire :ic_way5, width: 3
  wire :ic_way4_in, width: 3
  wire :ic_way4, width: 3
  wire :ic_way3_in, width: 3
  wire :ic_way3, width: 3
  wire :ic_way2_in, width: 3
  wire :ic_way2, width: 3
  wire :ic_way1_in, width: 3
  wire :ic_way1, width: 3
  wire :ic_way0_in, width: 3
  wire :ic_way0, width: 3
  wire :ic_way7_lat_scanin
  wire :ic_way7_lat_scanout
  wire :ic_way6_lat_scanin
  wire :ic_way6_lat_scanout
  wire :ic_way5_lat_scanin
  wire :ic_way5_lat_scanout
  wire :ic_way4_lat_scanin
  wire :ic_way4_lat_scanout
  wire :ic_way3_lat_scanin
  wire :ic_way3_lat_scanout
  wire :ic_way2_lat_scanin
  wire :ic_way2_lat_scanout
  wire :ic_way1_lat_scanin
  wire :ic_way1_lat_scanout
  wire :ic_way0_lat_scanin
  wire :ic_way0_lat_scanout
  wire :pc_1_w1_lat_scanin
  wire :pc_1_w1_lat_scanout
  wire :pc_1_w1, width: 6
  wire :pc_0_w1_lat_scanin
  wire :pc_0_w1_lat_scanout
  wire :pc_0_w1, width: 6
  wire :pipe_desr_ea_7, width: 9
  wire :pipe_desr_ea_6, width: 9
  wire :pipe_desr_ea_5, width: 9
  wire :pipe_desr_ea_4, width: 9
  wire :pipe_desr_ea_3, width: 9
  wire :pipe_desr_ea_2, width: 9
  wire :pipe_desr_ea_1, width: 9
  wire :pipe_desr_ea_0, width: 9
  wire :itmu_7
  wire :itmu_6
  wire :itmu_5
  wire :itmu_4
  wire :itmu_3
  wire :itmu_2
  wire :itmu_1
  wire :itmu_0
  wire :itl2u_7
  wire :itl2u_6
  wire :itl2u_5
  wire :itl2u_4
  wire :itl2u_3
  wire :itl2u_2
  wire :itl2u_1
  wire :itl2u_0
  wire :itl2nd_7
  wire :itl2nd_6
  wire :itl2nd_5
  wire :itl2nd_4
  wire :itl2nd_3
  wire :itl2nd_2
  wire :itl2nd_1
  wire :itl2nd_0
  wire :m_isfsr_7, width: 3
  wire :m_isfsr_6, width: 3
  wire :m_isfsr_5, width: 3
  wire :m_isfsr_4, width: 3
  wire :m_isfsr_3, width: 3
  wire :m_isfsr_2, width: 3
  wire :m_isfsr_1, width: 3
  wire :m_isfsr_0, width: 3
  wire :dtmu_7
  wire :dtmu_6
  wire :dtmu_5
  wire :dtmu_4
  wire :dtmu_3
  wire :dtmu_2
  wire :dtmu_1
  wire :dtmu_0
  wire :dtl2u_7
  wire :dtl2u_6
  wire :dtl2u_5
  wire :dtl2u_4
  wire :dtl2u_3
  wire :dtl2u_2
  wire :dtl2u_1
  wire :dtl2u_0
  wire :dtl2nd_7
  wire :dtl2nd_6
  wire :dtl2nd_5
  wire :dtl2nd_4
  wire :dtl2nd_3
  wire :dtl2nd_2
  wire :dtl2nd_1
  wire :dtl2nd_0
  wire :m_dsfsr_7, width: 3
  wire :m_dsfsr_6, width: 3
  wire :m_dsfsr_5, width: 3
  wire :m_dsfsr_4, width: 3
  wire :m_dsfsr_3, width: 3
  wire :m_dsfsr_2, width: 3
  wire :m_dsfsr_1, width: 3
  wire :m_dsfsr_0, width: 3
  wire :m_dsfar_7, width: 3
  wire :m_dsfar_6, width: 3
  wire :m_dsfar_5, width: 3
  wire :m_dsfar_4, width: 3
  wire :m_dsfar_3, width: 3
  wire :m_dsfar_2, width: 3
  wire :m_dsfar_1, width: 3
  wire :m_dsfar_0, width: 3
  wire :it2lc_lat_scanin
  wire :it2lc_lat_scanout
  wire :m_i_l2cerr, width: 8
  wire :dt2lc_lat_scanin
  wire :dt2lc_lat_scanout
  wire :m_d_l2cerr, width: 8
  wire :itl2c_7
  wire :itl2c_6
  wire :itl2c_5
  wire :itl2c_4
  wire :itl2c_3
  wire :itl2c_2
  wire :itl2c_1
  wire :itl2c_0
  wire :dtl2c_7
  wire :dtl2c_6
  wire :dtl2c_5
  wire :dtl2c_4
  wire :dtl2c_3
  wire :dtl2c_2
  wire :dtl2c_1
  wire :dtl2c_0
  wire :m_desr_et_7, width: 6
  wire :m_desr_et_6, width: 6
  wire :m_desr_et_5, width: 6
  wire :m_desr_et_4, width: 6
  wire :m_desr_et_3, width: 6
  wire :m_desr_et_2, width: 6
  wire :m_desr_et_1, width: 6
  wire :m_desr_et_0, width: 6
  wire :a_tid, width: 3
  wire :a_dec_tid, width: 8
  wire :mrau
  wire :scac
  wire :scau
  wire :tca_error_lat_scanin
  wire :tca_error_lat_scanout
  wire :tccp
  wire :tcup
  wire :tca_tid, width: 3
  wire :tca_dec_tid, width: 8
  wire :a_dsfsr, width: 4
  wire :tca_dsfsr, width: 4
  wire :a_dsfsr_7, width: 4
  wire :a_dsfsr_6, width: 4
  wire :a_dsfsr_5, width: 4
  wire :a_dsfsr_4, width: 4
  wire :a_dsfsr_3, width: 4
  wire :a_dsfsr_2, width: 4
  wire :a_dsfsr_1, width: 4
  wire :a_dsfsr_0, width: 4
  wire :a_dsfar, width: 11
  wire :tca_dsfar, width: 11
  wire :a_dsfar_7, width: 11
  wire :a_dsfar_6, width: 11
  wire :a_dsfar_5, width: 11
  wire :a_dsfar_4, width: 11
  wire :a_dsfar_3, width: 11
  wire :a_dsfar_2, width: 11
  wire :a_dsfar_1, width: 11
  wire :a_dsfar_0, width: 11
  wire :ta_dec_tid, width: 8
  wire :tsac, width: 8
  wire :tsau, width: 8
  wire :t_dsfsr_7, width: 4
  wire :t_dsfsr_6, width: 4
  wire :t_dsfsr_5, width: 4
  wire :t_dsfsr_4, width: 4
  wire :t_dsfsr_3, width: 4
  wire :t_dsfsr_2, width: 4
  wire :t_dsfsr_1, width: 4
  wire :t_dsfsr_0, width: 4
  wire :l_dsfar_lat_scanin
  wire :l_dsfar_lat_scanout
  wire :l_dsfar, width: 9
  wire :l_tid_lat_scanin
  wire :l_tid_lat_scanout
  wire :l_tid, width: 3
  wire :dcl2c_lat_scanin
  wire :dcl2c_lat_scanout
  wire :dcl2c
  wire :dcl2u_lat_scanin
  wire :dcl2u_lat_scanout
  wire :dcl2u
  wire :dcl2nd_lat_scanin
  wire :dcl2nd_lat_scanout
  wire :dcl2nd
  wire :dcsoc_lat_scanin
  wire :dcsoc_lat_scanout
  wire :dcsoc
  wire :l_dec_tid, width: 8
  wire :l_dsfsr, width: 3
  wire :l_dsfsr_7, width: 3
  wire :l_dsfsr_6, width: 3
  wire :l_dsfsr_5, width: 3
  wire :l_dsfsr_4, width: 3
  wire :l_dsfsr_3, width: 3
  wire :l_dsfsr_2, width: 3
  wire :l_dsfsr_1, width: 3
  wire :l_dsfsr_0, width: 3
  wire :l_dsfar_7, width: 9
  wire :l_dsfar_6, width: 9
  wire :l_dsfar_5, width: 9
  wire :l_dsfar_4, width: 9
  wire :l_dsfar_3, width: 9
  wire :l_dsfar_2, width: 9
  wire :l_dsfar_1, width: 9
  wire :l_dsfar_0, width: 9
  wire :l_desr_et, width: 6
  wire :l_desr_et_7, width: 6
  wire :l_desr_et_6, width: 6
  wire :l_desr_et_5, width: 6
  wire :l_desr_et_4, width: 6
  wire :l_desr_et_3, width: 6
  wire :l_desr_et_2, width: 6
  wire :l_desr_et_1, width: 6
  wire :l_desr_et_0, width: 6
  wire :s_dsfar_lat_scanin
  wire :s_dsfar_lat_scanout
  wire :fesr_priv, width: 2
  wire :s_dsfar, width: 3
  wire :s_tid_lat_scanin
  wire :s_tid_lat_scanout
  wire :s_tid, width: 3
  wire :stb_flush_lat_scanin
  wire :stb_flush_lat_scanout
  wire :stb_flush
  wire :update_priv, width: 8
  wire :s_dsfsr_dec_tid_raw, width: 8
  wire :sbdlc_lat_scanin
  wire :sbdlc_lat_scanout
  wire :sbdlc
  wire :sbdlu_lat_scanin
  wire :sbdlu_lat_scanout
  wire :sbdlu
  wire :s_dsfsr_dec_tid, width: 8
  wire :s_dsfsr, width: 3
  wire :s_dsfsr_7, width: 3
  wire :s_dsfsr_6, width: 3
  wire :s_dsfsr_5, width: 3
  wire :s_dsfsr_4, width: 3
  wire :s_dsfsr_3, width: 3
  wire :s_dsfsr_2, width: 3
  wire :s_dsfsr_1, width: 3
  wire :s_dsfsr_0, width: 3
  wire :s_dsfar_7, width: 3
  wire :s_dsfar_6, width: 3
  wire :s_dsfar_5, width: 3
  wire :s_dsfar_4, width: 3
  wire :s_dsfar_3, width: 3
  wire :s_dsfar_2, width: 3
  wire :s_dsfar_1, width: 3
  wire :s_dsfar_0, width: 3
  wire :isfsr_7_new_in, width: 3
  wire :isfsr_6_new_in, width: 3
  wire :isfsr_5_new_in, width: 3
  wire :isfsr_4_new_in, width: 3
  wire :isfsr_3_new_in, width: 3
  wire :isfsr_2_new_in, width: 3
  wire :isfsr_1_new_in, width: 3
  wire :isfsr_0_new_in, width: 3
  wire :isfsr_7_in, width: 3
  wire :isfsr_7, width: 3
  wire :isfsr_6_in, width: 3
  wire :isfsr_6, width: 3
  wire :isfsr_5_in, width: 3
  wire :isfsr_5, width: 3
  wire :isfsr_4_in, width: 3
  wire :isfsr_4, width: 3
  wire :isfsr_3_in, width: 3
  wire :isfsr_3, width: 3
  wire :isfsr_2_in, width: 3
  wire :isfsr_2, width: 3
  wire :isfsr_1_in, width: 3
  wire :isfsr_1, width: 3
  wire :isfsr_0_in, width: 3
  wire :isfsr_0, width: 3
  wire :precise_i_error, width: 8
  wire :isfsr_7_lat_wmr_scanin
  wire :isfsr_7_lat_wmr_scanout
  wire :isfsr_6_lat_wmr_scanin
  wire :isfsr_6_lat_wmr_scanout
  wire :isfsr_5_lat_wmr_scanin
  wire :isfsr_5_lat_wmr_scanout
  wire :isfsr_4_lat_wmr_scanin
  wire :isfsr_4_lat_wmr_scanout
  wire :isfsr_3_lat_wmr_scanin
  wire :isfsr_3_lat_wmr_scanout
  wire :isfsr_2_lat_wmr_scanin
  wire :isfsr_2_lat_wmr_scanout
  wire :isfsr_1_lat_wmr_scanin
  wire :isfsr_1_lat_wmr_scanout
  wire :isfsr_0_lat_wmr_scanin
  wire :isfsr_0_lat_wmr_scanout
  wire :dsfsr_7_new_in, width: 4
  wire :dsfsr_6_new_in, width: 4
  wire :dsfsr_5_new_in, width: 4
  wire :dsfsr_4_new_in, width: 4
  wire :dsfsr_3_new_in, width: 4
  wire :dsfsr_2_new_in, width: 4
  wire :dsfsr_1_new_in, width: 4
  wire :dsfsr_0_new_in, width: 4
  wire :dsfsr_7_in, width: 4
  wire :dsfsr_7, width: 4
  wire :dsfsr_6_in, width: 4
  wire :dsfsr_6, width: 4
  wire :dsfsr_5_in, width: 4
  wire :dsfsr_5, width: 4
  wire :dsfsr_4_in, width: 4
  wire :dsfsr_4, width: 4
  wire :dsfsr_3_in, width: 4
  wire :dsfsr_3, width: 4
  wire :dsfsr_2_in, width: 4
  wire :dsfsr_2, width: 4
  wire :dsfsr_1_in, width: 4
  wire :dsfsr_1, width: 4
  wire :dsfsr_0_in, width: 4
  wire :dsfsr_0, width: 4
  wire :precise_d_error, width: 8
  wire :dsfsr_7_lat_wmr_scanin
  wire :dsfsr_7_lat_wmr_scanout
  wire :dsfsr_6_lat_wmr_scanin
  wire :dsfsr_6_lat_wmr_scanout
  wire :dsfsr_5_lat_wmr_scanin
  wire :dsfsr_5_lat_wmr_scanout
  wire :dsfsr_4_lat_wmr_scanin
  wire :dsfsr_4_lat_wmr_scanout
  wire :dsfsr_3_lat_wmr_scanin
  wire :dsfsr_3_lat_wmr_scanout
  wire :dsfsr_2_lat_wmr_scanin
  wire :dsfsr_2_lat_wmr_scanout
  wire :dsfsr_1_lat_wmr_scanin
  wire :dsfsr_1_lat_wmr_scanout
  wire :dsfsr_0_lat_wmr_scanin
  wire :dsfsr_0_lat_wmr_scanout
  wire :asi_rd_ctl_lat_scanin
  wire :asi_rd_ctl_lat_scanout
  wire :rd_isfsr
  wire :rd_dsfsr
  wire :rd_dsfar
  wire :rd_desr
  wire :rd_fesr
  wire :rd_tid, width: 3
  wire :rd_tid_dec, width: 8
  wire :rd_isfsr_dec, width: 8
  wire :rd_dsfsr_dec, width: 8
  wire :rd_desr_dec, width: 8
  wire :dcvp_lat_scanin
  wire :dcvp_lat_scanout
  wire :dcvp
  wire :dctp_lat_scanin
  wire :dctp_lat_scanout
  wire :dctp
  wire :dctm_lat_scanin
  wire :dctm_lat_scanout
  wire :dctm
  wire :dcdp_lat_scanin
  wire :dcdp_lat_scanout
  wire :dcdp
  wire :d_dec_tid, width: 8
  wire :d_desr_et, width: 4
  wire :d_desr_et_7, width: 4
  wire :d_desr_et_6, width: 4
  wire :d_desr_et_5, width: 4
  wire :d_desr_et_4, width: 4
  wire :d_desr_et_3, width: 4
  wire :d_desr_et_2, width: 4
  wire :d_desr_et_1, width: 4
  wire :d_desr_et_0, width: 4
  wire :d_desr_ea_7, width: 9
  wire :d_desr_ea_6, width: 9
  wire :d_desr_ea_5, width: 9
  wire :d_desr_ea_4, width: 9
  wire :d_desr_ea_3, width: 9
  wire :d_desr_ea_2, width: 9
  wire :d_desr_ea_1, width: 9
  wire :d_desr_ea_0, width: 9
  wire :cxi_lat_scanin
  wire :cxi_lat_scanout
  wire :l2_err
  wire :soc_err
  wire :c_l2_soc_err_type, width: 2
  wire :c_l2_soc_tid, width: 3
  wire :c_l2_soc_sre
  wire :c_l2_soc_dec_tid, width: 8
  wire :c_l2_err, width: 8
  wire :c_soc_err, width: 8
  wire :l2_dec_tid, width: 8
  wire :l2ch
  wire :l2cs
  wire :soc
  wire :l2u
  wire :sou
  wire :l2nd
  wire :l2_desr_et, width: 6
  wire :l2_desr_et_7, width: 6
  wire :l2_desr_et_6, width: 6
  wire :l2_desr_et_5, width: 6
  wire :l2_desr_et_4, width: 6
  wire :l2_desr_et_3, width: 6
  wire :l2_desr_et_2, width: 6
  wire :l2_desr_et_1, width: 6
  wire :l2_desr_et_0, width: 6
  wire :sbdpc_lat_scanin
  wire :sbdpc_lat_scanout
  wire :sbdpc
  wire :sbdpu_lat_scanin
  wire :sbdpu_lat_scanout
  wire :sbdpu
  wire :sb_dec_tid, width: 8
  wire :s_desr_et, width: 6
  wire :s_desr_et_7, width: 6
  wire :s_desr_et_6, width: 6
  wire :s_desr_et_5, width: 6
  wire :s_desr_et_4, width: 6
  wire :s_desr_et_3, width: 6
  wire :s_desr_et_2, width: 6
  wire :s_desr_et_1, width: 6
  wire :s_desr_et_0, width: 6
  wire :s_desr_ea_7, width: 3
  wire :s_desr_ea_6, width: 3
  wire :s_desr_ea_5, width: 3
  wire :s_desr_ea_4, width: 3
  wire :s_desr_ea_3, width: 3
  wire :s_desr_ea_2, width: 3
  wire :s_desr_ea_1, width: 3
  wire :s_desr_ea_0, width: 3
  wire :mamu_err_lat_scanin
  wire :mamu_err_lat_scanout
  wire :mamu_err_v
  wire :mamu_err, width: 11
  wire :mamu_dec_tid, width: 8
  wire :ma_dec_tid, width: 8
  wire :mamu_desr_et, width: 6
  wire :mamu_desr_et_7, width: 6
  wire :mamu_desr_et_6, width: 6
  wire :mamu_desr_et_5, width: 6
  wire :mamu_desr_et_4, width: 6
  wire :mamu_desr_et_3, width: 6
  wire :mamu_desr_et_2, width: 6
  wire :mamu_desr_et_1, width: 6
  wire :mamu_desr_et_0, width: 6
  wire :mamu_desr_ea_7, width: 11
  wire :mamu_desr_ea_6, width: 11
  wire :mamu_desr_ea_5, width: 11
  wire :mamu_desr_ea_4, width: 11
  wire :mamu_desr_ea_3, width: 11
  wire :mamu_desr_ea_2, width: 11
  wire :mamu_desr_ea_1, width: 11
  wire :mamu_desr_ea_0, width: 11
  wire :ma_tid_lat_scanin
  wire :ma_tid_lat_scanout
  wire :ma_tid, width: 3
  wire :cwq_tid_lat_scanin
  wire :cwq_tid_lat_scanout
  wire :cwq_tid, width: 3
  wire :spu_error_lat_scanin
  wire :spu_error_lat_scanout
  wire :spu_error, width: 6
  wire :cwq_dec_tid, width: 8
  wire :mal2c
  wire :mal2u
  wire :mal2nd
  wire :cwql2c
  wire :cwql2u
  wire :cwql2nd
  wire :ma_desr_et, width: 6
  wire :cwq_desr_et, width: 6
  wire :ma_desr_et_7, width: 6
  wire :ma_desr_et_6, width: 6
  wire :ma_desr_et_5, width: 6
  wire :ma_desr_et_4, width: 6
  wire :ma_desr_et_3, width: 6
  wire :ma_desr_et_2, width: 6
  wire :ma_desr_et_1, width: 6
  wire :ma_desr_et_0, width: 6
  wire :cwq_desr_et_7, width: 6
  wire :cwq_desr_et_6, width: 6
  wire :cwq_desr_et_5, width: 6
  wire :cwq_desr_et_4, width: 6
  wire :cwq_desr_et_3, width: 6
  wire :cwq_desr_et_2, width: 6
  wire :cwq_desr_et_1, width: 6
  wire :cwq_desr_et_0, width: 6
  wire :t_desr_et_7, width: 6
  wire :t_desr_et_6, width: 6
  wire :t_desr_et_5, width: 6
  wire :t_desr_et_4, width: 6
  wire :t_desr_et_3, width: 6
  wire :t_desr_et_2, width: 6
  wire :t_desr_et_1, width: 6
  wire :t_desr_et_0, width: 6
  wire :t_desr_ea_7, width: 10
  wire :t_desr_ea_6, width: 10
  wire :t_desr_ea_5, width: 10
  wire :t_desr_ea_4, width: 10
  wire :t_desr_ea_3, width: 10
  wire :t_desr_ea_2, width: 10
  wire :t_desr_ea_1, width: 10
  wire :t_desr_ea_0, width: 10
  wire :pipe_desr_exc_7
  wire :pipe_desr_exc_6
  wire :pipe_desr_exc_5
  wire :pipe_desr_exc_4
  wire :pipe_desr_exc_3
  wire :pipe_desr_exc_2
  wire :pipe_desr_exc_1
  wire :pipe_desr_exc_0
  wire :m_desr_exc_7
  wire :m_desr_exc_6
  wire :m_desr_exc_5
  wire :m_desr_exc_4
  wire :m_desr_exc_3
  wire :m_desr_exc_2
  wire :m_desr_exc_1
  wire :m_desr_exc_0
  wire :l_desr_exc_7
  wire :l_desr_exc_6
  wire :l_desr_exc_5
  wire :l_desr_exc_4
  wire :l_desr_exc_3
  wire :l_desr_exc_2
  wire :l_desr_exc_1
  wire :l_desr_exc_0
  wire :d_desr_exc_7
  wire :d_desr_exc_6
  wire :d_desr_exc_5
  wire :d_desr_exc_4
  wire :d_desr_exc_3
  wire :d_desr_exc_2
  wire :d_desr_exc_1
  wire :d_desr_exc_0
  wire :l2_desr_exc_7
  wire :l2_desr_exc_6
  wire :l2_desr_exc_5
  wire :l2_desr_exc_4
  wire :l2_desr_exc_3
  wire :l2_desr_exc_2
  wire :l2_desr_exc_1
  wire :l2_desr_exc_0
  wire :s_desr_exc_7
  wire :s_desr_exc_6
  wire :s_desr_exc_5
  wire :s_desr_exc_4
  wire :s_desr_exc_3
  wire :s_desr_exc_2
  wire :s_desr_exc_1
  wire :s_desr_exc_0
  wire :mamu_desr_exc_7
  wire :mamu_desr_exc_6
  wire :mamu_desr_exc_5
  wire :mamu_desr_exc_4
  wire :mamu_desr_exc_3
  wire :mamu_desr_exc_2
  wire :mamu_desr_exc_1
  wire :mamu_desr_exc_0
  wire :ma_desr_exc_7
  wire :ma_desr_exc_6
  wire :ma_desr_exc_5
  wire :ma_desr_exc_4
  wire :ma_desr_exc_3
  wire :ma_desr_exc_2
  wire :ma_desr_exc_1
  wire :ma_desr_exc_0
  wire :cwq_desr_exc_7
  wire :cwq_desr_exc_6
  wire :cwq_desr_exc_5
  wire :cwq_desr_exc_4
  wire :cwq_desr_exc_3
  wire :cwq_desr_exc_2
  wire :cwq_desr_exc_1
  wire :cwq_desr_exc_0
  wire :t_desr_exc_7
  wire :t_desr_exc_6
  wire :t_desr_exc_5
  wire :t_desr_exc_4
  wire :t_desr_exc_3
  wire :t_desr_exc_2
  wire :t_desr_exc_1
  wire :t_desr_exc_0
  wire :take_s_7
  wire :no_desr_s_7
  wire :take_s_6
  wire :no_desr_s_6
  wire :take_s_5
  wire :no_desr_s_5
  wire :take_s_4
  wire :no_desr_s_4
  wire :take_s_3
  wire :no_desr_s_3
  wire :take_s_2
  wire :no_desr_s_2
  wire :take_s_1
  wire :no_desr_s_1
  wire :take_s_0
  wire :no_desr_s_0
  wire :take_t_7
  wire :take_t_6
  wire :take_t_5
  wire :take_t_4
  wire :take_t_3
  wire :take_t_2
  wire :take_t_1
  wire :take_t_0
  wire :take_ma_7
  wire :take_ma_6
  wire :take_ma_5
  wire :take_ma_4
  wire :take_ma_3
  wire :take_ma_2
  wire :take_ma_1
  wire :take_ma_0
  wire :take_mamu_7
  wire :take_mamu_6
  wire :take_mamu_5
  wire :take_mamu_4
  wire :take_mamu_3
  wire :take_mamu_2
  wire :take_mamu_1
  wire :take_mamu_0
  wire :take_cwq_7
  wire :take_cwq_6
  wire :take_cwq_5
  wire :take_cwq_4
  wire :take_cwq_3
  wire :take_cwq_2
  wire :take_cwq_1
  wire :take_cwq_0
  wire :take_l2_7
  wire :take_l2_6
  wire :take_l2_5
  wire :take_l2_4
  wire :take_l2_3
  wire :take_l2_2
  wire :take_l2_1
  wire :take_l2_0
  wire :take_pipe_7
  wire :take_pipe_6
  wire :take_pipe_5
  wire :take_pipe_4
  wire :take_pipe_3
  wire :take_pipe_2
  wire :take_pipe_1
  wire :take_pipe_0
  wire :take_m_7
  wire :take_m_6
  wire :take_m_5
  wire :take_m_4
  wire :take_m_3
  wire :take_m_2
  wire :take_m_1
  wire :take_m_0
  wire :take_l_7
  wire :take_l_6
  wire :take_l_5
  wire :take_l_4
  wire :take_l_3
  wire :take_l_2
  wire :take_l_1
  wire :take_l_0
  wire :take_d_7
  wire :take_d_6
  wire :take_d_5
  wire :take_d_4
  wire :take_d_3
  wire :take_d_2
  wire :take_d_1
  wire :take_d_0
  wire :write_desr, width: 8
  wire :write_desr_s, width: 8
  wire :sbdiou_lat_scanin
  wire :sbdiou_lat_scanout
  wire :sbdiou
  wire :sbapp_lat_scanin
  wire :sbapp_lat_scanout
  wire :sbapp
  wire :f_dec_tid, width: 8
  wire :write_fesr, width: 8
  wire :error_event_1_in, width: 8
  wire :error_event_0_in, width: 8
  wire :event_1_lat_scanin
  wire :event_1_lat_scanout
  wire :error_event_1, width: 8
  wire :event_0_lat_scanin
  wire :event_0_lat_scanout
  wire :error_event_0, width: 8
  wire :spares_scanin
  wire :spares_scanout
  wire :spare0_lat_scanin
  wire :spare0_lat_scanout
  wire :spare0_unused
  wire :spare1_lat_scanin
  wire :spare1_lat_scanout
  wire :spare1_unused
  wire :spare2_lat_scanin
  wire :spare2_lat_scanout
  wire :spare2_unused
  wire :spare3_lat_scanin
  wire :spare3_lat_scanout
  wire :spare3_unused
  wire :spare4_lat_scanin
  wire :spare4_lat_scanout
  wire :spare4_unused
  wire :spare5_lat_scanin
  wire :spare5_lat_scanout
  wire :spare5_unused
  wire :spare6_lat_scanin
  wire :spare6_lat_scanout
  wire :spare6_unused
  wire :spare7_lat_scanin
  wire :spare7_lat_scanout
  wire :spare7_unused
  wire :spare8_lat_scanin
  wire :spare8_lat_scanout
  wire :spare8_unused
  wire :spare9_lat_scanin
  wire :spare9_lat_scanout
  wire :spare9_unused
  wire :spare10_lat_scanin
  wire :spare10_lat_scanout
  wire :spare10_unused
  wire :spare11_lat_scanin
  wire :spare11_lat_scanout
  wire :spare11_unused
  wire :spare12_lat_scanin
  wire :spare12_lat_scanout
  wire :spare12_unused
  wire :spare13_lat_scanin
  wire :spare13_lat_scanout
  wire :spare13_unused
  wire :spare14_lat_scanin
  wire :spare14_lat_scanout
  wire :spare14_unused
  wire :spare15_lat_scanin
  wire :spare15_lat_scanout
  wire :spare15_unused
  wire :vss
  wire :vdd
  wire :free_clken_l1en
  wire :twocycle_inst_b_lat_dout, width: 2
  wire :inst_valid_b_lat_dout, width: 2
  wire :inst_valid_w_lat_dout, width: 2
  wire :block_store_w_lat_dout, width: 8
  wire :tid1_b_lat_dout, width: 2
  wire :tid0_b_lat_dout, width: 2
  wire :tid1_w_lat_dout, width: 2
  wire :tid0_w_lat_dout, width: 2
  wire :fgu_inst_b_lat_dout, width: 2
  wire :fgu_inst_w_lat_dout, width: 2
  wire :lsu_inst_b_lat_dout, width: 2
  wire :i_isfsr1_b_lat_dout, width: 3
  wire :i_isfsr0_b_lat_dout, width: 3
  wire :i_desr1_b_lat_dout, width: 4
  wire :i_desr0_b_lat_dout, width: 4
  wire :irf0_ecc_addr_b_lat_dout, width: 5
  wire :irf1_ecc_addr_b_lat_dout, width: 5
  wire :irf0_ecc_check_b_lat_dout, width: 8
  wire :irf1_ecc_check_b_lat_dout, width: 8
  wire :i_isfsr1_w_lat_dout, width: 3
  wire :i_isfsr0_w_lat_dout, width: 3
  wire :i_desr1_w_lat_dout, width: 4
  wire :i_desr0_w_lat_dout, width: 4
  wire :irfu_w_lat_dout, width: 2
  wire :irfc_w_lat_dout, width: 2
  wire :dttp_w_lat_dout, width: 2
  wire :dtmh_w_lat_dout, width: 2
  wire :dtdp_w_lat_dout, width: 2
  wire :irf0_ecc_addr_w_lat_dout, width: 5
  wire :irf1_ecc_addr_w_lat_dout, width: 5
  wire :irf0_ecc_check_w_lat_dout, width: 8
  wire :irf1_ecc_check_w_lat_dout, width: 8
  wire :frf_ecc_addr_w_lat_dout, width: 6
  wire :frf_ecc_check_w_lat_dout, width: 14
  wire :ecc_w1_lat_dout, width: 2
  wire :tid1_w1_lat_dout, width: 2
  wire :tid0_w1_lat_dout, width: 2
  wire :pipe_dsfsr1_lat_dout, width: 3
  wire :pipe_dsfsr0_lat_dout, width: 3
  wire :pipe_dsfar1_lat_dout, width: 20
  wire :pipe_dsfar0_lat_dout, width: 20
  wire :load_dsfar_lat_dout, width: 8
  wire :i_desr1_w1_lat_dout, width: 4
  wire :i_desr0_w1_lat_dout, width: 4
  wire :excp_way_lat_din, width: 7
  wire :excp_way_lat_dout, width: 7
  wire :ic_way7_lat_dout, width: 3
  wire :ic_way6_lat_dout, width: 3
  wire :ic_way5_lat_dout, width: 3
  wire :ic_way4_lat_dout, width: 3
  wire :ic_way3_lat_dout, width: 3
  wire :ic_way2_lat_dout, width: 3
  wire :ic_way1_lat_dout, width: 3
  wire :ic_way0_lat_dout, width: 3
  wire :pc_1_w1_lat_dout, width: 6
  wire :pc_0_w1_lat_dout, width: 6
  wire :it2lc_lat_dout, width: 8
  wire :dt2lc_lat_dout, width: 8
  wire :tca_error_lat_din, width: 5
  wire :tca_error_lat_dout, width: 5
  wire :l_dsfar_lat_dout, width: 9
  wire :l_tid_lat_dout, width: 3
  wire :s_dsfar_lat_din, width: 5
  wire :s_dsfar_lat_dout, width: 5
  wire :s_tid_lat_dout, width: 3
  wire :isfsr_7_lat_dout, width: 3
  wire :isfsr_6_lat_dout, width: 3
  wire :isfsr_5_lat_dout, width: 3
  wire :isfsr_4_lat_dout, width: 3
  wire :isfsr_3_lat_dout, width: 3
  wire :isfsr_2_lat_dout, width: 3
  wire :isfsr_1_lat_dout, width: 3
  wire :isfsr_0_lat_dout, width: 3
  wire :dsfsr_7_lat_dout, width: 4
  wire :dsfsr_6_lat_dout, width: 4
  wire :dsfsr_5_lat_dout, width: 4
  wire :dsfsr_4_lat_dout, width: 4
  wire :dsfsr_3_lat_dout, width: 4
  wire :dsfsr_2_lat_dout, width: 4
  wire :dsfsr_1_lat_dout, width: 4
  wire :dsfsr_0_lat_dout, width: 4
  wire :asi_rd_ctl_lat_din, width: 8
  wire :asi_rd_ctl_lat_dout, width: 8
  wire :cxi_lat_din, width: 8
  wire :cxi_lat_dout, width: 8
  wire :mamu_err_lat_din, width: 12
  wire :mamu_err_lat_dout, width: 12
  wire :ma_tid_lat_dout, width: 3
  wire :cwq_tid_lat_dout, width: 3
  wire :spu_error_lat_dout, width: 6
  wire :event_1_lat_dout, width: 8
  wire :event_0_lat_dout, width: 8
  wire :spare0_lat_din
  wire :spare1_lat_din
  wire :spare2_lat_din
  wire :spare3_lat_din
  wire :spare4_lat_din
  wire :spare5_lat_din
  wire :spare6_lat_din
  wire :spare7_lat_din
  wire :spare8_lat_din
  wire :spare9_lat_din
  wire :spare10_lat_din
  wire :spare11_lat_din
  wire :spare12_lat_din
  wire :spare13_lat_din
  wire :spare14_lat_din
  wire :spare15_lat_din
  wire :ras_desr_en_0_0
  wire :ras_desr_en_1_1
  wire :ras_desr_en_2_2
  wire :ras_desr_en_3_3
  wire :ras_desr_en_4_4
  wire :ras_desr_en_5_5
  wire :ras_desr_en_6_6
  wire :ras_desr_en_7_7

  instance :free_clken, TluRasCtlL1clkhdrCtlMacro
  port :l2clk => [:free_clken, :l2clk]
  port :free_clken_l1en => [:free_clken, :l1en]
  port :pce_ov => [:free_clken, :pce_ov]
  port :stop => [:free_clken, :stop]
  port :se => [:free_clken, :se]
  port [:free_clken, :l1clk] => :l1clk

  instance :b2w_clken, TluRasCtlL1clkhdrCtlMacro
  port :l2clk => [:b2w_clken, :l2clk]
  port :l1en_any_b2w => [:b2w_clken, :l1en]
  port :pce_ov => [:b2w_clken, :pce_ov]
  port :stop => [:b2w_clken, :stop]
  port :se => [:b2w_clken, :se]
  port [:b2w_clken, :l1clk] => :l1clk_pm1

  instance :exc_way_clken, TluRasCtlL1clkhdrCtlMacro
  port :l2clk => [:exc_way_clken, :l2clk]
  port :l1en_pm2 => [:exc_way_clken, :l1en]
  port :pce_ov => [:exc_way_clken, :pce_ov]
  port :stop => [:exc_way_clken, :stop]
  port :se => [:exc_way_clken, :se]
  port [:exc_way_clken, :l1clk] => :l1clk_pm2

  instance :twocycle_inst_b_lat, TluRasCtlMsffCtlMacroWidth2
  port :twocycle_inst_m => [:twocycle_inst_b_lat, :din]
  port :l1clk => [:twocycle_inst_b_lat, :l1clk]
  port :twocycle_inst_b_lat_scanin => [:twocycle_inst_b_lat, :scan_in]
  port :siclk => [:twocycle_inst_b_lat, :siclk]
  port :soclk => [:twocycle_inst_b_lat, :soclk]
  port [:twocycle_inst_b_lat, :dout] => :twocycle_inst_b_lat_dout
  port [:twocycle_inst_b_lat, :scan_out] => :twocycle_inst_b_lat_scanout

  instance :inst_valid_b_lat, TluRasCtlMsffCtlMacroWidth2
  port :inst_valid_m => [:inst_valid_b_lat, :din]
  port :l1clk => [:inst_valid_b_lat, :l1clk]
  port :inst_valid_b_lat_scanin => [:inst_valid_b_lat, :scan_in]
  port :siclk => [:inst_valid_b_lat, :siclk]
  port :soclk => [:inst_valid_b_lat, :soclk]
  port [:inst_valid_b_lat, :dout] => :inst_valid_b_lat_dout
  port [:inst_valid_b_lat, :scan_out] => :inst_valid_b_lat_scanout

  instance :w_en_lat, TluRasCtlMsffCtlMacroWidth1
  port :w_en_in => [:w_en_lat, :din]
  port :l1clk => [:w_en_lat, :l1clk]
  port :w_en_lat_scanin => [:w_en_lat, :scan_in]
  port :siclk => [:w_en_lat, :siclk]
  port :soclk => [:w_en_lat, :soclk]
  port [:w_en_lat, :dout] => :w_en
  port [:w_en_lat, :scan_out] => :w_en_lat_scanout

  instance :w1_en_lat, TluRasCtlMsffCtlMacroWidth1
  port :w_en => [:w1_en_lat, :din]
  port :l1clk => [:w1_en_lat, :l1clk]
  port :w1_en_lat_scanin => [:w1_en_lat, :scan_in]
  port :siclk => [:w1_en_lat, :siclk]
  port :soclk => [:w1_en_lat, :soclk]
  port [:w1_en_lat, :dout] => :w1_en
  port [:w1_en_lat, :scan_out] => :w1_en_lat_scanout

  instance :inst_valid_w_lat, TluRasCtlMsffCtlMacroWidth2
  port :inst_valid_w_in => [:inst_valid_w_lat, :din]
  port :l1clk_pm1 => [:inst_valid_w_lat, :l1clk]
  port :inst_valid_w_lat_scanin => [:inst_valid_w_lat, :scan_in]
  port :siclk => [:inst_valid_w_lat, :siclk]
  port :soclk => [:inst_valid_w_lat, :soclk]
  port [:inst_valid_w_lat, :dout] => :inst_valid_w_lat_dout
  port [:inst_valid_w_lat, :scan_out] => :inst_valid_w_lat_scanout

  instance :block_store_w_lat, TluRasCtlMsffCtlMacroWidth8
  port :block_store_w_in => [:block_store_w_lat, :din]
  port :l1clk => [:block_store_w_lat, :l1clk]
  port :block_store_w_lat_scanin => [:block_store_w_lat, :scan_in]
  port :siclk => [:block_store_w_lat, :siclk]
  port :soclk => [:block_store_w_lat, :soclk]
  port [:block_store_w_lat, :dout] => :block_store_w_lat_dout
  port [:block_store_w_lat, :scan_out] => :block_store_w_lat_scanout

  instance :tid1_b_lat, TluRasCtlMsffCtlMacroWidth2
  port :tid1_m => [:tid1_b_lat, :din]
  port :l1clk => [:tid1_b_lat, :l1clk]
  port :tid1_b_lat_scanin => [:tid1_b_lat, :scan_in]
  port :siclk => [:tid1_b_lat, :siclk]
  port :soclk => [:tid1_b_lat, :soclk]
  port [:tid1_b_lat, :dout] => :tid1_b_lat_dout
  port [:tid1_b_lat, :scan_out] => :tid1_b_lat_scanout

  instance :tid0_b_lat, TluRasCtlMsffCtlMacroWidth2
  port :tid0_m => [:tid0_b_lat, :din]
  port :l1clk => [:tid0_b_lat, :l1clk]
  port :tid0_b_lat_scanin => [:tid0_b_lat, :scan_in]
  port :siclk => [:tid0_b_lat, :siclk]
  port :soclk => [:tid0_b_lat, :soclk]
  port [:tid0_b_lat, :dout] => :tid0_b_lat_dout
  port [:tid0_b_lat, :scan_out] => :tid0_b_lat_scanout

  instance :tid1_w_lat, TluRasCtlMsffCtlMacroWidth2
  port :tid1_b => [:tid1_w_lat, :din]
  port :l1clk_pm1 => [:tid1_w_lat, :l1clk]
  port :tid1_w_lat_scanin => [:tid1_w_lat, :scan_in]
  port :siclk => [:tid1_w_lat, :siclk]
  port :soclk => [:tid1_w_lat, :soclk]
  port [:tid1_w_lat, :dout] => :tid1_w_lat_dout
  port [:tid1_w_lat, :scan_out] => :tid1_w_lat_scanout

  instance :tid0_w_lat, TluRasCtlMsffCtlMacroWidth2
  port :tid0_b => [:tid0_w_lat, :din]
  port :l1clk_pm1 => [:tid0_w_lat, :l1clk]
  port :tid0_w_lat_scanin => [:tid0_w_lat, :scan_in]
  port :siclk => [:tid0_w_lat, :siclk]
  port :soclk => [:tid0_w_lat, :soclk]
  port [:tid0_w_lat, :dout] => :tid0_w_lat_dout
  port [:tid0_w_lat, :scan_out] => :tid0_w_lat_scanout

  instance :fgu_inst_b_lat, TluRasCtlMsffCtlMacroWidth2
  port :fgu_inst_m => [:fgu_inst_b_lat, :din]
  port :l1clk => [:fgu_inst_b_lat, :l1clk]
  port :fgu_inst_b_lat_scanin => [:fgu_inst_b_lat, :scan_in]
  port :siclk => [:fgu_inst_b_lat, :siclk]
  port :soclk => [:fgu_inst_b_lat, :soclk]
  port [:fgu_inst_b_lat, :dout] => :fgu_inst_b_lat_dout
  port [:fgu_inst_b_lat, :scan_out] => :fgu_inst_b_lat_scanout

  instance :fgu_inst_w_lat, TluRasCtlMsffCtlMacroWidth2
  port :fgu_inst_b => [:fgu_inst_w_lat, :din]
  port :l1clk => [:fgu_inst_w_lat, :l1clk]
  port :fgu_inst_w_lat_scanin => [:fgu_inst_w_lat, :scan_in]
  port :siclk => [:fgu_inst_w_lat, :siclk]
  port :soclk => [:fgu_inst_w_lat, :soclk]
  port [:fgu_inst_w_lat, :dout] => :fgu_inst_w_lat_dout
  port [:fgu_inst_w_lat, :scan_out] => :fgu_inst_w_lat_scanout

  instance :lsu_inst_b_lat, TluRasCtlMsffCtlMacroWidth2
  port :lsu_inst_m => [:lsu_inst_b_lat, :din]
  port :l1clk => [:lsu_inst_b_lat, :l1clk]
  port :lsu_inst_b_lat_scanin => [:lsu_inst_b_lat, :scan_in]
  port :siclk => [:lsu_inst_b_lat, :siclk]
  port :soclk => [:lsu_inst_b_lat, :soclk]
  port [:lsu_inst_b_lat, :dout] => :lsu_inst_b_lat_dout
  port [:lsu_inst_b_lat, :scan_out] => :lsu_inst_b_lat_scanout

  instance :i_isfsr1_b_lat, TluRasCtlMsffCtlMacroWidth3
  port :i_isfsr1_m => [:i_isfsr1_b_lat, :din]
  port :l1clk => [:i_isfsr1_b_lat, :l1clk]
  port :i_isfsr1_b_lat_scanin => [:i_isfsr1_b_lat, :scan_in]
  port :siclk => [:i_isfsr1_b_lat, :siclk]
  port :soclk => [:i_isfsr1_b_lat, :soclk]
  port [:i_isfsr1_b_lat, :dout] => :i_isfsr1_b_lat_dout
  port [:i_isfsr1_b_lat, :scan_out] => :i_isfsr1_b_lat_scanout

  instance :i_isfsr0_b_lat, TluRasCtlMsffCtlMacroWidth3
  port :i_isfsr0_m => [:i_isfsr0_b_lat, :din]
  port :l1clk => [:i_isfsr0_b_lat, :l1clk]
  port :i_isfsr0_b_lat_scanin => [:i_isfsr0_b_lat, :scan_in]
  port :siclk => [:i_isfsr0_b_lat, :siclk]
  port :soclk => [:i_isfsr0_b_lat, :soclk]
  port [:i_isfsr0_b_lat, :dout] => :i_isfsr0_b_lat_dout
  port [:i_isfsr0_b_lat, :scan_out] => :i_isfsr0_b_lat_scanout

  instance :i_desr1_b_lat, TluRasCtlMsffCtlMacroWidth4
  port :i_desr1_m => [:i_desr1_b_lat, :din]
  port :l1clk => [:i_desr1_b_lat, :l1clk]
  port :i_desr1_b_lat_scanin => [:i_desr1_b_lat, :scan_in]
  port :siclk => [:i_desr1_b_lat, :siclk]
  port :soclk => [:i_desr1_b_lat, :soclk]
  port [:i_desr1_b_lat, :dout] => :i_desr1_b_lat_dout
  port [:i_desr1_b_lat, :scan_out] => :i_desr1_b_lat_scanout

  instance :i_desr0_b_lat, TluRasCtlMsffCtlMacroWidth4
  port :i_desr0_m => [:i_desr0_b_lat, :din]
  port :l1clk => [:i_desr0_b_lat, :l1clk]
  port :i_desr0_b_lat_scanin => [:i_desr0_b_lat, :scan_in]
  port :siclk => [:i_desr0_b_lat, :siclk]
  port :soclk => [:i_desr0_b_lat, :soclk]
  port [:i_desr0_b_lat, :dout] => :i_desr0_b_lat_dout
  port [:i_desr0_b_lat, :scan_out] => :i_desr0_b_lat_scanout

  instance :irf0_ecc_addr_b_lat, TluRasCtlMsffCtlMacroWidth5
  port :exu0_ecc_addr_m => [:irf0_ecc_addr_b_lat, :din]
  port :l1clk => [:irf0_ecc_addr_b_lat, :l1clk]
  port :irf0_ecc_addr_b_lat_scanin => [:irf0_ecc_addr_b_lat, :scan_in]
  port :siclk => [:irf0_ecc_addr_b_lat, :siclk]
  port :soclk => [:irf0_ecc_addr_b_lat, :soclk]
  port [:irf0_ecc_addr_b_lat, :dout] => :irf0_ecc_addr_b_lat_dout
  port [:irf0_ecc_addr_b_lat, :scan_out] => :irf0_ecc_addr_b_lat_scanout

  instance :irf1_ecc_addr_b_lat, TluRasCtlMsffCtlMacroWidth5
  port :exu1_ecc_addr_m => [:irf1_ecc_addr_b_lat, :din]
  port :l1clk => [:irf1_ecc_addr_b_lat, :l1clk]
  port :irf1_ecc_addr_b_lat_scanin => [:irf1_ecc_addr_b_lat, :scan_in]
  port :siclk => [:irf1_ecc_addr_b_lat, :siclk]
  port :soclk => [:irf1_ecc_addr_b_lat, :soclk]
  port [:irf1_ecc_addr_b_lat, :dout] => :irf1_ecc_addr_b_lat_dout
  port [:irf1_ecc_addr_b_lat, :scan_out] => :irf1_ecc_addr_b_lat_scanout

  instance :irf0_ecc_check_b_lat, TluRasCtlMsffCtlMacroWidth8
  port :exu0_ecc_check_m => [:irf0_ecc_check_b_lat, :din]
  port :l1clk => [:irf0_ecc_check_b_lat, :l1clk]
  port :irf0_ecc_check_b_lat_scanin => [:irf0_ecc_check_b_lat, :scan_in]
  port :siclk => [:irf0_ecc_check_b_lat, :siclk]
  port :soclk => [:irf0_ecc_check_b_lat, :soclk]
  port [:irf0_ecc_check_b_lat, :dout] => :irf0_ecc_check_b_lat_dout
  port [:irf0_ecc_check_b_lat, :scan_out] => :irf0_ecc_check_b_lat_scanout

  instance :irf1_ecc_check_b_lat, TluRasCtlMsffCtlMacroWidth8
  port :exu1_ecc_check_m => [:irf1_ecc_check_b_lat, :din]
  port :l1clk => [:irf1_ecc_check_b_lat, :l1clk]
  port :irf1_ecc_check_b_lat_scanin => [:irf1_ecc_check_b_lat, :scan_in]
  port :siclk => [:irf1_ecc_check_b_lat, :siclk]
  port :soclk => [:irf1_ecc_check_b_lat, :soclk]
  port [:irf1_ecc_check_b_lat, :dout] => :irf1_ecc_check_b_lat_dout
  port [:irf1_ecc_check_b_lat, :scan_out] => :irf1_ecc_check_b_lat_scanout

  instance :i_isfsr1_w_lat, TluRasCtlMsffCtlMacroWidth3
  port :i_isfsr1_b => [:i_isfsr1_w_lat, :din]
  port :l1clk_pm1 => [:i_isfsr1_w_lat, :l1clk]
  port :i_isfsr1_w_lat_scanin => [:i_isfsr1_w_lat, :scan_in]
  port :siclk => [:i_isfsr1_w_lat, :siclk]
  port :soclk => [:i_isfsr1_w_lat, :soclk]
  port [:i_isfsr1_w_lat, :dout] => :i_isfsr1_w_lat_dout
  port [:i_isfsr1_w_lat, :scan_out] => :i_isfsr1_w_lat_scanout

  instance :i_isfsr0_w_lat, TluRasCtlMsffCtlMacroWidth3
  port :i_isfsr0_b => [:i_isfsr0_w_lat, :din]
  port :l1clk_pm1 => [:i_isfsr0_w_lat, :l1clk]
  port :i_isfsr0_w_lat_scanin => [:i_isfsr0_w_lat, :scan_in]
  port :siclk => [:i_isfsr0_w_lat, :siclk]
  port :soclk => [:i_isfsr0_w_lat, :soclk]
  port [:i_isfsr0_w_lat, :dout] => :i_isfsr0_w_lat_dout
  port [:i_isfsr0_w_lat, :scan_out] => :i_isfsr0_w_lat_scanout

  instance :i_desr1_w_lat, TluRasCtlMsffCtlMacroWidth4
  port :i_desr1_b => [:i_desr1_w_lat, :din]
  port :l1clk_pm1 => [:i_desr1_w_lat, :l1clk]
  port :i_desr1_w_lat_scanin => [:i_desr1_w_lat, :scan_in]
  port :siclk => [:i_desr1_w_lat, :siclk]
  port :soclk => [:i_desr1_w_lat, :soclk]
  port [:i_desr1_w_lat, :dout] => :i_desr1_w_lat_dout
  port [:i_desr1_w_lat, :scan_out] => :i_desr1_w_lat_scanout

  instance :i_desr0_w_lat, TluRasCtlMsffCtlMacroWidth4
  port :i_desr0_b => [:i_desr0_w_lat, :din]
  port :l1clk_pm1 => [:i_desr0_w_lat, :l1clk]
  port :i_desr0_w_lat_scanin => [:i_desr0_w_lat, :scan_in]
  port :siclk => [:i_desr0_w_lat, :siclk]
  port :soclk => [:i_desr0_w_lat, :soclk]
  port [:i_desr0_w_lat, :dout] => :i_desr0_w_lat_dout
  port [:i_desr0_w_lat, :scan_out] => :i_desr0_w_lat_scanout

  instance :irfu_w_lat, TluRasCtlMsffCtlMacroWidth2
  port :irfu_b => [:irfu_w_lat, :din]
  port :l1clk_pm1 => [:irfu_w_lat, :l1clk]
  port :irfu_w_lat_scanin => [:irfu_w_lat, :scan_in]
  port :siclk => [:irfu_w_lat, :siclk]
  port :soclk => [:irfu_w_lat, :soclk]
  port [:irfu_w_lat, :dout] => :irfu_w_lat_dout
  port [:irfu_w_lat, :scan_out] => :irfu_w_lat_scanout

  instance :irfc_w_lat, TluRasCtlMsffCtlMacroWidth2
  port :irfc_b => [:irfc_w_lat, :din]
  port :l1clk_pm1 => [:irfc_w_lat, :l1clk]
  port :irfc_w_lat_scanin => [:irfc_w_lat, :scan_in]
  port :siclk => [:irfc_w_lat, :siclk]
  port :soclk => [:irfc_w_lat, :soclk]
  port [:irfc_w_lat, :dout] => :irfc_w_lat_dout
  port [:irfc_w_lat, :scan_out] => :irfc_w_lat_scanout

  instance :seen_bsee_lat, TluRasCtlMsffCtlMacroWidth1
  port :seen_bsee_in => [:seen_bsee_lat, :din]
  port :l1clk => [:seen_bsee_lat, :l1clk]
  port :seen_bsee_lat_scanin => [:seen_bsee_lat, :scan_in]
  port :siclk => [:seen_bsee_lat, :siclk]
  port :soclk => [:seen_bsee_lat, :soclk]
  port [:seen_bsee_lat, :dout] => :seen_bsee
  port [:seen_bsee_lat, :scan_out] => :seen_bsee_lat_scanout

  instance :dttp_w_lat, TluRasCtlMsffCtlMacroWidth2
  port :dttp_b => [:dttp_w_lat, :din]
  port :l1clk_pm1 => [:dttp_w_lat, :l1clk]
  port :dttp_w_lat_scanin => [:dttp_w_lat, :scan_in]
  port :siclk => [:dttp_w_lat, :siclk]
  port :soclk => [:dttp_w_lat, :soclk]
  port [:dttp_w_lat, :dout] => :dttp_w_lat_dout
  port [:dttp_w_lat, :scan_out] => :dttp_w_lat_scanout

  instance :dtmh_w_lat, TluRasCtlMsffCtlMacroWidth2
  port :dtmh_b => [:dtmh_w_lat, :din]
  port :l1clk_pm1 => [:dtmh_w_lat, :l1clk]
  port :dtmh_w_lat_scanin => [:dtmh_w_lat, :scan_in]
  port :siclk => [:dtmh_w_lat, :siclk]
  port :soclk => [:dtmh_w_lat, :soclk]
  port [:dtmh_w_lat, :dout] => :dtmh_w_lat_dout
  port [:dtmh_w_lat, :scan_out] => :dtmh_w_lat_scanout

  instance :dtdp_w_lat, TluRasCtlMsffCtlMacroWidth2
  port :dtdp_b => [:dtdp_w_lat, :din]
  port :l1clk_pm1 => [:dtdp_w_lat, :l1clk]
  port :dtdp_w_lat_scanin => [:dtdp_w_lat, :scan_in]
  port :siclk => [:dtdp_w_lat, :siclk]
  port :soclk => [:dtdp_w_lat, :soclk]
  port [:dtdp_w_lat, :dout] => :dtdp_w_lat_dout
  port [:dtdp_w_lat, :scan_out] => :dtdp_w_lat_scanout

  instance :irf0_ecc_addr_w_lat, TluRasCtlMsffCtlMacroWidth5
  port :irf0_ecc_addr_b => [:irf0_ecc_addr_w_lat, :din]
  port :l1clk_pm1 => [:irf0_ecc_addr_w_lat, :l1clk]
  port :irf0_ecc_addr_w_lat_scanin => [:irf0_ecc_addr_w_lat, :scan_in]
  port :siclk => [:irf0_ecc_addr_w_lat, :siclk]
  port :soclk => [:irf0_ecc_addr_w_lat, :soclk]
  port [:irf0_ecc_addr_w_lat, :dout] => :irf0_ecc_addr_w_lat_dout
  port [:irf0_ecc_addr_w_lat, :scan_out] => :irf0_ecc_addr_w_lat_scanout

  instance :irf1_ecc_addr_w_lat, TluRasCtlMsffCtlMacroWidth5
  port :irf1_ecc_addr_b => [:irf1_ecc_addr_w_lat, :din]
  port :l1clk_pm1 => [:irf1_ecc_addr_w_lat, :l1clk]
  port :irf1_ecc_addr_w_lat_scanin => [:irf1_ecc_addr_w_lat, :scan_in]
  port :siclk => [:irf1_ecc_addr_w_lat, :siclk]
  port :soclk => [:irf1_ecc_addr_w_lat, :soclk]
  port [:irf1_ecc_addr_w_lat, :dout] => :irf1_ecc_addr_w_lat_dout
  port [:irf1_ecc_addr_w_lat, :scan_out] => :irf1_ecc_addr_w_lat_scanout

  instance :irf0_ecc_check_w_lat, TluRasCtlMsffCtlMacroWidth8
  port :irf0_ecc_check_b => [:irf0_ecc_check_w_lat, :din]
  port :l1clk_pm1 => [:irf0_ecc_check_w_lat, :l1clk]
  port :irf0_ecc_check_w_lat_scanin => [:irf0_ecc_check_w_lat, :scan_in]
  port :siclk => [:irf0_ecc_check_w_lat, :siclk]
  port :soclk => [:irf0_ecc_check_w_lat, :soclk]
  port [:irf0_ecc_check_w_lat, :dout] => :irf0_ecc_check_w_lat_dout
  port [:irf0_ecc_check_w_lat, :scan_out] => :irf0_ecc_check_w_lat_scanout

  instance :irf1_ecc_check_w_lat, TluRasCtlMsffCtlMacroWidth8
  port :irf1_ecc_check_b => [:irf1_ecc_check_w_lat, :din]
  port :l1clk_pm1 => [:irf1_ecc_check_w_lat, :l1clk]
  port :irf1_ecc_check_w_lat_scanin => [:irf1_ecc_check_w_lat, :scan_in]
  port :siclk => [:irf1_ecc_check_w_lat, :siclk]
  port :soclk => [:irf1_ecc_check_w_lat, :soclk]
  port [:irf1_ecc_check_w_lat, :dout] => :irf1_ecc_check_w_lat_dout
  port [:irf1_ecc_check_w_lat, :scan_out] => :irf1_ecc_check_w_lat_scanout

  instance :frf_ecc_addr_w_lat, TluRasCtlMsffCtlMacroWidth6
  port :fgu_ecc_addr_fx2 => [:frf_ecc_addr_w_lat, :din]
  port :l1clk => [:frf_ecc_addr_w_lat, :l1clk]
  port :frf_ecc_addr_w_lat_scanin => [:frf_ecc_addr_w_lat, :scan_in]
  port :siclk => [:frf_ecc_addr_w_lat, :siclk]
  port :soclk => [:frf_ecc_addr_w_lat, :soclk]
  port [:frf_ecc_addr_w_lat, :dout] => :frf_ecc_addr_w_lat_dout
  port [:frf_ecc_addr_w_lat, :scan_out] => :frf_ecc_addr_w_lat_scanout

  instance :frf_ecc_check_w_lat, TluRasCtlMsffCtlMacroWidth14
  port :fgu_ecc_check_fx2 => [:frf_ecc_check_w_lat, :din]
  port :l1clk => [:frf_ecc_check_w_lat, :l1clk]
  port :frf_ecc_check_w_lat_scanin => [:frf_ecc_check_w_lat, :scan_in]
  port :siclk => [:frf_ecc_check_w_lat, :siclk]
  port :soclk => [:frf_ecc_check_w_lat, :soclk]
  port [:frf_ecc_check_w_lat, :dout] => :frf_ecc_check_w_lat_dout
  port [:frf_ecc_check_w_lat, :scan_out] => :frf_ecc_check_w_lat_scanout

  instance :ecc_w1_lat, TluRasCtlMsffCtlMacroWidth2
  port :ecc_w => [:ecc_w1_lat, :din]
  port :l1clk => [:ecc_w1_lat, :l1clk]
  port :ecc_w1_lat_scanin => [:ecc_w1_lat, :scan_in]
  port :siclk => [:ecc_w1_lat, :siclk]
  port :soclk => [:ecc_w1_lat, :soclk]
  port [:ecc_w1_lat, :dout] => :ecc_w1_lat_dout
  port [:ecc_w1_lat, :scan_out] => :ecc_w1_lat_scanout

  instance :tid1_w1_lat, TluRasCtlMsffCtlMacroWidth2
  port :tid1_w1_in => [:tid1_w1_lat, :din]
  port :l1clk_pm1 => [:tid1_w1_lat, :l1clk]
  port :tid1_w1_lat_scanin => [:tid1_w1_lat, :scan_in]
  port :siclk => [:tid1_w1_lat, :siclk]
  port :soclk => [:tid1_w1_lat, :soclk]
  port [:tid1_w1_lat, :dout] => :tid1_w1_lat_dout
  port [:tid1_w1_lat, :scan_out] => :tid1_w1_lat_scanout

  instance :tid0_w1_lat, TluRasCtlMsffCtlMacroWidth2
  port :tid0_w1_in => [:tid0_w1_lat, :din]
  port :l1clk_pm1 => [:tid0_w1_lat, :l1clk]
  port :tid0_w1_lat_scanin => [:tid0_w1_lat, :scan_in]
  port :siclk => [:tid0_w1_lat, :siclk]
  port :soclk => [:tid0_w1_lat, :soclk]
  port [:tid0_w1_lat, :dout] => :tid0_w1_lat_dout
  port [:tid0_w1_lat, :scan_out] => :tid0_w1_lat_scanout

  instance :pipe_dsfsr1_lat, TluRasCtlMsffCtlMacroWidth3
  port :pipe_dsfsr1_w => [:pipe_dsfsr1_lat, :din]
  port :l1clk => [:pipe_dsfsr1_lat, :l1clk]
  port :pipe_dsfsr1_lat_scanin => [:pipe_dsfsr1_lat, :scan_in]
  port :siclk => [:pipe_dsfsr1_lat, :siclk]
  port :soclk => [:pipe_dsfsr1_lat, :soclk]
  port [:pipe_dsfsr1_lat, :dout] => :pipe_dsfsr1_lat_dout
  port [:pipe_dsfsr1_lat, :scan_out] => :pipe_dsfsr1_lat_scanout

  instance :pipe_dsfsr0_lat, TluRasCtlMsffCtlMacroWidth3
  port :pipe_dsfsr0_w => [:pipe_dsfsr0_lat, :din]
  port :l1clk => [:pipe_dsfsr0_lat, :l1clk]
  port :pipe_dsfsr0_lat_scanin => [:pipe_dsfsr0_lat, :scan_in]
  port :siclk => [:pipe_dsfsr0_lat, :siclk]
  port :soclk => [:pipe_dsfsr0_lat, :soclk]
  port [:pipe_dsfsr0_lat, :dout] => :pipe_dsfsr0_lat_dout
  port [:pipe_dsfsr0_lat, :scan_out] => :pipe_dsfsr0_lat_scanout

  instance :pipe_dsfar1_lat, TluRasCtlMsffCtlMacroWidth20
  port :pipe_dsfar1_w => [:pipe_dsfar1_lat, :din]
  port :l1clk => [:pipe_dsfar1_lat, :l1clk]
  port :pipe_dsfar1_lat_scanin => [:pipe_dsfar1_lat, :scan_in]
  port :siclk => [:pipe_dsfar1_lat, :siclk]
  port :soclk => [:pipe_dsfar1_lat, :soclk]
  port [:pipe_dsfar1_lat, :dout] => :pipe_dsfar1_lat_dout
  port [:pipe_dsfar1_lat, :scan_out] => :pipe_dsfar1_lat_scanout

  instance :pipe_dsfar0_lat, TluRasCtlMsffCtlMacroWidth20
  port :pipe_dsfar0_w => [:pipe_dsfar0_lat, :din]
  port :l1clk => [:pipe_dsfar0_lat, :l1clk]
  port :pipe_dsfar0_lat_scanin => [:pipe_dsfar0_lat, :scan_in]
  port :siclk => [:pipe_dsfar0_lat, :siclk]
  port :soclk => [:pipe_dsfar0_lat, :soclk]
  port [:pipe_dsfar0_lat, :dout] => :pipe_dsfar0_lat_dout
  port [:pipe_dsfar0_lat, :scan_out] => :pipe_dsfar0_lat_scanout

  instance :load_dsfar_lat, TluRasCtlMsffCtlMacroWidth8
  port :fls_load_dsfar => [:load_dsfar_lat, :din]
  port :l1clk => [:load_dsfar_lat, :l1clk]
  port :load_dsfar_lat_scanin => [:load_dsfar_lat, :scan_in]
  port :siclk => [:load_dsfar_lat, :siclk]
  port :soclk => [:load_dsfar_lat, :soclk]
  port [:load_dsfar_lat, :dout] => :load_dsfar_lat_dout
  port [:load_dsfar_lat, :scan_out] => :load_dsfar_lat_scanout

  instance :i_desr1_w1_lat, TluRasCtlMsffCtlMacroWidth4
  port :i_desr1_w1_in => [:i_desr1_w1_lat, :din]
  port :l1clk_pm1 => [:i_desr1_w1_lat, :l1clk]
  port :i_desr1_w1_lat_scanin => [:i_desr1_w1_lat, :scan_in]
  port :siclk => [:i_desr1_w1_lat, :siclk]
  port :soclk => [:i_desr1_w1_lat, :soclk]
  port [:i_desr1_w1_lat, :dout] => :i_desr1_w1_lat_dout
  port [:i_desr1_w1_lat, :scan_out] => :i_desr1_w1_lat_scanout

  instance :i_desr0_w1_lat, TluRasCtlMsffCtlMacroWidth4
  port :i_desr0_w1_in => [:i_desr0_w1_lat, :din]
  port :l1clk_pm1 => [:i_desr0_w1_lat, :l1clk]
  port :i_desr0_w1_lat_scanin => [:i_desr0_w1_lat, :scan_in]
  port :siclk => [:i_desr0_w1_lat, :siclk]
  port :soclk => [:i_desr0_w1_lat, :soclk]
  port [:i_desr0_w1_lat, :dout] => :i_desr0_w1_lat_dout
  port [:i_desr0_w1_lat, :scan_out] => :i_desr0_w1_lat_scanout

  instance :excp_way_lat, TluRasCtlMsffCtlMacroWidth7
  port :excp_way_lat_din => [:excp_way_lat, :din]
  port :l1clk => [:excp_way_lat, :l1clk]
  port :excp_way_lat_scanin => [:excp_way_lat, :scan_in]
  port :siclk => [:excp_way_lat, :siclk]
  port :soclk => [:excp_way_lat, :soclk]
  port [:excp_way_lat, :dout] => :excp_way_lat_dout
  port [:excp_way_lat, :scan_out] => :excp_way_lat_scanout

  instance :ic_way7_lat, TluRasCtlMsffCtlMacroWidth3
  port :ic_way7_in => [:ic_way7_lat, :din]
  port :l1clk_pm2 => [:ic_way7_lat, :l1clk]
  port :ic_way7_lat_scanin => [:ic_way7_lat, :scan_in]
  port :siclk => [:ic_way7_lat, :siclk]
  port :soclk => [:ic_way7_lat, :soclk]
  port [:ic_way7_lat, :dout] => :ic_way7_lat_dout
  port [:ic_way7_lat, :scan_out] => :ic_way7_lat_scanout

  instance :ic_way6_lat, TluRasCtlMsffCtlMacroWidth3
  port :ic_way6_in => [:ic_way6_lat, :din]
  port :l1clk_pm2 => [:ic_way6_lat, :l1clk]
  port :ic_way6_lat_scanin => [:ic_way6_lat, :scan_in]
  port :siclk => [:ic_way6_lat, :siclk]
  port :soclk => [:ic_way6_lat, :soclk]
  port [:ic_way6_lat, :dout] => :ic_way6_lat_dout
  port [:ic_way6_lat, :scan_out] => :ic_way6_lat_scanout

  instance :ic_way5_lat, TluRasCtlMsffCtlMacroWidth3
  port :ic_way5_in => [:ic_way5_lat, :din]
  port :l1clk_pm2 => [:ic_way5_lat, :l1clk]
  port :ic_way5_lat_scanin => [:ic_way5_lat, :scan_in]
  port :siclk => [:ic_way5_lat, :siclk]
  port :soclk => [:ic_way5_lat, :soclk]
  port [:ic_way5_lat, :dout] => :ic_way5_lat_dout
  port [:ic_way5_lat, :scan_out] => :ic_way5_lat_scanout

  instance :ic_way4_lat, TluRasCtlMsffCtlMacroWidth3
  port :ic_way4_in => [:ic_way4_lat, :din]
  port :l1clk_pm2 => [:ic_way4_lat, :l1clk]
  port :ic_way4_lat_scanin => [:ic_way4_lat, :scan_in]
  port :siclk => [:ic_way4_lat, :siclk]
  port :soclk => [:ic_way4_lat, :soclk]
  port [:ic_way4_lat, :dout] => :ic_way4_lat_dout
  port [:ic_way4_lat, :scan_out] => :ic_way4_lat_scanout

  instance :ic_way3_lat, TluRasCtlMsffCtlMacroWidth3
  port :ic_way3_in => [:ic_way3_lat, :din]
  port :l1clk_pm2 => [:ic_way3_lat, :l1clk]
  port :ic_way3_lat_scanin => [:ic_way3_lat, :scan_in]
  port :siclk => [:ic_way3_lat, :siclk]
  port :soclk => [:ic_way3_lat, :soclk]
  port [:ic_way3_lat, :dout] => :ic_way3_lat_dout
  port [:ic_way3_lat, :scan_out] => :ic_way3_lat_scanout

  instance :ic_way2_lat, TluRasCtlMsffCtlMacroWidth3
  port :ic_way2_in => [:ic_way2_lat, :din]
  port :l1clk_pm2 => [:ic_way2_lat, :l1clk]
  port :ic_way2_lat_scanin => [:ic_way2_lat, :scan_in]
  port :siclk => [:ic_way2_lat, :siclk]
  port :soclk => [:ic_way2_lat, :soclk]
  port [:ic_way2_lat, :dout] => :ic_way2_lat_dout
  port [:ic_way2_lat, :scan_out] => :ic_way2_lat_scanout

  instance :ic_way1_lat, TluRasCtlMsffCtlMacroWidth3
  port :ic_way1_in => [:ic_way1_lat, :din]
  port :l1clk_pm2 => [:ic_way1_lat, :l1clk]
  port :ic_way1_lat_scanin => [:ic_way1_lat, :scan_in]
  port :siclk => [:ic_way1_lat, :siclk]
  port :soclk => [:ic_way1_lat, :soclk]
  port [:ic_way1_lat, :dout] => :ic_way1_lat_dout
  port [:ic_way1_lat, :scan_out] => :ic_way1_lat_scanout

  instance :ic_way0_lat, TluRasCtlMsffCtlMacroWidth3
  port :ic_way0_in => [:ic_way0_lat, :din]
  port :l1clk_pm2 => [:ic_way0_lat, :l1clk]
  port :ic_way0_lat_scanin => [:ic_way0_lat, :scan_in]
  port :siclk => [:ic_way0_lat, :siclk]
  port :soclk => [:ic_way0_lat, :soclk]
  port [:ic_way0_lat, :dout] => :ic_way0_lat_dout
  port [:ic_way0_lat, :scan_out] => :ic_way0_lat_scanout

  instance :pc_1_w1_lat, TluRasCtlMsffCtlMacroWidth6
  port :tsd_pc_1_w => [:pc_1_w1_lat, :din]
  port :l1clk_pm1 => [:pc_1_w1_lat, :l1clk]
  port :pc_1_w1_lat_scanin => [:pc_1_w1_lat, :scan_in]
  port :siclk => [:pc_1_w1_lat, :siclk]
  port :soclk => [:pc_1_w1_lat, :soclk]
  port [:pc_1_w1_lat, :dout] => :pc_1_w1_lat_dout
  port [:pc_1_w1_lat, :scan_out] => :pc_1_w1_lat_scanout

  instance :pc_0_w1_lat, TluRasCtlMsffCtlMacroWidth6
  port :tsd_pc_0_w => [:pc_0_w1_lat, :din]
  port :l1clk_pm1 => [:pc_0_w1_lat, :l1clk]
  port :pc_0_w1_lat_scanin => [:pc_0_w1_lat, :scan_in]
  port :siclk => [:pc_0_w1_lat, :siclk]
  port :soclk => [:pc_0_w1_lat, :soclk]
  port [:pc_0_w1_lat, :dout] => :pc_0_w1_lat_dout
  port [:pc_0_w1_lat, :scan_out] => :pc_0_w1_lat_scanout

  instance :it2lc_lat, TluRasCtlMsffCtlMacroWidth8
  port :mmu_i_l2cerr => [:it2lc_lat, :din]
  port :l1clk => [:it2lc_lat, :l1clk]
  port :it2lc_lat_scanin => [:it2lc_lat, :scan_in]
  port :siclk => [:it2lc_lat, :siclk]
  port :soclk => [:it2lc_lat, :soclk]
  port [:it2lc_lat, :dout] => :it2lc_lat_dout
  port [:it2lc_lat, :scan_out] => :it2lc_lat_scanout

  instance :dt2lc_lat, TluRasCtlMsffCtlMacroWidth8
  port :mmu_d_l2cerr => [:dt2lc_lat, :din]
  port :l1clk => [:dt2lc_lat, :l1clk]
  port :dt2lc_lat_scanin => [:dt2lc_lat, :scan_in]
  port :siclk => [:dt2lc_lat, :siclk]
  port :soclk => [:dt2lc_lat, :soclk]
  port [:dt2lc_lat, :dout] => :dt2lc_lat_dout
  port [:dt2lc_lat, :scan_out] => :dt2lc_lat_scanout

  instance :tca_error_lat, TluRasCtlMsffCtlMacroWidth5
  port :tca_error_lat_din => [:tca_error_lat, :din]
  port :l1clk => [:tca_error_lat, :l1clk]
  port :tca_error_lat_scanin => [:tca_error_lat, :scan_in]
  port :siclk => [:tca_error_lat, :siclk]
  port :soclk => [:tca_error_lat, :soclk]
  port [:tca_error_lat, :dout] => :tca_error_lat_dout
  port [:tca_error_lat, :scan_out] => :tca_error_lat_scanout

  instance :l_dsfar_lat, TluRasCtlMsffCtlMacroWidth9
  port :lsu_dcerr_sfar_g => [:l_dsfar_lat, :din]
  port :l1clk => [:l_dsfar_lat, :l1clk]
  port :l_dsfar_lat_scanin => [:l_dsfar_lat, :scan_in]
  port :siclk => [:l_dsfar_lat, :siclk]
  port :soclk => [:l_dsfar_lat, :soclk]
  port [:l_dsfar_lat, :dout] => :l_dsfar_lat_dout
  port [:l_dsfar_lat, :scan_out] => :l_dsfar_lat_scanout

  instance :l_tid_lat, TluRasCtlMsffCtlMacroWidth3
  port :lsu_dcerr_tid_g => [:l_tid_lat, :din]
  port :l1clk => [:l_tid_lat, :l1clk]
  port :l_tid_lat_scanin => [:l_tid_lat, :scan_in]
  port :siclk => [:l_tid_lat, :siclk]
  port :soclk => [:l_tid_lat, :soclk]
  port [:l_tid_lat, :dout] => :l_tid_lat_dout
  port [:l_tid_lat, :scan_out] => :l_tid_lat_scanout

  instance :dcl2c_lat, TluRasCtlMsffCtlMacroWidth1
  port :lsu_dcl2c_err_g => [:dcl2c_lat, :din]
  port :l1clk => [:dcl2c_lat, :l1clk]
  port :dcl2c_lat_scanin => [:dcl2c_lat, :scan_in]
  port :siclk => [:dcl2c_lat, :siclk]
  port :soclk => [:dcl2c_lat, :soclk]
  port [:dcl2c_lat, :dout] => :dcl2c
  port [:dcl2c_lat, :scan_out] => :dcl2c_lat_scanout

  instance :dcl2u_lat, TluRasCtlMsffCtlMacroWidth1
  port :lsu_dcl2u_err_g => [:dcl2u_lat, :din]
  port :l1clk => [:dcl2u_lat, :l1clk]
  port :dcl2u_lat_scanin => [:dcl2u_lat, :scan_in]
  port :siclk => [:dcl2u_lat, :siclk]
  port :soclk => [:dcl2u_lat, :soclk]
  port [:dcl2u_lat, :dout] => :dcl2u
  port [:dcl2u_lat, :scan_out] => :dcl2u_lat_scanout

  instance :dcl2nd_lat, TluRasCtlMsffCtlMacroWidth1
  port :lsu_dcl2nd_err_g => [:dcl2nd_lat, :din]
  port :l1clk => [:dcl2nd_lat, :l1clk]
  port :dcl2nd_lat_scanin => [:dcl2nd_lat, :scan_in]
  port :siclk => [:dcl2nd_lat, :siclk]
  port :soclk => [:dcl2nd_lat, :soclk]
  port [:dcl2nd_lat, :dout] => :dcl2nd
  port [:dcl2nd_lat, :scan_out] => :dcl2nd_lat_scanout

  instance :dcsoc_lat, TluRasCtlMsffCtlMacroWidth1
  port :lsu_dcsoc_err_g => [:dcsoc_lat, :din]
  port :l1clk => [:dcsoc_lat, :l1clk]
  port :dcsoc_lat_scanin => [:dcsoc_lat, :scan_in]
  port :siclk => [:dcsoc_lat, :siclk]
  port :soclk => [:dcsoc_lat, :soclk]
  port [:dcsoc_lat, :dout] => :dcsoc
  port [:dcsoc_lat, :scan_out] => :dcsoc_lat_scanout

  instance :s_dsfar_lat, TluRasCtlMsffCtlMacroWidth5
  port :s_dsfar_lat_din => [:s_dsfar_lat, :din]
  port :l1clk => [:s_dsfar_lat, :l1clk]
  port :s_dsfar_lat_scanin => [:s_dsfar_lat, :scan_in]
  port :siclk => [:s_dsfar_lat, :siclk]
  port :soclk => [:s_dsfar_lat, :soclk]
  port [:s_dsfar_lat, :dout] => :s_dsfar_lat_dout
  port [:s_dsfar_lat, :scan_out] => :s_dsfar_lat_scanout

  instance :s_tid_lat, TluRasCtlMsffCtlMacroWidth3
  port :lsu_stberr_tid_g => [:s_tid_lat, :din]
  port :l1clk => [:s_tid_lat, :l1clk]
  port :s_tid_lat_scanin => [:s_tid_lat, :scan_in]
  port :siclk => [:s_tid_lat, :siclk]
  port :soclk => [:s_tid_lat, :soclk]
  port [:s_tid_lat, :dout] => :s_tid_lat_dout
  port [:s_tid_lat, :scan_out] => :s_tid_lat_scanout

  instance :stb_flush_lat, TluRasCtlMsffCtlMacroWidth1
  port :lsu_stb_flush_g => [:stb_flush_lat, :din]
  port :l1clk => [:stb_flush_lat, :l1clk]
  port :stb_flush_lat_scanin => [:stb_flush_lat, :scan_in]
  port :siclk => [:stb_flush_lat, :siclk]
  port :soclk => [:stb_flush_lat, :soclk]
  port [:stb_flush_lat, :dout] => :stb_flush
  port [:stb_flush_lat, :scan_out] => :stb_flush_lat_scanout

  instance :sbdlc_lat, TluRasCtlMsffCtlMacroWidth1
  port :lsu_sbdlc_err_g => [:sbdlc_lat, :din]
  port :l1clk => [:sbdlc_lat, :l1clk]
  port :sbdlc_lat_scanin => [:sbdlc_lat, :scan_in]
  port :siclk => [:sbdlc_lat, :siclk]
  port :soclk => [:sbdlc_lat, :soclk]
  port [:sbdlc_lat, :dout] => :sbdlc
  port [:sbdlc_lat, :scan_out] => :sbdlc_lat_scanout

  instance :sbdlu_lat, TluRasCtlMsffCtlMacroWidth1
  port :lsu_sbdlu_err_g => [:sbdlu_lat, :din]
  port :l1clk => [:sbdlu_lat, :l1clk]
  port :sbdlu_lat_scanin => [:sbdlu_lat, :scan_in]
  port :siclk => [:sbdlu_lat, :siclk]
  port :soclk => [:sbdlu_lat, :soclk]
  port [:sbdlu_lat, :dout] => :sbdlu
  port [:sbdlu_lat, :scan_out] => :sbdlu_lat_scanout

  instance :isfsr_7_lat, TluRasCtlMsffCtlMacroWidth3
  port :isfsr_7_in => [:isfsr_7_lat, :din]
  port :l1clk => [:isfsr_7_lat, :l1clk]
  port :isfsr_7_lat_wmr_scanin => [:isfsr_7_lat, :scan_in]
  port :spc_aclk_wmr => [:isfsr_7_lat, :siclk]
  port :soclk => [:isfsr_7_lat, :soclk]
  port [:isfsr_7_lat, :dout] => :isfsr_7_lat_dout
  port [:isfsr_7_lat, :scan_out] => :isfsr_7_lat_wmr_scanout

  instance :isfsr_6_lat, TluRasCtlMsffCtlMacroWidth3
  port :isfsr_6_in => [:isfsr_6_lat, :din]
  port :l1clk => [:isfsr_6_lat, :l1clk]
  port :isfsr_6_lat_wmr_scanin => [:isfsr_6_lat, :scan_in]
  port :spc_aclk_wmr => [:isfsr_6_lat, :siclk]
  port :soclk => [:isfsr_6_lat, :soclk]
  port [:isfsr_6_lat, :dout] => :isfsr_6_lat_dout
  port [:isfsr_6_lat, :scan_out] => :isfsr_6_lat_wmr_scanout

  instance :isfsr_5_lat, TluRasCtlMsffCtlMacroWidth3
  port :isfsr_5_in => [:isfsr_5_lat, :din]
  port :l1clk => [:isfsr_5_lat, :l1clk]
  port :isfsr_5_lat_wmr_scanin => [:isfsr_5_lat, :scan_in]
  port :spc_aclk_wmr => [:isfsr_5_lat, :siclk]
  port :soclk => [:isfsr_5_lat, :soclk]
  port [:isfsr_5_lat, :dout] => :isfsr_5_lat_dout
  port [:isfsr_5_lat, :scan_out] => :isfsr_5_lat_wmr_scanout

  instance :isfsr_4_lat, TluRasCtlMsffCtlMacroWidth3
  port :isfsr_4_in => [:isfsr_4_lat, :din]
  port :l1clk => [:isfsr_4_lat, :l1clk]
  port :isfsr_4_lat_wmr_scanin => [:isfsr_4_lat, :scan_in]
  port :spc_aclk_wmr => [:isfsr_4_lat, :siclk]
  port :soclk => [:isfsr_4_lat, :soclk]
  port [:isfsr_4_lat, :dout] => :isfsr_4_lat_dout
  port [:isfsr_4_lat, :scan_out] => :isfsr_4_lat_wmr_scanout

  instance :isfsr_3_lat, TluRasCtlMsffCtlMacroWidth3
  port :isfsr_3_in => [:isfsr_3_lat, :din]
  port :l1clk => [:isfsr_3_lat, :l1clk]
  port :isfsr_3_lat_wmr_scanin => [:isfsr_3_lat, :scan_in]
  port :spc_aclk_wmr => [:isfsr_3_lat, :siclk]
  port :soclk => [:isfsr_3_lat, :soclk]
  port [:isfsr_3_lat, :dout] => :isfsr_3_lat_dout
  port [:isfsr_3_lat, :scan_out] => :isfsr_3_lat_wmr_scanout

  instance :isfsr_2_lat, TluRasCtlMsffCtlMacroWidth3
  port :isfsr_2_in => [:isfsr_2_lat, :din]
  port :l1clk => [:isfsr_2_lat, :l1clk]
  port :isfsr_2_lat_wmr_scanin => [:isfsr_2_lat, :scan_in]
  port :spc_aclk_wmr => [:isfsr_2_lat, :siclk]
  port :soclk => [:isfsr_2_lat, :soclk]
  port [:isfsr_2_lat, :dout] => :isfsr_2_lat_dout
  port [:isfsr_2_lat, :scan_out] => :isfsr_2_lat_wmr_scanout

  instance :isfsr_1_lat, TluRasCtlMsffCtlMacroWidth3
  port :isfsr_1_in => [:isfsr_1_lat, :din]
  port :l1clk => [:isfsr_1_lat, :l1clk]
  port :isfsr_1_lat_wmr_scanin => [:isfsr_1_lat, :scan_in]
  port :spc_aclk_wmr => [:isfsr_1_lat, :siclk]
  port :soclk => [:isfsr_1_lat, :soclk]
  port [:isfsr_1_lat, :dout] => :isfsr_1_lat_dout
  port [:isfsr_1_lat, :scan_out] => :isfsr_1_lat_wmr_scanout

  instance :isfsr_0_lat, TluRasCtlMsffCtlMacroWidth3
  port :isfsr_0_in => [:isfsr_0_lat, :din]
  port :l1clk => [:isfsr_0_lat, :l1clk]
  port :isfsr_0_lat_wmr_scanin => [:isfsr_0_lat, :scan_in]
  port :spc_aclk_wmr => [:isfsr_0_lat, :siclk]
  port :soclk => [:isfsr_0_lat, :soclk]
  port [:isfsr_0_lat, :dout] => :isfsr_0_lat_dout
  port [:isfsr_0_lat, :scan_out] => :isfsr_0_lat_wmr_scanout

  instance :dsfsr_7_lat, TluRasCtlMsffCtlMacroWidth4
  port :dsfsr_7_in => [:dsfsr_7_lat, :din]
  port :l1clk => [:dsfsr_7_lat, :l1clk]
  port :dsfsr_7_lat_wmr_scanin => [:dsfsr_7_lat, :scan_in]
  port :spc_aclk_wmr => [:dsfsr_7_lat, :siclk]
  port :soclk => [:dsfsr_7_lat, :soclk]
  port [:dsfsr_7_lat, :dout] => :dsfsr_7_lat_dout
  port [:dsfsr_7_lat, :scan_out] => :dsfsr_7_lat_wmr_scanout

  instance :dsfsr_6_lat, TluRasCtlMsffCtlMacroWidth4
  port :dsfsr_6_in => [:dsfsr_6_lat, :din]
  port :l1clk => [:dsfsr_6_lat, :l1clk]
  port :dsfsr_6_lat_wmr_scanin => [:dsfsr_6_lat, :scan_in]
  port :spc_aclk_wmr => [:dsfsr_6_lat, :siclk]
  port :soclk => [:dsfsr_6_lat, :soclk]
  port [:dsfsr_6_lat, :dout] => :dsfsr_6_lat_dout
  port [:dsfsr_6_lat, :scan_out] => :dsfsr_6_lat_wmr_scanout

  instance :dsfsr_5_lat, TluRasCtlMsffCtlMacroWidth4
  port :dsfsr_5_in => [:dsfsr_5_lat, :din]
  port :l1clk => [:dsfsr_5_lat, :l1clk]
  port :dsfsr_5_lat_wmr_scanin => [:dsfsr_5_lat, :scan_in]
  port :spc_aclk_wmr => [:dsfsr_5_lat, :siclk]
  port :soclk => [:dsfsr_5_lat, :soclk]
  port [:dsfsr_5_lat, :dout] => :dsfsr_5_lat_dout
  port [:dsfsr_5_lat, :scan_out] => :dsfsr_5_lat_wmr_scanout

  instance :dsfsr_4_lat, TluRasCtlMsffCtlMacroWidth4
  port :dsfsr_4_in => [:dsfsr_4_lat, :din]
  port :l1clk => [:dsfsr_4_lat, :l1clk]
  port :dsfsr_4_lat_wmr_scanin => [:dsfsr_4_lat, :scan_in]
  port :spc_aclk_wmr => [:dsfsr_4_lat, :siclk]
  port :soclk => [:dsfsr_4_lat, :soclk]
  port [:dsfsr_4_lat, :dout] => :dsfsr_4_lat_dout
  port [:dsfsr_4_lat, :scan_out] => :dsfsr_4_lat_wmr_scanout

  instance :dsfsr_3_lat, TluRasCtlMsffCtlMacroWidth4
  port :dsfsr_3_in => [:dsfsr_3_lat, :din]
  port :l1clk => [:dsfsr_3_lat, :l1clk]
  port :dsfsr_3_lat_wmr_scanin => [:dsfsr_3_lat, :scan_in]
  port :spc_aclk_wmr => [:dsfsr_3_lat, :siclk]
  port :soclk => [:dsfsr_3_lat, :soclk]
  port [:dsfsr_3_lat, :dout] => :dsfsr_3_lat_dout
  port [:dsfsr_3_lat, :scan_out] => :dsfsr_3_lat_wmr_scanout

  instance :dsfsr_2_lat, TluRasCtlMsffCtlMacroWidth4
  port :dsfsr_2_in => [:dsfsr_2_lat, :din]
  port :l1clk => [:dsfsr_2_lat, :l1clk]
  port :dsfsr_2_lat_wmr_scanin => [:dsfsr_2_lat, :scan_in]
  port :spc_aclk_wmr => [:dsfsr_2_lat, :siclk]
  port :soclk => [:dsfsr_2_lat, :soclk]
  port [:dsfsr_2_lat, :dout] => :dsfsr_2_lat_dout
  port [:dsfsr_2_lat, :scan_out] => :dsfsr_2_lat_wmr_scanout

  instance :dsfsr_1_lat, TluRasCtlMsffCtlMacroWidth4
  port :dsfsr_1_in => [:dsfsr_1_lat, :din]
  port :l1clk => [:dsfsr_1_lat, :l1clk]
  port :dsfsr_1_lat_wmr_scanin => [:dsfsr_1_lat, :scan_in]
  port :spc_aclk_wmr => [:dsfsr_1_lat, :siclk]
  port :soclk => [:dsfsr_1_lat, :soclk]
  port [:dsfsr_1_lat, :dout] => :dsfsr_1_lat_dout
  port [:dsfsr_1_lat, :scan_out] => :dsfsr_1_lat_wmr_scanout

  instance :dsfsr_0_lat, TluRasCtlMsffCtlMacroWidth4
  port :dsfsr_0_in => [:dsfsr_0_lat, :din]
  port :l1clk => [:dsfsr_0_lat, :l1clk]
  port :dsfsr_0_lat_wmr_scanin => [:dsfsr_0_lat, :scan_in]
  port :spc_aclk_wmr => [:dsfsr_0_lat, :siclk]
  port :soclk => [:dsfsr_0_lat, :soclk]
  port [:dsfsr_0_lat, :dout] => :dsfsr_0_lat_dout
  port [:dsfsr_0_lat, :scan_out] => :dsfsr_0_lat_wmr_scanout

  instance :asi_rd_ctl_lat, TluRasCtlMsffCtlMacroWidth8
  port :asi_rd_ctl_lat_din => [:asi_rd_ctl_lat, :din]
  port :l1clk => [:asi_rd_ctl_lat, :l1clk]
  port :asi_rd_ctl_lat_scanin => [:asi_rd_ctl_lat, :scan_in]
  port :siclk => [:asi_rd_ctl_lat, :siclk]
  port :soclk => [:asi_rd_ctl_lat, :soclk]
  port [:asi_rd_ctl_lat, :dout] => :asi_rd_ctl_lat_dout
  port [:asi_rd_ctl_lat, :scan_out] => :asi_rd_ctl_lat_scanout

  instance :dcvp_lat, TluRasCtlMsffCtlMacroWidth1
  port :lsu_dcvp_err_g => [:dcvp_lat, :din]
  port :l1clk => [:dcvp_lat, :l1clk]
  port :dcvp_lat_scanin => [:dcvp_lat, :scan_in]
  port :siclk => [:dcvp_lat, :siclk]
  port :soclk => [:dcvp_lat, :soclk]
  port [:dcvp_lat, :dout] => :dcvp
  port [:dcvp_lat, :scan_out] => :dcvp_lat_scanout

  instance :dctp_lat, TluRasCtlMsffCtlMacroWidth1
  port :lsu_dctp_err_g => [:dctp_lat, :din]
  port :l1clk => [:dctp_lat, :l1clk]
  port :dctp_lat_scanin => [:dctp_lat, :scan_in]
  port :siclk => [:dctp_lat, :siclk]
  port :soclk => [:dctp_lat, :soclk]
  port [:dctp_lat, :dout] => :dctp
  port [:dctp_lat, :scan_out] => :dctp_lat_scanout

  instance :dctm_lat, TluRasCtlMsffCtlMacroWidth1
  port :lsu_dcmh_err_g => [:dctm_lat, :din]
  port :l1clk => [:dctm_lat, :l1clk]
  port :dctm_lat_scanin => [:dctm_lat, :scan_in]
  port :siclk => [:dctm_lat, :siclk]
  port :soclk => [:dctm_lat, :soclk]
  port [:dctm_lat, :dout] => :dctm
  port [:dctm_lat, :scan_out] => :dctm_lat_scanout

  instance :dcdp_lat, TluRasCtlMsffCtlMacroWidth1
  port :lsu_dcdp_err_g => [:dcdp_lat, :din]
  port :l1clk => [:dcdp_lat, :l1clk]
  port :dcdp_lat_scanin => [:dcdp_lat, :scan_in]
  port :siclk => [:dcdp_lat, :siclk]
  port :soclk => [:dcdp_lat, :soclk]
  port [:dcdp_lat, :dout] => :dcdp
  port [:dcdp_lat, :scan_out] => :dcdp_lat_scanout

  instance :cxi_lat, TluRasCtlMsffCtlMacroWidth8
  port :cxi_lat_din => [:cxi_lat, :din]
  port :l1clk => [:cxi_lat, :l1clk]
  port :cxi_lat_scanin => [:cxi_lat, :scan_in]
  port :siclk => [:cxi_lat, :siclk]
  port :soclk => [:cxi_lat, :soclk]
  port [:cxi_lat, :dout] => :cxi_lat_dout
  port [:cxi_lat, :scan_out] => :cxi_lat_scanout

  instance :sbdpc_lat, TluRasCtlMsffCtlMacroWidth1
  port :lsu_sbdpc_err_g => [:sbdpc_lat, :din]
  port :l1clk => [:sbdpc_lat, :l1clk]
  port :sbdpc_lat_scanin => [:sbdpc_lat, :scan_in]
  port :siclk => [:sbdpc_lat, :siclk]
  port :soclk => [:sbdpc_lat, :soclk]
  port [:sbdpc_lat, :dout] => :sbdpc
  port [:sbdpc_lat, :scan_out] => :sbdpc_lat_scanout

  instance :sbdpu_lat, TluRasCtlMsffCtlMacroWidth1
  port :lsu_sbdpu_err_g => [:sbdpu_lat, :din]
  port :l1clk => [:sbdpu_lat, :l1clk]
  port :sbdpu_lat_scanin => [:sbdpu_lat, :scan_in]
  port :siclk => [:sbdpu_lat, :siclk]
  port :soclk => [:sbdpu_lat, :soclk]
  port [:sbdpu_lat, :dout] => :sbdpu
  port [:sbdpu_lat, :scan_out] => :sbdpu_lat_scanout

  instance :mamu_err_lat, TluRasCtlMsffCtlMacroWidth12
  port :mamu_err_lat_din => [:mamu_err_lat, :din]
  port :l1clk => [:mamu_err_lat, :l1clk]
  port :mamu_err_lat_scanin => [:mamu_err_lat, :scan_in]
  port :siclk => [:mamu_err_lat, :siclk]
  port :soclk => [:mamu_err_lat, :soclk]
  port [:mamu_err_lat, :dout] => :mamu_err_lat_dout
  port [:mamu_err_lat, :scan_out] => :mamu_err_lat_scanout

  instance :ma_tid_lat, TluRasCtlMsffCtlMacroWidth3
  port :spu_tlu_ma_int_req => [:ma_tid_lat, :din]
  port :l1clk => [:ma_tid_lat, :l1clk]
  port :ma_tid_lat_scanin => [:ma_tid_lat, :scan_in]
  port :siclk => [:ma_tid_lat, :siclk]
  port :soclk => [:ma_tid_lat, :soclk]
  port [:ma_tid_lat, :dout] => :ma_tid_lat_dout
  port [:ma_tid_lat, :scan_out] => :ma_tid_lat_scanout

  instance :cwq_tid_lat, TluRasCtlMsffCtlMacroWidth3
  port :spu_tlu_cwq_int_req => [:cwq_tid_lat, :din]
  port :l1clk => [:cwq_tid_lat, :l1clk]
  port :cwq_tid_lat_scanin => [:cwq_tid_lat, :scan_in]
  port :siclk => [:cwq_tid_lat, :siclk]
  port :soclk => [:cwq_tid_lat, :soclk]
  port [:cwq_tid_lat, :dout] => :cwq_tid_lat_dout
  port [:cwq_tid_lat, :scan_out] => :cwq_tid_lat_scanout

  instance :spu_error_lat, TluRasCtlMsffCtlMacroWidth6
  port :spu_tlu_l2_error => [:spu_error_lat, :din]
  port :l1clk => [:spu_error_lat, :l1clk]
  port :spu_error_lat_scanin => [:spu_error_lat, :scan_in]
  port :siclk => [:spu_error_lat, :siclk]
  port :soclk => [:spu_error_lat, :soclk]
  port [:spu_error_lat, :dout] => :spu_error_lat_dout
  port [:spu_error_lat, :scan_out] => :spu_error_lat_scanout

  instance :sbdiou_lat, TluRasCtlMsffCtlMacroWidth1
  port :lsu_sbdiou_err_g => [:sbdiou_lat, :din]
  port :l1clk => [:sbdiou_lat, :l1clk]
  port :sbdiou_lat_scanin => [:sbdiou_lat, :scan_in]
  port :siclk => [:sbdiou_lat, :siclk]
  port :soclk => [:sbdiou_lat, :soclk]
  port [:sbdiou_lat, :dout] => :sbdiou
  port [:sbdiou_lat, :scan_out] => :sbdiou_lat_scanout

  instance :sbapp_lat, TluRasCtlMsffCtlMacroWidth1
  port :lsu_sbapp_err_g => [:sbapp_lat, :din]
  port :l1clk => [:sbapp_lat, :l1clk]
  port :sbapp_lat_scanin => [:sbapp_lat, :scan_in]
  port :siclk => [:sbapp_lat, :siclk]
  port :soclk => [:sbapp_lat, :soclk]
  port [:sbapp_lat, :dout] => :sbapp
  port [:sbapp_lat, :scan_out] => :sbapp_lat_scanout

  instance :event_1_lat, TluRasCtlMsffCtlMacroWidth8
  port :error_event_1_in => [:event_1_lat, :din]
  port :l1clk => [:event_1_lat, :l1clk]
  port :event_1_lat_scanin => [:event_1_lat, :scan_in]
  port :siclk => [:event_1_lat, :siclk]
  port :soclk => [:event_1_lat, :soclk]
  port [:event_1_lat, :dout] => :event_1_lat_dout
  port [:event_1_lat, :scan_out] => :event_1_lat_scanout

  instance :event_0_lat, TluRasCtlMsffCtlMacroWidth8
  port :error_event_0_in => [:event_0_lat, :din]
  port :l1clk => [:event_0_lat, :l1clk]
  port :event_0_lat_scanin => [:event_0_lat, :scan_in]
  port :siclk => [:event_0_lat, :siclk]
  port :soclk => [:event_0_lat, :soclk]
  port [:event_0_lat, :dout] => :event_0_lat_dout
  port [:event_0_lat, :scan_out] => :event_0_lat_scanout

  instance :spares, TluRasCtlSpareCtlMacroNum16
  port :l1clk => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  instance :spare0_lat, TluRasCtlMsffCtlMacroWidth1
  port :spare0_lat_din => [:spare0_lat, :din]
  port :l1clk => [:spare0_lat, :l1clk]
  port :spare0_lat_scanin => [:spare0_lat, :scan_in]
  port :siclk => [:spare0_lat, :siclk]
  port :soclk => [:spare0_lat, :soclk]
  port [:spare0_lat, :dout] => :spare0_unused
  port [:spare0_lat, :scan_out] => :spare0_lat_scanout

  instance :spare1_lat, TluRasCtlMsffCtlMacroWidth1
  port :spare1_lat_din => [:spare1_lat, :din]
  port :l1clk => [:spare1_lat, :l1clk]
  port :spare1_lat_scanin => [:spare1_lat, :scan_in]
  port :siclk => [:spare1_lat, :siclk]
  port :soclk => [:spare1_lat, :soclk]
  port [:spare1_lat, :dout] => :spare1_unused
  port [:spare1_lat, :scan_out] => :spare1_lat_scanout

  instance :spare2_lat, TluRasCtlMsffCtlMacroWidth1
  port :spare2_lat_din => [:spare2_lat, :din]
  port :l1clk => [:spare2_lat, :l1clk]
  port :spare2_lat_scanin => [:spare2_lat, :scan_in]
  port :siclk => [:spare2_lat, :siclk]
  port :soclk => [:spare2_lat, :soclk]
  port [:spare2_lat, :dout] => :spare2_unused
  port [:spare2_lat, :scan_out] => :spare2_lat_scanout

  instance :spare3_lat, TluRasCtlMsffCtlMacroWidth1
  port :spare3_lat_din => [:spare3_lat, :din]
  port :l1clk => [:spare3_lat, :l1clk]
  port :spare3_lat_scanin => [:spare3_lat, :scan_in]
  port :siclk => [:spare3_lat, :siclk]
  port :soclk => [:spare3_lat, :soclk]
  port [:spare3_lat, :dout] => :spare3_unused
  port [:spare3_lat, :scan_out] => :spare3_lat_scanout

  instance :spare4_lat, TluRasCtlMsffCtlMacroWidth1
  port :spare4_lat_din => [:spare4_lat, :din]
  port :l1clk => [:spare4_lat, :l1clk]
  port :spare4_lat_scanin => [:spare4_lat, :scan_in]
  port :siclk => [:spare4_lat, :siclk]
  port :soclk => [:spare4_lat, :soclk]
  port [:spare4_lat, :dout] => :spare4_unused
  port [:spare4_lat, :scan_out] => :spare4_lat_scanout

  instance :spare5_lat, TluRasCtlMsffCtlMacroWidth1
  port :spare5_lat_din => [:spare5_lat, :din]
  port :l1clk => [:spare5_lat, :l1clk]
  port :spare5_lat_scanin => [:spare5_lat, :scan_in]
  port :siclk => [:spare5_lat, :siclk]
  port :soclk => [:spare5_lat, :soclk]
  port [:spare5_lat, :dout] => :spare5_unused
  port [:spare5_lat, :scan_out] => :spare5_lat_scanout

  instance :spare6_lat, TluRasCtlMsffCtlMacroWidth1
  port :spare6_lat_din => [:spare6_lat, :din]
  port :l1clk => [:spare6_lat, :l1clk]
  port :spare6_lat_scanin => [:spare6_lat, :scan_in]
  port :siclk => [:spare6_lat, :siclk]
  port :soclk => [:spare6_lat, :soclk]
  port [:spare6_lat, :dout] => :spare6_unused
  port [:spare6_lat, :scan_out] => :spare6_lat_scanout

  instance :spare7_lat, TluRasCtlMsffCtlMacroWidth1
  port :spare7_lat_din => [:spare7_lat, :din]
  port :l1clk => [:spare7_lat, :l1clk]
  port :spare7_lat_scanin => [:spare7_lat, :scan_in]
  port :siclk => [:spare7_lat, :siclk]
  port :soclk => [:spare7_lat, :soclk]
  port [:spare7_lat, :dout] => :spare7_unused
  port [:spare7_lat, :scan_out] => :spare7_lat_scanout

  instance :spare8_lat, TluRasCtlMsffCtlMacroWidth1
  port :spare8_lat_din => [:spare8_lat, :din]
  port :l1clk => [:spare8_lat, :l1clk]
  port :spare8_lat_scanin => [:spare8_lat, :scan_in]
  port :siclk => [:spare8_lat, :siclk]
  port :soclk => [:spare8_lat, :soclk]
  port [:spare8_lat, :dout] => :spare8_unused
  port [:spare8_lat, :scan_out] => :spare8_lat_scanout

  instance :spare9_lat, TluRasCtlMsffCtlMacroWidth1
  port :spare9_lat_din => [:spare9_lat, :din]
  port :l1clk => [:spare9_lat, :l1clk]
  port :spare9_lat_scanin => [:spare9_lat, :scan_in]
  port :siclk => [:spare9_lat, :siclk]
  port :soclk => [:spare9_lat, :soclk]
  port [:spare9_lat, :dout] => :spare9_unused
  port [:spare9_lat, :scan_out] => :spare9_lat_scanout

  instance :spare10_lat, TluRasCtlMsffCtlMacroWidth1
  port :spare10_lat_din => [:spare10_lat, :din]
  port :l1clk => [:spare10_lat, :l1clk]
  port :spare10_lat_scanin => [:spare10_lat, :scan_in]
  port :siclk => [:spare10_lat, :siclk]
  port :soclk => [:spare10_lat, :soclk]
  port [:spare10_lat, :dout] => :spare10_unused
  port [:spare10_lat, :scan_out] => :spare10_lat_scanout

  instance :spare11_lat, TluRasCtlMsffCtlMacroWidth1
  port :spare11_lat_din => [:spare11_lat, :din]
  port :l1clk => [:spare11_lat, :l1clk]
  port :spare11_lat_scanin => [:spare11_lat, :scan_in]
  port :siclk => [:spare11_lat, :siclk]
  port :soclk => [:spare11_lat, :soclk]
  port [:spare11_lat, :dout] => :spare11_unused
  port [:spare11_lat, :scan_out] => :spare11_lat_scanout

  instance :spare12_lat, TluRasCtlMsffCtlMacroWidth1
  port :spare12_lat_din => [:spare12_lat, :din]
  port :l1clk => [:spare12_lat, :l1clk]
  port :spare12_lat_scanin => [:spare12_lat, :scan_in]
  port :siclk => [:spare12_lat, :siclk]
  port :soclk => [:spare12_lat, :soclk]
  port [:spare12_lat, :dout] => :spare12_unused
  port [:spare12_lat, :scan_out] => :spare12_lat_scanout

  instance :spare13_lat, TluRasCtlMsffCtlMacroWidth1
  port :spare13_lat_din => [:spare13_lat, :din]
  port :l1clk => [:spare13_lat, :l1clk]
  port :spare13_lat_scanin => [:spare13_lat, :scan_in]
  port :siclk => [:spare13_lat, :siclk]
  port :soclk => [:spare13_lat, :soclk]
  port [:spare13_lat, :dout] => :spare13_unused
  port [:spare13_lat, :scan_out] => :spare13_lat_scanout

  instance :spare14_lat, TluRasCtlMsffCtlMacroWidth1
  port :spare14_lat_din => [:spare14_lat, :din]
  port :l1clk => [:spare14_lat, :l1clk]
  port :spare14_lat_scanin => [:spare14_lat, :scan_in]
  port :siclk => [:spare14_lat, :siclk]
  port :soclk => [:spare14_lat, :soclk]
  port [:spare14_lat, :dout] => :spare14_unused
  port [:spare14_lat, :scan_out] => :spare14_lat_scanout

  instance :spare15_lat, TluRasCtlMsffCtlMacroWidth1
  port :spare15_lat_din => [:spare15_lat, :din]
  port :l1clk => [:spare15_lat, :l1clk]
  port :spare15_lat_scanin => [:spare15_lat, :scan_in]
  port :siclk => [:spare15_lat, :siclk]
  port :soclk => [:spare15_lat, :soclk]
  port [:spare15_lat, :dout] => :spare15_unused
  port [:spare15_lat, :scan_out] => :spare15_lat_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    l1en_any_b2w <= reduce_or(cat(inst_valid_b, lsu_block_store_b, w_en, w1_en, (~lsu_tlu_pmen)))
    l1en_pm2 <= (excp_way_valid | (~lsu_tlu_pmen))
    twocycle_inst_m <= ((lsu_tlu_twocycle_m.replicate(2) & dec_lsu_inst_m) & dec_inst_valid_m)
    _twocycle_inst_b_1 = (((ptwocycle_inst_b | (fgu_pdist_beat2_fx1.replicate(2) & fgu_inst_b)) & (~dec_flush_b)) & (~fls_irf_cecc_b))
    twocycle_inst_b <= (_twocycle_inst_b_1 & (~fls_irf_uecc_b))
    inst_valid_m <= (dec_inst_valid_m | twocycle_inst_b)
    w_en_in <= reduce_or(cat(inst_valid_b, lsu_block_store_b))
    _flush_b_2 = (((fls_flush[7] & (tid1_b[1] & tid1_b[0])) | (fls_flush[6] & (tid1_b[1] & (~tid1_b[0])))) | (fls_flush[5] & ((~tid1_b[1]) & tid1_b[0])))
    _flush_b_3 = (((fls_flush[3] & (tid0_b[1] & tid0_b[0])) | (fls_flush[2] & (tid0_b[1] & (~tid0_b[0])))) | (fls_flush[1] & ((~tid0_b[1]) & tid0_b[0])))
    flush_b <= cat(
      (_flush_b_2 | (fls_flush[4] & ((~tid1_b[1]) & (~tid1_b[0])))),
      (_flush_b_3 | (fls_flush[0] & ((~tid0_b[1]) & (~tid0_b[0]))))
    )
    inst_valid_w_in <= ((inst_valid_b & (~dec_flush_b)) & (~flush_b))
    block_store_w_in <= lsu_block_store_b
    block_store_w <= (pblock_store_w & (~seen_bsee.replicate(8)))
    inst_valid_w <= (pre_inst_valid_w & (~fls_disrupting_flush_w))
    tid1_m <= ((dec_tid1_m & (~twocycle_inst_b[1]).replicate(2)) | (tid1_b & twocycle_inst_b[1].replicate(2)))
    tid0_m <= ((dec_tid0_m & (~twocycle_inst_b[0]).replicate(2)) | (tid0_b & twocycle_inst_b[0].replicate(2)))
    tid_dec_b <= cat(
      (tid1_b[1] & tid1_b[0]), (tid1_b[1] & (~tid1_b[0])), ((~tid1_b[1]) & tid1_b[0]),
      ((~tid1_b[1]) & (~tid1_b[0])), (tid0_b[1] & tid0_b[0]), (tid0_b[1] & (~tid0_b[0])),
      ((~tid0_b[1]) & tid0_b[0]), ((~tid0_b[1]) & (~tid0_b[0]))
    )
    _tid_dec_w_4 = cat(
      (tid1_w[1] & tid1_w[0]), (tid1_w[1] & (~tid1_w[0])), ((~tid1_w[1]) & tid1_w[0]),
      ((~tid1_w[1]) & (~tid1_w[0])), (tid0_w[1] & tid0_w[0]), (tid0_w[1] & (~tid0_w[0])),
      ((~tid0_w[1]) & tid0_w[0]), ((~tid0_w[1]) & (~tid0_w[0]))
    )
    tid_dec_w <= ((_tid_dec_w_4 & cat(inst_valid_w[1].replicate(4), inst_valid_w[0].replicate(4))) | block_store_w)
    fgu_inst_m <= ((dec_fgu_inst_m & dec_inst_valid_m) | (fgu_inst_b & twocycle_inst_b))
    fgu_inst_w <= (pfgu_inst_w | cat(reduce_or(block_store_w[7..4]), reduce_or(block_store_w[3..0])))
    lsu_inst_m <= (dec_lsu_inst_m & dec_inst_valid_m)
    ittp_m <= (cat((dec_exc1_m == lit(7, width: 5)), (dec_exc0_m == lit(7, width: 5))) & dec_inst_valid_m)
    ittm_m <= (cat((dec_exc1_m == lit(9, width: 5)), (dec_exc0_m == lit(9, width: 5))) & dec_inst_valid_m)
    itdp_m <= (cat((dec_exc1_m == lit(31, width: 5)), (dec_exc0_m == lit(31, width: 5))) & dec_inst_valid_m)
    _icl2u_m_5 = cat(
      ((dec_exc1_m == lit(15, width: 5)) | (dec_exc1_m == lit(23, width: 5))),
      ((dec_exc0_m == lit(15, width: 5)) | (dec_exc0_m == lit(23, width: 5)))
    )
    icl2u_m <= (_icl2u_m_5 & dec_inst_valid_m)
    _icl2nd_m_6 = cat(
      ((dec_exc1_m == lit(16, width: 5)) | (dec_exc1_m == lit(24, width: 5))),
      ((dec_exc0_m == lit(16, width: 5)) | (dec_exc0_m == lit(24, width: 5)))
    )
    icl2nd_m <= (_icl2nd_m_6 & dec_inst_valid_m)
    _i_isfsr1_m_7 = (((ittm_m[1].replicate(3) & lit(1, width: 3)) | (ittp_m[1].replicate(3) & lit(2, width: 3))) | (itdp_m[1].replicate(3) & lit(3, width: 3)))
    i_isfsr1_m <= ((_i_isfsr1_m_7 | (icl2u_m[1].replicate(3) & lit(1, width: 3))) | (icl2nd_m[1].replicate(3) & lit(2, width: 3)))
    _i_isfsr0_m_8 = (((ittm_m[0].replicate(3) & lit(1, width: 3)) | (ittp_m[0].replicate(3) & lit(2, width: 3))) | (itdp_m[0].replicate(3) & lit(3, width: 3)))
    i_isfsr0_m <= ((_i_isfsr0_m_8 | (icl2u_m[0].replicate(3) & lit(1, width: 3))) | (icl2nd_m[0].replicate(3) & lit(2, width: 3)))
    icvp_m <= (cat((dec_exc1_m == lit(10, width: 5)), (dec_exc0_m == lit(10, width: 5))) & dec_inst_valid_m)
    ictp_m <= (cat((dec_exc1_m == lit(11, width: 5)), (dec_exc0_m == lit(11, width: 5))) & dec_inst_valid_m)
    ictm_m <= (cat((dec_exc1_m == lit(12, width: 5)), (dec_exc0_m == lit(12, width: 5))) & dec_inst_valid_m)
    _icl2c_m_9 = cat(
      ((dec_exc1_m == lit(14, width: 5)) | (dec_exc1_m == lit(30, width: 5))),
      ((dec_exc0_m == lit(14, width: 5)) | (dec_exc0_m == lit(30, width: 5)))
    )
    icl2c_m <= (_icl2c_m_9 & dec_inst_valid_m)
    _icdp_m_10 = ((((((dec_icache_perr_m & (~icvp_m)) & (~ictp_m)) & (~ictm_m)) & (~ittp_m)) & (~ittm_m)) & (~itdp_m))
    _icdp_m_11 = ((((~dec_exc1_m[2]) & dec_exc1_m[1]) | ((~dec_exc1_m[2]) & dec_exc1_m[0])) | ((((~dec_exc1_m[4]) & dec_exc1_m[2]) & (~dec_exc1_m[1])) & (~dec_exc1_m[0])))
    _icdp_m_12 = ((((~dec_exc0_m[2]) & dec_exc0_m[1]) | ((~dec_exc0_m[2]) & dec_exc0_m[0])) | ((((~dec_exc0_m[4]) & dec_exc0_m[2]) & (~dec_exc0_m[1])) & (~dec_exc0_m[0])))
    icdp_m <= (((_icdp_m_10 & (~icl2c_m)) & (~cat(_icdp_m_11, _icdp_m_12))) & dec_inst_valid_m)
    _i_desr1_m_13 = (((icvp_m[1].replicate(4) & lit(1, width: 4)) | (ictp_m[1].replicate(4) & lit(2, width: 4))) | (ictm_m[1].replicate(4) & lit(3, width: 4)))
    i_desr1_m <= ((_i_desr1_m_13 | (icdp_m[1].replicate(4) & lit(4, width: 4))) | (icl2c_m[1].replicate(4) & lit(10, width: 4)))
    _i_desr0_m_14 = (((icvp_m[0].replicate(4) & lit(1, width: 4)) | (ictp_m[0].replicate(4) & lit(2, width: 4))) | (ictm_m[0].replicate(4) & lit(3, width: 4)))
    i_desr0_m <= ((_i_desr0_m_14 | (icdp_m[0].replicate(4) & lit(4, width: 4))) | (icl2c_m[0].replicate(4) & lit(10, width: 4)))
    irfu_b <= (fls_irf_uecc_b & inst_valid_b)
    irfc_b <= (fls_irf_cecc_b & inst_valid_b)
    dtmh_b <= (((((~irfu_b) & (~irfc_b)) & lsu_dtmh_err_b.replicate(2)) & lsu_inst_b) & inst_valid_b)
    dttp_b <= (((((~irfu_b) & (~irfc_b)) & ((~lsu_dtmh_err_b) & lsu_dttp_err_b).replicate(2)) & lsu_inst_b) & inst_valid_b)
    _dtdp_b_15 = (((~irfu_b) & (~irfc_b)) & (((~lsu_dttp_err_b) & (~lsu_dtmh_err_b)) & lsu_dtdp_err_b).replicate(2))
    dtdp_b <= ((_dtdp_b_15 & lsu_inst_b) & inst_valid_b)
    irfu_w <= (pirfu_w & (~fls_kill_irf_ecc_w))
    irfc_w <= (pirfc_w & (~fls_kill_irf_ecc_w))
    pfrfu_w <= (fls_f_uecc_w.replicate(2) & fgu_inst_w)
    pfrfc_w <= (fls_f_cecc_w.replicate(2) & fgu_inst_w)
    _frfu_w_16 = (((inst_valid_w & (~irfu_w)) & (~irfc_w)) | cat(reduce_or(block_store_w[7..4]), reduce_or(block_store_w[3..0])))
    frfu_w <= (pfrfu_w & _frfu_w_16)
    frfc_w <= (pfrfc_w & _frfu_w_16)
    _seen_bsee_in_17 = reduce_or(((pfrfu_w | pfrfc_w) & cat(reduce_or(block_store_w[7..4]), reduce_or(block_store_w[3..0]))))
    seen_bsee_in <= (_seen_bsee_in_17 | (seen_bsee & reduce_or(pblock_store_w)))
    dttp_w <= ((pdttp_w & (~pfrfc_w)) & (~pfrfu_w))
    dtmh_w <= ((pdtmh_w & (~pfrfc_w)) & (~pfrfu_w))
    dtdp_w <= ((pdtdp_w & (~pfrfc_w)) & (~pfrfu_w))
    pipe_isfsr_7 <= (i_isfsr1_w & tid_dec_w[7].replicate(3))
    pipe_isfsr_6 <= (i_isfsr1_w & tid_dec_w[6].replicate(3))
    pipe_isfsr_5 <= (i_isfsr1_w & tid_dec_w[5].replicate(3))
    pipe_isfsr_4 <= (i_isfsr1_w & tid_dec_w[4].replicate(3))
    pipe_isfsr_3 <= (i_isfsr0_w & tid_dec_w[3].replicate(3))
    pipe_isfsr_2 <= (i_isfsr0_w & tid_dec_w[2].replicate(3))
    pipe_isfsr_1 <= (i_isfsr0_w & tid_dec_w[1].replicate(3))
    pipe_isfsr_0 <= (i_isfsr0_w & tid_dec_w[0].replicate(3))
    _pipe_dsfsr1_w_18 = (((irfu_w[1].replicate(3) & lit(1, width: 3)) | (irfc_w[1].replicate(3) & lit(2, width: 3))) | (frfu_w[1].replicate(3) & lit(3, width: 3)))
    _pipe_dsfsr1_w_19 = ((_pipe_dsfsr1_w_18 | (frfc_w[1].replicate(3) & lit(4, width: 3))) | (dtmh_w[1].replicate(3) & lit(1, width: 3)))
    _pipe_dsfsr1_w_20 = ((_pipe_dsfsr1_w_19 | (dttp_w[1].replicate(3) & lit(2, width: 3))) | (dtdp_w[1].replicate(3) & lit(3, width: 3)))
    pipe_dsfsr1_w <= (_pipe_dsfsr1_w_20 & (fls_ipe_dme_request[1] | reduce_or(block_store_w[7..4])).replicate(3))
    _pipe_dsfsr0_w_21 = (((irfu_w[0].replicate(3) & lit(1, width: 3)) | (irfc_w[0].replicate(3) & lit(2, width: 3))) | (frfu_w[0].replicate(3) & lit(3, width: 3)))
    _pipe_dsfsr0_w_22 = ((_pipe_dsfsr0_w_21 | (frfc_w[0].replicate(3) & lit(4, width: 3))) | (dtmh_w[0].replicate(3) & lit(1, width: 3)))
    _pipe_dsfsr0_w_23 = ((_pipe_dsfsr0_w_22 | (dttp_w[0].replicate(3) & lit(2, width: 3))) | (dtdp_w[0].replicate(3) & lit(3, width: 3)))
    pipe_dsfsr0_w <= (_pipe_dsfsr0_w_23 & (fls_ipe_dme_request[0] | reduce_or(block_store_w[3..0])).replicate(3))
    _gl1_w_24 = (((trl_gl7 & tid_dec_w[7].replicate(2)) | (trl_gl6 & tid_dec_w[6].replicate(2))) | (trl_gl5 & tid_dec_w[5].replicate(2)))
    gl1_w <= (_gl1_w_24 | (trl_gl4 & tid_dec_w[4].replicate(2)))
    _gl0_w_25 = (((trl_gl3 & tid_dec_w[3].replicate(2)) | (trl_gl2 & tid_dec_w[2].replicate(2))) | (trl_gl1 & tid_dec_w[1].replicate(2)))
    gl0_w <= (_gl0_w_25 | (trl_gl0 & tid_dec_w[0].replicate(2)))
    _pipe_dsfar1_w_26 = ((irfu_w[1] | irfc_w[1]).replicate(20) & cat(lit(0, width: 1).replicate(5), irf1_ecc_check_w, gl1_w, irf1_ecc_addr_w))
    _pipe_dsfar1_w_27 = (_pipe_dsfar1_w_26 | ((frfu_w[1] | frfc_w[1]).replicate(20) & cat(frf_ecc_check_w, frf_ecc_addr_w)))
    _pipe_dsfar1_w_28 = (reduce_or(tid_dec_w[7..4]) & (fls_ipe_dme_request[1] | reduce_or(block_store_w[7..4]))).replicate(20)
    pipe_dsfar1_w <= (_pipe_dsfar1_w_27 & _pipe_dsfar1_w_28)
    _pipe_dsfar0_w_29 = ((irfu_w[0] | irfc_w[0]).replicate(20) & cat(lit(0, width: 1).replicate(5), irf0_ecc_check_w, gl0_w, irf0_ecc_addr_w))
    _pipe_dsfar0_w_30 = (_pipe_dsfar0_w_29 | ((frfu_w[0] | frfc_w[0]).replicate(20) & cat(frf_ecc_check_w, frf_ecc_addr_w)))
    _pipe_dsfar0_w_31 = (reduce_or(tid_dec_w[3..0]) & (fls_ipe_dme_request[0] | reduce_or(block_store_w[3..0]))).replicate(20)
    pipe_dsfar0_w <= (_pipe_dsfar0_w_30 & _pipe_dsfar0_w_31)
    ecc_w <= (((irfu_w | irfc_w) | frfu_w) | frfc_w)
    tid1_w1_in <= ((tid1_w & (~reduce_or(block_store_w[7..4]).replicate(2))) | cat((block_store_w[7] | block_store_w[6]), (block_store_w[7] | block_store_w[5])))
    tid0_w1_in <= ((tid0_w & (~reduce_or(block_store_w[3..0]).replicate(2))) | cat((block_store_w[3] | block_store_w[2]), (block_store_w[3] | block_store_w[1])))
    tid_dec_w1 <= cat(
      (tid1_w1[1] & tid1_w1[0]), (tid1_w1[1] & (~tid1_w1[0])), ((~tid1_w1[1]) & tid1_w1[0]),
      ((~tid1_w1[1]) & (~tid1_w1[0])), (tid0_w1[1] & tid0_w1[0]), (tid0_w1[1] & (~tid0_w1[0])),
      ((~tid0_w1[1]) & tid0_w1[0]), ((~tid0_w1[1]) & (~tid0_w1[0]))
    )
    pipe_dsfsr_7 <= (pipe_dsfsr1 & tid_dec_w1[7].replicate(3))
    pipe_dsfsr_6 <= (pipe_dsfsr1 & tid_dec_w1[6].replicate(3))
    pipe_dsfsr_5 <= (pipe_dsfsr1 & tid_dec_w1[5].replicate(3))
    pipe_dsfsr_4 <= (pipe_dsfsr1 & tid_dec_w1[4].replicate(3))
    pipe_dsfsr_3 <= (pipe_dsfsr0 & tid_dec_w1[3].replicate(3))
    pipe_dsfsr_2 <= (pipe_dsfsr0 & tid_dec_w1[2].replicate(3))
    pipe_dsfsr_1 <= (pipe_dsfsr0 & tid_dec_w1[1].replicate(3))
    pipe_dsfsr_0 <= (pipe_dsfsr0 & tid_dec_w1[0].replicate(3))
    pipe_dsfar_7 <= ((ecc_w1[1] & tid_dec_w1[7]).replicate(20) & pipe_dsfar1)
    pipe_dsfar_6 <= ((ecc_w1[1] & tid_dec_w1[6]).replicate(20) & pipe_dsfar1)
    pipe_dsfar_5 <= ((ecc_w1[1] & tid_dec_w1[5]).replicate(20) & pipe_dsfar1)
    pipe_dsfar_4 <= ((ecc_w1[1] & tid_dec_w1[4]).replicate(20) & pipe_dsfar1)
    pipe_dsfar_3 <= ((ecc_w1[0] & tid_dec_w1[3]).replicate(20) & pipe_dsfar0)
    pipe_dsfar_2 <= ((ecc_w1[0] & tid_dec_w1[2]).replicate(20) & pipe_dsfar0)
    pipe_dsfar_1 <= ((ecc_w1[0] & tid_dec_w1[1]).replicate(20) & pipe_dsfar0)
    pipe_dsfar_0 <= ((ecc_w1[0] & tid_dec_w1[0]).replicate(20) & pipe_dsfar0)
    _dsfar_sel_lsu_va_for_error_32 = cat(
      ((~ecc_w1[1]) & reduce_or(pipe_dsfsr1)).replicate(4),
      ((~ecc_w1[0]) & reduce_or(pipe_dsfsr0)).replicate(4)
    )
    dsfar_sel_lsu_va_for_error <= (_dsfar_sel_lsu_va_for_error_32 & tid_dec_w1)
    ras_dsfar_sel_lsu_va <= (dsfar_sel_lsu_va_for_error | load_dsfar)
    i_desr1_w1_in <= (i_desr1_w & reduce_or(tid_dec_w[7..4]).replicate(4))
    i_desr0_w1_in <= (i_desr0_w & reduce_or(tid_dec_w[3..0]).replicate(4))
    pipe_desr_et_7 <= (cat(i_desr1_w1[3], lit(0, width: 2), i_desr1_w1[2..0]) & tid_dec_w1[7].replicate(6))
    pipe_desr_et_6 <= (cat(i_desr1_w1[3], lit(0, width: 2), i_desr1_w1[2..0]) & tid_dec_w1[6].replicate(6))
    pipe_desr_et_5 <= (cat(i_desr1_w1[3], lit(0, width: 2), i_desr1_w1[2..0]) & tid_dec_w1[5].replicate(6))
    pipe_desr_et_4 <= (cat(i_desr1_w1[3], lit(0, width: 2), i_desr1_w1[2..0]) & tid_dec_w1[4].replicate(6))
    pipe_desr_et_3 <= (cat(i_desr0_w1[3], lit(0, width: 2), i_desr0_w1[2..0]) & tid_dec_w1[3].replicate(6))
    pipe_desr_et_2 <= (cat(i_desr0_w1[3], lit(0, width: 2), i_desr0_w1[2..0]) & tid_dec_w1[2].replicate(6))
    pipe_desr_et_1 <= (cat(i_desr0_w1[3], lit(0, width: 2), i_desr0_w1[2..0]) & tid_dec_w1[1].replicate(6))
    pipe_desr_et_0 <= (cat(i_desr0_w1[3], lit(0, width: 2), i_desr0_w1[2..0]) & tid_dec_w1[0].replicate(6))
    sel_ftu_excp_way <= cat(
      ((excp_tid == lit(7, width: 3)) & excp_way_valid),
      ((excp_tid == lit(6, width: 3)) & excp_way_valid),
      ((excp_tid == lit(5, width: 3)) & excp_way_valid),
      ((excp_tid == lit(4, width: 3)) & excp_way_valid),
      ((excp_tid == lit(3, width: 3)) & excp_way_valid),
      ((excp_tid == lit(2, width: 3)) & excp_way_valid),
      ((excp_tid == lit(1, width: 3)) & excp_way_valid),
      ((excp_tid == lit(0, width: 3)) & excp_way_valid)
    )
    ic_way7_in <= ((excp_way & sel_ftu_excp_way[7].replicate(3)) | (ic_way7 & (~sel_ftu_excp_way[7]).replicate(3)))
    ic_way6_in <= ((excp_way & sel_ftu_excp_way[6].replicate(3)) | (ic_way6 & (~sel_ftu_excp_way[6]).replicate(3)))
    ic_way5_in <= ((excp_way & sel_ftu_excp_way[5].replicate(3)) | (ic_way5 & (~sel_ftu_excp_way[5]).replicate(3)))
    ic_way4_in <= ((excp_way & sel_ftu_excp_way[4].replicate(3)) | (ic_way4 & (~sel_ftu_excp_way[4]).replicate(3)))
    ic_way3_in <= ((excp_way & sel_ftu_excp_way[3].replicate(3)) | (ic_way3 & (~sel_ftu_excp_way[3]).replicate(3)))
    ic_way2_in <= ((excp_way & sel_ftu_excp_way[2].replicate(3)) | (ic_way2 & (~sel_ftu_excp_way[2]).replicate(3)))
    ic_way1_in <= ((excp_way & sel_ftu_excp_way[1].replicate(3)) | (ic_way1 & (~sel_ftu_excp_way[1]).replicate(3)))
    ic_way0_in <= ((excp_way & sel_ftu_excp_way[0].replicate(3)) | (ic_way0 & (~sel_ftu_excp_way[0]).replicate(3)))
    pipe_desr_ea_7 <= (cat(ic_way7, pc_1_w1) & (reduce_or(pipe_desr_et_7[2..0]) & (~pipe_desr_et_7[5])).replicate(9))
    pipe_desr_ea_6 <= (cat(ic_way6, pc_1_w1) & (reduce_or(pipe_desr_et_6[2..0]) & (~pipe_desr_et_6[5])).replicate(9))
    pipe_desr_ea_5 <= (cat(ic_way5, pc_1_w1) & (reduce_or(pipe_desr_et_5[2..0]) & (~pipe_desr_et_5[5])).replicate(9))
    pipe_desr_ea_4 <= (cat(ic_way4, pc_1_w1) & (reduce_or(pipe_desr_et_4[2..0]) & (~pipe_desr_et_4[5])).replicate(9))
    pipe_desr_ea_3 <= (cat(ic_way3, pc_0_w1) & (reduce_or(pipe_desr_et_3[2..0]) & (~pipe_desr_et_3[5])).replicate(9))
    pipe_desr_ea_2 <= (cat(ic_way2, pc_0_w1) & (reduce_or(pipe_desr_et_2[2..0]) & (~pipe_desr_et_2[5])).replicate(9))
    pipe_desr_ea_1 <= (cat(ic_way1, pc_0_w1) & (reduce_or(pipe_desr_et_1[2..0]) & (~pipe_desr_et_1[5])).replicate(9))
    pipe_desr_ea_0 <= (cat(ic_way0, pc_0_w1) & (reduce_or(pipe_desr_et_0[2..0]) & (~pipe_desr_et_0[5])).replicate(9))
    itmu_7 <= (mmu_i_eccerr[7] & (mmu_thr7_err_type[2] == lit(1, width: 1)))
    itmu_6 <= (mmu_i_eccerr[6] & (mmu_thr6_err_type[2] == lit(1, width: 1)))
    itmu_5 <= (mmu_i_eccerr[5] & (mmu_thr5_err_type[2] == lit(1, width: 1)))
    itmu_4 <= (mmu_i_eccerr[4] & (mmu_thr4_err_type[2] == lit(1, width: 1)))
    itmu_3 <= (mmu_i_eccerr[3] & (mmu_thr3_err_type[2] == lit(1, width: 1)))
    itmu_2 <= (mmu_i_eccerr[2] & (mmu_thr2_err_type[2] == lit(1, width: 1)))
    itmu_1 <= (mmu_i_eccerr[1] & (mmu_thr1_err_type[2] == lit(1, width: 1)))
    itmu_0 <= (mmu_i_eccerr[0] & (mmu_thr0_err_type[2] == lit(1, width: 1)))
    itl2u_7 <= (mmu_i_eccerr[7] & (mmu_thr7_err_type == lit(2, width: 3)))
    itl2u_6 <= (mmu_i_eccerr[6] & (mmu_thr6_err_type == lit(2, width: 3)))
    itl2u_5 <= (mmu_i_eccerr[5] & (mmu_thr5_err_type == lit(2, width: 3)))
    itl2u_4 <= (mmu_i_eccerr[4] & (mmu_thr4_err_type == lit(2, width: 3)))
    itl2u_3 <= (mmu_i_eccerr[3] & (mmu_thr3_err_type == lit(2, width: 3)))
    itl2u_2 <= (mmu_i_eccerr[2] & (mmu_thr2_err_type == lit(2, width: 3)))
    itl2u_1 <= (mmu_i_eccerr[1] & (mmu_thr1_err_type == lit(2, width: 3)))
    itl2u_0 <= (mmu_i_eccerr[0] & (mmu_thr0_err_type == lit(2, width: 3)))
    itl2nd_7 <= (mmu_i_eccerr[7] & (mmu_thr7_err_type == lit(3, width: 3)))
    itl2nd_6 <= (mmu_i_eccerr[6] & (mmu_thr6_err_type == lit(3, width: 3)))
    itl2nd_5 <= (mmu_i_eccerr[5] & (mmu_thr5_err_type == lit(3, width: 3)))
    itl2nd_4 <= (mmu_i_eccerr[4] & (mmu_thr4_err_type == lit(3, width: 3)))
    itl2nd_3 <= (mmu_i_eccerr[3] & (mmu_thr3_err_type == lit(3, width: 3)))
    itl2nd_2 <= (mmu_i_eccerr[2] & (mmu_thr2_err_type == lit(3, width: 3)))
    itl2nd_1 <= (mmu_i_eccerr[1] & (mmu_thr1_err_type == lit(3, width: 3)))
    itl2nd_0 <= (mmu_i_eccerr[0] & (mmu_thr0_err_type == lit(3, width: 3)))
    m_isfsr_7 <= (((itmu_7.replicate(3) & lit(4, width: 3)) | (itl2u_7.replicate(3) & lit(5, width: 3))) | (itl2nd_7.replicate(3) & lit(6, width: 3)))
    m_isfsr_6 <= (((itmu_6.replicate(3) & lit(4, width: 3)) | (itl2u_6.replicate(3) & lit(5, width: 3))) | (itl2nd_6.replicate(3) & lit(6, width: 3)))
    m_isfsr_5 <= (((itmu_5.replicate(3) & lit(4, width: 3)) | (itl2u_5.replicate(3) & lit(5, width: 3))) | (itl2nd_5.replicate(3) & lit(6, width: 3)))
    m_isfsr_4 <= (((itmu_4.replicate(3) & lit(4, width: 3)) | (itl2u_4.replicate(3) & lit(5, width: 3))) | (itl2nd_4.replicate(3) & lit(6, width: 3)))
    m_isfsr_3 <= (((itmu_3.replicate(3) & lit(4, width: 3)) | (itl2u_3.replicate(3) & lit(5, width: 3))) | (itl2nd_3.replicate(3) & lit(6, width: 3)))
    m_isfsr_2 <= (((itmu_2.replicate(3) & lit(4, width: 3)) | (itl2u_2.replicate(3) & lit(5, width: 3))) | (itl2nd_2.replicate(3) & lit(6, width: 3)))
    m_isfsr_1 <= (((itmu_1.replicate(3) & lit(4, width: 3)) | (itl2u_1.replicate(3) & lit(5, width: 3))) | (itl2nd_1.replicate(3) & lit(6, width: 3)))
    m_isfsr_0 <= (((itmu_0.replicate(3) & lit(4, width: 3)) | (itl2u_0.replicate(3) & lit(5, width: 3))) | (itl2nd_0.replicate(3) & lit(6, width: 3)))
    dtmu_7 <= (mmu_d_eccerr[7] & (mmu_thr7_err_type[2] == lit(1, width: 1)))
    dtmu_6 <= (mmu_d_eccerr[6] & (mmu_thr6_err_type[2] == lit(1, width: 1)))
    dtmu_5 <= (mmu_d_eccerr[5] & (mmu_thr5_err_type[2] == lit(1, width: 1)))
    dtmu_4 <= (mmu_d_eccerr[4] & (mmu_thr4_err_type[2] == lit(1, width: 1)))
    dtmu_3 <= (mmu_d_eccerr[3] & (mmu_thr3_err_type[2] == lit(1, width: 1)))
    dtmu_2 <= (mmu_d_eccerr[2] & (mmu_thr2_err_type[2] == lit(1, width: 1)))
    dtmu_1 <= (mmu_d_eccerr[1] & (mmu_thr1_err_type[2] == lit(1, width: 1)))
    dtmu_0 <= (mmu_d_eccerr[0] & (mmu_thr0_err_type[2] == lit(1, width: 1)))
    dtl2u_7 <= (mmu_d_eccerr[7] & (mmu_thr7_err_type == lit(2, width: 3)))
    dtl2u_6 <= (mmu_d_eccerr[6] & (mmu_thr6_err_type == lit(2, width: 3)))
    dtl2u_5 <= (mmu_d_eccerr[5] & (mmu_thr5_err_type == lit(2, width: 3)))
    dtl2u_4 <= (mmu_d_eccerr[4] & (mmu_thr4_err_type == lit(2, width: 3)))
    dtl2u_3 <= (mmu_d_eccerr[3] & (mmu_thr3_err_type == lit(2, width: 3)))
    dtl2u_2 <= (mmu_d_eccerr[2] & (mmu_thr2_err_type == lit(2, width: 3)))
    dtl2u_1 <= (mmu_d_eccerr[1] & (mmu_thr1_err_type == lit(2, width: 3)))
    dtl2u_0 <= (mmu_d_eccerr[0] & (mmu_thr0_err_type == lit(2, width: 3)))
    dtl2nd_7 <= (mmu_d_eccerr[7] & (mmu_thr7_err_type == lit(3, width: 3)))
    dtl2nd_6 <= (mmu_d_eccerr[6] & (mmu_thr6_err_type == lit(3, width: 3)))
    dtl2nd_5 <= (mmu_d_eccerr[5] & (mmu_thr5_err_type == lit(3, width: 3)))
    dtl2nd_4 <= (mmu_d_eccerr[4] & (mmu_thr4_err_type == lit(3, width: 3)))
    dtl2nd_3 <= (mmu_d_eccerr[3] & (mmu_thr3_err_type == lit(3, width: 3)))
    dtl2nd_2 <= (mmu_d_eccerr[2] & (mmu_thr2_err_type == lit(3, width: 3)))
    dtl2nd_1 <= (mmu_d_eccerr[1] & (mmu_thr1_err_type == lit(3, width: 3)))
    dtl2nd_0 <= (mmu_d_eccerr[0] & (mmu_thr0_err_type == lit(3, width: 3)))
    m_dsfsr_7 <= (((dtmu_7.replicate(3) & lit(4, width: 3)) | (dtl2u_7.replicate(3) & lit(5, width: 3))) | (dtl2nd_7.replicate(3) & lit(6, width: 3)))
    m_dsfsr_6 <= (((dtmu_6.replicate(3) & lit(4, width: 3)) | (dtl2u_6.replicate(3) & lit(5, width: 3))) | (dtl2nd_6.replicate(3) & lit(6, width: 3)))
    m_dsfsr_5 <= (((dtmu_5.replicate(3) & lit(4, width: 3)) | (dtl2u_5.replicate(3) & lit(5, width: 3))) | (dtl2nd_5.replicate(3) & lit(6, width: 3)))
    m_dsfsr_4 <= (((dtmu_4.replicate(3) & lit(4, width: 3)) | (dtl2u_4.replicate(3) & lit(5, width: 3))) | (dtl2nd_4.replicate(3) & lit(6, width: 3)))
    m_dsfsr_3 <= (((dtmu_3.replicate(3) & lit(4, width: 3)) | (dtl2u_3.replicate(3) & lit(5, width: 3))) | (dtl2nd_3.replicate(3) & lit(6, width: 3)))
    m_dsfsr_2 <= (((dtmu_2.replicate(3) & lit(4, width: 3)) | (dtl2u_2.replicate(3) & lit(5, width: 3))) | (dtl2nd_2.replicate(3) & lit(6, width: 3)))
    m_dsfsr_1 <= (((dtmu_1.replicate(3) & lit(4, width: 3)) | (dtl2u_1.replicate(3) & lit(5, width: 3))) | (dtl2nd_1.replicate(3) & lit(6, width: 3)))
    m_dsfsr_0 <= (((dtmu_0.replicate(3) & lit(4, width: 3)) | (dtl2u_0.replicate(3) & lit(5, width: 3))) | (dtl2nd_0.replicate(3) & lit(6, width: 3)))
    m_dsfar_7 <= (mmu_thr7_err_index & (mmu_i_eccerr[7] | mmu_d_eccerr[7]).replicate(3))
    m_dsfar_6 <= (mmu_thr6_err_index & (mmu_i_eccerr[6] | mmu_d_eccerr[6]).replicate(3))
    m_dsfar_5 <= (mmu_thr5_err_index & (mmu_i_eccerr[5] | mmu_d_eccerr[5]).replicate(3))
    m_dsfar_4 <= (mmu_thr4_err_index & (mmu_i_eccerr[4] | mmu_d_eccerr[4]).replicate(3))
    m_dsfar_3 <= (mmu_thr3_err_index & (mmu_i_eccerr[3] | mmu_d_eccerr[3]).replicate(3))
    m_dsfar_2 <= (mmu_thr2_err_index & (mmu_i_eccerr[2] | mmu_d_eccerr[2]).replicate(3))
    m_dsfar_1 <= (mmu_thr1_err_index & (mmu_i_eccerr[1] | mmu_d_eccerr[1]).replicate(3))
    m_dsfar_0 <= (mmu_thr0_err_index & (mmu_i_eccerr[0] | mmu_d_eccerr[0]).replicate(3))
    itl2c_7 <= m_i_l2cerr[7]
    itl2c_6 <= m_i_l2cerr[6]
    itl2c_5 <= m_i_l2cerr[5]
    itl2c_4 <= m_i_l2cerr[4]
    itl2c_3 <= m_i_l2cerr[3]
    itl2c_2 <= m_i_l2cerr[2]
    itl2c_1 <= m_i_l2cerr[1]
    itl2c_0 <= m_i_l2cerr[0]
    dtl2c_7 <= m_d_l2cerr[7]
    dtl2c_6 <= m_d_l2cerr[6]
    dtl2c_5 <= m_d_l2cerr[5]
    dtl2c_4 <= m_d_l2cerr[4]
    dtl2c_3 <= m_d_l2cerr[3]
    dtl2c_2 <= m_d_l2cerr[2]
    dtl2c_1 <= m_d_l2cerr[1]
    dtl2c_0 <= m_d_l2cerr[0]
    m_desr_et_7 <= ((itl2c_7.replicate(6) & lit(33, width: 6)) | (dtl2c_7.replicate(6) & lit(35, width: 6)))
    m_desr_et_6 <= ((itl2c_6.replicate(6) & lit(33, width: 6)) | (dtl2c_6.replicate(6) & lit(35, width: 6)))
    m_desr_et_5 <= ((itl2c_5.replicate(6) & lit(33, width: 6)) | (dtl2c_5.replicate(6) & lit(35, width: 6)))
    m_desr_et_4 <= ((itl2c_4.replicate(6) & lit(33, width: 6)) | (dtl2c_4.replicate(6) & lit(35, width: 6)))
    m_desr_et_3 <= ((itl2c_3.replicate(6) & lit(33, width: 6)) | (dtl2c_3.replicate(6) & lit(35, width: 6)))
    m_desr_et_2 <= ((itl2c_2.replicate(6) & lit(33, width: 6)) | (dtl2c_2.replicate(6) & lit(35, width: 6)))
    m_desr_et_1 <= ((itl2c_1.replicate(6) & lit(33, width: 6)) | (dtl2c_1.replicate(6) & lit(35, width: 6)))
    m_desr_et_0 <= ((itl2c_0.replicate(6) & lit(33, width: 6)) | (dtl2c_0.replicate(6) & lit(35, width: 6)))
    a_tid <= tlu_tca_tid
    _a_dec_tid_33 = cat(
      ((a_tid[2] & a_tid[1]) & a_tid[0]), ((a_tid[2] & a_tid[1]) & (~a_tid[0])),
      ((a_tid[2] & (~a_tid[1])) & a_tid[0]), ((a_tid[2] & (~a_tid[1])) & (~a_tid[0])),
      (((~a_tid[2]) & a_tid[1]) & a_tid[0]), (((~a_tid[2]) & a_tid[1]) & (~a_tid[0])),
      (((~a_tid[2]) & (~a_tid[1])) & a_tid[0]), (((~a_tid[2]) & (~a_tid[1])) & (~a_tid[0]))
    )
    a_dec_tid <= (_a_dec_tid_33 & ((mrau | scac) | scau).replicate(8))
    _tca_dec_tid_34 = cat(
      ((tca_tid[2] & tca_tid[1]) & tca_tid[0]), ((tca_tid[2] & tca_tid[1]) & (~tca_tid[0])),
      ((tca_tid[2] & (~tca_tid[1])) & tca_tid[0]), ((tca_tid[2] & (~tca_tid[1])) & (~tca_tid[0])),
      (((~tca_tid[2]) & tca_tid[1]) & tca_tid[0]), (((~tca_tid[2]) & tca_tid[1]) & (~tca_tid[0])),
      (((~tca_tid[2]) & (~tca_tid[1])) & tca_tid[0]),
      (((~tca_tid[2]) & (~tca_tid[1])) & (~tca_tid[0]))
    )
    tca_dec_tid <= (_tca_dec_tid_34 & (tccp | tcup).replicate(8))
    mrau <= (mmu_asi_uecc & mmu_asi_mra_not_sca)
    scac <= (mmu_asi_cecc & (~mmu_asi_mra_not_sca))
    scau <= (mmu_asi_uecc & (~mmu_asi_mra_not_sca))
    a_dsfsr <= (((mrau.replicate(4) & lit(7, width: 4)) | (scac.replicate(4) & lit(10, width: 4))) | (scau.replicate(4) & lit(11, width: 4)))
    tca_dsfsr <= ((tccp.replicate(4) & lit(12, width: 4)) | (tcup.replicate(4) & lit(13, width: 4)))
    a_dsfsr_7 <= ((a_dsfsr & a_dec_tid[7].replicate(4)) | (tca_dsfsr & tca_dec_tid[7].replicate(4)))
    a_dsfsr_6 <= ((a_dsfsr & a_dec_tid[6].replicate(4)) | (tca_dsfsr & tca_dec_tid[6].replicate(4)))
    a_dsfsr_5 <= ((a_dsfsr & a_dec_tid[5].replicate(4)) | (tca_dsfsr & tca_dec_tid[5].replicate(4)))
    a_dsfsr_4 <= ((a_dsfsr & a_dec_tid[4].replicate(4)) | (tca_dsfsr & tca_dec_tid[4].replicate(4)))
    a_dsfsr_3 <= ((a_dsfsr & a_dec_tid[3].replicate(4)) | (tca_dsfsr & tca_dec_tid[3].replicate(4)))
    a_dsfsr_2 <= ((a_dsfsr & a_dec_tid[2].replicate(4)) | (tca_dsfsr & tca_dec_tid[2].replicate(4)))
    a_dsfsr_1 <= ((a_dsfsr & a_dec_tid[1].replicate(4)) | (tca_dsfsr & tca_dec_tid[1].replicate(4)))
    a_dsfsr_0 <= ((a_dsfsr & a_dec_tid[0].replicate(4)) | (tca_dsfsr & tca_dec_tid[0].replicate(4)))
    a_dsfar <= (((scac | scau).replicate(11) & mmu_asi_index) | (mrau.replicate(11) & cat(lit(0, width: 1).replicate(8), mmu_asi_index[2..0])))
    tca_dsfar <= ((tccp | tcup).replicate(11) & cat(lit(0, width: 1), cel_syndrome, tlu_tca_index))
    a_dsfar_7 <= ((a_dsfar & a_dec_tid[7].replicate(11)) | (tca_dsfar & tca_dec_tid[7].replicate(11)))
    a_dsfar_6 <= ((a_dsfar & a_dec_tid[6].replicate(11)) | (tca_dsfar & tca_dec_tid[6].replicate(11)))
    a_dsfar_5 <= ((a_dsfar & a_dec_tid[5].replicate(11)) | (tca_dsfar & tca_dec_tid[5].replicate(11)))
    a_dsfar_4 <= ((a_dsfar & a_dec_tid[4].replicate(11)) | (tca_dsfar & tca_dec_tid[4].replicate(11)))
    a_dsfar_3 <= ((a_dsfar & a_dec_tid[3].replicate(11)) | (tca_dsfar & tca_dec_tid[3].replicate(11)))
    a_dsfar_2 <= ((a_dsfar & a_dec_tid[2].replicate(11)) | (tca_dsfar & tca_dec_tid[2].replicate(11)))
    a_dsfar_1 <= ((a_dsfar & a_dec_tid[1].replicate(11)) | (tca_dsfar & tca_dec_tid[1].replicate(11)))
    a_dsfar_0 <= ((a_dsfar & a_dec_tid[0].replicate(11)) | (tca_dsfar & tca_dec_tid[0].replicate(11)))
    ta_dec_tid <= cat(
      ((asi_tsacu_tid[2] & asi_tsacu_tid[1]) & asi_tsacu_tid[0]),
      ((asi_tsacu_tid[2] & asi_tsacu_tid[1]) & (~asi_tsacu_tid[0])),
      ((asi_tsacu_tid[2] & (~asi_tsacu_tid[1])) & asi_tsacu_tid[0]),
      ((asi_tsacu_tid[2] & (~asi_tsacu_tid[1])) & (~asi_tsacu_tid[0])),
      (((~asi_tsacu_tid[2]) & asi_tsacu_tid[1]) & asi_tsacu_tid[0]),
      (((~asi_tsacu_tid[2]) & asi_tsacu_tid[1]) & (~asi_tsacu_tid[0])),
      (((~asi_tsacu_tid[2]) & (~asi_tsacu_tid[1])) & asi_tsacu_tid[0]),
      (((~asi_tsacu_tid[2]) & (~asi_tsacu_tid[1])) & (~asi_tsacu_tid[0]))
    )
    tsac <= (tlu_tsac | (asi_tsac.replicate(8) & ta_dec_tid))
    tsau <= (tlu_tsau | (asi_tsau.replicate(8) & ta_dec_tid))
    ras_dsfar_sel_tsa <= (tsac | tsau)
    t_dsfsr_7 <= ((tsac[7].replicate(4) & lit(8, width: 4)) | (tsau[7].replicate(4) & lit(9, width: 4)))
    t_dsfsr_6 <= ((tsac[6].replicate(4) & lit(8, width: 4)) | (tsau[6].replicate(4) & lit(9, width: 4)))
    t_dsfsr_5 <= ((tsac[5].replicate(4) & lit(8, width: 4)) | (tsau[5].replicate(4) & lit(9, width: 4)))
    t_dsfsr_4 <= ((tsac[4].replicate(4) & lit(8, width: 4)) | (tsau[4].replicate(4) & lit(9, width: 4)))
    t_dsfsr_3 <= ((tsac[3].replicate(4) & lit(8, width: 4)) | (tsau[3].replicate(4) & lit(9, width: 4)))
    t_dsfsr_2 <= ((tsac[2].replicate(4) & lit(8, width: 4)) | (tsau[2].replicate(4) & lit(9, width: 4)))
    t_dsfsr_1 <= ((tsac[1].replicate(4) & lit(8, width: 4)) | (tsau[1].replicate(4) & lit(9, width: 4)))
    t_dsfsr_0 <= ((tsac[0].replicate(4) & lit(8, width: 4)) | (tsau[0].replicate(4) & lit(9, width: 4)))
    _l_dec_tid_35 = cat(
      ((l_tid[2] & l_tid[1]) & l_tid[0]), ((l_tid[2] & l_tid[1]) & (~l_tid[0])),
      ((l_tid[2] & (~l_tid[1])) & l_tid[0]), ((l_tid[2] & (~l_tid[1])) & (~l_tid[0])),
      (((~l_tid[2]) & l_tid[1]) & l_tid[0]), (((~l_tid[2]) & l_tid[1]) & (~l_tid[0])),
      (((~l_tid[2]) & (~l_tid[1])) & l_tid[0]), (((~l_tid[2]) & (~l_tid[1])) & (~l_tid[0]))
    )
    l_dec_tid <= (_l_dec_tid_35 & ((dcl2c | dcl2u) | dcl2nd).replicate(8))
    _l_dsfsr_36 = (((dcl2u & (~dcsoc)).replicate(3) & lit(1, width: 3)) | ((dcl2nd & (~dcsoc)).replicate(3) & lit(2, width: 3)))
    l_dsfsr <= (_l_dsfsr_36 | ((dcl2u & dcsoc).replicate(3) & lit(4, width: 3)))
    l_dsfsr_7 <= (l_dsfsr & l_dec_tid[7].replicate(3))
    l_dsfsr_6 <= (l_dsfsr & l_dec_tid[6].replicate(3))
    l_dsfsr_5 <= (l_dsfsr & l_dec_tid[5].replicate(3))
    l_dsfsr_4 <= (l_dsfsr & l_dec_tid[4].replicate(3))
    l_dsfsr_3 <= (l_dsfsr & l_dec_tid[3].replicate(3))
    l_dsfsr_2 <= (l_dsfsr & l_dec_tid[2].replicate(3))
    l_dsfsr_1 <= (l_dsfsr & l_dec_tid[1].replicate(3))
    l_dsfsr_0 <= (l_dsfsr & l_dec_tid[0].replicate(3))
    l_dsfar_7 <= (l_dsfar & l_dec_tid[7].replicate(9))
    l_dsfar_6 <= (l_dsfar & l_dec_tid[6].replicate(9))
    l_dsfar_5 <= (l_dsfar & l_dec_tid[5].replicate(9))
    l_dsfar_4 <= (l_dsfar & l_dec_tid[4].replicate(9))
    l_dsfar_3 <= (l_dsfar & l_dec_tid[3].replicate(9))
    l_dsfar_2 <= (l_dsfar & l_dec_tid[2].replicate(9))
    l_dsfar_1 <= (l_dsfar & l_dec_tid[1].replicate(9))
    l_dsfar_0 <= (l_dsfar & l_dec_tid[0].replicate(9))
    l_desr_et <= (((dcl2c & dcsoc).replicate(6) & lit(11, width: 6)) | ((dcl2c & (~dcsoc)).replicate(6) & lit(36, width: 6)))
    l_desr_et_7 <= (l_desr_et & l_dec_tid[7].replicate(6))
    l_desr_et_6 <= (l_desr_et & l_dec_tid[6].replicate(6))
    l_desr_et_5 <= (l_desr_et & l_dec_tid[5].replicate(6))
    l_desr_et_4 <= (l_desr_et & l_dec_tid[4].replicate(6))
    l_desr_et_3 <= (l_desr_et & l_dec_tid[3].replicate(6))
    l_desr_et_2 <= (l_desr_et & l_dec_tid[2].replicate(6))
    l_desr_et_1 <= (l_desr_et & l_dec_tid[1].replicate(6))
    l_desr_et_0 <= (l_desr_et & l_dec_tid[0].replicate(6))
    _update_priv_37 = ((fesr_priv[1] & (~dfd_fesr_priv_7[1])) | ((fesr_priv[0] & (~dfd_fesr_priv_7[1])) & (~dfd_fesr_priv_7[0])))
    _update_priv_38 = ((fesr_priv[1] & (~dfd_fesr_priv_6[1])) | ((fesr_priv[0] & (~dfd_fesr_priv_6[1])) & (~dfd_fesr_priv_6[0])))
    _update_priv_39 = ((fesr_priv[1] & (~dfd_fesr_priv_5[1])) | ((fesr_priv[0] & (~dfd_fesr_priv_5[1])) & (~dfd_fesr_priv_5[0])))
    _update_priv_40 = ((fesr_priv[1] & (~dfd_fesr_priv_4[1])) | ((fesr_priv[0] & (~dfd_fesr_priv_4[1])) & (~dfd_fesr_priv_4[0])))
    _update_priv_41 = ((fesr_priv[1] & (~dfd_fesr_priv_3[1])) | ((fesr_priv[0] & (~dfd_fesr_priv_3[1])) & (~dfd_fesr_priv_3[0])))
    _update_priv_42 = ((fesr_priv[1] & (~dfd_fesr_priv_2[1])) | ((fesr_priv[0] & (~dfd_fesr_priv_2[1])) & (~dfd_fesr_priv_2[0])))
    _update_priv_43 = ((fesr_priv[1] & (~dfd_fesr_priv_1[1])) | ((fesr_priv[0] & (~dfd_fesr_priv_1[1])) & (~dfd_fesr_priv_1[0])))
    _update_priv_44 = ((fesr_priv[1] & (~dfd_fesr_priv_0[1])) | ((fesr_priv[0] & (~dfd_fesr_priv_0[1])) & (~dfd_fesr_priv_0[0])))
    _update_priv_45 = cat(
      _update_priv_37, _update_priv_38, _update_priv_39, _update_priv_40, _update_priv_41,
      _update_priv_42, _update_priv_43, _update_priv_44
    )
    update_priv <= ((stb_flush.replicate(8) & s_dsfsr_dec_tid_raw) & _update_priv_45)
    ras_update_priv <= update_priv
    ras_fesr_priv <= fesr_priv
    s_dsfsr_dec_tid_raw <= cat(
      ((s_tid[2] & s_tid[1]) & s_tid[0]), ((s_tid[2] & s_tid[1]) & (~s_tid[0])),
      ((s_tid[2] & (~s_tid[1])) & s_tid[0]), ((s_tid[2] & (~s_tid[1])) & (~s_tid[0])),
      (((~s_tid[2]) & s_tid[1]) & s_tid[0]), (((~s_tid[2]) & s_tid[1]) & (~s_tid[0])),
      (((~s_tid[2]) & (~s_tid[1])) & s_tid[0]), (((~s_tid[2]) & (~s_tid[1])) & (~s_tid[0]))
    )
    s_dsfsr_dec_tid <= (s_dsfsr_dec_tid_raw & (sbdlc | sbdlu).replicate(8))
    s_dsfsr <= ((sbdlc.replicate(3) & lit(5, width: 3)) | (sbdlu.replicate(3) & lit(6, width: 3)))
    s_dsfsr_7 <= (s_dsfsr & s_dsfsr_dec_tid[7].replicate(3))
    s_dsfsr_6 <= (s_dsfsr & s_dsfsr_dec_tid[6].replicate(3))
    s_dsfsr_5 <= (s_dsfsr & s_dsfsr_dec_tid[5].replicate(3))
    s_dsfsr_4 <= (s_dsfsr & s_dsfsr_dec_tid[4].replicate(3))
    s_dsfsr_3 <= (s_dsfsr & s_dsfsr_dec_tid[3].replicate(3))
    s_dsfsr_2 <= (s_dsfsr & s_dsfsr_dec_tid[2].replicate(3))
    s_dsfsr_1 <= (s_dsfsr & s_dsfsr_dec_tid[1].replicate(3))
    s_dsfsr_0 <= (s_dsfsr & s_dsfsr_dec_tid[0].replicate(3))
    s_dsfar_7 <= (s_dsfar & s_dsfsr_dec_tid[7].replicate(3))
    s_dsfar_6 <= (s_dsfar & s_dsfsr_dec_tid[6].replicate(3))
    s_dsfar_5 <= (s_dsfar & s_dsfsr_dec_tid[5].replicate(3))
    s_dsfar_4 <= (s_dsfar & s_dsfsr_dec_tid[4].replicate(3))
    s_dsfar_3 <= (s_dsfar & s_dsfsr_dec_tid[3].replicate(3))
    s_dsfar_2 <= (s_dsfar & s_dsfsr_dec_tid[2].replicate(3))
    s_dsfar_1 <= (s_dsfar & s_dsfsr_dec_tid[1].replicate(3))
    s_dsfar_0 <= (s_dsfar & s_dsfsr_dec_tid[0].replicate(3))
    isfsr_7_new_in <= (pipe_isfsr_7 | m_isfsr_7)
    isfsr_6_new_in <= (pipe_isfsr_6 | m_isfsr_6)
    isfsr_5_new_in <= (pipe_isfsr_5 | m_isfsr_5)
    isfsr_4_new_in <= (pipe_isfsr_4 | m_isfsr_4)
    isfsr_3_new_in <= (pipe_isfsr_3 | m_isfsr_3)
    isfsr_2_new_in <= (pipe_isfsr_2 | m_isfsr_2)
    isfsr_1_new_in <= (pipe_isfsr_1 | m_isfsr_1)
    isfsr_0_new_in <= (pipe_isfsr_0 | m_isfsr_0)
    _isfsr_7_in_46 = ((isfsr_7_new_in & (~asi_wr_isfsr[7]).replicate(3)) | (isfsr_7 & (~reduce_or(cat(asi_wr_isfsr[7], isfsr_7_new_in)).replicate(3))))
    isfsr_7_in <= (_isfsr_7_in_46 | (asi_wr_data[2..0] & asi_wr_isfsr[7].replicate(3)))
    _isfsr_6_in_47 = ((isfsr_6_new_in & (~asi_wr_isfsr[6]).replicate(3)) | (isfsr_6 & (~reduce_or(cat(asi_wr_isfsr[6], isfsr_6_new_in)).replicate(3))))
    isfsr_6_in <= (_isfsr_6_in_47 | (asi_wr_data[2..0] & asi_wr_isfsr[6].replicate(3)))
    _isfsr_5_in_48 = ((isfsr_5_new_in & (~asi_wr_isfsr[5]).replicate(3)) | (isfsr_5 & (~reduce_or(cat(asi_wr_isfsr[5], isfsr_5_new_in)).replicate(3))))
    isfsr_5_in <= (_isfsr_5_in_48 | (asi_wr_data[2..0] & asi_wr_isfsr[5].replicate(3)))
    _isfsr_4_in_49 = ((isfsr_4_new_in & (~asi_wr_isfsr[4]).replicate(3)) | (isfsr_4 & (~reduce_or(cat(asi_wr_isfsr[4], isfsr_4_new_in)).replicate(3))))
    isfsr_4_in <= (_isfsr_4_in_49 | (asi_wr_data[2..0] & asi_wr_isfsr[4].replicate(3)))
    _isfsr_3_in_50 = ((isfsr_3_new_in & (~asi_wr_isfsr[3]).replicate(3)) | (isfsr_3 & (~reduce_or(cat(asi_wr_isfsr[3], isfsr_3_new_in)).replicate(3))))
    isfsr_3_in <= (_isfsr_3_in_50 | (asi_wr_data[2..0] & asi_wr_isfsr[3].replicate(3)))
    _isfsr_2_in_51 = ((isfsr_2_new_in & (~asi_wr_isfsr[2]).replicate(3)) | (isfsr_2 & (~reduce_or(cat(asi_wr_isfsr[2], isfsr_2_new_in)).replicate(3))))
    isfsr_2_in <= (_isfsr_2_in_51 | (asi_wr_data[2..0] & asi_wr_isfsr[2].replicate(3)))
    _isfsr_1_in_52 = ((isfsr_1_new_in & (~asi_wr_isfsr[1]).replicate(3)) | (isfsr_1 & (~reduce_or(cat(asi_wr_isfsr[1], isfsr_1_new_in)).replicate(3))))
    isfsr_1_in <= (_isfsr_1_in_52 | (asi_wr_data[2..0] & asi_wr_isfsr[1].replicate(3)))
    _isfsr_0_in_53 = ((isfsr_0_new_in & (~asi_wr_isfsr[0]).replicate(3)) | (isfsr_0 & (~reduce_or(cat(asi_wr_isfsr[0], isfsr_0_new_in)).replicate(3))))
    isfsr_0_in <= (_isfsr_0_in_53 | (asi_wr_data[2..0] & asi_wr_isfsr[0].replicate(3)))
    precise_i_error <= cat(
      reduce_or(cat(pipe_isfsr_7, m_isfsr_7)), reduce_or(cat(pipe_isfsr_6, m_isfsr_6)),
      reduce_or(cat(pipe_isfsr_5, m_isfsr_5)), reduce_or(cat(pipe_isfsr_4, m_isfsr_4)),
      reduce_or(cat(pipe_isfsr_3, m_isfsr_3)), reduce_or(cat(pipe_isfsr_2, m_isfsr_2)),
      reduce_or(cat(pipe_isfsr_1, m_isfsr_1)), reduce_or(cat(pipe_isfsr_0, m_isfsr_0))
    )
    _dsfsr_7_new_in_54 = (((cat(lit(0, width: 1), pipe_dsfsr_7) | cat(lit(0, width: 1), m_dsfsr_7)) | a_dsfsr_7) | t_dsfsr_7)
    dsfsr_7_new_in <= ((_dsfsr_7_new_in_54 | cat(lit(0, width: 1).replicate(1), l_dsfsr_7)) | cat(lit(0, width: 1), s_dsfsr_7))
    _dsfsr_6_new_in_55 = (((cat(lit(0, width: 1), pipe_dsfsr_6) | cat(lit(0, width: 1), m_dsfsr_6)) | a_dsfsr_6) | t_dsfsr_6)
    dsfsr_6_new_in <= ((_dsfsr_6_new_in_55 | cat(lit(0, width: 1).replicate(1), l_dsfsr_6)) | cat(lit(0, width: 1), s_dsfsr_6))
    _dsfsr_5_new_in_56 = (((cat(lit(0, width: 1), pipe_dsfsr_5) | cat(lit(0, width: 1), m_dsfsr_5)) | a_dsfsr_5) | t_dsfsr_5)
    dsfsr_5_new_in <= ((_dsfsr_5_new_in_56 | cat(lit(0, width: 1).replicate(1), l_dsfsr_5)) | cat(lit(0, width: 1), s_dsfsr_5))
    _dsfsr_4_new_in_57 = (((cat(lit(0, width: 1), pipe_dsfsr_4) | cat(lit(0, width: 1), m_dsfsr_4)) | a_dsfsr_4) | t_dsfsr_4)
    dsfsr_4_new_in <= ((_dsfsr_4_new_in_57 | cat(lit(0, width: 1).replicate(1), l_dsfsr_4)) | cat(lit(0, width: 1), s_dsfsr_4))
    _dsfsr_3_new_in_58 = (((cat(lit(0, width: 1), pipe_dsfsr_3) | cat(lit(0, width: 1), m_dsfsr_3)) | a_dsfsr_3) | t_dsfsr_3)
    dsfsr_3_new_in <= ((_dsfsr_3_new_in_58 | cat(lit(0, width: 1).replicate(1), l_dsfsr_3)) | cat(lit(0, width: 1), s_dsfsr_3))
    _dsfsr_2_new_in_59 = (((cat(lit(0, width: 1), pipe_dsfsr_2) | cat(lit(0, width: 1), m_dsfsr_2)) | a_dsfsr_2) | t_dsfsr_2)
    dsfsr_2_new_in <= ((_dsfsr_2_new_in_59 | cat(lit(0, width: 1).replicate(1), l_dsfsr_2)) | cat(lit(0, width: 1), s_dsfsr_2))
    _dsfsr_1_new_in_60 = (((cat(lit(0, width: 1), pipe_dsfsr_1) | cat(lit(0, width: 1), m_dsfsr_1)) | a_dsfsr_1) | t_dsfsr_1)
    dsfsr_1_new_in <= ((_dsfsr_1_new_in_60 | cat(lit(0, width: 1).replicate(1), l_dsfsr_1)) | cat(lit(0, width: 1), s_dsfsr_1))
    _dsfsr_0_new_in_61 = (((cat(lit(0, width: 1), pipe_dsfsr_0) | cat(lit(0, width: 1), m_dsfsr_0)) | a_dsfsr_0) | t_dsfsr_0)
    dsfsr_0_new_in <= ((_dsfsr_0_new_in_61 | cat(lit(0, width: 1).replicate(1), l_dsfsr_0)) | cat(lit(0, width: 1), s_dsfsr_0))
    _dsfsr_7_in_62 = ((dsfsr_7_new_in & (~asi_wr_dsfsr[7]).replicate(4)) | (dsfsr_7 & (~reduce_or(cat(asi_wr_dsfsr[7], dsfsr_7_new_in)).replicate(4))))
    dsfsr_7_in <= (_dsfsr_7_in_62 | (asi_wr_data & asi_wr_dsfsr[7].replicate(4)))
    _dsfsr_6_in_63 = ((dsfsr_6_new_in & (~asi_wr_dsfsr[6]).replicate(4)) | (dsfsr_6 & (~reduce_or(cat(asi_wr_dsfsr[6], dsfsr_6_new_in)).replicate(4))))
    dsfsr_6_in <= (_dsfsr_6_in_63 | (asi_wr_data & asi_wr_dsfsr[6].replicate(4)))
    _dsfsr_5_in_64 = ((dsfsr_5_new_in & (~asi_wr_dsfsr[5]).replicate(4)) | (dsfsr_5 & (~reduce_or(cat(asi_wr_dsfsr[5], dsfsr_5_new_in)).replicate(4))))
    dsfsr_5_in <= (_dsfsr_5_in_64 | (asi_wr_data & asi_wr_dsfsr[5].replicate(4)))
    _dsfsr_4_in_65 = ((dsfsr_4_new_in & (~asi_wr_dsfsr[4]).replicate(4)) | (dsfsr_4 & (~reduce_or(cat(asi_wr_dsfsr[4], dsfsr_4_new_in)).replicate(4))))
    dsfsr_4_in <= (_dsfsr_4_in_65 | (asi_wr_data & asi_wr_dsfsr[4].replicate(4)))
    _dsfsr_3_in_66 = ((dsfsr_3_new_in & (~asi_wr_dsfsr[3]).replicate(4)) | (dsfsr_3 & (~reduce_or(cat(asi_wr_dsfsr[3], dsfsr_3_new_in)).replicate(4))))
    dsfsr_3_in <= (_dsfsr_3_in_66 | (asi_wr_data & asi_wr_dsfsr[3].replicate(4)))
    _dsfsr_2_in_67 = ((dsfsr_2_new_in & (~asi_wr_dsfsr[2]).replicate(4)) | (dsfsr_2 & (~reduce_or(cat(asi_wr_dsfsr[2], dsfsr_2_new_in)).replicate(4))))
    dsfsr_2_in <= (_dsfsr_2_in_67 | (asi_wr_data & asi_wr_dsfsr[2].replicate(4)))
    _dsfsr_1_in_68 = ((dsfsr_1_new_in & (~asi_wr_dsfsr[1]).replicate(4)) | (dsfsr_1 & (~reduce_or(cat(asi_wr_dsfsr[1], dsfsr_1_new_in)).replicate(4))))
    dsfsr_1_in <= (_dsfsr_1_in_68 | (asi_wr_data & asi_wr_dsfsr[1].replicate(4)))
    _dsfsr_0_in_69 = ((dsfsr_0_new_in & (~asi_wr_dsfsr[0]).replicate(4)) | (dsfsr_0 & (~reduce_or(cat(asi_wr_dsfsr[0], dsfsr_0_new_in)).replicate(4))))
    dsfsr_0_in <= (_dsfsr_0_in_69 | (asi_wr_data & asi_wr_dsfsr[0].replicate(4)))
    precise_d_error <= cat(
      reduce_or(cat(pipe_dsfsr_7, m_dsfsr_7, a_dsfsr_7, t_dsfsr_7, l_dsfsr_7, s_dsfsr_7)),
      reduce_or(cat(pipe_dsfsr_6, m_dsfsr_6, a_dsfsr_6, t_dsfsr_6, l_dsfsr_6, s_dsfsr_6)),
      reduce_or(cat(pipe_dsfsr_5, m_dsfsr_5, a_dsfsr_5, t_dsfsr_5, l_dsfsr_5, s_dsfsr_5)),
      reduce_or(cat(pipe_dsfsr_4, m_dsfsr_4, a_dsfsr_4, t_dsfsr_4, l_dsfsr_4, s_dsfsr_4)),
      reduce_or(cat(pipe_dsfsr_3, m_dsfsr_3, a_dsfsr_3, t_dsfsr_3, l_dsfsr_3, s_dsfsr_3)),
      reduce_or(cat(pipe_dsfsr_2, m_dsfsr_2, a_dsfsr_2, t_dsfsr_2, l_dsfsr_2, s_dsfsr_2)),
      reduce_or(cat(pipe_dsfsr_1, m_dsfsr_1, a_dsfsr_1, t_dsfsr_1, l_dsfsr_1, s_dsfsr_1)),
      reduce_or(cat(pipe_dsfsr_0, m_dsfsr_0, a_dsfsr_0, t_dsfsr_0, l_dsfsr_0, s_dsfsr_0))
    )
    rd_tid_dec <= cat(
      ((rd_tid[2] & rd_tid[1]) & rd_tid[0]), ((rd_tid[2] & rd_tid[1]) & (~rd_tid[0])),
      ((rd_tid[2] & (~rd_tid[1])) & rd_tid[0]), ((rd_tid[2] & (~rd_tid[1])) & (~rd_tid[0])),
      (((~rd_tid[2]) & rd_tid[1]) & rd_tid[0]), (((~rd_tid[2]) & rd_tid[1]) & (~rd_tid[0])),
      (((~rd_tid[2]) & (~rd_tid[1])) & rd_tid[0]), (((~rd_tid[2]) & (~rd_tid[1])) & (~rd_tid[0]))
    )
    rd_isfsr_dec <= (rd_isfsr.replicate(8) & rd_tid_dec)
    rd_dsfsr_dec <= (rd_dsfsr.replicate(8) & rd_tid_dec)
    rd_desr_dec <= (rd_desr.replicate(8) & rd_tid_dec)
    ras_rd_dsfar <= (rd_dsfar.replicate(8) & rd_tid_dec)
    ras_rd_desr <= (rd_desr.replicate(8) & rd_tid_dec)
    ras_rd_fesr <= (rd_fesr.replicate(8) & rd_tid_dec)
    _ras_asi_data_70 = ((cat(lit(0, width: 1), isfsr_7) & rd_isfsr_dec[7].replicate(4)) | (cat(lit(0, width: 1), isfsr_6) & rd_isfsr_dec[6].replicate(4)))
    _ras_asi_data_71 = ((_ras_asi_data_70 | (cat(lit(0, width: 1), isfsr_5) & rd_isfsr_dec[5].replicate(4))) | (cat(lit(0, width: 1), isfsr_4) & rd_isfsr_dec[4].replicate(4)))
    _ras_asi_data_72 = ((_ras_asi_data_71 | (cat(lit(0, width: 1), isfsr_3) & rd_isfsr_dec[3].replicate(4))) | (cat(lit(0, width: 1), isfsr_2) & rd_isfsr_dec[2].replicate(4)))
    _ras_asi_data_73 = ((_ras_asi_data_72 | (cat(lit(0, width: 1), isfsr_1) & rd_isfsr_dec[1].replicate(4))) | (cat(lit(0, width: 1), isfsr_0) & rd_isfsr_dec[0].replicate(4)))
    _ras_asi_data_74 = ((_ras_asi_data_73 | (dsfsr_7 & rd_dsfsr_dec[7].replicate(4))) | (dsfsr_6 & rd_dsfsr_dec[6].replicate(4)))
    _ras_asi_data_75 = ((_ras_asi_data_74 | (dsfsr_5 & rd_dsfsr_dec[5].replicate(4))) | (dsfsr_4 & rd_dsfsr_dec[4].replicate(4)))
    _ras_asi_data_76 = ((_ras_asi_data_75 | (dsfsr_3 & rd_dsfsr_dec[3].replicate(4))) | (dsfsr_2 & rd_dsfsr_dec[2].replicate(4)))
    ras_asi_data <= ((_ras_asi_data_76 | (dsfsr_1 & rd_dsfsr_dec[1].replicate(4))) | (dsfsr_0 & rd_dsfsr_dec[0].replicate(4)))
    _ras_dsfar_7_77 = ((pipe_dsfar_7 | cat(lit(0, width: 1).replicate(17), m_dsfar_7)) | cat(lit(0, width: 1).replicate(9), a_dsfar_7))
    ras_dsfar_7 <= ((_ras_dsfar_7_77 | cat(lit(0, width: 1).replicate(11), l_dsfar_7)) | cat(lit(0, width: 1).replicate(17), s_dsfar_7))
    _ras_dsfar_6_78 = ((pipe_dsfar_6 | cat(lit(0, width: 1).replicate(17), m_dsfar_6)) | cat(lit(0, width: 1).replicate(9), a_dsfar_6))
    ras_dsfar_6 <= ((_ras_dsfar_6_78 | cat(lit(0, width: 1).replicate(11), l_dsfar_6)) | cat(lit(0, width: 1).replicate(17), s_dsfar_6))
    _ras_dsfar_5_79 = ((pipe_dsfar_5 | cat(lit(0, width: 1).replicate(17), m_dsfar_5)) | cat(lit(0, width: 1).replicate(9), a_dsfar_5))
    ras_dsfar_5 <= ((_ras_dsfar_5_79 | cat(lit(0, width: 1).replicate(11), l_dsfar_5)) | cat(lit(0, width: 1).replicate(17), s_dsfar_5))
    _ras_dsfar_4_80 = ((pipe_dsfar_4 | cat(lit(0, width: 1).replicate(17), m_dsfar_4)) | cat(lit(0, width: 1).replicate(9), a_dsfar_4))
    ras_dsfar_4 <= ((_ras_dsfar_4_80 | cat(lit(0, width: 1).replicate(11), l_dsfar_4)) | cat(lit(0, width: 1).replicate(17), s_dsfar_4))
    _ras_dsfar_3_81 = ((pipe_dsfar_3 | cat(lit(0, width: 1).replicate(17), m_dsfar_3)) | cat(lit(0, width: 1).replicate(9), a_dsfar_3))
    ras_dsfar_3 <= ((_ras_dsfar_3_81 | cat(lit(0, width: 1).replicate(11), l_dsfar_3)) | cat(lit(0, width: 1).replicate(17), s_dsfar_3))
    _ras_dsfar_2_82 = ((pipe_dsfar_2 | cat(lit(0, width: 1).replicate(17), m_dsfar_2)) | cat(lit(0, width: 1).replicate(9), a_dsfar_2))
    ras_dsfar_2 <= ((_ras_dsfar_2_82 | cat(lit(0, width: 1).replicate(11), l_dsfar_2)) | cat(lit(0, width: 1).replicate(17), s_dsfar_2))
    _ras_dsfar_1_83 = ((pipe_dsfar_1 | cat(lit(0, width: 1).replicate(17), m_dsfar_1)) | cat(lit(0, width: 1).replicate(9), a_dsfar_1))
    ras_dsfar_1 <= ((_ras_dsfar_1_83 | cat(lit(0, width: 1).replicate(11), l_dsfar_1)) | cat(lit(0, width: 1).replicate(17), s_dsfar_1))
    _ras_dsfar_0_84 = ((pipe_dsfar_0 | cat(lit(0, width: 1).replicate(17), m_dsfar_0)) | cat(lit(0, width: 1).replicate(9), a_dsfar_0))
    ras_dsfar_0 <= ((_ras_dsfar_0_84 | cat(lit(0, width: 1).replicate(11), l_dsfar_0)) | cat(lit(0, width: 1).replicate(17), s_dsfar_0))
    _ras_dsfar_sel_ras_85 = cat(
      reduce_or(cat(dsfsr_7_new_in, itmu_7, dtmu_7)), reduce_or(cat(dsfsr_6_new_in, itmu_6, dtmu_6)),
      reduce_or(cat(dsfsr_5_new_in, itmu_5, dtmu_5)), reduce_or(cat(dsfsr_4_new_in, itmu_4, dtmu_4)),
      reduce_or(cat(dsfsr_3_new_in, itmu_3, dtmu_3)), reduce_or(cat(dsfsr_2_new_in, itmu_2, dtmu_2)),
      reduce_or(cat(dsfsr_1_new_in, itmu_1, dtmu_1)), reduce_or(cat(dsfsr_0_new_in, itmu_0, dtmu_0))
    )
    ras_dsfar_sel_ras <= (_ras_dsfar_sel_ras_85 & (~dsfar_sel_lsu_va_for_error))
    d_dec_tid <= (_l_dec_tid_35 & (((dcvp | dctp) | dctm) | dcdp).replicate(8))
    _d_desr_et_86 = (((dcvp.replicate(4) & lit(5, width: 4)) | (dctp.replicate(4) & lit(6, width: 4))) | (dctm.replicate(4) & lit(7, width: 4)))
    d_desr_et <= (_d_desr_et_86 | (dcdp.replicate(4) & lit(8, width: 4)))
    d_desr_et_7 <= (d_desr_et & d_dec_tid[7].replicate(4))
    d_desr_et_6 <= (d_desr_et & d_dec_tid[6].replicate(4))
    d_desr_et_5 <= (d_desr_et & d_dec_tid[5].replicate(4))
    d_desr_et_4 <= (d_desr_et & d_dec_tid[4].replicate(4))
    d_desr_et_3 <= (d_desr_et & d_dec_tid[3].replicate(4))
    d_desr_et_2 <= (d_desr_et & d_dec_tid[2].replicate(4))
    d_desr_et_1 <= (d_desr_et & d_dec_tid[1].replicate(4))
    d_desr_et_0 <= (d_desr_et & d_dec_tid[0].replicate(4))
    d_desr_ea_7 <= (l_dsfar & d_dec_tid[7].replicate(9))
    d_desr_ea_6 <= (l_dsfar & d_dec_tid[6].replicate(9))
    d_desr_ea_5 <= (l_dsfar & d_dec_tid[5].replicate(9))
    d_desr_ea_4 <= (l_dsfar & d_dec_tid[4].replicate(9))
    d_desr_ea_3 <= (l_dsfar & d_dec_tid[3].replicate(9))
    d_desr_ea_2 <= (l_dsfar & d_dec_tid[2].replicate(9))
    d_desr_ea_1 <= (l_dsfar & d_dec_tid[1].replicate(9))
    d_desr_ea_0 <= (l_dsfar & d_dec_tid[0].replicate(9))
    c_l2_soc_dec_tid <= cat(
      ((c_l2_soc_tid[2] & c_l2_soc_tid[1]) & c_l2_soc_tid[0]),
      ((c_l2_soc_tid[2] & c_l2_soc_tid[1]) & (~c_l2_soc_tid[0])),
      ((c_l2_soc_tid[2] & (~c_l2_soc_tid[1])) & c_l2_soc_tid[0]),
      ((c_l2_soc_tid[2] & (~c_l2_soc_tid[1])) & (~c_l2_soc_tid[0])),
      (((~c_l2_soc_tid[2]) & c_l2_soc_tid[1]) & c_l2_soc_tid[0]),
      (((~c_l2_soc_tid[2]) & c_l2_soc_tid[1]) & (~c_l2_soc_tid[0])),
      (((~c_l2_soc_tid[2]) & (~c_l2_soc_tid[1])) & c_l2_soc_tid[0]),
      (((~c_l2_soc_tid[2]) & (~c_l2_soc_tid[1])) & (~c_l2_soc_tid[0]))
    )
    c_l2_err <= (l2_err.replicate(8) & c_l2_soc_dec_tid)
    c_soc_err <= (soc_err.replicate(8) & c_l2_soc_dec_tid)
    l2_dec_tid <= (c_l2_err | c_soc_err)
    l2ch <= (((c_l2_soc_err_type == lit(1, width: 2)) & l2_err) & (~c_l2_soc_sre))
    l2cs <= (((c_l2_soc_err_type == lit(1, width: 2)) & l2_err) & c_l2_soc_sre)
    soc <= ((c_l2_soc_err_type == lit(1, width: 2)) & soc_err)
    l2u <= ((c_l2_soc_err_type == lit(2, width: 2)) & l2_err)
    sou <= ((c_l2_soc_err_type == lit(2, width: 2)) & soc_err)
    l2nd <= ((c_l2_soc_err_type == lit(3, width: 2)) & l2_err)
    _l2_desr_et_87 = (((l2ch.replicate(6) & lit(9, width: 6)) | (l2u.replicate(6) & lit(48, width: 6))) | (l2nd.replicate(6) & lit(49, width: 6)))
    _l2_desr_et_88 = ((_l2_desr_et_87 | (soc.replicate(6) & lit(11, width: 6))) | (sou.replicate(6) & lit(51, width: 6)))
    l2_desr_et <= (_l2_desr_et_88 | (l2cs.replicate(6) & lit(52, width: 6)))
    l2_desr_et_7 <= (l2_desr_et & l2_dec_tid[7].replicate(6))
    l2_desr_et_6 <= (l2_desr_et & l2_dec_tid[6].replicate(6))
    l2_desr_et_5 <= (l2_desr_et & l2_dec_tid[5].replicate(6))
    l2_desr_et_4 <= (l2_desr_et & l2_dec_tid[4].replicate(6))
    l2_desr_et_3 <= (l2_desr_et & l2_dec_tid[3].replicate(6))
    l2_desr_et_2 <= (l2_desr_et & l2_dec_tid[2].replicate(6))
    l2_desr_et_1 <= (l2_desr_et & l2_dec_tid[1].replicate(6))
    l2_desr_et_0 <= (l2_desr_et & l2_dec_tid[0].replicate(6))
    _sb_dec_tid_89 = cat(
      (s_tid == lit(7, width: 3)), (s_tid == lit(6, width: 3)), (s_tid == lit(5, width: 3)),
      (s_tid == lit(4, width: 3)), (s_tid == lit(3, width: 3)), (s_tid == lit(2, width: 3)),
      (s_tid == lit(1, width: 3)), (s_tid == lit(0, width: 3))
    )
    sb_dec_tid <= (_sb_dec_tid_89 & (sbdpc | sbdpu).replicate(8))
    s_desr_et <= cat(sbdpu, lit(0, width: 1), sbdpc, sbdpu, (sbdpu | sbdpc), lit(0, width: 1))
    s_desr_et_7 <= (s_desr_et & sb_dec_tid[7].replicate(6))
    s_desr_et_6 <= (s_desr_et & sb_dec_tid[6].replicate(6))
    s_desr_et_5 <= (s_desr_et & sb_dec_tid[5].replicate(6))
    s_desr_et_4 <= (s_desr_et & sb_dec_tid[4].replicate(6))
    s_desr_et_3 <= (s_desr_et & sb_dec_tid[3].replicate(6))
    s_desr_et_2 <= (s_desr_et & sb_dec_tid[2].replicate(6))
    s_desr_et_1 <= (s_desr_et & sb_dec_tid[1].replicate(6))
    s_desr_et_0 <= (s_desr_et & sb_dec_tid[0].replicate(6))
    s_desr_ea_7 <= (s_dsfar & sb_dec_tid[7].replicate(3))
    s_desr_ea_6 <= (s_dsfar & sb_dec_tid[6].replicate(3))
    s_desr_ea_5 <= (s_dsfar & sb_dec_tid[5].replicate(3))
    s_desr_ea_4 <= (s_dsfar & sb_dec_tid[4].replicate(3))
    s_desr_ea_3 <= (s_dsfar & sb_dec_tid[3].replicate(3))
    s_desr_ea_2 <= (s_dsfar & sb_dec_tid[2].replicate(3))
    s_desr_ea_1 <= (s_dsfar & sb_dec_tid[1].replicate(3))
    s_desr_ea_0 <= (s_dsfar & sb_dec_tid[0].replicate(3))
    mamu_dec_tid <= (ma_dec_tid & mamu_err_v.replicate(8))
    mamu_desr_et <= lit(39, width: 6)
    mamu_desr_et_7 <= (mamu_desr_et & mamu_dec_tid[7].replicate(6))
    mamu_desr_et_6 <= (mamu_desr_et & mamu_dec_tid[6].replicate(6))
    mamu_desr_et_5 <= (mamu_desr_et & mamu_dec_tid[5].replicate(6))
    mamu_desr_et_4 <= (mamu_desr_et & mamu_dec_tid[4].replicate(6))
    mamu_desr_et_3 <= (mamu_desr_et & mamu_dec_tid[3].replicate(6))
    mamu_desr_et_2 <= (mamu_desr_et & mamu_dec_tid[2].replicate(6))
    mamu_desr_et_1 <= (mamu_desr_et & mamu_dec_tid[1].replicate(6))
    mamu_desr_et_0 <= (mamu_desr_et & mamu_dec_tid[0].replicate(6))
    mamu_desr_ea_7 <= (mamu_err & mamu_dec_tid[7].replicate(11))
    mamu_desr_ea_6 <= (mamu_err & mamu_dec_tid[6].replicate(11))
    mamu_desr_ea_5 <= (mamu_err & mamu_dec_tid[5].replicate(11))
    mamu_desr_ea_4 <= (mamu_err & mamu_dec_tid[4].replicate(11))
    mamu_desr_ea_3 <= (mamu_err & mamu_dec_tid[3].replicate(11))
    mamu_desr_ea_2 <= (mamu_err & mamu_dec_tid[2].replicate(11))
    mamu_desr_ea_1 <= (mamu_err & mamu_dec_tid[1].replicate(11))
    mamu_desr_ea_0 <= (mamu_err & mamu_dec_tid[0].replicate(11))
    ma_dec_tid <= cat(
      (ma_tid == lit(7, width: 3)), (ma_tid == lit(6, width: 3)), (ma_tid == lit(5, width: 3)),
      (ma_tid == lit(4, width: 3)), (ma_tid == lit(3, width: 3)), (ma_tid == lit(2, width: 3)),
      (ma_tid == lit(1, width: 3)), (ma_tid == lit(0, width: 3))
    )
    cwq_dec_tid <= cat(
      (cwq_tid == lit(7, width: 3)), (cwq_tid == lit(6, width: 3)), (cwq_tid == lit(5, width: 3)),
      (cwq_tid == lit(4, width: 3)), (cwq_tid == lit(3, width: 3)), (cwq_tid == lit(2, width: 3)),
      (cwq_tid == lit(1, width: 3)), (cwq_tid == lit(0, width: 3))
    )
    mal2c <= spu_error[5]
    mal2u <= spu_error[4]
    mal2nd <= spu_error[3]
    cwql2c <= spu_error[2]
    cwql2u <= spu_error[1]
    cwql2nd <= spu_error[0]
    ma_desr_et <= (((mal2c.replicate(6) & lit(40, width: 6)) | (mal2u.replicate(6) & lit(41, width: 6))) | (mal2nd.replicate(6) & lit(42, width: 6)))
    cwq_desr_et <= (((cwql2c.replicate(6) & lit(43, width: 6)) | (cwql2u.replicate(6) & lit(44, width: 6))) | (cwql2nd.replicate(6) & lit(45, width: 6)))
    ma_desr_et_7 <= (ma_desr_et & ma_dec_tid[7].replicate(6))
    ma_desr_et_6 <= (ma_desr_et & ma_dec_tid[6].replicate(6))
    ma_desr_et_5 <= (ma_desr_et & ma_dec_tid[5].replicate(6))
    ma_desr_et_4 <= (ma_desr_et & ma_dec_tid[4].replicate(6))
    ma_desr_et_3 <= (ma_desr_et & ma_dec_tid[3].replicate(6))
    ma_desr_et_2 <= (ma_desr_et & ma_dec_tid[2].replicate(6))
    ma_desr_et_1 <= (ma_desr_et & ma_dec_tid[1].replicate(6))
    ma_desr_et_0 <= (ma_desr_et & ma_dec_tid[0].replicate(6))
    cwq_desr_et_7 <= (cwq_desr_et & cwq_dec_tid[7].replicate(6))
    cwq_desr_et_6 <= (cwq_desr_et & cwq_dec_tid[6].replicate(6))
    cwq_desr_et_5 <= (cwq_desr_et & cwq_dec_tid[5].replicate(6))
    cwq_desr_et_4 <= (cwq_desr_et & cwq_dec_tid[4].replicate(6))
    cwq_desr_et_3 <= (cwq_desr_et & cwq_dec_tid[3].replicate(6))
    cwq_desr_et_2 <= (cwq_desr_et & cwq_dec_tid[2].replicate(6))
    cwq_desr_et_1 <= (cwq_desr_et & cwq_dec_tid[1].replicate(6))
    cwq_desr_et_0 <= (cwq_desr_et & cwq_dec_tid[0].replicate(6))
    t_desr_et_7 <= ((tlu_tccd[7].replicate(6) & lit(46, width: 6)) | (tlu_tcud[7].replicate(6) & lit(47, width: 6)))
    t_desr_et_6 <= ((tlu_tccd[6].replicate(6) & lit(46, width: 6)) | (tlu_tcud[6].replicate(6) & lit(47, width: 6)))
    t_desr_et_5 <= ((tlu_tccd[5].replicate(6) & lit(46, width: 6)) | (tlu_tcud[5].replicate(6) & lit(47, width: 6)))
    t_desr_et_4 <= ((tlu_tccd[4].replicate(6) & lit(46, width: 6)) | (tlu_tcud[4].replicate(6) & lit(47, width: 6)))
    t_desr_et_3 <= ((tlu_tccd[3].replicate(6) & lit(46, width: 6)) | (tlu_tcud[3].replicate(6) & lit(47, width: 6)))
    t_desr_et_2 <= ((tlu_tccd[2].replicate(6) & lit(46, width: 6)) | (tlu_tcud[2].replicate(6) & lit(47, width: 6)))
    t_desr_et_1 <= ((tlu_tccd[1].replicate(6) & lit(46, width: 6)) | (tlu_tcud[1].replicate(6) & lit(47, width: 6)))
    t_desr_et_0 <= ((tlu_tccd[0].replicate(6) & lit(46, width: 6)) | (tlu_tcud[0].replicate(6) & lit(47, width: 6)))
    t_desr_ea_7 <= ((tlu_tccd[7] | tlu_tcud[7]).replicate(10) & cat(cel_syndrome, tlu_tca_index_1))
    t_desr_ea_6 <= ((tlu_tccd[6] | tlu_tcud[6]).replicate(10) & cat(cel_syndrome, tlu_tca_index_1))
    t_desr_ea_5 <= ((tlu_tccd[5] | tlu_tcud[5]).replicate(10) & cat(cel_syndrome, tlu_tca_index_1))
    t_desr_ea_4 <= ((tlu_tccd[4] | tlu_tcud[4]).replicate(10) & cat(cel_syndrome, tlu_tca_index_1))
    t_desr_ea_3 <= ((tlu_tccd[3] | tlu_tcud[3]).replicate(10) & cat(cel_syndrome, tlu_tca_index_0))
    t_desr_ea_2 <= ((tlu_tccd[2] | tlu_tcud[2]).replicate(10) & cat(cel_syndrome, tlu_tca_index_0))
    t_desr_ea_1 <= ((tlu_tccd[1] | tlu_tcud[1]).replicate(10) & cat(cel_syndrome, tlu_tca_index_0))
    t_desr_ea_0 <= ((tlu_tccd[0] | tlu_tcud[0]).replicate(10) & cat(cel_syndrome, tlu_tca_index_0))
    pipe_desr_exc_7 <= reduce_or(pipe_desr_et_7)
    pipe_desr_exc_6 <= reduce_or(pipe_desr_et_6)
    pipe_desr_exc_5 <= reduce_or(pipe_desr_et_5)
    pipe_desr_exc_4 <= reduce_or(pipe_desr_et_4)
    pipe_desr_exc_3 <= reduce_or(pipe_desr_et_3)
    pipe_desr_exc_2 <= reduce_or(pipe_desr_et_2)
    pipe_desr_exc_1 <= reduce_or(pipe_desr_et_1)
    pipe_desr_exc_0 <= reduce_or(pipe_desr_et_0)
    m_desr_exc_7 <= m_desr_et_7[5]
    m_desr_exc_6 <= m_desr_et_6[5]
    m_desr_exc_5 <= m_desr_et_5[5]
    m_desr_exc_4 <= m_desr_et_4[5]
    m_desr_exc_3 <= m_desr_et_3[5]
    m_desr_exc_2 <= m_desr_et_2[5]
    m_desr_exc_1 <= m_desr_et_1[5]
    m_desr_exc_0 <= m_desr_et_0[5]
    l_desr_exc_7 <= reduce_or(l_desr_et_7)
    l_desr_exc_6 <= reduce_or(l_desr_et_6)
    l_desr_exc_5 <= reduce_or(l_desr_et_5)
    l_desr_exc_4 <= reduce_or(l_desr_et_4)
    l_desr_exc_3 <= reduce_or(l_desr_et_3)
    l_desr_exc_2 <= reduce_or(l_desr_et_2)
    l_desr_exc_1 <= reduce_or(l_desr_et_1)
    l_desr_exc_0 <= reduce_or(l_desr_et_0)
    d_desr_exc_7 <= reduce_or(d_desr_et_7)
    d_desr_exc_6 <= reduce_or(d_desr_et_6)
    d_desr_exc_5 <= reduce_or(d_desr_et_5)
    d_desr_exc_4 <= reduce_or(d_desr_et_4)
    d_desr_exc_3 <= reduce_or(d_desr_et_3)
    d_desr_exc_2 <= reduce_or(d_desr_et_2)
    d_desr_exc_1 <= reduce_or(d_desr_et_1)
    d_desr_exc_0 <= reduce_or(d_desr_et_0)
    l2_desr_exc_7 <= reduce_or(l2_desr_et_7)
    l2_desr_exc_6 <= reduce_or(l2_desr_et_6)
    l2_desr_exc_5 <= reduce_or(l2_desr_et_5)
    l2_desr_exc_4 <= reduce_or(l2_desr_et_4)
    l2_desr_exc_3 <= reduce_or(l2_desr_et_3)
    l2_desr_exc_2 <= reduce_or(l2_desr_et_2)
    l2_desr_exc_1 <= reduce_or(l2_desr_et_1)
    l2_desr_exc_0 <= reduce_or(l2_desr_et_0)
    s_desr_exc_7 <= reduce_or(s_desr_et_7)
    s_desr_exc_6 <= reduce_or(s_desr_et_6)
    s_desr_exc_5 <= reduce_or(s_desr_et_5)
    s_desr_exc_4 <= reduce_or(s_desr_et_4)
    s_desr_exc_3 <= reduce_or(s_desr_et_3)
    s_desr_exc_2 <= reduce_or(s_desr_et_2)
    s_desr_exc_1 <= reduce_or(s_desr_et_1)
    s_desr_exc_0 <= reduce_or(s_desr_et_0)
    mamu_desr_exc_7 <= mamu_desr_et_7[5]
    mamu_desr_exc_6 <= mamu_desr_et_6[5]
    mamu_desr_exc_5 <= mamu_desr_et_5[5]
    mamu_desr_exc_4 <= mamu_desr_et_4[5]
    mamu_desr_exc_3 <= mamu_desr_et_3[5]
    mamu_desr_exc_2 <= mamu_desr_et_2[5]
    mamu_desr_exc_1 <= mamu_desr_et_1[5]
    mamu_desr_exc_0 <= mamu_desr_et_0[5]
    ma_desr_exc_7 <= ma_desr_et_7[5]
    ma_desr_exc_6 <= ma_desr_et_6[5]
    ma_desr_exc_5 <= ma_desr_et_5[5]
    ma_desr_exc_4 <= ma_desr_et_4[5]
    ma_desr_exc_3 <= ma_desr_et_3[5]
    ma_desr_exc_2 <= ma_desr_et_2[5]
    ma_desr_exc_1 <= ma_desr_et_1[5]
    ma_desr_exc_0 <= ma_desr_et_0[5]
    cwq_desr_exc_7 <= cwq_desr_et_7[5]
    cwq_desr_exc_6 <= cwq_desr_et_6[5]
    cwq_desr_exc_5 <= cwq_desr_et_5[5]
    cwq_desr_exc_4 <= cwq_desr_et_4[5]
    cwq_desr_exc_3 <= cwq_desr_et_3[5]
    cwq_desr_exc_2 <= cwq_desr_et_2[5]
    cwq_desr_exc_1 <= cwq_desr_et_1[5]
    cwq_desr_exc_0 <= cwq_desr_et_0[5]
    t_desr_exc_7 <= t_desr_et_7[5]
    t_desr_exc_6 <= t_desr_et_6[5]
    t_desr_exc_5 <= t_desr_et_5[5]
    t_desr_exc_4 <= t_desr_et_4[5]
    t_desr_exc_3 <= t_desr_et_3[5]
    t_desr_exc_2 <= t_desr_et_2[5]
    t_desr_exc_1 <= t_desr_et_1[5]
    t_desr_exc_0 <= t_desr_et_0[5]
    _take_s_7_90 = (s_desr_et_7[5] | ((((s_desr_exc_7 & (~l2_desr_exc_7)) & (~d_desr_exc_7)) & (~pipe_desr_exc_7)) & no_desr_s_7))
    take_s_7 <= (_take_s_7_90 | ((((s_desr_exc_7 & l2_desr_et_7[1]) & (~d_desr_exc_7)) & (~pipe_desr_exc_7)) & no_desr_s_7))
    _take_s_6_91 = (s_desr_et_6[5] | ((((s_desr_exc_6 & (~l2_desr_exc_6)) & (~d_desr_exc_6)) & (~pipe_desr_exc_6)) & no_desr_s_6))
    take_s_6 <= (_take_s_6_91 | ((((s_desr_exc_6 & l2_desr_et_6[1]) & (~d_desr_exc_6)) & (~pipe_desr_exc_6)) & no_desr_s_6))
    _take_s_5_92 = (s_desr_et_5[5] | ((((s_desr_exc_5 & (~l2_desr_exc_5)) & (~d_desr_exc_5)) & (~pipe_desr_exc_5)) & no_desr_s_5))
    take_s_5 <= (_take_s_5_92 | ((((s_desr_exc_5 & l2_desr_et_5[1]) & (~d_desr_exc_5)) & (~pipe_desr_exc_5)) & no_desr_s_5))
    _take_s_4_93 = (s_desr_et_4[5] | ((((s_desr_exc_4 & (~l2_desr_exc_4)) & (~d_desr_exc_4)) & (~pipe_desr_exc_4)) & no_desr_s_4))
    take_s_4 <= (_take_s_4_93 | ((((s_desr_exc_4 & l2_desr_et_4[1]) & (~d_desr_exc_4)) & (~pipe_desr_exc_4)) & no_desr_s_4))
    _take_s_3_94 = (s_desr_et_3[5] | ((((s_desr_exc_3 & (~l2_desr_exc_3)) & (~d_desr_exc_3)) & (~pipe_desr_exc_3)) & no_desr_s_3))
    take_s_3 <= (_take_s_3_94 | ((((s_desr_exc_3 & l2_desr_et_3[1]) & (~d_desr_exc_3)) & (~pipe_desr_exc_3)) & no_desr_s_3))
    _take_s_2_95 = (s_desr_et_2[5] | ((((s_desr_exc_2 & (~l2_desr_exc_2)) & (~d_desr_exc_2)) & (~pipe_desr_exc_2)) & no_desr_s_2))
    take_s_2 <= (_take_s_2_95 | ((((s_desr_exc_2 & l2_desr_et_2[1]) & (~d_desr_exc_2)) & (~pipe_desr_exc_2)) & no_desr_s_2))
    _take_s_1_96 = (s_desr_et_1[5] | ((((s_desr_exc_1 & (~l2_desr_exc_1)) & (~d_desr_exc_1)) & (~pipe_desr_exc_1)) & no_desr_s_1))
    take_s_1 <= (_take_s_1_96 | ((((s_desr_exc_1 & l2_desr_et_1[1]) & (~d_desr_exc_1)) & (~pipe_desr_exc_1)) & no_desr_s_1))
    _take_s_0_97 = (s_desr_et_0[5] | ((((s_desr_exc_0 & (~l2_desr_exc_0)) & (~d_desr_exc_0)) & (~pipe_desr_exc_0)) & no_desr_s_0))
    take_s_0 <= (_take_s_0_97 | ((((s_desr_exc_0 & l2_desr_et_0[1]) & (~d_desr_exc_0)) & (~pipe_desr_exc_0)) & no_desr_s_0))
    take_t_7 <= (t_desr_exc_7 & (~s_desr_et_7[5]))
    take_t_6 <= (t_desr_exc_6 & (~s_desr_et_6[5]))
    take_t_5 <= (t_desr_exc_5 & (~s_desr_et_5[5]))
    take_t_4 <= (t_desr_exc_4 & (~s_desr_et_4[5]))
    take_t_3 <= (t_desr_exc_3 & (~s_desr_et_3[5]))
    take_t_2 <= (t_desr_exc_2 & (~s_desr_et_2[5]))
    take_t_1 <= (t_desr_exc_1 & (~s_desr_et_1[5]))
    take_t_0 <= (t_desr_exc_0 & (~s_desr_et_0[5]))
    take_ma_7 <= ((ma_desr_exc_7 & (~t_desr_et_7[5])) & (~s_desr_et_7[5]))
    take_ma_6 <= ((ma_desr_exc_6 & (~t_desr_et_6[5])) & (~s_desr_et_6[5]))
    take_ma_5 <= ((ma_desr_exc_5 & (~t_desr_et_5[5])) & (~s_desr_et_5[5]))
    take_ma_4 <= ((ma_desr_exc_4 & (~t_desr_et_4[5])) & (~s_desr_et_4[5]))
    take_ma_3 <= ((ma_desr_exc_3 & (~t_desr_et_3[5])) & (~s_desr_et_3[5]))
    take_ma_2 <= ((ma_desr_exc_2 & (~t_desr_et_2[5])) & (~s_desr_et_2[5]))
    take_ma_1 <= ((ma_desr_exc_1 & (~t_desr_et_1[5])) & (~s_desr_et_1[5]))
    take_ma_0 <= ((ma_desr_exc_0 & (~t_desr_et_0[5])) & (~s_desr_et_0[5]))
    take_mamu_7 <= (((mamu_desr_exc_7 & (~ma_desr_exc_7)) & (~t_desr_et_7[5])) & (~s_desr_et_7[5]))
    take_mamu_6 <= (((mamu_desr_exc_6 & (~ma_desr_exc_6)) & (~t_desr_et_6[5])) & (~s_desr_et_6[5]))
    take_mamu_5 <= (((mamu_desr_exc_5 & (~ma_desr_exc_5)) & (~t_desr_et_5[5])) & (~s_desr_et_5[5]))
    take_mamu_4 <= (((mamu_desr_exc_4 & (~ma_desr_exc_4)) & (~t_desr_et_4[5])) & (~s_desr_et_4[5]))
    take_mamu_3 <= (((mamu_desr_exc_3 & (~ma_desr_exc_3)) & (~t_desr_et_3[5])) & (~s_desr_et_3[5]))
    take_mamu_2 <= (((mamu_desr_exc_2 & (~ma_desr_exc_2)) & (~t_desr_et_2[5])) & (~s_desr_et_2[5]))
    take_mamu_1 <= (((mamu_desr_exc_1 & (~ma_desr_exc_1)) & (~t_desr_et_1[5])) & (~s_desr_et_1[5]))
    take_mamu_0 <= (((mamu_desr_exc_0 & (~ma_desr_exc_0)) & (~t_desr_et_0[5])) & (~s_desr_et_0[5]))
    take_cwq_7 <= ((((cwq_desr_exc_7 & (~mamu_desr_et_7[5])) & (~ma_desr_et_7[5])) & (~t_desr_et_7[5])) & (~s_desr_et_7[5]))
    take_cwq_6 <= ((((cwq_desr_exc_6 & (~mamu_desr_et_6[5])) & (~ma_desr_et_6[5])) & (~t_desr_et_6[5])) & (~s_desr_et_6[5]))
    take_cwq_5 <= ((((cwq_desr_exc_5 & (~mamu_desr_et_5[5])) & (~ma_desr_et_5[5])) & (~t_desr_et_5[5])) & (~s_desr_et_5[5]))
    take_cwq_4 <= ((((cwq_desr_exc_4 & (~mamu_desr_et_4[5])) & (~ma_desr_et_4[5])) & (~t_desr_et_4[5])) & (~s_desr_et_4[5]))
    take_cwq_3 <= ((((cwq_desr_exc_3 & (~mamu_desr_et_3[5])) & (~ma_desr_et_3[5])) & (~t_desr_et_3[5])) & (~s_desr_et_3[5]))
    take_cwq_2 <= ((((cwq_desr_exc_2 & (~mamu_desr_et_2[5])) & (~ma_desr_et_2[5])) & (~t_desr_et_2[5])) & (~s_desr_et_2[5]))
    take_cwq_1 <= ((((cwq_desr_exc_1 & (~mamu_desr_et_1[5])) & (~ma_desr_et_1[5])) & (~t_desr_et_1[5])) & (~s_desr_et_1[5]))
    take_cwq_0 <= ((((cwq_desr_exc_0 & (~mamu_desr_et_0[5])) & (~ma_desr_et_0[5])) & (~t_desr_et_0[5])) & (~s_desr_et_0[5]))
    _take_l2_7_98 = ((((l2_desr_et_7[5] & (~l2_desr_et_7[1])) & (~cwq_desr_et_7[5])) & (~mamu_desr_et_7[5])) & (~ma_desr_et_7[5]))
    _take_l2_7_99 = ((((l2_desr_et_7[5] & l2_desr_et_7[1]) & (~pipe_desr_et_7[5])) & (~m_desr_et_7[5])) & (~l_desr_et_7[5]))
    _take_l2_7_100 = ((((_take_l2_7_99 & (~cwq_desr_et_7[5])) & (~mamu_desr_et_7[5])) & (~ma_desr_et_7[5])) & (~t_desr_et_7[5]))
    _take_l2_7_101 = (((_take_l2_7_98 & (~t_desr_et_7[5])) & (~s_desr_et_7[5])) | (_take_l2_7_100 & (~s_desr_et_7[5])))
    _take_l2_7_102 = (_take_l2_7_101 | ((((l2_desr_exc_7 & (~l2_desr_et_7[1])) & (~d_desr_exc_7)) & (~pipe_desr_exc_7)) & no_desr_s_7))
    _take_l2_7_103 = ((((l2_desr_exc_7 & l2_desr_et_7[1]) & (~s_desr_exc_7)) & (~d_desr_exc_7)) & (~pipe_desr_exc_7))
    take_l2_7 <= (_take_l2_7_102 | (_take_l2_7_103 & no_desr_s_7))
    _take_l2_6_104 = ((((l2_desr_et_6[5] & (~l2_desr_et_6[1])) & (~cwq_desr_et_6[5])) & (~mamu_desr_et_6[5])) & (~ma_desr_et_6[5]))
    _take_l2_6_105 = ((((l2_desr_et_6[5] & l2_desr_et_6[1]) & (~pipe_desr_et_6[5])) & (~m_desr_et_6[5])) & (~l_desr_et_6[5]))
    _take_l2_6_106 = ((((_take_l2_6_105 & (~cwq_desr_et_6[5])) & (~mamu_desr_et_6[5])) & (~ma_desr_et_6[5])) & (~t_desr_et_6[5]))
    _take_l2_6_107 = (((_take_l2_6_104 & (~t_desr_et_6[5])) & (~s_desr_et_6[5])) | (_take_l2_6_106 & (~s_desr_et_6[5])))
    _take_l2_6_108 = (_take_l2_6_107 | ((((l2_desr_exc_6 & (~l2_desr_et_6[1])) & (~d_desr_exc_6)) & (~pipe_desr_exc_6)) & no_desr_s_6))
    _take_l2_6_109 = ((((l2_desr_exc_6 & l2_desr_et_6[1]) & (~s_desr_exc_6)) & (~d_desr_exc_6)) & (~pipe_desr_exc_6))
    take_l2_6 <= (_take_l2_6_108 | (_take_l2_6_109 & no_desr_s_6))
    _take_l2_5_110 = ((((l2_desr_et_5[5] & (~l2_desr_et_5[1])) & (~cwq_desr_et_5[5])) & (~mamu_desr_et_5[5])) & (~ma_desr_et_5[5]))
    _take_l2_5_111 = ((((l2_desr_et_5[5] & l2_desr_et_5[1]) & (~pipe_desr_et_5[5])) & (~m_desr_et_5[5])) & (~l_desr_et_5[5]))
    _take_l2_5_112 = ((((_take_l2_5_111 & (~cwq_desr_et_5[5])) & (~mamu_desr_et_5[5])) & (~ma_desr_et_5[5])) & (~t_desr_et_5[5]))
    _take_l2_5_113 = (((_take_l2_5_110 & (~t_desr_et_5[5])) & (~s_desr_et_5[5])) | (_take_l2_5_112 & (~s_desr_et_5[5])))
    _take_l2_5_114 = (_take_l2_5_113 | ((((l2_desr_exc_5 & (~l2_desr_et_5[1])) & (~d_desr_exc_5)) & (~pipe_desr_exc_5)) & no_desr_s_5))
    _take_l2_5_115 = ((((l2_desr_exc_5 & l2_desr_et_5[1]) & (~s_desr_exc_5)) & (~d_desr_exc_5)) & (~pipe_desr_exc_5))
    take_l2_5 <= (_take_l2_5_114 | (_take_l2_5_115 & no_desr_s_5))
    _take_l2_4_116 = ((((l2_desr_et_4[5] & (~l2_desr_et_4[1])) & (~cwq_desr_et_4[5])) & (~mamu_desr_et_4[5])) & (~ma_desr_et_4[5]))
    _take_l2_4_117 = ((((l2_desr_et_4[5] & l2_desr_et_4[1]) & (~pipe_desr_et_4[5])) & (~m_desr_et_4[5])) & (~l_desr_et_4[5]))
    _take_l2_4_118 = ((((_take_l2_4_117 & (~cwq_desr_et_4[5])) & (~mamu_desr_et_4[5])) & (~ma_desr_et_4[5])) & (~t_desr_et_4[5]))
    _take_l2_4_119 = (((_take_l2_4_116 & (~t_desr_et_4[5])) & (~s_desr_et_4[5])) | (_take_l2_4_118 & (~s_desr_et_4[5])))
    _take_l2_4_120 = (_take_l2_4_119 | ((((l2_desr_exc_4 & (~l2_desr_et_4[1])) & (~d_desr_exc_4)) & (~pipe_desr_exc_4)) & no_desr_s_4))
    _take_l2_4_121 = ((((l2_desr_exc_4 & l2_desr_et_4[1]) & (~s_desr_exc_4)) & (~d_desr_exc_4)) & (~pipe_desr_exc_4))
    take_l2_4 <= (_take_l2_4_120 | (_take_l2_4_121 & no_desr_s_4))
    _take_l2_3_122 = ((((l2_desr_et_3[5] & (~l2_desr_et_3[1])) & (~cwq_desr_et_3[5])) & (~mamu_desr_et_3[5])) & (~ma_desr_et_3[5]))
    _take_l2_3_123 = ((((l2_desr_et_3[5] & l2_desr_et_3[1]) & (~pipe_desr_et_3[5])) & (~m_desr_et_3[5])) & (~l_desr_et_3[5]))
    _take_l2_3_124 = ((((_take_l2_3_123 & (~cwq_desr_et_3[5])) & (~mamu_desr_et_3[5])) & (~ma_desr_et_3[5])) & (~t_desr_et_3[5]))
    _take_l2_3_125 = (((_take_l2_3_122 & (~t_desr_et_3[5])) & (~s_desr_et_3[5])) | (_take_l2_3_124 & (~s_desr_et_3[5])))
    _take_l2_3_126 = (_take_l2_3_125 | ((((l2_desr_exc_3 & (~l2_desr_et_3[1])) & (~d_desr_exc_3)) & (~pipe_desr_exc_3)) & no_desr_s_3))
    _take_l2_3_127 = ((((l2_desr_exc_3 & l2_desr_et_3[1]) & (~s_desr_exc_3)) & (~d_desr_exc_3)) & (~pipe_desr_exc_3))
    take_l2_3 <= (_take_l2_3_126 | (_take_l2_3_127 & no_desr_s_3))
    _take_l2_2_128 = ((((l2_desr_et_2[5] & (~l2_desr_et_2[1])) & (~cwq_desr_et_2[5])) & (~mamu_desr_et_2[5])) & (~ma_desr_et_2[5]))
    _take_l2_2_129 = ((((l2_desr_et_2[5] & l2_desr_et_2[1]) & (~pipe_desr_et_2[5])) & (~m_desr_et_2[5])) & (~l_desr_et_2[5]))
    _take_l2_2_130 = ((((_take_l2_2_129 & (~cwq_desr_et_2[5])) & (~mamu_desr_et_2[5])) & (~ma_desr_et_2[5])) & (~t_desr_et_2[5]))
    _take_l2_2_131 = (((_take_l2_2_128 & (~t_desr_et_2[5])) & (~s_desr_et_2[5])) | (_take_l2_2_130 & (~s_desr_et_2[5])))
    _take_l2_2_132 = (_take_l2_2_131 | ((((l2_desr_exc_2 & (~l2_desr_et_2[1])) & (~d_desr_exc_2)) & (~pipe_desr_exc_2)) & no_desr_s_2))
    _take_l2_2_133 = ((((l2_desr_exc_2 & l2_desr_et_2[1]) & (~s_desr_exc_2)) & (~d_desr_exc_2)) & (~pipe_desr_exc_2))
    take_l2_2 <= (_take_l2_2_132 | (_take_l2_2_133 & no_desr_s_2))
    _take_l2_1_134 = ((((l2_desr_et_1[5] & (~l2_desr_et_1[1])) & (~cwq_desr_et_1[5])) & (~mamu_desr_et_1[5])) & (~ma_desr_et_1[5]))
    _take_l2_1_135 = ((((l2_desr_et_1[5] & l2_desr_et_1[1]) & (~pipe_desr_et_1[5])) & (~m_desr_et_1[5])) & (~l_desr_et_1[5]))
    _take_l2_1_136 = ((((_take_l2_1_135 & (~cwq_desr_et_1[5])) & (~mamu_desr_et_1[5])) & (~ma_desr_et_1[5])) & (~t_desr_et_1[5]))
    _take_l2_1_137 = (((_take_l2_1_134 & (~t_desr_et_1[5])) & (~s_desr_et_1[5])) | (_take_l2_1_136 & (~s_desr_et_1[5])))
    _take_l2_1_138 = (_take_l2_1_137 | ((((l2_desr_exc_1 & (~l2_desr_et_1[1])) & (~d_desr_exc_1)) & (~pipe_desr_exc_1)) & no_desr_s_1))
    _take_l2_1_139 = ((((l2_desr_exc_1 & l2_desr_et_1[1]) & (~s_desr_exc_1)) & (~d_desr_exc_1)) & (~pipe_desr_exc_1))
    take_l2_1 <= (_take_l2_1_138 | (_take_l2_1_139 & no_desr_s_1))
    _take_l2_0_140 = ((((l2_desr_et_0[5] & (~l2_desr_et_0[1])) & (~cwq_desr_et_0[5])) & (~mamu_desr_et_0[5])) & (~ma_desr_et_0[5]))
    _take_l2_0_141 = ((((l2_desr_et_0[5] & l2_desr_et_0[1]) & (~pipe_desr_et_0[5])) & (~m_desr_et_0[5])) & (~l_desr_et_0[5]))
    _take_l2_0_142 = ((((_take_l2_0_141 & (~cwq_desr_et_0[5])) & (~mamu_desr_et_0[5])) & (~ma_desr_et_0[5])) & (~t_desr_et_0[5]))
    _take_l2_0_143 = (((_take_l2_0_140 & (~t_desr_et_0[5])) & (~s_desr_et_0[5])) | (_take_l2_0_142 & (~s_desr_et_0[5])))
    _take_l2_0_144 = (_take_l2_0_143 | ((((l2_desr_exc_0 & (~l2_desr_et_0[1])) & (~d_desr_exc_0)) & (~pipe_desr_exc_0)) & no_desr_s_0))
    _take_l2_0_145 = ((((l2_desr_exc_0 & l2_desr_et_0[1]) & (~s_desr_exc_0)) & (~d_desr_exc_0)) & (~pipe_desr_exc_0))
    take_l2_0 <= (_take_l2_0_144 | (_take_l2_0_145 & no_desr_s_0))
    _take_pipe_7_146 = ((((pipe_desr_et_7[5] & (~l2_desr_et_7[5])) & (~m_desr_et_7[5])) & (~l_desr_et_7[5])) & (~cwq_desr_et_7[5]))
    _take_pipe_7_147 = ((((_take_pipe_7_146 & (~mamu_desr_et_7[5])) & (~ma_desr_et_7[5])) & (~t_desr_et_7[5])) & (~s_desr_et_7[5]))
    _take_pipe_7_148 = ((((pipe_desr_et_7[5] & l2_desr_et_7[1]) & (~m_desr_et_7[5])) & (~l_desr_et_7[5])) & (~cwq_desr_et_7[5]))
    _take_pipe_7_149 = ((((_take_pipe_7_148 & (~mamu_desr_et_7[5])) & (~ma_desr_et_7[5])) & (~t_desr_et_7[5])) & (~s_desr_et_7[5]))
    take_pipe_7 <= ((_take_pipe_7_147 | _take_pipe_7_149) | (pipe_desr_exc_7 & no_desr_s_7))
    _take_pipe_6_150 = ((((pipe_desr_et_6[5] & (~l2_desr_et_6[5])) & (~m_desr_et_6[5])) & (~l_desr_et_6[5])) & (~cwq_desr_et_6[5]))
    _take_pipe_6_151 = ((((_take_pipe_6_150 & (~mamu_desr_et_6[5])) & (~ma_desr_et_6[5])) & (~t_desr_et_6[5])) & (~s_desr_et_6[5]))
    _take_pipe_6_152 = ((((pipe_desr_et_6[5] & l2_desr_et_6[1]) & (~m_desr_et_6[5])) & (~l_desr_et_6[5])) & (~cwq_desr_et_6[5]))
    _take_pipe_6_153 = ((((_take_pipe_6_152 & (~mamu_desr_et_6[5])) & (~ma_desr_et_6[5])) & (~t_desr_et_6[5])) & (~s_desr_et_6[5]))
    take_pipe_6 <= ((_take_pipe_6_151 | _take_pipe_6_153) | (pipe_desr_exc_6 & no_desr_s_6))
    _take_pipe_5_154 = ((((pipe_desr_et_5[5] & (~l2_desr_et_5[5])) & (~m_desr_et_5[5])) & (~l_desr_et_5[5])) & (~cwq_desr_et_5[5]))
    _take_pipe_5_155 = ((((_take_pipe_5_154 & (~mamu_desr_et_5[5])) & (~ma_desr_et_5[5])) & (~t_desr_et_5[5])) & (~s_desr_et_5[5]))
    _take_pipe_5_156 = ((((pipe_desr_et_5[5] & l2_desr_et_5[1]) & (~m_desr_et_5[5])) & (~l_desr_et_5[5])) & (~cwq_desr_et_5[5]))
    _take_pipe_5_157 = ((((_take_pipe_5_156 & (~mamu_desr_et_5[5])) & (~ma_desr_et_5[5])) & (~t_desr_et_5[5])) & (~s_desr_et_5[5]))
    take_pipe_5 <= ((_take_pipe_5_155 | _take_pipe_5_157) | (pipe_desr_exc_5 & no_desr_s_5))
    _take_pipe_4_158 = ((((pipe_desr_et_4[5] & (~l2_desr_et_4[5])) & (~m_desr_et_4[5])) & (~l_desr_et_4[5])) & (~cwq_desr_et_4[5]))
    _take_pipe_4_159 = ((((_take_pipe_4_158 & (~mamu_desr_et_4[5])) & (~ma_desr_et_4[5])) & (~t_desr_et_4[5])) & (~s_desr_et_4[5]))
    _take_pipe_4_160 = ((((pipe_desr_et_4[5] & l2_desr_et_4[1]) & (~m_desr_et_4[5])) & (~l_desr_et_4[5])) & (~cwq_desr_et_4[5]))
    _take_pipe_4_161 = ((((_take_pipe_4_160 & (~mamu_desr_et_4[5])) & (~ma_desr_et_4[5])) & (~t_desr_et_4[5])) & (~s_desr_et_4[5]))
    take_pipe_4 <= ((_take_pipe_4_159 | _take_pipe_4_161) | (pipe_desr_exc_4 & no_desr_s_4))
    _take_pipe_3_162 = ((((pipe_desr_et_3[5] & (~l2_desr_et_3[5])) & (~m_desr_et_3[5])) & (~l_desr_et_3[5])) & (~cwq_desr_et_3[5]))
    _take_pipe_3_163 = ((((_take_pipe_3_162 & (~mamu_desr_et_3[5])) & (~ma_desr_et_3[5])) & (~t_desr_et_3[5])) & (~s_desr_et_3[5]))
    _take_pipe_3_164 = ((((pipe_desr_et_3[5] & l2_desr_et_3[1]) & (~m_desr_et_3[5])) & (~l_desr_et_3[5])) & (~cwq_desr_et_3[5]))
    _take_pipe_3_165 = ((((_take_pipe_3_164 & (~mamu_desr_et_3[5])) & (~ma_desr_et_3[5])) & (~t_desr_et_3[5])) & (~s_desr_et_3[5]))
    take_pipe_3 <= ((_take_pipe_3_163 | _take_pipe_3_165) | (pipe_desr_exc_3 & no_desr_s_3))
    _take_pipe_2_166 = ((((pipe_desr_et_2[5] & (~l2_desr_et_2[5])) & (~m_desr_et_2[5])) & (~l_desr_et_2[5])) & (~cwq_desr_et_2[5]))
    _take_pipe_2_167 = ((((_take_pipe_2_166 & (~mamu_desr_et_2[5])) & (~ma_desr_et_2[5])) & (~t_desr_et_2[5])) & (~s_desr_et_2[5]))
    _take_pipe_2_168 = ((((pipe_desr_et_2[5] & l2_desr_et_2[1]) & (~m_desr_et_2[5])) & (~l_desr_et_2[5])) & (~cwq_desr_et_2[5]))
    _take_pipe_2_169 = ((((_take_pipe_2_168 & (~mamu_desr_et_2[5])) & (~ma_desr_et_2[5])) & (~t_desr_et_2[5])) & (~s_desr_et_2[5]))
    take_pipe_2 <= ((_take_pipe_2_167 | _take_pipe_2_169) | (pipe_desr_exc_2 & no_desr_s_2))
    _take_pipe_1_170 = ((((pipe_desr_et_1[5] & (~l2_desr_et_1[5])) & (~m_desr_et_1[5])) & (~l_desr_et_1[5])) & (~cwq_desr_et_1[5]))
    _take_pipe_1_171 = ((((_take_pipe_1_170 & (~mamu_desr_et_1[5])) & (~ma_desr_et_1[5])) & (~t_desr_et_1[5])) & (~s_desr_et_1[5]))
    _take_pipe_1_172 = ((((pipe_desr_et_1[5] & l2_desr_et_1[1]) & (~m_desr_et_1[5])) & (~l_desr_et_1[5])) & (~cwq_desr_et_1[5]))
    _take_pipe_1_173 = ((((_take_pipe_1_172 & (~mamu_desr_et_1[5])) & (~ma_desr_et_1[5])) & (~t_desr_et_1[5])) & (~s_desr_et_1[5]))
    take_pipe_1 <= ((_take_pipe_1_171 | _take_pipe_1_173) | (pipe_desr_exc_1 & no_desr_s_1))
    _take_pipe_0_174 = ((((pipe_desr_et_0[5] & (~l2_desr_et_0[5])) & (~m_desr_et_0[5])) & (~l_desr_et_0[5])) & (~cwq_desr_et_0[5]))
    _take_pipe_0_175 = ((((_take_pipe_0_174 & (~mamu_desr_et_0[5])) & (~ma_desr_et_0[5])) & (~t_desr_et_0[5])) & (~s_desr_et_0[5]))
    _take_pipe_0_176 = ((((pipe_desr_et_0[5] & l2_desr_et_0[1]) & (~m_desr_et_0[5])) & (~l_desr_et_0[5])) & (~cwq_desr_et_0[5]))
    _take_pipe_0_177 = ((((_take_pipe_0_176 & (~mamu_desr_et_0[5])) & (~ma_desr_et_0[5])) & (~t_desr_et_0[5])) & (~s_desr_et_0[5]))
    take_pipe_0 <= ((_take_pipe_0_175 | _take_pipe_0_177) | (pipe_desr_exc_0 & no_desr_s_0))
    _take_m_7_178 = ((((m_desr_et_7[5] & (~l2_desr_et_7[5])) & (~l_desr_et_7[5])) & (~cwq_desr_et_7[5])) & (~mamu_desr_et_7[5]))
    _take_m_7_179 = ((((m_desr_et_7[5] & l2_desr_et_7[1]) & (~l_desr_et_7[5])) & (~cwq_desr_et_7[5])) & (~mamu_desr_et_7[5]))
    take_m_7 <= ((((_take_m_7_178 & (~ma_desr_et_7[5])) & (~t_desr_et_7[5])) & (~s_desr_et_7[5])) | (((_take_m_7_179 & (~ma_desr_et_7[5])) & (~t_desr_et_7[5])) & (~s_desr_et_7[5])))
    _take_m_6_180 = ((((m_desr_et_6[5] & (~l2_desr_et_6[5])) & (~l_desr_et_6[5])) & (~cwq_desr_et_6[5])) & (~mamu_desr_et_6[5]))
    _take_m_6_181 = ((((m_desr_et_6[5] & l2_desr_et_6[1]) & (~l_desr_et_6[5])) & (~cwq_desr_et_6[5])) & (~mamu_desr_et_6[5]))
    take_m_6 <= ((((_take_m_6_180 & (~ma_desr_et_6[5])) & (~t_desr_et_6[5])) & (~s_desr_et_6[5])) | (((_take_m_6_181 & (~ma_desr_et_6[5])) & (~t_desr_et_6[5])) & (~s_desr_et_6[5])))
    _take_m_5_182 = ((((m_desr_et_5[5] & (~l2_desr_et_5[5])) & (~l_desr_et_5[5])) & (~cwq_desr_et_5[5])) & (~mamu_desr_et_5[5]))
    _take_m_5_183 = ((((m_desr_et_5[5] & l2_desr_et_5[1]) & (~l_desr_et_5[5])) & (~cwq_desr_et_5[5])) & (~mamu_desr_et_5[5]))
    take_m_5 <= ((((_take_m_5_182 & (~ma_desr_et_5[5])) & (~t_desr_et_5[5])) & (~s_desr_et_5[5])) | (((_take_m_5_183 & (~ma_desr_et_5[5])) & (~t_desr_et_5[5])) & (~s_desr_et_5[5])))
    _take_m_4_184 = ((((m_desr_et_4[5] & (~l2_desr_et_4[5])) & (~l_desr_et_4[5])) & (~cwq_desr_et_4[5])) & (~mamu_desr_et_4[5]))
    _take_m_4_185 = ((((m_desr_et_4[5] & l2_desr_et_4[1]) & (~l_desr_et_4[5])) & (~cwq_desr_et_4[5])) & (~mamu_desr_et_4[5]))
    take_m_4 <= ((((_take_m_4_184 & (~ma_desr_et_4[5])) & (~t_desr_et_4[5])) & (~s_desr_et_4[5])) | (((_take_m_4_185 & (~ma_desr_et_4[5])) & (~t_desr_et_4[5])) & (~s_desr_et_4[5])))
    _take_m_3_186 = ((((m_desr_et_3[5] & (~l2_desr_et_3[5])) & (~l_desr_et_3[5])) & (~cwq_desr_et_3[5])) & (~mamu_desr_et_3[5]))
    _take_m_3_187 = ((((m_desr_et_3[5] & l2_desr_et_3[1]) & (~l_desr_et_3[5])) & (~cwq_desr_et_3[5])) & (~mamu_desr_et_3[5]))
    take_m_3 <= ((((_take_m_3_186 & (~ma_desr_et_3[5])) & (~t_desr_et_3[5])) & (~s_desr_et_3[5])) | (((_take_m_3_187 & (~ma_desr_et_3[5])) & (~t_desr_et_3[5])) & (~s_desr_et_3[5])))
    _take_m_2_188 = ((((m_desr_et_2[5] & (~l2_desr_et_2[5])) & (~l_desr_et_2[5])) & (~cwq_desr_et_2[5])) & (~mamu_desr_et_2[5]))
    _take_m_2_189 = ((((m_desr_et_2[5] & l2_desr_et_2[1]) & (~l_desr_et_2[5])) & (~cwq_desr_et_2[5])) & (~mamu_desr_et_2[5]))
    take_m_2 <= ((((_take_m_2_188 & (~ma_desr_et_2[5])) & (~t_desr_et_2[5])) & (~s_desr_et_2[5])) | (((_take_m_2_189 & (~ma_desr_et_2[5])) & (~t_desr_et_2[5])) & (~s_desr_et_2[5])))
    _take_m_1_190 = ((((m_desr_et_1[5] & (~l2_desr_et_1[5])) & (~l_desr_et_1[5])) & (~cwq_desr_et_1[5])) & (~mamu_desr_et_1[5]))
    _take_m_1_191 = ((((m_desr_et_1[5] & l2_desr_et_1[1]) & (~l_desr_et_1[5])) & (~cwq_desr_et_1[5])) & (~mamu_desr_et_1[5]))
    take_m_1 <= ((((_take_m_1_190 & (~ma_desr_et_1[5])) & (~t_desr_et_1[5])) & (~s_desr_et_1[5])) | (((_take_m_1_191 & (~ma_desr_et_1[5])) & (~t_desr_et_1[5])) & (~s_desr_et_1[5])))
    _take_m_0_192 = ((((m_desr_et_0[5] & (~l2_desr_et_0[5])) & (~l_desr_et_0[5])) & (~cwq_desr_et_0[5])) & (~mamu_desr_et_0[5]))
    _take_m_0_193 = ((((m_desr_et_0[5] & l2_desr_et_0[1]) & (~l_desr_et_0[5])) & (~cwq_desr_et_0[5])) & (~mamu_desr_et_0[5]))
    take_m_0 <= ((((_take_m_0_192 & (~ma_desr_et_0[5])) & (~t_desr_et_0[5])) & (~s_desr_et_0[5])) | (((_take_m_0_193 & (~ma_desr_et_0[5])) & (~t_desr_et_0[5])) & (~s_desr_et_0[5])))
    _take_l_7_194 = ((((l_desr_et_7[5] & (~l2_desr_et_7[5])) & (~cwq_desr_et_7[5])) & (~mamu_desr_et_7[5])) & (~ma_desr_et_7[5]))
    _take_l_7_195 = ((((l_desr_et_7[5] & l2_desr_et_7[1]) & (~cwq_desr_et_7[5])) & (~mamu_desr_et_7[5])) & (~ma_desr_et_7[5]))
    _take_l_7_196 = (((_take_l_7_194 & (~t_desr_et_7[5])) & (~s_desr_et_7[5])) | ((_take_l_7_195 & (~t_desr_et_7[5])) & (~s_desr_et_7[5])))
    _take_l_7_197 = ((((l_desr_exc_7 & (~l2_desr_exc_7)) & (~s_desr_exc_7)) & (~d_desr_exc_7)) & (~pipe_desr_exc_7))
    take_l_7 <= (_take_l_7_196 | (_take_l_7_197 & no_desr_s_7))
    _take_l_6_198 = ((((l_desr_et_6[5] & (~l2_desr_et_6[5])) & (~cwq_desr_et_6[5])) & (~mamu_desr_et_6[5])) & (~ma_desr_et_6[5]))
    _take_l_6_199 = ((((l_desr_et_6[5] & l2_desr_et_6[1]) & (~cwq_desr_et_6[5])) & (~mamu_desr_et_6[5])) & (~ma_desr_et_6[5]))
    _take_l_6_200 = (((_take_l_6_198 & (~t_desr_et_6[5])) & (~s_desr_et_6[5])) | ((_take_l_6_199 & (~t_desr_et_6[5])) & (~s_desr_et_6[5])))
    _take_l_6_201 = ((((l_desr_exc_6 & (~l2_desr_exc_6)) & (~s_desr_exc_6)) & (~d_desr_exc_6)) & (~pipe_desr_exc_6))
    take_l_6 <= (_take_l_6_200 | (_take_l_6_201 & no_desr_s_6))
    _take_l_5_202 = ((((l_desr_et_5[5] & (~l2_desr_et_5[5])) & (~cwq_desr_et_5[5])) & (~mamu_desr_et_5[5])) & (~ma_desr_et_5[5]))
    _take_l_5_203 = ((((l_desr_et_5[5] & l2_desr_et_5[1]) & (~cwq_desr_et_5[5])) & (~mamu_desr_et_5[5])) & (~ma_desr_et_5[5]))
    _take_l_5_204 = (((_take_l_5_202 & (~t_desr_et_5[5])) & (~s_desr_et_5[5])) | ((_take_l_5_203 & (~t_desr_et_5[5])) & (~s_desr_et_5[5])))
    _take_l_5_205 = ((((l_desr_exc_5 & (~l2_desr_exc_5)) & (~s_desr_exc_5)) & (~d_desr_exc_5)) & (~pipe_desr_exc_5))
    take_l_5 <= (_take_l_5_204 | (_take_l_5_205 & no_desr_s_5))
    _take_l_4_206 = ((((l_desr_et_4[5] & (~l2_desr_et_4[5])) & (~cwq_desr_et_4[5])) & (~mamu_desr_et_4[5])) & (~ma_desr_et_4[5]))
    _take_l_4_207 = ((((l_desr_et_4[5] & l2_desr_et_4[1]) & (~cwq_desr_et_4[5])) & (~mamu_desr_et_4[5])) & (~ma_desr_et_4[5]))
    _take_l_4_208 = (((_take_l_4_206 & (~t_desr_et_4[5])) & (~s_desr_et_4[5])) | ((_take_l_4_207 & (~t_desr_et_4[5])) & (~s_desr_et_4[5])))
    _take_l_4_209 = ((((l_desr_exc_4 & (~l2_desr_exc_4)) & (~s_desr_exc_4)) & (~d_desr_exc_4)) & (~pipe_desr_exc_4))
    take_l_4 <= (_take_l_4_208 | (_take_l_4_209 & no_desr_s_4))
    _take_l_3_210 = ((((l_desr_et_3[5] & (~l2_desr_et_3[5])) & (~cwq_desr_et_3[5])) & (~mamu_desr_et_3[5])) & (~ma_desr_et_3[5]))
    _take_l_3_211 = ((((l_desr_et_3[5] & l2_desr_et_3[1]) & (~cwq_desr_et_3[5])) & (~mamu_desr_et_3[5])) & (~ma_desr_et_3[5]))
    _take_l_3_212 = (((_take_l_3_210 & (~t_desr_et_3[5])) & (~s_desr_et_3[5])) | ((_take_l_3_211 & (~t_desr_et_3[5])) & (~s_desr_et_3[5])))
    _take_l_3_213 = ((((l_desr_exc_3 & (~l2_desr_exc_3)) & (~s_desr_exc_3)) & (~d_desr_exc_3)) & (~pipe_desr_exc_3))
    take_l_3 <= (_take_l_3_212 | (_take_l_3_213 & no_desr_s_3))
    _take_l_2_214 = ((((l_desr_et_2[5] & (~l2_desr_et_2[5])) & (~cwq_desr_et_2[5])) & (~mamu_desr_et_2[5])) & (~ma_desr_et_2[5]))
    _take_l_2_215 = ((((l_desr_et_2[5] & l2_desr_et_2[1]) & (~cwq_desr_et_2[5])) & (~mamu_desr_et_2[5])) & (~ma_desr_et_2[5]))
    _take_l_2_216 = (((_take_l_2_214 & (~t_desr_et_2[5])) & (~s_desr_et_2[5])) | ((_take_l_2_215 & (~t_desr_et_2[5])) & (~s_desr_et_2[5])))
    _take_l_2_217 = ((((l_desr_exc_2 & (~l2_desr_exc_2)) & (~s_desr_exc_2)) & (~d_desr_exc_2)) & (~pipe_desr_exc_2))
    take_l_2 <= (_take_l_2_216 | (_take_l_2_217 & no_desr_s_2))
    _take_l_1_218 = ((((l_desr_et_1[5] & (~l2_desr_et_1[5])) & (~cwq_desr_et_1[5])) & (~mamu_desr_et_1[5])) & (~ma_desr_et_1[5]))
    _take_l_1_219 = ((((l_desr_et_1[5] & l2_desr_et_1[1]) & (~cwq_desr_et_1[5])) & (~mamu_desr_et_1[5])) & (~ma_desr_et_1[5]))
    _take_l_1_220 = (((_take_l_1_218 & (~t_desr_et_1[5])) & (~s_desr_et_1[5])) | ((_take_l_1_219 & (~t_desr_et_1[5])) & (~s_desr_et_1[5])))
    _take_l_1_221 = ((((l_desr_exc_1 & (~l2_desr_exc_1)) & (~s_desr_exc_1)) & (~d_desr_exc_1)) & (~pipe_desr_exc_1))
    take_l_1 <= (_take_l_1_220 | (_take_l_1_221 & no_desr_s_1))
    _take_l_0_222 = ((((l_desr_et_0[5] & (~l2_desr_et_0[5])) & (~cwq_desr_et_0[5])) & (~mamu_desr_et_0[5])) & (~ma_desr_et_0[5]))
    _take_l_0_223 = ((((l_desr_et_0[5] & l2_desr_et_0[1]) & (~cwq_desr_et_0[5])) & (~mamu_desr_et_0[5])) & (~ma_desr_et_0[5]))
    _take_l_0_224 = (((_take_l_0_222 & (~t_desr_et_0[5])) & (~s_desr_et_0[5])) | ((_take_l_0_223 & (~t_desr_et_0[5])) & (~s_desr_et_0[5])))
    _take_l_0_225 = ((((l_desr_exc_0 & (~l2_desr_exc_0)) & (~s_desr_exc_0)) & (~d_desr_exc_0)) & (~pipe_desr_exc_0))
    take_l_0 <= (_take_l_0_224 | (_take_l_0_225 & no_desr_s_0))
    take_d_7 <= ((d_desr_exc_7 & (~pipe_desr_exc_7)) & no_desr_s_7)
    take_d_6 <= ((d_desr_exc_6 & (~pipe_desr_exc_6)) & no_desr_s_6)
    take_d_5 <= ((d_desr_exc_5 & (~pipe_desr_exc_5)) & no_desr_s_5)
    take_d_4 <= ((d_desr_exc_4 & (~pipe_desr_exc_4)) & no_desr_s_4)
    take_d_3 <= ((d_desr_exc_3 & (~pipe_desr_exc_3)) & no_desr_s_3)
    take_d_2 <= ((d_desr_exc_2 & (~pipe_desr_exc_2)) & no_desr_s_2)
    take_d_1 <= ((d_desr_exc_1 & (~pipe_desr_exc_1)) & no_desr_s_1)
    take_d_0 <= ((d_desr_exc_0 & (~pipe_desr_exc_0)) & no_desr_s_0)
    _no_desr_s_7_226 = (((((pipe_desr_et_7[5] | m_desr_et_7[5]) | l_desr_et_7[5]) | l2_desr_et_7[5]) | s_desr_et_7[5]) | mamu_desr_et_7[5])
    no_desr_s_7 <= (~(((_no_desr_s_7_226 | ma_desr_et_7[5]) | cwq_desr_et_7[5]) | t_desr_et_7[5]))
    _no_desr_s_6_227 = (((((pipe_desr_et_6[5] | m_desr_et_6[5]) | l_desr_et_6[5]) | l2_desr_et_6[5]) | s_desr_et_6[5]) | mamu_desr_et_6[5])
    no_desr_s_6 <= (~(((_no_desr_s_6_227 | ma_desr_et_6[5]) | cwq_desr_et_6[5]) | t_desr_et_6[5]))
    _no_desr_s_5_228 = (((((pipe_desr_et_5[5] | m_desr_et_5[5]) | l_desr_et_5[5]) | l2_desr_et_5[5]) | s_desr_et_5[5]) | mamu_desr_et_5[5])
    no_desr_s_5 <= (~(((_no_desr_s_5_228 | ma_desr_et_5[5]) | cwq_desr_et_5[5]) | t_desr_et_5[5]))
    _no_desr_s_4_229 = (((((pipe_desr_et_4[5] | m_desr_et_4[5]) | l_desr_et_4[5]) | l2_desr_et_4[5]) | s_desr_et_4[5]) | mamu_desr_et_4[5])
    no_desr_s_4 <= (~(((_no_desr_s_4_229 | ma_desr_et_4[5]) | cwq_desr_et_4[5]) | t_desr_et_4[5]))
    _no_desr_s_3_230 = (((((pipe_desr_et_3[5] | m_desr_et_3[5]) | l_desr_et_3[5]) | l2_desr_et_3[5]) | s_desr_et_3[5]) | mamu_desr_et_3[5])
    no_desr_s_3 <= (~(((_no_desr_s_3_230 | ma_desr_et_3[5]) | cwq_desr_et_3[5]) | t_desr_et_3[5]))
    _no_desr_s_2_231 = (((((pipe_desr_et_2[5] | m_desr_et_2[5]) | l_desr_et_2[5]) | l2_desr_et_2[5]) | s_desr_et_2[5]) | mamu_desr_et_2[5])
    no_desr_s_2 <= (~(((_no_desr_s_2_231 | ma_desr_et_2[5]) | cwq_desr_et_2[5]) | t_desr_et_2[5]))
    _no_desr_s_1_232 = (((((pipe_desr_et_1[5] | m_desr_et_1[5]) | l_desr_et_1[5]) | l2_desr_et_1[5]) | s_desr_et_1[5]) | mamu_desr_et_1[5])
    no_desr_s_1 <= (~(((_no_desr_s_1_232 | ma_desr_et_1[5]) | cwq_desr_et_1[5]) | t_desr_et_1[5]))
    _no_desr_s_0_233 = (((((pipe_desr_et_0[5] | m_desr_et_0[5]) | l_desr_et_0[5]) | l2_desr_et_0[5]) | s_desr_et_0[5]) | mamu_desr_et_0[5])
    no_desr_s_0 <= (~(((_no_desr_s_0_233 | ma_desr_et_0[5]) | cwq_desr_et_0[5]) | t_desr_et_0[5]))
    _ras_desr_et_7_234 = (((pipe_desr_et_7 & take_pipe_7.replicate(6)) | (m_desr_et_7 & take_m_7.replicate(6))) | (l_desr_et_7 & take_l_7.replicate(6)))
    _ras_desr_et_7_235 = (_ras_desr_et_7_234 | (cat(lit(0, width: 1), lit(0, width: 1).replicate(1), d_desr_et_7) & take_d_7.replicate(6)))
    _ras_desr_et_7_236 = ((_ras_desr_et_7_235 | (l2_desr_et_7 & take_l2_7.replicate(6))) | (s_desr_et_7 & take_s_7.replicate(6)))
    _ras_desr_et_7_237 = ((_ras_desr_et_7_236 | (mamu_desr_et_7 & take_mamu_7.replicate(6))) | (ma_desr_et_7 & take_ma_7.replicate(6)))
    ras_desr_et_7 <= ((_ras_desr_et_7_237 | (cwq_desr_et_7 & take_cwq_7.replicate(6))) | (t_desr_et_7 & take_t_7.replicate(6)))
    _ras_desr_et_6_238 = (((pipe_desr_et_6 & take_pipe_6.replicate(6)) | (m_desr_et_6 & take_m_6.replicate(6))) | (l_desr_et_6 & take_l_6.replicate(6)))
    _ras_desr_et_6_239 = (_ras_desr_et_6_238 | (cat(lit(0, width: 1), lit(0, width: 1).replicate(1), d_desr_et_6) & take_d_6.replicate(6)))
    _ras_desr_et_6_240 = ((_ras_desr_et_6_239 | (l2_desr_et_6 & take_l2_6.replicate(6))) | (s_desr_et_6 & take_s_6.replicate(6)))
    _ras_desr_et_6_241 = ((_ras_desr_et_6_240 | (mamu_desr_et_6 & take_mamu_6.replicate(6))) | (ma_desr_et_6 & take_ma_6.replicate(6)))
    ras_desr_et_6 <= ((_ras_desr_et_6_241 | (cwq_desr_et_6 & take_cwq_6.replicate(6))) | (t_desr_et_6 & take_t_6.replicate(6)))
    _ras_desr_et_5_242 = (((pipe_desr_et_5 & take_pipe_5.replicate(6)) | (m_desr_et_5 & take_m_5.replicate(6))) | (l_desr_et_5 & take_l_5.replicate(6)))
    _ras_desr_et_5_243 = (_ras_desr_et_5_242 | (cat(lit(0, width: 1), lit(0, width: 1).replicate(1), d_desr_et_5) & take_d_5.replicate(6)))
    _ras_desr_et_5_244 = ((_ras_desr_et_5_243 | (l2_desr_et_5 & take_l2_5.replicate(6))) | (s_desr_et_5 & take_s_5.replicate(6)))
    _ras_desr_et_5_245 = ((_ras_desr_et_5_244 | (mamu_desr_et_5 & take_mamu_5.replicate(6))) | (ma_desr_et_5 & take_ma_5.replicate(6)))
    ras_desr_et_5 <= ((_ras_desr_et_5_245 | (cwq_desr_et_5 & take_cwq_5.replicate(6))) | (t_desr_et_5 & take_t_5.replicate(6)))
    _ras_desr_et_4_246 = (((pipe_desr_et_4 & take_pipe_4.replicate(6)) | (m_desr_et_4 & take_m_4.replicate(6))) | (l_desr_et_4 & take_l_4.replicate(6)))
    _ras_desr_et_4_247 = (_ras_desr_et_4_246 | (cat(lit(0, width: 1), lit(0, width: 1).replicate(1), d_desr_et_4) & take_d_4.replicate(6)))
    _ras_desr_et_4_248 = ((_ras_desr_et_4_247 | (l2_desr_et_4 & take_l2_4.replicate(6))) | (s_desr_et_4 & take_s_4.replicate(6)))
    _ras_desr_et_4_249 = ((_ras_desr_et_4_248 | (mamu_desr_et_4 & take_mamu_4.replicate(6))) | (ma_desr_et_4 & take_ma_4.replicate(6)))
    ras_desr_et_4 <= ((_ras_desr_et_4_249 | (cwq_desr_et_4 & take_cwq_4.replicate(6))) | (t_desr_et_4 & take_t_4.replicate(6)))
    _ras_desr_et_3_250 = (((pipe_desr_et_3 & take_pipe_3.replicate(6)) | (m_desr_et_3 & take_m_3.replicate(6))) | (l_desr_et_3 & take_l_3.replicate(6)))
    _ras_desr_et_3_251 = (_ras_desr_et_3_250 | (cat(lit(0, width: 1), lit(0, width: 1).replicate(1), d_desr_et_3) & take_d_3.replicate(6)))
    _ras_desr_et_3_252 = ((_ras_desr_et_3_251 | (l2_desr_et_3 & take_l2_3.replicate(6))) | (s_desr_et_3 & take_s_3.replicate(6)))
    _ras_desr_et_3_253 = ((_ras_desr_et_3_252 | (mamu_desr_et_3 & take_mamu_3.replicate(6))) | (ma_desr_et_3 & take_ma_3.replicate(6)))
    ras_desr_et_3 <= ((_ras_desr_et_3_253 | (cwq_desr_et_3 & take_cwq_3.replicate(6))) | (t_desr_et_3 & take_t_3.replicate(6)))
    _ras_desr_et_2_254 = (((pipe_desr_et_2 & take_pipe_2.replicate(6)) | (m_desr_et_2 & take_m_2.replicate(6))) | (l_desr_et_2 & take_l_2.replicate(6)))
    _ras_desr_et_2_255 = (_ras_desr_et_2_254 | (cat(lit(0, width: 1), lit(0, width: 1).replicate(1), d_desr_et_2) & take_d_2.replicate(6)))
    _ras_desr_et_2_256 = ((_ras_desr_et_2_255 | (l2_desr_et_2 & take_l2_2.replicate(6))) | (s_desr_et_2 & take_s_2.replicate(6)))
    _ras_desr_et_2_257 = ((_ras_desr_et_2_256 | (mamu_desr_et_2 & take_mamu_2.replicate(6))) | (ma_desr_et_2 & take_ma_2.replicate(6)))
    ras_desr_et_2 <= ((_ras_desr_et_2_257 | (cwq_desr_et_2 & take_cwq_2.replicate(6))) | (t_desr_et_2 & take_t_2.replicate(6)))
    _ras_desr_et_1_258 = (((pipe_desr_et_1 & take_pipe_1.replicate(6)) | (m_desr_et_1 & take_m_1.replicate(6))) | (l_desr_et_1 & take_l_1.replicate(6)))
    _ras_desr_et_1_259 = (_ras_desr_et_1_258 | (cat(lit(0, width: 1), lit(0, width: 1).replicate(1), d_desr_et_1) & take_d_1.replicate(6)))
    _ras_desr_et_1_260 = ((_ras_desr_et_1_259 | (l2_desr_et_1 & take_l2_1.replicate(6))) | (s_desr_et_1 & take_s_1.replicate(6)))
    _ras_desr_et_1_261 = ((_ras_desr_et_1_260 | (mamu_desr_et_1 & take_mamu_1.replicate(6))) | (ma_desr_et_1 & take_ma_1.replicate(6)))
    ras_desr_et_1 <= ((_ras_desr_et_1_261 | (cwq_desr_et_1 & take_cwq_1.replicate(6))) | (t_desr_et_1 & take_t_1.replicate(6)))
    _ras_desr_et_0_262 = (((pipe_desr_et_0 & take_pipe_0.replicate(6)) | (m_desr_et_0 & take_m_0.replicate(6))) | (l_desr_et_0 & take_l_0.replicate(6)))
    _ras_desr_et_0_263 = (_ras_desr_et_0_262 | (cat(lit(0, width: 1), lit(0, width: 1).replicate(1), d_desr_et_0) & take_d_0.replicate(6)))
    _ras_desr_et_0_264 = ((_ras_desr_et_0_263 | (l2_desr_et_0 & take_l2_0.replicate(6))) | (s_desr_et_0 & take_s_0.replicate(6)))
    _ras_desr_et_0_265 = ((_ras_desr_et_0_264 | (mamu_desr_et_0 & take_mamu_0.replicate(6))) | (ma_desr_et_0 & take_ma_0.replicate(6)))
    ras_desr_et_0 <= ((_ras_desr_et_0_265 | (cwq_desr_et_0 & take_cwq_0.replicate(6))) | (t_desr_et_0 & take_t_0.replicate(6)))
    write_desr <= cat(
      reduce_or(ras_desr_et_7[4..0]), reduce_or(ras_desr_et_6[4..0]), reduce_or(ras_desr_et_5[4..0]),
      reduce_or(ras_desr_et_4[4..0]), reduce_or(ras_desr_et_3[4..0]), reduce_or(ras_desr_et_2[4..0]),
      reduce_or(ras_desr_et_1[4..0]), reduce_or(ras_desr_et_0[4..0])
    )
    write_desr_s <= cat(
      ras_desr_et_7[5], ras_desr_et_6[5], ras_desr_et_5[5], ras_desr_et_4[5], ras_desr_et_3[5],
      ras_desr_et_2[5], ras_desr_et_1[5], ras_desr_et_0[5]
    )
    ras_write_desr_1st <= (((write_desr & (~dfd_desr_f)) | (write_desr_s & (~dfd_desr_s))) | (write_desr & rd_desr_dec))
    ras_write_desr_2nd <= (((write_desr & (~write_desr_s)) & dfd_desr_f) | (write_desr_s & dfd_desr_s))
    _ras_desr_me_7_266 = (cat(lit(0, width: 1).replicate(3), pipe_desr_exc_7) + cat(lit(0, width: 1).replicate(3), m_desr_exc_7)).resize(4)
    _ras_desr_me_7_267 = ((_ras_desr_me_7_266 + cat(lit(0, width: 1).replicate(3), l_desr_exc_7)).resize(4) + cat(lit(0, width: 1).replicate(3), d_desr_exc_7)).resize(4)
    _ras_desr_me_7_268 = ((_ras_desr_me_7_267 + cat(lit(0, width: 1).replicate(3), l2_desr_exc_7)).resize(4) + cat(lit(0, width: 1).replicate(3), s_desr_exc_7)).resize(4)
    _ras_desr_me_7_269 = ((_ras_desr_me_7_268 + cat(lit(0, width: 1).replicate(3), mamu_desr_exc_7)).resize(4) + cat(lit(0, width: 1).replicate(3), ma_desr_exc_7)).resize(4)
    _ras_desr_me_7_270 = ((_ras_desr_me_7_269 + cat(lit(0, width: 1).replicate(3), cwq_desr_exc_7)).resize(4) + cat(lit(0, width: 1).replicate(3), t_desr_exc_7)).resize(4)
    ras_desr_me_7 <= ((_ras_desr_me_7_270 > lit(1, width: 4)) | (dfd_desr_f[7] & (~rd_desr_dec[7])))
    _ras_desr_me_6_271 = (cat(lit(0, width: 1).replicate(3), pipe_desr_exc_6) + cat(lit(0, width: 1).replicate(3), m_desr_exc_6)).resize(4)
    _ras_desr_me_6_272 = ((_ras_desr_me_6_271 + cat(lit(0, width: 1).replicate(3), l_desr_exc_6)).resize(4) + cat(lit(0, width: 1).replicate(3), d_desr_exc_6)).resize(4)
    _ras_desr_me_6_273 = ((_ras_desr_me_6_272 + cat(lit(0, width: 1).replicate(3), l2_desr_exc_6)).resize(4) + cat(lit(0, width: 1).replicate(3), s_desr_exc_6)).resize(4)
    _ras_desr_me_6_274 = ((_ras_desr_me_6_273 + cat(lit(0, width: 1).replicate(3), mamu_desr_exc_6)).resize(4) + cat(lit(0, width: 1).replicate(3), ma_desr_exc_6)).resize(4)
    _ras_desr_me_6_275 = ((_ras_desr_me_6_274 + cat(lit(0, width: 1).replicate(3), cwq_desr_exc_6)).resize(4) + cat(lit(0, width: 1).replicate(3), t_desr_exc_6)).resize(4)
    ras_desr_me_6 <= ((_ras_desr_me_6_275 > lit(1, width: 4)) | (dfd_desr_f[6] & (~rd_desr_dec[6])))
    _ras_desr_me_5_276 = (cat(lit(0, width: 1).replicate(3), pipe_desr_exc_5) + cat(lit(0, width: 1).replicate(3), m_desr_exc_5)).resize(4)
    _ras_desr_me_5_277 = ((_ras_desr_me_5_276 + cat(lit(0, width: 1).replicate(3), l_desr_exc_5)).resize(4) + cat(lit(0, width: 1).replicate(3), d_desr_exc_5)).resize(4)
    _ras_desr_me_5_278 = ((_ras_desr_me_5_277 + cat(lit(0, width: 1).replicate(3), l2_desr_exc_5)).resize(4) + cat(lit(0, width: 1).replicate(3), s_desr_exc_5)).resize(4)
    _ras_desr_me_5_279 = ((_ras_desr_me_5_278 + cat(lit(0, width: 1).replicate(3), mamu_desr_exc_5)).resize(4) + cat(lit(0, width: 1).replicate(3), ma_desr_exc_5)).resize(4)
    _ras_desr_me_5_280 = ((_ras_desr_me_5_279 + cat(lit(0, width: 1).replicate(3), cwq_desr_exc_5)).resize(4) + cat(lit(0, width: 1).replicate(3), t_desr_exc_5)).resize(4)
    ras_desr_me_5 <= ((_ras_desr_me_5_280 > lit(1, width: 4)) | (dfd_desr_f[5] & (~rd_desr_dec[5])))
    _ras_desr_me_4_281 = (cat(lit(0, width: 1).replicate(3), pipe_desr_exc_4) + cat(lit(0, width: 1).replicate(3), m_desr_exc_4)).resize(4)
    _ras_desr_me_4_282 = ((_ras_desr_me_4_281 + cat(lit(0, width: 1).replicate(3), l_desr_exc_4)).resize(4) + cat(lit(0, width: 1).replicate(3), d_desr_exc_4)).resize(4)
    _ras_desr_me_4_283 = ((_ras_desr_me_4_282 + cat(lit(0, width: 1).replicate(3), l2_desr_exc_4)).resize(4) + cat(lit(0, width: 1).replicate(3), s_desr_exc_4)).resize(4)
    _ras_desr_me_4_284 = ((_ras_desr_me_4_283 + cat(lit(0, width: 1).replicate(3), mamu_desr_exc_4)).resize(4) + cat(lit(0, width: 1).replicate(3), ma_desr_exc_4)).resize(4)
    _ras_desr_me_4_285 = ((_ras_desr_me_4_284 + cat(lit(0, width: 1).replicate(3), cwq_desr_exc_4)).resize(4) + cat(lit(0, width: 1).replicate(3), t_desr_exc_4)).resize(4)
    ras_desr_me_4 <= ((_ras_desr_me_4_285 > lit(1, width: 4)) | (dfd_desr_f[4] & (~rd_desr_dec[4])))
    _ras_desr_me_3_286 = (cat(lit(0, width: 1).replicate(3), pipe_desr_exc_3) + cat(lit(0, width: 1).replicate(3), m_desr_exc_3)).resize(4)
    _ras_desr_me_3_287 = ((_ras_desr_me_3_286 + cat(lit(0, width: 1).replicate(3), l_desr_exc_3)).resize(4) + cat(lit(0, width: 1).replicate(3), d_desr_exc_3)).resize(4)
    _ras_desr_me_3_288 = ((_ras_desr_me_3_287 + cat(lit(0, width: 1).replicate(3), l2_desr_exc_3)).resize(4) + cat(lit(0, width: 1).replicate(3), s_desr_exc_3)).resize(4)
    _ras_desr_me_3_289 = ((_ras_desr_me_3_288 + cat(lit(0, width: 1).replicate(3), mamu_desr_exc_3)).resize(4) + cat(lit(0, width: 1).replicate(3), ma_desr_exc_3)).resize(4)
    _ras_desr_me_3_290 = ((_ras_desr_me_3_289 + cat(lit(0, width: 1).replicate(3), cwq_desr_exc_3)).resize(4) + cat(lit(0, width: 1).replicate(3), t_desr_exc_3)).resize(4)
    ras_desr_me_3 <= ((_ras_desr_me_3_290 > lit(1, width: 4)) | (dfd_desr_f[3] & (~rd_desr_dec[3])))
    _ras_desr_me_2_291 = (cat(lit(0, width: 1).replicate(3), pipe_desr_exc_2) + cat(lit(0, width: 1).replicate(3), m_desr_exc_2)).resize(4)
    _ras_desr_me_2_292 = ((_ras_desr_me_2_291 + cat(lit(0, width: 1).replicate(3), l_desr_exc_2)).resize(4) + cat(lit(0, width: 1).replicate(3), d_desr_exc_2)).resize(4)
    _ras_desr_me_2_293 = ((_ras_desr_me_2_292 + cat(lit(0, width: 1).replicate(3), l2_desr_exc_2)).resize(4) + cat(lit(0, width: 1).replicate(3), s_desr_exc_2)).resize(4)
    _ras_desr_me_2_294 = ((_ras_desr_me_2_293 + cat(lit(0, width: 1).replicate(3), mamu_desr_exc_2)).resize(4) + cat(lit(0, width: 1).replicate(3), ma_desr_exc_2)).resize(4)
    _ras_desr_me_2_295 = ((_ras_desr_me_2_294 + cat(lit(0, width: 1).replicate(3), cwq_desr_exc_2)).resize(4) + cat(lit(0, width: 1).replicate(3), t_desr_exc_2)).resize(4)
    ras_desr_me_2 <= ((_ras_desr_me_2_295 > lit(1, width: 4)) | (dfd_desr_f[2] & (~rd_desr_dec[2])))
    _ras_desr_me_1_296 = (cat(lit(0, width: 1).replicate(3), pipe_desr_exc_1) + cat(lit(0, width: 1).replicate(3), m_desr_exc_1)).resize(4)
    _ras_desr_me_1_297 = ((_ras_desr_me_1_296 + cat(lit(0, width: 1).replicate(3), l_desr_exc_1)).resize(4) + cat(lit(0, width: 1).replicate(3), d_desr_exc_1)).resize(4)
    _ras_desr_me_1_298 = ((_ras_desr_me_1_297 + cat(lit(0, width: 1).replicate(3), l2_desr_exc_1)).resize(4) + cat(lit(0, width: 1).replicate(3), s_desr_exc_1)).resize(4)
    _ras_desr_me_1_299 = ((_ras_desr_me_1_298 + cat(lit(0, width: 1).replicate(3), mamu_desr_exc_1)).resize(4) + cat(lit(0, width: 1).replicate(3), ma_desr_exc_1)).resize(4)
    _ras_desr_me_1_300 = ((_ras_desr_me_1_299 + cat(lit(0, width: 1).replicate(3), cwq_desr_exc_1)).resize(4) + cat(lit(0, width: 1).replicate(3), t_desr_exc_1)).resize(4)
    ras_desr_me_1 <= ((_ras_desr_me_1_300 > lit(1, width: 4)) | (dfd_desr_f[1] & (~rd_desr_dec[1])))
    _ras_desr_me_0_301 = (cat(lit(0, width: 1).replicate(3), pipe_desr_exc_0) + cat(lit(0, width: 1).replicate(3), m_desr_exc_0)).resize(4)
    _ras_desr_me_0_302 = ((_ras_desr_me_0_301 + cat(lit(0, width: 1).replicate(3), l_desr_exc_0)).resize(4) + cat(lit(0, width: 1).replicate(3), d_desr_exc_0)).resize(4)
    _ras_desr_me_0_303 = ((_ras_desr_me_0_302 + cat(lit(0, width: 1).replicate(3), l2_desr_exc_0)).resize(4) + cat(lit(0, width: 1).replicate(3), s_desr_exc_0)).resize(4)
    _ras_desr_me_0_304 = ((_ras_desr_me_0_303 + cat(lit(0, width: 1).replicate(3), mamu_desr_exc_0)).resize(4) + cat(lit(0, width: 1).replicate(3), ma_desr_exc_0)).resize(4)
    _ras_desr_me_0_305 = ((_ras_desr_me_0_304 + cat(lit(0, width: 1).replicate(3), cwq_desr_exc_0)).resize(4) + cat(lit(0, width: 1).replicate(3), t_desr_exc_0)).resize(4)
    ras_desr_me_0 <= ((_ras_desr_me_0_305 > lit(1, width: 4)) | (dfd_desr_f[0] & (~rd_desr_dec[0])))
    _ras_desr_ea_7_306 = ((cat(lit(0, width: 1).replicate(2), pipe_desr_ea_7) & take_pipe_7.replicate(11)) | (cat(lit(0, width: 1).replicate(2), d_desr_ea_7) & take_d_7.replicate(11)))
    _ras_desr_ea_7_307 = (_ras_desr_ea_7_306 | (cat(lit(0, width: 1).replicate(8), s_desr_ea_7) & take_s_7.replicate(11)))
    ras_desr_ea_7 <= ((_ras_desr_ea_7_307 | (mamu_desr_ea_7 & take_mamu_7.replicate(11))) | (cat(lit(0, width: 1).replicate(1), t_desr_ea_7) & take_t_7.replicate(11)))
    _ras_desr_ea_6_308 = ((cat(lit(0, width: 1).replicate(2), pipe_desr_ea_6) & take_pipe_6.replicate(11)) | (cat(lit(0, width: 1).replicate(2), d_desr_ea_6) & take_d_6.replicate(11)))
    _ras_desr_ea_6_309 = (_ras_desr_ea_6_308 | (cat(lit(0, width: 1).replicate(8), s_desr_ea_6) & take_s_6.replicate(11)))
    ras_desr_ea_6 <= ((_ras_desr_ea_6_309 | (mamu_desr_ea_6 & take_mamu_6.replicate(11))) | (cat(lit(0, width: 1).replicate(1), t_desr_ea_6) & take_t_6.replicate(11)))
    _ras_desr_ea_5_310 = ((cat(lit(0, width: 1).replicate(2), pipe_desr_ea_5) & take_pipe_5.replicate(11)) | (cat(lit(0, width: 1).replicate(2), d_desr_ea_5) & take_d_5.replicate(11)))
    _ras_desr_ea_5_311 = (_ras_desr_ea_5_310 | (cat(lit(0, width: 1).replicate(8), s_desr_ea_5) & take_s_5.replicate(11)))
    ras_desr_ea_5 <= ((_ras_desr_ea_5_311 | (mamu_desr_ea_5 & take_mamu_5.replicate(11))) | (cat(lit(0, width: 1).replicate(1), t_desr_ea_5) & take_t_5.replicate(11)))
    _ras_desr_ea_4_312 = ((cat(lit(0, width: 1).replicate(2), pipe_desr_ea_4) & take_pipe_4.replicate(11)) | (cat(lit(0, width: 1).replicate(2), d_desr_ea_4) & take_d_4.replicate(11)))
    _ras_desr_ea_4_313 = (_ras_desr_ea_4_312 | (cat(lit(0, width: 1).replicate(8), s_desr_ea_4) & take_s_4.replicate(11)))
    ras_desr_ea_4 <= ((_ras_desr_ea_4_313 | (mamu_desr_ea_4 & take_mamu_4.replicate(11))) | (cat(lit(0, width: 1).replicate(1), t_desr_ea_4) & take_t_4.replicate(11)))
    _ras_desr_ea_3_314 = ((cat(lit(0, width: 1).replicate(2), pipe_desr_ea_3) & take_pipe_3.replicate(11)) | (cat(lit(0, width: 1).replicate(2), d_desr_ea_3) & take_d_3.replicate(11)))
    _ras_desr_ea_3_315 = (_ras_desr_ea_3_314 | (cat(lit(0, width: 1).replicate(8), s_desr_ea_3) & take_s_3.replicate(11)))
    ras_desr_ea_3 <= ((_ras_desr_ea_3_315 | (mamu_desr_ea_3 & take_mamu_3.replicate(11))) | (cat(lit(0, width: 1).replicate(1), t_desr_ea_3) & take_t_3.replicate(11)))
    _ras_desr_ea_2_316 = ((cat(lit(0, width: 1).replicate(2), pipe_desr_ea_2) & take_pipe_2.replicate(11)) | (cat(lit(0, width: 1).replicate(2), d_desr_ea_2) & take_d_2.replicate(11)))
    _ras_desr_ea_2_317 = (_ras_desr_ea_2_316 | (cat(lit(0, width: 1).replicate(8), s_desr_ea_2) & take_s_2.replicate(11)))
    ras_desr_ea_2 <= ((_ras_desr_ea_2_317 | (mamu_desr_ea_2 & take_mamu_2.replicate(11))) | (cat(lit(0, width: 1).replicate(1), t_desr_ea_2) & take_t_2.replicate(11)))
    _ras_desr_ea_1_318 = ((cat(lit(0, width: 1).replicate(2), pipe_desr_ea_1) & take_pipe_1.replicate(11)) | (cat(lit(0, width: 1).replicate(2), d_desr_ea_1) & take_d_1.replicate(11)))
    _ras_desr_ea_1_319 = (_ras_desr_ea_1_318 | (cat(lit(0, width: 1).replicate(8), s_desr_ea_1) & take_s_1.replicate(11)))
    ras_desr_ea_1 <= ((_ras_desr_ea_1_319 | (mamu_desr_ea_1 & take_mamu_1.replicate(11))) | (cat(lit(0, width: 1).replicate(1), t_desr_ea_1) & take_t_1.replicate(11)))
    _ras_desr_ea_0_320 = ((cat(lit(0, width: 1).replicate(2), pipe_desr_ea_0) & take_pipe_0.replicate(11)) | (cat(lit(0, width: 1).replicate(2), d_desr_ea_0) & take_d_0.replicate(11)))
    _ras_desr_ea_0_321 = (_ras_desr_ea_0_320 | (cat(lit(0, width: 1).replicate(8), s_desr_ea_0) & take_s_0.replicate(11)))
    ras_desr_ea_0 <= ((_ras_desr_ea_0_321 | (mamu_desr_ea_0 & take_mamu_0.replicate(11))) | (cat(lit(0, width: 1).replicate(1), t_desr_ea_0) & take_t_0.replicate(11)))
    _f_dec_tid_322 = cat(
      ((s_tid[2] & s_tid[1]) & s_tid[0]), ((s_tid[2] & s_tid[1]) & (~s_tid[0])),
      ((s_tid[2] & (~s_tid[1])) & s_tid[0]), ((s_tid[2] & (~s_tid[1])) & (~s_tid[0])),
      (((~s_tid[2]) & s_tid[1]) & s_tid[0]), (((~s_tid[2]) & s_tid[1]) & (~s_tid[0])),
      (((~s_tid[2]) & (~s_tid[1])) & s_tid[0]), (((~s_tid[2]) & (~s_tid[1])) & (~s_tid[0]))
    )
    f_dec_tid <= (_f_dec_tid_322 & (sbdiou | sbapp).replicate(8))
    ras_fesr_et_7 <= (cat(sbapp, sbdiou) & f_dec_tid[7].replicate(2))
    ras_fesr_et_6 <= (cat(sbapp, sbdiou) & f_dec_tid[6].replicate(2))
    ras_fesr_et_5 <= (cat(sbapp, sbdiou) & f_dec_tid[5].replicate(2))
    ras_fesr_et_4 <= (cat(sbapp, sbdiou) & f_dec_tid[4].replicate(2))
    ras_fesr_et_3 <= (cat(sbapp, sbdiou) & f_dec_tid[3].replicate(2))
    ras_fesr_et_2 <= (cat(sbapp, sbdiou) & f_dec_tid[2].replicate(2))
    ras_fesr_et_1 <= (cat(sbapp, sbdiou) & f_dec_tid[1].replicate(2))
    ras_fesr_et_0 <= (cat(sbapp, sbdiou) & f_dec_tid[0].replicate(2))
    write_fesr <= f_dec_tid
    ras_fesr_en <= ((write_fesr | ras_rd_fesr) | update_priv)
    ras_write_fesr <= (write_fesr & ((~dfd_fesr_f) | ras_rd_fesr))
    ras_fesr_ea_7 <= (cat(fesr_priv, s_dsfar) & f_dec_tid[7].replicate(5))
    ras_fesr_ea_6 <= (cat(fesr_priv, s_dsfar) & f_dec_tid[6].replicate(5))
    ras_fesr_ea_5 <= (cat(fesr_priv, s_dsfar) & f_dec_tid[5].replicate(5))
    ras_fesr_ea_4 <= (cat(fesr_priv, s_dsfar) & f_dec_tid[4].replicate(5))
    ras_fesr_ea_3 <= (cat(fesr_priv, s_dsfar) & f_dec_tid[3].replicate(5))
    ras_fesr_ea_2 <= (cat(fesr_priv, s_dsfar) & f_dec_tid[2].replicate(5))
    ras_fesr_ea_1 <= (cat(fesr_priv, s_dsfar) & f_dec_tid[1].replicate(5))
    ras_fesr_ea_0 <= (cat(fesr_priv, s_dsfar) & f_dec_tid[0].replicate(5))
    error_event_1_in <= (write_desr | write_fesr)
    error_event_0_in <= ((precise_i_error | precise_d_error) | write_fesr)
    ras_precise_error <= ((~error_event_1) & error_event_0)
    ras_disrupting_error <= (error_event_1 & (~error_event_0))
    ras_deferred_error <= (error_event_1 & error_event_0)
    twocycle_inst_b_lat_scanin <= scan_in
    inst_valid_b_lat_scanin <= twocycle_inst_b_lat_scanout
    w_en_lat_scanin <= inst_valid_b_lat_scanout
    w1_en_lat_scanin <= w_en_lat_scanout
    inst_valid_w_lat_scanin <= w1_en_lat_scanout
    block_store_w_lat_scanin <= inst_valid_w_lat_scanout
    tid1_b_lat_scanin <= block_store_w_lat_scanout
    tid0_b_lat_scanin <= tid1_b_lat_scanout
    tid1_w_lat_scanin <= tid0_b_lat_scanout
    tid0_w_lat_scanin <= tid1_w_lat_scanout
    fgu_inst_b_lat_scanin <= tid0_w_lat_scanout
    fgu_inst_w_lat_scanin <= fgu_inst_b_lat_scanout
    lsu_inst_b_lat_scanin <= fgu_inst_w_lat_scanout
    i_isfsr1_b_lat_scanin <= lsu_inst_b_lat_scanout
    i_isfsr0_b_lat_scanin <= i_isfsr1_b_lat_scanout
    i_desr1_b_lat_scanin <= i_isfsr0_b_lat_scanout
    i_desr0_b_lat_scanin <= i_desr1_b_lat_scanout
    irf0_ecc_addr_b_lat_scanin <= i_desr0_b_lat_scanout
    irf1_ecc_addr_b_lat_scanin <= irf0_ecc_addr_b_lat_scanout
    irf0_ecc_check_b_lat_scanin <= irf1_ecc_addr_b_lat_scanout
    irf1_ecc_check_b_lat_scanin <= irf0_ecc_check_b_lat_scanout
    i_isfsr1_w_lat_scanin <= irf1_ecc_check_b_lat_scanout
    i_isfsr0_w_lat_scanin <= i_isfsr1_w_lat_scanout
    i_desr1_w_lat_scanin <= i_isfsr0_w_lat_scanout
    i_desr0_w_lat_scanin <= i_desr1_w_lat_scanout
    irfu_w_lat_scanin <= i_desr0_w_lat_scanout
    irfc_w_lat_scanin <= irfu_w_lat_scanout
    seen_bsee_lat_scanin <= irfc_w_lat_scanout
    dttp_w_lat_scanin <= seen_bsee_lat_scanout
    dtmh_w_lat_scanin <= dttp_w_lat_scanout
    dtdp_w_lat_scanin <= dtmh_w_lat_scanout
    irf0_ecc_addr_w_lat_scanin <= dtdp_w_lat_scanout
    irf1_ecc_addr_w_lat_scanin <= irf0_ecc_addr_w_lat_scanout
    irf0_ecc_check_w_lat_scanin <= irf1_ecc_addr_w_lat_scanout
    irf1_ecc_check_w_lat_scanin <= irf0_ecc_check_w_lat_scanout
    frf_ecc_addr_w_lat_scanin <= irf1_ecc_check_w_lat_scanout
    frf_ecc_check_w_lat_scanin <= frf_ecc_addr_w_lat_scanout
    ecc_w1_lat_scanin <= frf_ecc_check_w_lat_scanout
    tid1_w1_lat_scanin <= ecc_w1_lat_scanout
    tid0_w1_lat_scanin <= tid1_w1_lat_scanout
    pipe_dsfsr1_lat_scanin <= tid0_w1_lat_scanout
    pipe_dsfsr0_lat_scanin <= pipe_dsfsr1_lat_scanout
    pipe_dsfar1_lat_scanin <= pipe_dsfsr0_lat_scanout
    pipe_dsfar0_lat_scanin <= pipe_dsfar1_lat_scanout
    load_dsfar_lat_scanin <= pipe_dsfar0_lat_scanout
    i_desr1_w1_lat_scanin <= load_dsfar_lat_scanout
    i_desr0_w1_lat_scanin <= i_desr1_w1_lat_scanout
    excp_way_lat_scanin <= i_desr0_w1_lat_scanout
    ic_way7_lat_scanin <= excp_way_lat_scanout
    ic_way6_lat_scanin <= ic_way7_lat_scanout
    ic_way5_lat_scanin <= ic_way6_lat_scanout
    ic_way4_lat_scanin <= ic_way5_lat_scanout
    ic_way3_lat_scanin <= ic_way4_lat_scanout
    ic_way2_lat_scanin <= ic_way3_lat_scanout
    ic_way1_lat_scanin <= ic_way2_lat_scanout
    ic_way0_lat_scanin <= ic_way1_lat_scanout
    pc_1_w1_lat_scanin <= ic_way0_lat_scanout
    pc_0_w1_lat_scanin <= pc_1_w1_lat_scanout
    it2lc_lat_scanin <= pc_0_w1_lat_scanout
    dt2lc_lat_scanin <= it2lc_lat_scanout
    tca_error_lat_scanin <= dt2lc_lat_scanout
    l_dsfar_lat_scanin <= tca_error_lat_scanout
    l_tid_lat_scanin <= l_dsfar_lat_scanout
    dcl2c_lat_scanin <= l_tid_lat_scanout
    dcl2u_lat_scanin <= dcl2c_lat_scanout
    dcl2nd_lat_scanin <= dcl2u_lat_scanout
    dcsoc_lat_scanin <= dcl2nd_lat_scanout
    s_dsfar_lat_scanin <= dcsoc_lat_scanout
    s_tid_lat_scanin <= s_dsfar_lat_scanout
    stb_flush_lat_scanin <= s_tid_lat_scanout
    sbdlc_lat_scanin <= stb_flush_lat_scanout
    sbdlu_lat_scanin <= sbdlc_lat_scanout
    asi_rd_ctl_lat_scanin <= sbdlu_lat_scanout
    dcvp_lat_scanin <= asi_rd_ctl_lat_scanout
    dctp_lat_scanin <= dcvp_lat_scanout
    dctm_lat_scanin <= dctp_lat_scanout
    dcdp_lat_scanin <= dctm_lat_scanout
    cxi_lat_scanin <= dcdp_lat_scanout
    sbdpc_lat_scanin <= cxi_lat_scanout
    sbdpu_lat_scanin <= sbdpc_lat_scanout
    mamu_err_lat_scanin <= sbdpu_lat_scanout
    ma_tid_lat_scanin <= mamu_err_lat_scanout
    cwq_tid_lat_scanin <= ma_tid_lat_scanout
    spu_error_lat_scanin <= cwq_tid_lat_scanout
    sbdiou_lat_scanin <= spu_error_lat_scanout
    sbapp_lat_scanin <= sbdiou_lat_scanout
    event_1_lat_scanin <= sbapp_lat_scanout
    event_0_lat_scanin <= event_1_lat_scanout
    spares_scanin <= event_0_lat_scanout
    spare0_lat_scanin <= spares_scanout
    spare1_lat_scanin <= spare0_lat_scanout
    spare2_lat_scanin <= spare1_lat_scanout
    spare3_lat_scanin <= spare2_lat_scanout
    spare4_lat_scanin <= spare3_lat_scanout
    spare5_lat_scanin <= spare4_lat_scanout
    spare6_lat_scanin <= spare5_lat_scanout
    spare7_lat_scanin <= spare6_lat_scanout
    spare8_lat_scanin <= spare7_lat_scanout
    spare9_lat_scanin <= spare8_lat_scanout
    spare10_lat_scanin <= spare9_lat_scanout
    spare11_lat_scanin <= spare10_lat_scanout
    spare12_lat_scanin <= spare11_lat_scanout
    spare13_lat_scanin <= spare12_lat_scanout
    spare14_lat_scanin <= spare13_lat_scanout
    spare15_lat_scanin <= spare14_lat_scanout
    scan_out <= spare15_lat_scanout
    isfsr_7_lat_wmr_scanin <= wmr_scan_in
    isfsr_6_lat_wmr_scanin <= isfsr_7_lat_wmr_scanout
    isfsr_5_lat_wmr_scanin <= isfsr_6_lat_wmr_scanout
    isfsr_4_lat_wmr_scanin <= isfsr_5_lat_wmr_scanout
    isfsr_3_lat_wmr_scanin <= isfsr_4_lat_wmr_scanout
    isfsr_2_lat_wmr_scanin <= isfsr_3_lat_wmr_scanout
    isfsr_1_lat_wmr_scanin <= isfsr_2_lat_wmr_scanout
    isfsr_0_lat_wmr_scanin <= isfsr_1_lat_wmr_scanout
    dsfsr_7_lat_wmr_scanin <= isfsr_0_lat_wmr_scanout
    dsfsr_6_lat_wmr_scanin <= dsfsr_7_lat_wmr_scanout
    dsfsr_5_lat_wmr_scanin <= dsfsr_6_lat_wmr_scanout
    dsfsr_4_lat_wmr_scanin <= dsfsr_5_lat_wmr_scanout
    dsfsr_3_lat_wmr_scanin <= dsfsr_4_lat_wmr_scanout
    dsfsr_2_lat_wmr_scanin <= dsfsr_3_lat_wmr_scanout
    dsfsr_1_lat_wmr_scanin <= dsfsr_2_lat_wmr_scanout
    dsfsr_0_lat_wmr_scanin <= dsfsr_1_lat_wmr_scanout
    wmr_scan_out <= dsfsr_0_lat_wmr_scanout
    free_clken_l1en <= lit(1, width: 1)
    ptwocycle_inst_b <= twocycle_inst_b_lat_dout
    inst_valid_b <= inst_valid_b_lat_dout
    pre_inst_valid_w <= inst_valid_w_lat_dout
    pblock_store_w <= block_store_w_lat_dout
    tid1_b <= tid1_b_lat_dout
    tid0_b <= tid0_b_lat_dout
    tid1_w <= tid1_w_lat_dout
    tid0_w <= tid0_w_lat_dout
    fgu_inst_b <= fgu_inst_b_lat_dout
    pfgu_inst_w <= fgu_inst_w_lat_dout
    lsu_inst_b <= lsu_inst_b_lat_dout
    i_isfsr1_b <= i_isfsr1_b_lat_dout
    i_isfsr0_b <= i_isfsr0_b_lat_dout
    i_desr1_b <= i_desr1_b_lat_dout
    i_desr0_b <= i_desr0_b_lat_dout
    irf0_ecc_addr_b <= irf0_ecc_addr_b_lat_dout
    irf1_ecc_addr_b <= irf1_ecc_addr_b_lat_dout
    irf0_ecc_check_b <= irf0_ecc_check_b_lat_dout
    irf1_ecc_check_b <= irf1_ecc_check_b_lat_dout
    i_isfsr1_w <= i_isfsr1_w_lat_dout
    i_isfsr0_w <= i_isfsr0_w_lat_dout
    i_desr1_w <= i_desr1_w_lat_dout
    i_desr0_w <= i_desr0_w_lat_dout
    pirfu_w <= irfu_w_lat_dout
    pirfc_w <= irfc_w_lat_dout
    pdttp_w <= dttp_w_lat_dout
    pdtmh_w <= dtmh_w_lat_dout
    pdtdp_w <= dtdp_w_lat_dout
    irf0_ecc_addr_w <= irf0_ecc_addr_w_lat_dout
    irf1_ecc_addr_w <= irf1_ecc_addr_w_lat_dout
    irf0_ecc_check_w <= irf0_ecc_check_w_lat_dout
    irf1_ecc_check_w <= irf1_ecc_check_w_lat_dout
    frf_ecc_addr_w <= frf_ecc_addr_w_lat_dout
    frf_ecc_check_w <= frf_ecc_check_w_lat_dout
    ecc_w1 <= ecc_w1_lat_dout
    tid1_w1 <= tid1_w1_lat_dout
    tid0_w1 <= tid0_w1_lat_dout
    pipe_dsfsr1 <= pipe_dsfsr1_lat_dout
    pipe_dsfsr0 <= pipe_dsfsr0_lat_dout
    pipe_dsfar1 <= pipe_dsfar1_lat_dout
    pipe_dsfar0 <= pipe_dsfar0_lat_dout
    load_dsfar <= load_dsfar_lat_dout
    i_desr1_w1 <= i_desr1_w1_lat_dout
    i_desr0_w1 <= i_desr0_w1_lat_dout
    excp_way_lat_din <= cat(ftu_excp_tid_d, ftu_excp_way_d, ftu_excp_way_valid_d)
    excp_way_valid <= excp_way_lat_dout[0]
    excp_way <= excp_way_lat_dout[3..1]
    excp_tid <= excp_way_lat_dout[6..4]
    ic_way7 <= ic_way7_lat_dout
    ic_way6 <= ic_way6_lat_dout
    ic_way5 <= ic_way5_lat_dout
    ic_way4 <= ic_way4_lat_dout
    ic_way3 <= ic_way3_lat_dout
    ic_way2 <= ic_way2_lat_dout
    ic_way1 <= ic_way1_lat_dout
    ic_way0 <= ic_way0_lat_dout
    pc_1_w1 <= pc_1_w1_lat_dout
    pc_0_w1 <= pc_0_w1_lat_dout
    m_i_l2cerr <= it2lc_lat_dout
    m_d_l2cerr <= dt2lc_lat_dout
    tca_error_lat_din <= cat(cel_tccp, cel_tcup, tlu_tca_tid)
    tca_tid <= tca_error_lat_dout[2..0]
    tcup <= tca_error_lat_dout[3]
    tccp <= tca_error_lat_dout[4]
    l_dsfar <= l_dsfar_lat_dout
    l_tid <= l_tid_lat_dout
    s_dsfar_lat_din <= cat(lsu_stberr_priv_g, lsu_stberr_index_g)
    s_dsfar <= s_dsfar_lat_dout[2..0]
    fesr_priv <= s_dsfar_lat_dout[4..3]
    s_tid <= s_tid_lat_dout
    isfsr_7 <= isfsr_7_lat_dout
    isfsr_6 <= isfsr_6_lat_dout
    isfsr_5 <= isfsr_5_lat_dout
    isfsr_4 <= isfsr_4_lat_dout
    isfsr_3 <= isfsr_3_lat_dout
    isfsr_2 <= isfsr_2_lat_dout
    isfsr_1 <= isfsr_1_lat_dout
    isfsr_0 <= isfsr_0_lat_dout
    dsfsr_7 <= dsfsr_7_lat_dout
    dsfsr_6 <= dsfsr_6_lat_dout
    dsfsr_5 <= dsfsr_5_lat_dout
    dsfsr_4 <= dsfsr_4_lat_dout
    dsfsr_3 <= dsfsr_3_lat_dout
    dsfsr_2 <= dsfsr_2_lat_dout
    dsfsr_1 <= dsfsr_1_lat_dout
    dsfsr_0 <= dsfsr_0_lat_dout
    asi_rd_ctl_lat_din <= cat(asi_rd_isfsr, asi_rd_dsfsr, asi_rd_dsfar, asi_rd_desr, asi_rd_fesr, asi_rd_tid)
    rd_tid <= asi_rd_ctl_lat_dout[2..0]
    rd_fesr <= asi_rd_ctl_lat_dout[3]
    rd_desr <= asi_rd_ctl_lat_dout[4]
    rd_dsfar <= asi_rd_ctl_lat_dout[5]
    rd_dsfsr <= asi_rd_ctl_lat_dout[6]
    rd_isfsr <= asi_rd_ctl_lat_dout[7]
    cxi_lat_din <= cat(cxi_l2_err, cxi_soc_err, cxi_l2_soc_err_type, cxi_l2_soc_tid, cxi_l2_soc_sre)
    c_l2_soc_sre <= cxi_lat_dout[0]
    c_l2_soc_tid <= cxi_lat_dout[3..1]
    c_l2_soc_err_type <= cxi_lat_dout[5..4]
    soc_err <= cxi_lat_dout[6]
    l2_err <= cxi_lat_dout[7]
    mamu_err_lat_din <= cat(spu_tlu_mamu_err_req_v, spu_tlu_mamu_err_req)
    mamu_err <= mamu_err_lat_dout[10..0]
    mamu_err_v <= mamu_err_lat_dout[11]
    ma_tid <= ma_tid_lat_dout
    cwq_tid <= cwq_tid_lat_dout
    spu_error <= spu_error_lat_dout
    error_event_1 <= event_1_lat_dout
    error_event_0 <= event_0_lat_dout
    spare0_lat_din <= lit(0, width: 1)
    spare1_lat_din <= lit(0, width: 1)
    spare2_lat_din <= lit(0, width: 1)
    spare3_lat_din <= lit(0, width: 1)
    spare4_lat_din <= lit(0, width: 1)
    spare5_lat_din <= lit(0, width: 1)
    spare6_lat_din <= lit(0, width: 1)
    spare7_lat_din <= lit(0, width: 1)
    spare8_lat_din <= lit(0, width: 1)
    spare9_lat_din <= lit(0, width: 1)
    spare10_lat_din <= lit(0, width: 1)
    spare11_lat_din <= lit(0, width: 1)
    spare12_lat_din <= lit(0, width: 1)
    spare13_lat_din <= lit(0, width: 1)
    spare14_lat_din <= lit(0, width: 1)
    spare15_lat_din <= lit(0, width: 1)
    _ras_desr_en_0_0_323 = (((((pipe_desr_exc_0 | m_desr_exc_0) | l_desr_exc_0) | d_desr_exc_0) | l2_desr_exc_0) | s_desr_exc_0)
    ras_desr_en_0_0 <= (((((_ras_desr_en_0_0_323 | mamu_desr_exc_0) | ma_desr_exc_0) | cwq_desr_exc_0) | t_desr_exc_0) | rd_desr_dec[0])
    _ras_desr_en_1_1_324 = (((((pipe_desr_exc_1 | m_desr_exc_1) | l_desr_exc_1) | d_desr_exc_1) | l2_desr_exc_1) | s_desr_exc_1)
    ras_desr_en_1_1 <= (((((_ras_desr_en_1_1_324 | mamu_desr_exc_1) | ma_desr_exc_1) | cwq_desr_exc_1) | t_desr_exc_1) | rd_desr_dec[1])
    _ras_desr_en_2_2_325 = (((((pipe_desr_exc_2 | m_desr_exc_2) | l_desr_exc_2) | d_desr_exc_2) | l2_desr_exc_2) | s_desr_exc_2)
    ras_desr_en_2_2 <= (((((_ras_desr_en_2_2_325 | mamu_desr_exc_2) | ma_desr_exc_2) | cwq_desr_exc_2) | t_desr_exc_2) | rd_desr_dec[2])
    _ras_desr_en_3_3_326 = (((((pipe_desr_exc_3 | m_desr_exc_3) | l_desr_exc_3) | d_desr_exc_3) | l2_desr_exc_3) | s_desr_exc_3)
    ras_desr_en_3_3 <= (((((_ras_desr_en_3_3_326 | mamu_desr_exc_3) | ma_desr_exc_3) | cwq_desr_exc_3) | t_desr_exc_3) | rd_desr_dec[3])
    _ras_desr_en_4_4_327 = (((((pipe_desr_exc_4 | m_desr_exc_4) | l_desr_exc_4) | d_desr_exc_4) | l2_desr_exc_4) | s_desr_exc_4)
    ras_desr_en_4_4 <= (((((_ras_desr_en_4_4_327 | mamu_desr_exc_4) | ma_desr_exc_4) | cwq_desr_exc_4) | t_desr_exc_4) | rd_desr_dec[4])
    _ras_desr_en_5_5_328 = (((((pipe_desr_exc_5 | m_desr_exc_5) | l_desr_exc_5) | d_desr_exc_5) | l2_desr_exc_5) | s_desr_exc_5)
    ras_desr_en_5_5 <= (((((_ras_desr_en_5_5_328 | mamu_desr_exc_5) | ma_desr_exc_5) | cwq_desr_exc_5) | t_desr_exc_5) | rd_desr_dec[5])
    _ras_desr_en_6_6_329 = (((((pipe_desr_exc_6 | m_desr_exc_6) | l_desr_exc_6) | d_desr_exc_6) | l2_desr_exc_6) | s_desr_exc_6)
    ras_desr_en_6_6 <= (((((_ras_desr_en_6_6_329 | mamu_desr_exc_6) | ma_desr_exc_6) | cwq_desr_exc_6) | t_desr_exc_6) | rd_desr_dec[6])
    _ras_desr_en_7_7_330 = (((((pipe_desr_exc_7 | m_desr_exc_7) | l_desr_exc_7) | d_desr_exc_7) | l2_desr_exc_7) | s_desr_exc_7)
    ras_desr_en_7_7 <= (((((_ras_desr_en_7_7_330 | mamu_desr_exc_7) | ma_desr_exc_7) | cwq_desr_exc_7) | t_desr_exc_7) | rd_desr_dec[7])
    ras_desr_en <= cat(
      ras_desr_en_7_7, ras_desr_en_6_6, ras_desr_en_5_5, ras_desr_en_4_4, ras_desr_en_3_3,
      ras_desr_en_2_2, ras_desr_en_1_1, ras_desr_en_0_0
    )
  end
end
