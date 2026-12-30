# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: tlu_mmu_ctl.v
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

# design/sys/iop/sparc/tlu/rtl/tlu_mmu_ctl.v:35 (fixed configuration)
class TluMmuCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_mmu_ctl"
  end

  output :dmmu_any_sfsr_wr
  output :dmmu_sfsr_wr_en_l, width: 4
  output :dmmu_sfar_wr_en_l, width: 4
  output :immu_any_sfsr_wr
  output :immu_sfsr_wr_en_l, width: 4
  output :immu_tsb_rd_en, width: 4
  output :tlu_tte_tag_g, width: 3
  output :tlu_dtlb_rw_index_vld_g
  output :tlu_dtlb_rw_index_g, width: 6
  output :tlu_dtlb_data_rd_g
  output :tlu_dtlb_tag_rd_g
  output :tlu_itlb_rw_index_vld_g
  output :tlu_itlb_wr_vld_g
  output :itlb_wr_vld_g
  output :tlu_itlb_rw_index_g, width: 6
  output :tlu_itlb_data_rd_g
  output :tlu_itlb_tag_rd_g
  output :tlu_idtsb_8k_ptr, width: 48
  output :tlu_dtlb_invalidate_all_g
  output :tlu_itlb_invalidate_all_g
  output :tlu_slxa_thrd_sel, width: 4
  output :tlu_lsu_ldxa_tid_w2, width: 2
  output :tlu_itlb_dmp_vld_g
  output :tlu_itlb_dmp_all_g
  output :tlu_itlb_dmp_pctxt_g
  output :tlu_itlb_dmp_actxt_g
  output :tlu_itlb_dmp_nctxt_g
  output :tlu_dtlb_dmp_vld_g
  output :tlu_dtlb_dmp_all_g
  output :tlu_dtlb_dmp_pctxt_g
  output :tlu_dtlb_dmp_sctxt_g
  output :tlu_dtlb_dmp_nctxt_g
  output :tlu_dtlb_dmp_actxt_g
  output :tlu_idtlb_dmp_thrid_g, width: 2
  output :tlu_dmp_key_vld_g, width: 5
  output :tlu_int_asi_load
  output :tlu_int_asi_store
  output :tlu_int_asi_thrid, width: 2
  output :tlu_int_asi_vld
  output :tlb_access_rst_l
  output :tlu_lsu_stxa_ack
  output :tlu_lsu_stxa_ack_tid, width: 2
  output :mra_wr_ptr, width: 4
  output :mra_rd_ptr, width: 4
  output :mra_wr_vld
  output :mra_rd_vld
  output :tag_access_wdata_sel, width: 3
  output :tlu_admp_key_sel
  output :mra_byte_wen, width: 20
  output :tlu_tte_wr_pid_g, width: 3
  output :tlu_lsu_ldxa_async_data_vld
  output :tlu_tte_real_g
  output :tlu_ldxa_l1mx1_sel, width: 4
  output :tlu_ldxa_l1mx2_sel, width: 4
  output :tlu_ldxa_l2mx1_sel, width: 3
  output :lsu_ifu_inj_ack, width: 4
  output :tlu_tlb_tag_invrt_parity
  output :tlu_tlb_data_invrt_parity
  output :tlu_sun4r_tte_g
  output :so
  output :lsu_exu_ldxa_m
  output :tlu_lng_ltncy_en_l
  output :tlu_tag_access_ctxt_sel_m, width: 3
  output :tlu_tsb_rd_ps0_sel
  output :tlu_tlb_access_en_l_d1
  input :ifu_lsu_ld_inst_e
  input :ifu_lsu_st_inst_e
  input :spu_tlu_rsrv_illgl_m
  input :lsu_tlu_dmmu_miss_g
  input :tlu_dtsb_split_w2
  input :tlu_dtsb_size_w2, width: 4
  input :tlu_dtag_access_w2, width: 35
  input :tlu_itsb_split_w2
  input :tlu_itsb_size_w2, width: 4
  input :tlu_ctxt_cfg_w2, width: 6
  input :lsu_tlu_st_rs3_data_g, width: 2
  input :lsu_tlu_st_rs3_data_b48_g
  input :lsu_tlu_st_rs3_data_b12t0_g, width: 13
  input :ifu_tlu_immu_miss_m
  input :ifu_lsu_thrid_s, width: 2
  input :ifu_lsu_alt_space_e
  input :lsu_tlu_dtlb_done
  input :ifu_tlu_itlb_done
  input :lsu_tlu_tlb_asi_state_m, width: 8
  input :lsu_tlu_tlb_ldst_va_m, width: 11
  input :lsu_tlu_tlb_ld_inst_m
  input :lsu_tlu_tlb_st_inst_m
  input :lsu_tlu_tlb_access_tid_m, width: 2
  input :dmmu_sfsr_trp_wr, width: 4
  input :immu_sfsr_trp_wr, width: 4
  input :lsu_tlu_daccess_excptn_g
  input :lsu_tlu_daccess_prot_g
  input :lsu_pid_state0, width: 3
  input :lsu_pid_state1, width: 3
  input :lsu_pid_state2, width: 3
  input :lsu_pid_state3, width: 3
  input :lsu_tlu_nucleus_ctxt_m
  input :lsu_tlu_tte_pg_sz_g, width: 3
  input :ifu_lsu_error_inj, width: 4
  input :ifu_tlu_alt_space_d
  input :ifu_lsu_imm_asi_d, width: 9
  input :ifu_lsu_memref_d
  input :lsu_asi_reg0, width: 8
  input :lsu_asi_reg1, width: 8
  input :lsu_asi_reg2, width: 8
  input :lsu_asi_reg3, width: 8
  input :exu_mmu_early_va_e, width: 8
  input :rclk
  input :arst_l
  input :grst_l
  input :si
  input :se
  input :ifu_tlu_flush_m
  input :tlu_mmu_early_flush_pipe_w
  input :lsu_mmu_early_flush_w
  input :tlu_tag_access_ctxt_g, width: 13
  input :tlu_lsu_tl_zero, width: 4
  input :exu_tlu_va_oor_jl_ret_m
  input :exu_tlu_va_oor_m
  input :tlu_lsu_pstate_am, width: 4
  input :tlu_tsb_base_w2_d1, width: 35
  input :lsu_mmu_flush_pipe_w
  input :ifu_tlu_inst_vld_m
  input :ifu_mmu_trap_m
  input :ffu_tlu_ill_inst_m
  input :exu_lsu_priority_trap_m
  input :sehold
  input :rst_tri_en
  input :tlu_itag_acc_sel_g
  input :lsu_mmu_defr_trp_taken_g
  input :ifu_tlu_priv_violtn_m

  wire :dmmu_invalidate_all_en_m
  wire :immu_invalidate_all_en_m
  wire :dmmu_decode_asi58_e
  wire :immu_decode_asi50_e
  wire :dmmu_8k_ptr_e
  wire :dmmu_64k_ptr_e
  wire :dmmu_direct_ptr_e
  wire :immu_8k_ptr_e
  wire :immu_64k_ptr_e
  wire :dmmu_zctxt_ps0_tsb_e
  wire :dmmu_zctxt_ps1_tsb_e
  wire :dmmu_nzctxt_ps0_tsb_e
  wire :dmmu_nzctxt_ps1_tsb_e
  wire :dmmu_zctxt_cfg_e
  wire :dmmu_nzctxt_cfg_e
  wire :immu_zctxt_ps0_tsb_e
  wire :immu_zctxt_ps1_tsb_e
  wire :immu_nzctxt_ps0_tsb_e
  wire :immu_nzctxt_ps1_tsb_e
  wire :immu_zctxt_cfg_e
  wire :immu_nzctxt_cfg_e
  wire :dmmu_data_in_en_m
  wire :dmmu_data_access_en_m
  wire :dmmu_tag_read_en_m
  wire :dmmu_demap_en_m
  wire :sehold_d1
  wire :tlb_access_en_l
  wire :dmmu_sync_illgl_va_g
  wire :dmmu_async_supported_asi
  wire :dmmu_async_illgl_va_g
  wire :immu_sync_illgl_va_g
  wire :immu_async_supported_asi
  wire :immu_async_illgl_va_g
  wire :ld_inst_m
  wire :st_inst_m
  wire :ld_inst_g
  wire :st_inst_g
  wire :tsb_size, width: 4
  wire :tsb_split
  wire :tag_access, width: 35
  wire :dtlb_rw_index_vld_g
  wire :dtlb_wr_vld_g
  wire :dmmu_data_in_wr_en
  wire :dmmu_data_access_wr_en
  wire :dmmu_tag_read_rd_en
  wire :dmmu_data_access_rd_en
  wire :immu_data_in_wr_en
  wire :immu_data_access_wr_en
  wire :immu_data_access_rd_en
  wire :immu_tag_read_rd_en
  wire :itlb_rw_index_vld_g
  wire :tlu_ldxa_data_vld
  wire :tlu_dldxa_data_vld
  wire :thrid_d, width: 2
  wire :thrid_e, width: 2
  wire :thrid_m, width: 2
  wire :thrid_g, width: 2
  wire :thread0_sel_g
  wire :thread1_sel_g
  wire :thread2_sel_g
  wire :thread3_sel_g
  wire :alt_space_m
  wire :alt_space_g
  wire :immu_miss_g
  wire :ddemap_by_page
  wire :ddemap_by_ctxt
  wire :ddemap_all
  wire :idemap_by_page
  wire :idemap_by_ctxt
  wire :idemap_all
  wire :demap_pctxt
  wire :demap_sctxt
  wire :demap_nctxt
  wire :ddemap_vld
  wire :idemap_vld
  wire :demap_resrv
  wire :itlb_wr_pend
  wire :itlb_data_rd_pend
  wire :itlb_tag_rd_pend
  wire :dtlb_wr_pend
  wire :dtlb_data_rd_pend
  wire :dtlb_tag_rd_pend
  wire :tlb_access_en
  wire :tlb_access_rst
  wire :dmra_wr_g
  wire :imra_wr_g
  wire :dmmu_data_in_en
  wire :dmmu_data_access_en
  wire :dmmu_tag_read_en
  wire :dmmu_demap_en
  wire :immu_data_in_en
  wire :immu_data_access_en
  wire :immu_tag_read_en
  wire :immu_demap_en
  wire :immu_invalidate_all_en
  wire :dmmu_invalidate_all_en
  wire :tlb_wr_vld_g
  wire :tlb_admp_en
  wire :tlb_admp_rst
  wire :tlb_wr_rst
  wire :tlb_admp_mode
  wire :tlb_write_mode
  wire :tlb_ldst_inst_m
  wire :tlb_admp_mode_d1
  wire :itlb_wr_vld_unmsked
  wire :dtlb_wr_vld_unmsked
  wire :idemap_pend
  wire :ddemap_pend
  wire :itlb_tag_rd_en
  wire :dtlb_tag_rd_en
  wire :dsfsr_asi_wr_en, width: 4
  wire :isfsr_asi_wr_en, width: 4
  wire :tlb_ldst_va_g, width: 8
  wire :tlb_ld_inst_g
  wire :tlb_st_inst_g
  wire :tlb_ld_inst_unflushed
  wire :tlb_st_inst_unflushed
  wire :tlb_access_tid_g, width: 2
  wire :inst_vld_g
  wire :st_inst_unflushed
  wire :ld_inst_unflushed
  wire :imra_lng_lat_rd
  wire :dmra_lng_lat_rd
  wire :iside_mra_access_rd
  wire :iside_mra_access_wr
  wire :mra_raccess_tid, width: 2
  wire :dptr0_pg64k_en
  wire :dptr1_pg64k_en
  wire :dptr2_pg64k_en
  wire :dptr3_pg64k_en
  wire :dptr0_pg64k_vld
  wire :dptr1_pg64k_vld
  wire :dptr2_pg64k_vld
  wire :dptr3_pg64k_vld
  wire :tlu_dtlb_rd_done
  wire :dmmu_ctxt_cfg_en
  wire :immu_ctxt_cfg_en
  wire :dacc_prot_ps1_match
  wire :tacc_nctxt
  wire :itacc_nctxt
  wire :dtacc_nctxt
  wire :tacc_anctxt
  wire :itacc_anctxt
  wire :dtacc_anctxt
  wire :thread0_async_g
  wire :thread1_async_g
  wire :thread2_async_g
  wire :sun4r_tte_g
  wire :dmmu_decode_asi58_m
  wire :immu_decode_asi50_m
  wire :dmmu_zctxt_ps0_tsb_m
  wire :dmmu_zctxt_ps1_tsb_m
  wire :dmmu_nzctxt_ps0_tsb_m
  wire :dmmu_nzctxt_ps1_tsb_m
  wire :dmmu_zctxt_cfg_m
  wire :dmmu_nzctxt_cfg_m
  wire :immu_zctxt_ps0_tsb_m
  wire :immu_zctxt_ps1_tsb_m
  wire :immu_nzctxt_ps0_tsb_m
  wire :immu_nzctxt_ps1_tsb_m
  wire :immu_zctxt_cfg_m
  wire :immu_nzctxt_cfg_m
  wire :dmmu_sync_fsr_en
  wire :dmmu_sync_far_en
  wire :dmmu_zctxt_ps0_tsb_en
  wire :dmmu_zctxt_ps1_tsb_en
  wire :dmmu_nzctxt_ps0_tsb_en
  wire :dmmu_nzctxt_ps1_tsb_en
  wire :dmmu_zctxt_cfg_en
  wire :dmmu_nzctxt_cfg_en
  wire :immu_sync_fsr_en
  wire :immu_zctxt_ps0_tsb_en
  wire :immu_zctxt_ps1_tsb_en
  wire :immu_nzctxt_ps0_tsb_en
  wire :immu_nzctxt_ps1_tsb_en
  wire :immu_zctxt_cfg_en
  wire :immu_nzctxt_cfg_en
  wire :dmmu_tag_target_en_m
  wire :dmmu_tag_access_en_m
  wire :immu_tag_target_en_m
  wire :immu_tag_access_en_m
  wire :dmmu_tag_access_en
  wire :immu_tag_access_en
  wire :dmmu_8k_ptr_en_m
  wire :dmmu_64k_ptr_en_m
  wire :dmmu_direct_ptr_en_m
  wire :immu_8k_ptr_en_m
  wire :immu_64k_ptr_en_m
  wire :dmmu_sync_fsr_en_m
  wire :dmmu_sync_far_en_m
  wire :dmmu_zctxt_ps0_tsb_en_m
  wire :dmmu_zctxt_ps1_tsb_en_m
  wire :dmmu_nzctxt_ps0_tsb_en_m
  wire :dmmu_nzctxt_ps1_tsb_en_m
  wire :dmmu_zctxt_cfg_en_m
  wire :dmmu_nzctxt_cfg_en_m
  wire :immu_sync_fsr_en_m
  wire :immu_zctxt_ps0_tsb_en_m
  wire :immu_zctxt_ps1_tsb_en_m
  wire :immu_nzctxt_ps0_tsb_en_m
  wire :immu_nzctxt_ps1_tsb_en_m
  wire :immu_zctxt_cfg_en_m
  wire :immu_nzctxt_cfg_en_m
  wire :thread0_d
  wire :thread1_d
  wire :thread2_d
  wire :thread3_d
  wire :thread0_e
  wire :thread1_e
  wire :thread2_e
  wire :thread3_e
  wire :asi_state_d, width: 8
  wire :asi_state_e, width: 8
  wire :memref_e
  wire :memref_m
  wire :early_va_m, width: 8
  wire :idmra_rd_d
  wire :idmra_nzctxt_rd_d
  wire :idmra_fault_rd_d
  wire :dmmu_tsb_en_m
  wire :dmmu_ctxt_cfg_en_m
  wire :immu_tsb_en_m
  wire :immu_ctxt_cfg_en_m
  wire :tlu_ildxa_data_vld
  wire :dmmu_direct_8kptr_sel_g
  wire :dmmu_tsb_en
  wire :immu_tsb_en
  wire :mra_field1_en
  wire :mra_field2_en
  wire :mra_field3_en
  wire :mra_field4_en
  wire :clk
  wire :rst_l
  wire :ifu_tlu_flush_w
  wire :local_flush_w
  wire :flush_w_inst_vld_m
  wire :priority_squash_m
  wire :priority_squash_g
  wire :trp_vld_m
  wire :trp_vld_g
  wire :va_54_eq_0
  wire :va_54_eq_1
  wire :va_54_eq_2
  wire :va_54_eq_3
  wire :ldxa_l1mx1_sel_d1, width: 3
  wire :ldxa_l1mx1_sel_out, width: 3
  wire :sehold_out
  wire :ldxa_l1mx1_sel3
  wire :dmmu_sync_fsr_m_sel
  wire :dmmu_sync_far_m_sel
  wire :immu_sync_fsr_m_sel
  wire :ldxa_l1mx2_sel3
  wire :isfsr_trp_wr, width: 4
  wire :flush_mmuasi_wr
  wire :tag_access_nctxt_g
  wire :immu_miss_vld_g
  wire :dmra_ldst
  wire :imra_ldst
  wire :isfsr_trap
  wire :dmra_rw_d
  wire :idside_nzctxt_accwr_early_m
  wire :idside_nzctxt_accwr_early_g
  wire :idside_nzctxt_access_rd
  wire :idside_nzctxt_access_wr
  wire :st_wr_g
  wire :mra_itag_acc_en
  wire :mra_dtag_acc_en
  wire :tag_access_wdata_ctxt, width: 13
  wire :itacc_ctxt_en, width: 4
  wire :dtacc_ctxt_en, width: 4
  wire :itacc_nctxt0
  wire :itacc_nctxt1
  wire :itacc_nctxt2
  wire :itacc_nctxt3
  wire :dtacc_nctxt0
  wire :dtacc_nctxt1
  wire :dtacc_nctxt2
  wire :dtacc_nctxt3
  wire :dmmu_inv_all_asi
  wire :dmmu_async_supported_asi_m
  wire :immu_inv_all_asi
  wire :immu_async_supported_asi_m
  wire :asi_reg0_d1, width: 8
  wire :asi_reg1_d1, width: 8
  wire :asi_reg2_d1, width: 8
  wire :asi_reg3_d1, width: 8
  wire :asi_reg_state, width: 8
  wire :imm_asi_vld_d
  wire :alt_space_e
  wire :immu_64k_ptr_m
  wire :immu_8k_ptr_m
  wire :dmmu_direct_ptr_m
  wire :dmmu_64k_ptr_m
  wire :dmmu_8k_ptr_m
  wire :dmmu_sync_supported_asi_e
  wire :dmmu_sync_supported_asi_m
  wire :dmmu_sync_illgl_va_m
  wire :immu_sync_supported_asi_e
  wire :immu_sync_supported_asi_m
  wire :immu_sync_illgl_va_m
  wire :lng_ltncy_en_d1
  wire :lng_ltncy_en
  wire :lng_ltncy_rst
  wire :dtlb_rw_index_vld_pend
  wire :dtlb_rw_index_pend, width: 6
  wire :tlb_rd_mode
  wire :tlb_rd_mode_d1
  wire :dtlb_done_d1
  wire :itlb_done_d1
  wire :dtlb_dmp_all_pend
  wire :dtlb_dmp_pctxt_pend
  wire :dtlb_dmp_sctxt_pend
  wire :dtlb_dmp_nctxt_pend
  wire :idtlb_dmp_thrid_pend, width: 2
  wire :ldst_asi_tid, width: 2
  wire :dmmu_inv_all_g
  wire :dmmu_inv_all_pend
  wire :pre_dtlb_dmp_all
  wire :pre_dtlb_dmp_pctxt
  wire :pre_dtlb_dmp_sctxt
  wire :pre_dtlb_dmp_nctxt
  wire :pre_dtlb_dmp_actxt
  wire :immu_data_in_en_m
  wire :immu_data_access_en_m
  wire :immu_tag_read_en_m
  wire :immu_demap_en_m
  wire :itlb_rw_index_vld_pend
  wire :itlb_dmp_by_ctxt_pend
  wire :itlb_dmp_all_pend
  wire :immu_inv_all_g
  wire :immu_inv_all_pend
  wire :pre_itlb_dmp_actxt
  wire :tlb_access_en_l_d1
  wire :pre_itlb_wr_vld_g
  wire :pre_dtlb_wr_vld_g
  wire :dtlb_dmp_vld_g
  wire :itlb_dmp_vld_g
  wire :dtlb_dmp_vld_d1
  wire :itlb_dmp_vld_d1
  wire :stxa_ack
  wire :tlu_ldxa_async_data_vld
  wire :mtest_rdps0_sel
  wire :tsb_rd_ps0_sel
  wire :page_size, width: 3
  wire :tsb_page_size_g, width: 3
  wire :pg8k
  wire :pg64k
  wire :pg4M
  wire :va, width: 24
  wire :ptr, width: 16
  wire :ps1
  wire :tsb_size_d1, width: 4
  wire :tsb_split_d1
  wire :tsb_base_d1, width: 35
  wire :ps1_d1
  wire :va_d1, width: 24
  wire :daccess_prot_qual
  wire :dptr_state_din
  wire :zctxt_cfg0_ps1, width: 3
  wire :zctxt_cfg1_ps1, width: 3
  wire :zctxt_cfg2_ps1, width: 3
  wire :zctxt_cfg3_ps1, width: 3
  wire :nzctxt_cfg0_ps1, width: 3
  wire :nzctxt_cfg1_ps1, width: 3
  wire :nzctxt_cfg2_ps1, width: 3
  wire :nzctxt_cfg3_ps1, width: 3
  wire :dzctxt_cfg_wr_en, width: 4
  wire :dnzctxt_cfg_wr_en, width: 4
  wire :zctxt_cfg_ps1, width: 3
  wire :nzctxt_cfg_ps1, width: 3
  wire :nucleus_ctxt_g
  wire :ctxt_cfg_ps1, width: 3
  wire :thread_tl_zero_e
  wire :thread_tl_zero_m
  wire :pstate_am_e
  wire :pstate_am_m
  wire :immu_va_oor_brnchetc_m
  wire :iside_trap
  wire :pg_size, width: 3
  wire :page_8k
  wire :page_64k
  wire :page_4m
  wire :va_15_13_vld
  wire :va_21_16_vld
  wire :va_27_22_vld
  wire :i_tag_invrt_par
  wire :d_tag_invrt_par
  wire :i_data_invrt_par
  wire :d_data_invrt_par
  wire :tlb_wr_vld
  wire :err_inj_ack, width: 4
  wire :rstff_si
  wire :stg_w_se
  wire :stg_w_si
  wire :stgw_ivld_se
  wire :stgw_ivld_si
  wire :sqshstgw_din, width: 2
  wire :sqshstgw_q, width: 2
  wire :sqshstgw_se
  wire :sqshstgw_si, width: 2
  wire :stg_d_q, width: 2
  wire :stg_d_se
  wire :stg_d_si, width: 2
  wire :stg_e_q, width: 2
  wire :stg_e_se
  wire :stg_e_si, width: 2
  wire :stg_m_din, width: 5
  wire :stg_m_q, width: 5
  wire :stg_m_se
  wire :stg_m_si, width: 5
  wire :stg_g_din, width: 6
  wire :stg_g_q, width: 6
  wire :stg_g_se
  wire :stg_g_si, width: 6
  wire :l1mx1s_stgd1_din, width: 3
  wire :l1mx1s_stgd1_q, width: 3
  wire :l1mx1s_stgd1_se
  wire :l1mx1s_stgd1_si, width: 3
  wire :seh_d1_se
  wire :seh_d1_si
  wire :ctacc_stgg_se
  wire :ctacc_stgg_si
  wire :itacc_ctxt0_en
  wire :itacc_ctxt0_se
  wire :itacc_ctxt0_si
  wire :dtacc_ctxt0_en
  wire :dtacc_ctxt0_se
  wire :dtacc_ctxt0_si
  wire :itacc_ctxt1_en
  wire :itacc_ctxt1_se
  wire :itacc_ctxt1_si
  wire :dtacc_ctxt1_en
  wire :dtacc_ctxt1_se
  wire :dtacc_ctxt1_si
  wire :itacc_ctxt2_en
  wire :itacc_ctxt2_se
  wire :itacc_ctxt2_si
  wire :dtacc_ctxt2_en
  wire :dtacc_ctxt2_se
  wire :dtacc_ctxt2_si
  wire :itacc_ctxt3_en
  wire :itacc_ctxt3_se
  wire :itacc_ctxt3_si
  wire :dtacc_ctxt3_en
  wire :dtacc_ctxt3_se
  wire :dtacc_ctxt3_si
  wire :stgg_dasi_se
  wire :stgg_dasi_si
  wire :stgg_iasi_se
  wire :stgg_iasi_si
  wire :stgd1_asi0_q, width: 8
  wire :stgd1_asi0_se
  wire :stgd1_asi0_si, width: 8
  wire :stgd1_asi1_q, width: 8
  wire :stgd1_asi1_se
  wire :stgd1_asi1_si, width: 8
  wire :stgd1_asi2_q, width: 8
  wire :stgd1_asi2_se
  wire :stgd1_asi2_si, width: 8
  wire :stgd1_asi3_q, width: 8
  wire :stgd1_asi3_se
  wire :stgd1_asi3_si, width: 8
  wire :stgd1_asi_q, width: 8
  wire :stgd1_asi_se
  wire :stgd1_asi_si, width: 8
  wire :stgd1_eva_q, width: 8
  wire :stgd1_eva_se
  wire :stgd1_eva_si, width: 8
  wire :stgd1_mref_din, width: 6
  wire :stgd1_mref_q, width: 6
  wire :stgd1_mref_se
  wire :stgd1_mref_si, width: 6
  wire :stgm_mref_se
  wire :stgm_mref_si
  wire :fastasi_m_din, width: 19
  wire :fastasi_m_q, width: 19
  wire :fastasi_m_se
  wire :fastasi_m_si, width: 19
  wire :stgm_dsynca_se
  wire :stgm_dsynca_si
  wire :stgm_isynca_se
  wire :stgm_isynca_si
  wire :stgg_illgl_din, width: 2
  wire :stgg_illgl_q, width: 2
  wire :stgg_illgl_se
  wire :stgg_illgl_si, width: 2
  wire :fastasi_g_din, width: 17
  wire :fastasi_g_q, width: 17
  wire :fastasi_g_se
  wire :fastasi_g_si, width: 17
  wire :stgd1_lltncyen_se
  wire :stgd1_lltncyen_si
  wire :dtlbacc_stgg_din, width: 10
  wire :dtlbacc_stgg_q, width: 10
  wire :dtlbacc_stgg_se
  wire :dtlbacc_stgg_si, width: 10
  wire :dtlbaccr_stgg_din, width: 7
  wire :dtlbaccr_stgg_q, width: 7
  wire :dtlbaccr_stgg_se
  wire :dtlbaccr_stgg_si, width: 7
  wire :stgw2_dtlbctl_se
  wire :stgw2_dtlbctl_si
  wire :stgw2_dtlbidx_din, width: 6
  wire :stgw2_dtlbidx_q, width: 6
  wire :stgw2_dtlbidx_se
  wire :stgw2_dtlbidx_si, width: 6
  wire :stgd1_rmode_se
  wire :stgd1_rmode_si
  wire :stgd1_ddone_se
  wire :stgd1_ddone_si
  wire :stgd1_idone_se
  wire :stgd1_idone_si
  wire :stgw2_dtlbdmp_din, width: 5
  wire :stgw2_dtlbdmp_q, width: 5
  wire :stgw2_dtlbdmp_se
  wire :stgw2_dtlbdmp_si, width: 5
  wire :stg_w2_din, width: 4
  wire :stg_w2_q, width: 4
  wire :stg_w2_se
  wire :stg_w2_si, width: 4
  wire :dmp_stgd1_din, width: 5
  wire :dmp_stgd1_q, width: 5
  wire :dmp_stgd1_se
  wire :dmp_stgd1_si, width: 5
  wire :itlbacc_stgg_din, width: 5
  wire :itlbacc_stgg_q, width: 5
  wire :itlbacc_stgg_se
  wire :itlbacc_stgg_si, width: 5
  wire :stgw2_itlbctl_se
  wire :stgw2_itlbctl_si
  wire :stgw2_itlbdmp_din, width: 3
  wire :stgw2_itlbdmp_q, width: 3
  wire :stgw2_itlbdmp_se
  wire :stgw2_itlbdmp_si, width: 3
  wire :preidmp_d1_se
  wire :preidmp_d1_si
  wire :stgd1_tlbacc_se
  wire :stgd1_tlbacc_si
  wire :tlb_access_din, width: 8
  wire :tlb_access_q, width: 8
  wire :tlb_access_se
  wire :tlb_access_si, width: 8
  wire :dmpvld_d1_din, width: 2
  wire :dmpvld_d1_q, width: 2
  wire :dmpvld_d1_se
  wire :dmpvld_d1_si, width: 2
  wire :stack_d1_se
  wire :stack_d1_si
  wire :dmp1_ff_se
  wire :dmp1_ff_si
  wire :admp_d1_se
  wire :admp_d1_si
  wire :dmp2_ff_se
  wire :dmp2_ff_si
  wire :stg_asyncdvld_se
  wire :stg_asyncdvld_si
  wire :rps0d_d1_din
  wire :rps0d_d1_se
  wire :rps0d_d1_si
  wire :tsbsize_stgd1_q, width: 4
  wire :tsbsize_stgd1_se
  wire :tsbsize_stgd1_si, width: 4
  wire :tsbsplit_stgd1_se
  wire :tsbsplit_stgd1_si
  wire :ps1_stgd1_se
  wire :ps1_stgd1_si
  wire :va_stgd1_q, width: 24
  wire :va_stgd1_se
  wire :va_stgd1_si, width: 24
  wire :ctxtcfg_listen_se
  wire :ctxtcfg_listen_si, width: 6
  wire :dptrstate_0_rst
  wire :dptrstate_0_se
  wire :dptrstate_0_si
  wire :dptrstate_1_rst
  wire :dptrstate_1_se
  wire :dptrstate_1_si
  wire :dptrstate_2_rst
  wire :dptrstate_2_se
  wire :dptrstate_2_si
  wire :dptrstate_3_rst
  wire :dptrstate_3_se
  wire :dptrstate_3_si
  wire :zctxtps1_0_din, width: 3
  wire :zctxtps1_0_en
  wire :zctxtps1_0_q, width: 3
  wire :zctxtps1_0_se
  wire :zctxtps1_0_si, width: 3
  wire :nzctxtps1_0_din, width: 3
  wire :nzctxtps1_0_en
  wire :nzctxtps1_0_q, width: 3
  wire :nzctxtps1_0_se
  wire :nzctxtps1_0_si, width: 3
  wire :zctxtps1_1_din, width: 3
  wire :zctxtps1_1_en
  wire :zctxtps1_1_q, width: 3
  wire :zctxtps1_1_se
  wire :zctxtps1_1_si, width: 3
  wire :nzctxtps1_1_din, width: 3
  wire :nzctxtps1_1_en
  wire :nzctxtps1_1_q, width: 3
  wire :nzctxtps1_1_se
  wire :nzctxtps1_1_si, width: 3
  wire :zctxtps1_2_din, width: 3
  wire :zctxtps1_2_en
  wire :zctxtps1_2_q, width: 3
  wire :zctxtps1_2_se
  wire :zctxtps1_2_si, width: 3
  wire :nzctxtps1_2_din, width: 3
  wire :nzctxtps1_2_en
  wire :nzctxtps1_2_q, width: 3
  wire :nzctxtps1_2_se
  wire :nzctxtps1_2_si, width: 3
  wire :zctxtps1_3_din, width: 3
  wire :zctxtps1_3_en
  wire :zctxtps1_3_q, width: 3
  wire :zctxtps1_3_se
  wire :zctxtps1_3_si, width: 3
  wire :nzctxtps1_3_din, width: 3
  wire :nzctxtps1_3_en
  wire :nzctxtps1_3_q, width: 3
  wire :nzctxtps1_3_se
  wire :nzctxtps1_3_si, width: 3
  wire :nctxt_stgg_se
  wire :nctxt_stgg_si
  wire :tlz_stgm_se
  wire :tlz_stgm_si
  wire :pam_stgm_se
  wire :pam_stgm_si
  wire :err_inj_q, width: 4
  wire :err_inj_se
  wire :err_inj_si, width: 4
  wire :tlu_slxa_thrd_sel_0_0
  wire :tlu_slxa_thrd_sel_1_1
  wire :tlu_slxa_thrd_sel_2_2
  wire :tlu_slxa_thrd_sel_3_3
  wire :tlu_ldxa_l1mx1_sel_0_0
  wire :tlu_ldxa_l1mx1_sel_1_1
  wire :tlu_ldxa_l1mx1_sel_2_2
  wire :tlu_ldxa_l1mx1_sel_3_3
  wire :ldxa_l1mx1_sel_d1_0_0
  wire :ldxa_l1mx1_sel_d1_1_1
  wire :ldxa_l1mx1_sel_d1_2_2
  wire :tlu_ldxa_l1mx2_sel_3_3
  wire :tlu_ldxa_l2mx1_sel_0_0
  wire :tlu_ldxa_l2mx1_sel_1_1
  wire :tlu_ldxa_l2mx1_sel_2_2
  wire :isfsr_trp_wr_0_0
  wire :isfsr_trp_wr_1_1
  wire :isfsr_trp_wr_2_2
  wire :isfsr_trp_wr_3_3
  wire :mra_byte_wen_1_0, width: 2
  wire :mra_byte_wen_7_2, width: 6
  wire :mra_byte_wen_13_8, width: 6
  wire :mra_byte_wen_19_14, width: 6
  wire :tag_access_wdata_sel_0_0
  wire :tag_access_wdata_sel_1_1
  wire :tag_access_wdata_sel_2_2
  wire :itacc_ctxt_en_0_0
  wire :itacc_ctxt_en_1_1
  wire :itacc_ctxt_en_2_2
  wire :itacc_ctxt_en_3_3
  wire :dtacc_ctxt_en_0_0
  wire :dtacc_ctxt_en_1_1
  wire :dtacc_ctxt_en_2_2
  wire :dtacc_ctxt_en_3_3
  wire :dsfsr_asi_wr_en_0_0
  wire :dsfsr_asi_wr_en_1_1
  wire :dsfsr_asi_wr_en_2_2
  wire :dsfsr_asi_wr_en_3_3
  wire :dmmu_sfar_wr_en_l_0_0
  wire :dmmu_sfar_wr_en_l_1_1
  wire :dmmu_sfar_wr_en_l_2_2
  wire :dmmu_sfar_wr_en_l_3_3
  wire :isfsr_asi_wr_en_0_0
  wire :isfsr_asi_wr_en_1_1
  wire :isfsr_asi_wr_en_2_2
  wire :isfsr_asi_wr_en_3_3
  wire :immu_tsb_rd_en_0_0
  wire :immu_tsb_rd_en_1_1
  wire :immu_tsb_rd_en_2_2
  wire :immu_tsb_rd_en_3_3
  wire :ptr_0_0
  wire :ptr_1_1
  wire :ptr_2_2
  wire :ptr_3_3
  wire :ptr_4_4
  wire :ptr_5_5
  wire :ptr_6_6
  wire :ptr_7_7
  wire :ptr_8_8
  wire :ptr_9_9
  wire :ptr_10_10
  wire :ptr_11_11
  wire :ptr_12_12
  wire :ptr_13_13
  wire :ptr_14_14
  wire :ptr_15_15
  wire :dzctxt_cfg_wr_en_0_0
  wire :dzctxt_cfg_wr_en_1_1
  wire :dzctxt_cfg_wr_en_2_2
  wire :dzctxt_cfg_wr_en_3_3
  wire :dnzctxt_cfg_wr_en_0_0
  wire :dnzctxt_cfg_wr_en_1_1
  wire :dnzctxt_cfg_wr_en_2_2
  wire :dnzctxt_cfg_wr_en_3_3
  wire :tlu_tag_access_ctxt_sel_m_0_0
  wire :tlu_tag_access_ctxt_sel_m_1_1
  wire :tlu_tag_access_ctxt_sel_m_2_2
  wire :err_inj_ack_0_0
  wire :err_inj_ack_1_1
  wire :err_inj_ack_2_2
  wire :err_inj_ack_3_3

  instance :rstff, DffrlAsync, SIZE: 1
  port :grst_l => [:rstff, :din]
  port :clk => [:rstff, :clk]
  port :arst_l => [:rstff, :rst_l]
  port [:rstff, :q] => :rst_l
  port :se => [:rstff, :se]
  port :rstff_si => [:rstff, :si]

  instance :stg_w, DffS0, SIZE: 1
  port :ifu_tlu_flush_m => [:stg_w, :din]
  port :clk => [:stg_w, :clk]
  port [:stg_w, :q] => :ifu_tlu_flush_w
  port :stg_w_se => [:stg_w, :se]
  port :stg_w_si => [:stg_w, :si]

  instance :stgw_ivld, DffS0, SIZE: 1
  port :flush_w_inst_vld_m => [:stgw_ivld, :din]
  port :clk => [:stgw_ivld, :clk]
  port [:stgw_ivld, :q] => :inst_vld_g
  port :stgw_ivld_se => [:stgw_ivld, :se]
  port :stgw_ivld_si => [:stgw_ivld, :si]

  instance :sqshstgw, DffS76, SIZE: 2
  port :sqshstgw_din => [:sqshstgw, :din]
  port :clk => [:sqshstgw, :clk]
  port [:sqshstgw, :q] => :sqshstgw_q
  port :sqshstgw_se => [:sqshstgw, :se]
  port :sqshstgw_si => [:sqshstgw, :si]

  instance :stg_d, DffS76, SIZE: 2
  port :ifu_lsu_thrid_s => [:stg_d, :din]
  port :clk => [:stg_d, :clk]
  port [:stg_d, :q] => :stg_d_q
  port :stg_d_se => [:stg_d, :se]
  port :stg_d_si => [:stg_d, :si]

  instance :stg_e, DffS76, SIZE: 2
  port :thrid_d => [:stg_e, :din]
  port :clk => [:stg_e, :clk]
  port [:stg_e, :q] => :stg_e_q
  port :stg_e_se => [:stg_e, :se]
  port :stg_e_si => [:stg_e, :si]

  instance :stg_m, DffS101, SIZE: 5
  port :stg_m_din => [:stg_m, :din]
  port :clk => [:stg_m, :clk]
  port [:stg_m, :q] => :stg_m_q
  port :stg_m_se => [:stg_m, :se]
  port :stg_m_si => [:stg_m, :si]

  instance :stg_g, DffS98, SIZE: 6
  port :stg_g_din => [:stg_g, :din]
  port :clk => [:stg_g, :clk]
  port [:stg_g, :q] => :stg_g_q
  port :stg_g_se => [:stg_g, :se]
  port :stg_g_si => [:stg_g, :si]

  instance :l1mx1s_stgd1, DffS67, SIZE: 3
  port :l1mx1s_stgd1_din => [:l1mx1s_stgd1, :din]
  port :clk => [:l1mx1s_stgd1, :clk]
  port [:l1mx1s_stgd1, :q] => :l1mx1s_stgd1_q
  port :l1mx1s_stgd1_se => [:l1mx1s_stgd1, :se]
  port :l1mx1s_stgd1_si => [:l1mx1s_stgd1, :si]

  instance :seh_d1, DffS0, SIZE: 1
  port :sehold => [:seh_d1, :din]
  port :clk => [:seh_d1, :clk]
  port [:seh_d1, :q] => :sehold_out
  port :seh_d1_se => [:seh_d1, :se]
  port :seh_d1_si => [:seh_d1, :si]

  instance :ctacc_stgg, DffS0, SIZE: 1
  port :idside_nzctxt_accwr_early_m => [:ctacc_stgg, :din]
  port :clk => [:ctacc_stgg, :clk]
  port [:ctacc_stgg, :q] => :idside_nzctxt_accwr_early_g
  port :ctacc_stgg_se => [:ctacc_stgg, :se]
  port :ctacc_stgg_si => [:ctacc_stgg, :si]

  instance :itacc_ctxt0, DffeS113, SIZE: 1
  port :tag_access_nctxt_g => [:itacc_ctxt0, :din]
  port :itacc_ctxt0_en => [:itacc_ctxt0, :en]
  port :clk => [:itacc_ctxt0, :clk]
  port [:itacc_ctxt0, :q] => :itacc_nctxt0
  port :itacc_ctxt0_se => [:itacc_ctxt0, :se]
  port :itacc_ctxt0_si => [:itacc_ctxt0, :si]

  instance :dtacc_ctxt0, DffeS113, SIZE: 1
  port :tag_access_nctxt_g => [:dtacc_ctxt0, :din]
  port :dtacc_ctxt0_en => [:dtacc_ctxt0, :en]
  port :clk => [:dtacc_ctxt0, :clk]
  port [:dtacc_ctxt0, :q] => :dtacc_nctxt0
  port :dtacc_ctxt0_se => [:dtacc_ctxt0, :se]
  port :dtacc_ctxt0_si => [:dtacc_ctxt0, :si]

  instance :itacc_ctxt1, DffeS113, SIZE: 1
  port :tag_access_nctxt_g => [:itacc_ctxt1, :din]
  port :itacc_ctxt1_en => [:itacc_ctxt1, :en]
  port :clk => [:itacc_ctxt1, :clk]
  port [:itacc_ctxt1, :q] => :itacc_nctxt1
  port :itacc_ctxt1_se => [:itacc_ctxt1, :se]
  port :itacc_ctxt1_si => [:itacc_ctxt1, :si]

  instance :dtacc_ctxt1, DffeS113, SIZE: 1
  port :tag_access_nctxt_g => [:dtacc_ctxt1, :din]
  port :dtacc_ctxt1_en => [:dtacc_ctxt1, :en]
  port :clk => [:dtacc_ctxt1, :clk]
  port [:dtacc_ctxt1, :q] => :dtacc_nctxt1
  port :dtacc_ctxt1_se => [:dtacc_ctxt1, :se]
  port :dtacc_ctxt1_si => [:dtacc_ctxt1, :si]

  instance :itacc_ctxt2, DffeS113, SIZE: 1
  port :tag_access_nctxt_g => [:itacc_ctxt2, :din]
  port :itacc_ctxt2_en => [:itacc_ctxt2, :en]
  port :clk => [:itacc_ctxt2, :clk]
  port [:itacc_ctxt2, :q] => :itacc_nctxt2
  port :itacc_ctxt2_se => [:itacc_ctxt2, :se]
  port :itacc_ctxt2_si => [:itacc_ctxt2, :si]

  instance :dtacc_ctxt2, DffeS113, SIZE: 1
  port :tag_access_nctxt_g => [:dtacc_ctxt2, :din]
  port :dtacc_ctxt2_en => [:dtacc_ctxt2, :en]
  port :clk => [:dtacc_ctxt2, :clk]
  port [:dtacc_ctxt2, :q] => :dtacc_nctxt2
  port :dtacc_ctxt2_se => [:dtacc_ctxt2, :se]
  port :dtacc_ctxt2_si => [:dtacc_ctxt2, :si]

  instance :itacc_ctxt3, DffeS113, SIZE: 1
  port :tag_access_nctxt_g => [:itacc_ctxt3, :din]
  port :itacc_ctxt3_en => [:itacc_ctxt3, :en]
  port :clk => [:itacc_ctxt3, :clk]
  port [:itacc_ctxt3, :q] => :itacc_nctxt3
  port :itacc_ctxt3_se => [:itacc_ctxt3, :se]
  port :itacc_ctxt3_si => [:itacc_ctxt3, :si]

  instance :dtacc_ctxt3, DffeS113, SIZE: 1
  port :tag_access_nctxt_g => [:dtacc_ctxt3, :din]
  port :dtacc_ctxt3_en => [:dtacc_ctxt3, :en]
  port :clk => [:dtacc_ctxt3, :clk]
  port [:dtacc_ctxt3, :q] => :dtacc_nctxt3
  port :dtacc_ctxt3_se => [:dtacc_ctxt3, :se]
  port :dtacc_ctxt3_si => [:dtacc_ctxt3, :si]

  instance :stgg_dasi, DffS0, SIZE: 1
  port :dmmu_async_supported_asi_m => [:stgg_dasi, :din]
  port :clk => [:stgg_dasi, :clk]
  port [:stgg_dasi, :q] => :dmmu_async_supported_asi
  port :stgg_dasi_se => [:stgg_dasi, :se]
  port :stgg_dasi_si => [:stgg_dasi, :si]

  instance :stgg_iasi, DffS0, SIZE: 1
  port :immu_async_supported_asi_m => [:stgg_iasi, :din]
  port :clk => [:stgg_iasi, :clk]
  port [:stgg_iasi, :q] => :immu_async_supported_asi
  port :stgg_iasi_se => [:stgg_iasi, :se]
  port :stgg_iasi_si => [:stgg_iasi, :si]

  instance :stgd1_asi0, DffS99, SIZE: 8
  port :lsu_asi_reg0 => [:stgd1_asi0, :din]
  port :clk => [:stgd1_asi0, :clk]
  port [:stgd1_asi0, :q] => :stgd1_asi0_q
  port :stgd1_asi0_se => [:stgd1_asi0, :se]
  port :stgd1_asi0_si => [:stgd1_asi0, :si]

  instance :stgd1_asi1, DffS99, SIZE: 8
  port :lsu_asi_reg1 => [:stgd1_asi1, :din]
  port :clk => [:stgd1_asi1, :clk]
  port [:stgd1_asi1, :q] => :stgd1_asi1_q
  port :stgd1_asi1_se => [:stgd1_asi1, :se]
  port :stgd1_asi1_si => [:stgd1_asi1, :si]

  instance :stgd1_asi2, DffS99, SIZE: 8
  port :lsu_asi_reg2 => [:stgd1_asi2, :din]
  port :clk => [:stgd1_asi2, :clk]
  port [:stgd1_asi2, :q] => :stgd1_asi2_q
  port :stgd1_asi2_se => [:stgd1_asi2, :se]
  port :stgd1_asi2_si => [:stgd1_asi2, :si]

  instance :stgd1_asi3, DffS99, SIZE: 8
  port :lsu_asi_reg3 => [:stgd1_asi3, :din]
  port :clk => [:stgd1_asi3, :clk]
  port [:stgd1_asi3, :q] => :stgd1_asi3_q
  port :stgd1_asi3_se => [:stgd1_asi3, :se]
  port :stgd1_asi3_si => [:stgd1_asi3, :si]

  instance :stgd1_asi, DffS99, SIZE: 8
  port :asi_state_d => [:stgd1_asi, :din]
  port :clk => [:stgd1_asi, :clk]
  port [:stgd1_asi, :q] => :stgd1_asi_q
  port :stgd1_asi_se => [:stgd1_asi, :se]
  port :stgd1_asi_si => [:stgd1_asi, :si]

  instance :stgd1_eva, DffS99, SIZE: 8
  port :exu_mmu_early_va_e => [:stgd1_eva, :din]
  port :clk => [:stgd1_eva, :clk]
  port [:stgd1_eva, :q] => :stgd1_eva_q
  port :stgd1_eva_se => [:stgd1_eva, :se]
  port :stgd1_eva_si => [:stgd1_eva, :si]

  instance :stgd1_mref, DffS98, SIZE: 6
  port :stgd1_mref_din => [:stgd1_mref, :din]
  port :clk => [:stgd1_mref, :clk]
  port [:stgd1_mref, :q] => :stgd1_mref_q
  port :stgd1_mref_se => [:stgd1_mref, :se]
  port :stgd1_mref_si => [:stgd1_mref, :si]

  instance :stgm_mref, DffS0, SIZE: 1
  port :memref_e => [:stgm_mref, :din]
  port :clk => [:stgm_mref, :clk]
  port [:stgm_mref, :q] => :memref_m
  port :stgm_mref_se => [:stgm_mref, :se]
  port :stgm_mref_si => [:stgm_mref, :si]

  instance :fastasi_m, DffS156, SIZE: 19
  port :fastasi_m_din => [:fastasi_m, :din]
  port :clk => [:fastasi_m, :clk]
  port [:fastasi_m, :q] => :fastasi_m_q
  port :fastasi_m_se => [:fastasi_m, :se]
  port :fastasi_m_si => [:fastasi_m, :si]

  instance :stgm_dsynca, DffS0, SIZE: 1
  port :dmmu_sync_supported_asi_e => [:stgm_dsynca, :din]
  port :clk => [:stgm_dsynca, :clk]
  port [:stgm_dsynca, :q] => :dmmu_sync_supported_asi_m
  port :stgm_dsynca_se => [:stgm_dsynca, :se]
  port :stgm_dsynca_si => [:stgm_dsynca, :si]

  instance :stgm_isynca, DffS0, SIZE: 1
  port :immu_sync_supported_asi_e => [:stgm_isynca, :din]
  port :clk => [:stgm_isynca, :clk]
  port [:stgm_isynca, :q] => :immu_sync_supported_asi_m
  port :stgm_isynca_se => [:stgm_isynca, :se]
  port :stgm_isynca_si => [:stgm_isynca, :si]

  instance :stgg_illgl, DffS76, SIZE: 2
  port :stgg_illgl_din => [:stgg_illgl, :din]
  port :clk => [:stgg_illgl, :clk]
  port [:stgg_illgl, :q] => :stgg_illgl_q
  port :stgg_illgl_se => [:stgg_illgl, :se]
  port :stgg_illgl_si => [:stgg_illgl, :si]

  instance :fastasi_g, DffS372, SIZE: 17
  port :fastasi_g_din => [:fastasi_g, :din]
  port :clk => [:fastasi_g, :clk]
  port [:fastasi_g, :q] => :fastasi_g_q
  port :fastasi_g_se => [:fastasi_g, :se]
  port :fastasi_g_si => [:fastasi_g, :si]

  instance :stgd1_lltncyen, DffS0, SIZE: 1
  port :lng_ltncy_en => [:stgd1_lltncyen, :din]
  port :clk => [:stgd1_lltncyen, :clk]
  port [:stgd1_lltncyen, :q] => :lng_ltncy_en_d1
  port :stgd1_lltncyen_se => [:stgd1_lltncyen, :se]
  port :stgd1_lltncyen_si => [:stgd1_lltncyen, :si]

  instance :dtlbacc_stgg, DffeS373, SIZE: 10
  port :dtlbacc_stgg_din => [:dtlbacc_stgg, :din]
  port :lng_ltncy_en => [:dtlbacc_stgg, :en]
  port :clk => [:dtlbacc_stgg, :clk]
  port [:dtlbacc_stgg, :q] => :dtlbacc_stgg_q
  port :dtlbacc_stgg_se => [:dtlbacc_stgg, :se]
  port :dtlbacc_stgg_si => [:dtlbacc_stgg, :si]

  instance :dtlbaccr_stgg, DffreS106, SIZE: 7
  port :dtlbaccr_stgg_din => [:dtlbaccr_stgg, :din]
  port :lng_ltncy_rst => [:dtlbaccr_stgg, :rst]
  port :lng_ltncy_en => [:dtlbaccr_stgg, :en]
  port :clk => [:dtlbaccr_stgg, :clk]
  port [:dtlbaccr_stgg, :q] => :dtlbaccr_stgg_q
  port :dtlbaccr_stgg_se => [:dtlbaccr_stgg, :se]
  port :dtlbaccr_stgg_si => [:dtlbaccr_stgg, :si]

  instance :stgw2_dtlbctl, DffreS107, SIZE: 1
  port :dtlb_rw_index_vld_g => [:stgw2_dtlbctl, :din]
  port :tlb_access_rst => [:stgw2_dtlbctl, :rst]
  port :tlb_access_en => [:stgw2_dtlbctl, :en]
  port :clk => [:stgw2_dtlbctl, :clk]
  port [:stgw2_dtlbctl, :q] => :dtlb_rw_index_vld_pend
  port :stgw2_dtlbctl_se => [:stgw2_dtlbctl, :se]
  port :stgw2_dtlbctl_si => [:stgw2_dtlbctl, :si]

  instance :stgw2_dtlbidx, DffreS295, SIZE: 6
  port :stgw2_dtlbidx_din => [:stgw2_dtlbidx, :din]
  port :tlb_access_rst => [:stgw2_dtlbidx, :rst]
  port :tlb_access_en => [:stgw2_dtlbidx, :en]
  port :clk => [:stgw2_dtlbidx, :clk]
  port [:stgw2_dtlbidx, :q] => :stgw2_dtlbidx_q
  port :stgw2_dtlbidx_se => [:stgw2_dtlbidx, :se]
  port :stgw2_dtlbidx_si => [:stgw2_dtlbidx, :si]

  instance :stgd1_rmode, DffS0, SIZE: 1
  port :tlb_rd_mode => [:stgd1_rmode, :din]
  port :clk => [:stgd1_rmode, :clk]
  port [:stgd1_rmode, :q] => :tlb_rd_mode_d1
  port :stgd1_rmode_se => [:stgd1_rmode, :se]
  port :stgd1_rmode_si => [:stgd1_rmode, :si]

  instance :stgd1_ddone, DffS0, SIZE: 1
  port :lsu_tlu_dtlb_done => [:stgd1_ddone, :din]
  port :clk => [:stgd1_ddone, :clk]
  port [:stgd1_ddone, :q] => :dtlb_done_d1
  port :stgd1_ddone_se => [:stgd1_ddone, :se]
  port :stgd1_ddone_si => [:stgd1_ddone, :si]

  instance :stgd1_idone, DffS0, SIZE: 1
  port :ifu_tlu_itlb_done => [:stgd1_idone, :din]
  port :clk => [:stgd1_idone, :clk]
  port [:stgd1_idone, :q] => :itlb_done_d1
  port :stgd1_idone_se => [:stgd1_idone, :se]
  port :stgd1_idone_si => [:stgd1_idone, :si]

  instance :stgw2_dtlbdmp, DffreS110, SIZE: 5
  port :stgw2_dtlbdmp_din => [:stgw2_dtlbdmp, :din]
  port :tlb_access_rst => [:stgw2_dtlbdmp, :rst]
  port :tlb_access_en => [:stgw2_dtlbdmp, :en]
  port :clk => [:stgw2_dtlbdmp, :clk]
  port [:stgw2_dtlbdmp, :q] => :stgw2_dtlbdmp_q
  port :stgw2_dtlbdmp_se => [:stgw2_dtlbdmp, :se]
  port :stgw2_dtlbdmp_si => [:stgw2_dtlbdmp, :si]

  instance :stg_w2, DffS73, SIZE: 4
  port :stg_w2_din => [:stg_w2, :din]
  port :clk => [:stg_w2, :clk]
  port [:stg_w2, :q] => :stg_w2_q
  port :stg_w2_se => [:stg_w2, :se]
  port :stg_w2_si => [:stg_w2, :si]

  instance :dmp_stgd1, DffS101, SIZE: 5
  port :dmp_stgd1_din => [:dmp_stgd1, :din]
  port :clk => [:dmp_stgd1, :clk]
  port [:dmp_stgd1, :q] => :dmp_stgd1_q
  port :dmp_stgd1_se => [:dmp_stgd1, :se]
  port :dmp_stgd1_si => [:dmp_stgd1, :si]

  instance :itlbacc_stgg, DffreS110, SIZE: 5
  port :itlbacc_stgg_din => [:itlbacc_stgg, :din]
  port :lng_ltncy_rst => [:itlbacc_stgg, :rst]
  port :lng_ltncy_en => [:itlbacc_stgg, :en]
  port :clk => [:itlbacc_stgg, :clk]
  port [:itlbacc_stgg, :q] => :itlbacc_stgg_q
  port :itlbacc_stgg_se => [:itlbacc_stgg, :se]
  port :itlbacc_stgg_si => [:itlbacc_stgg, :si]

  instance :stgw2_itlbctl, DffreS107, SIZE: 1
  port :itlb_rw_index_vld_g => [:stgw2_itlbctl, :din]
  port :tlb_access_rst => [:stgw2_itlbctl, :rst]
  port :tlb_access_en => [:stgw2_itlbctl, :en]
  port :clk => [:stgw2_itlbctl, :clk]
  port [:stgw2_itlbctl, :q] => :itlb_rw_index_vld_pend
  port :stgw2_itlbctl_se => [:stgw2_itlbctl, :se]
  port :stgw2_itlbctl_si => [:stgw2_itlbctl, :si]

  instance :stgw2_itlbdmp, DffreS153, SIZE: 3
  port :stgw2_itlbdmp_din => [:stgw2_itlbdmp, :din]
  port :tlb_access_rst => [:stgw2_itlbdmp, :rst]
  port :tlb_access_en => [:stgw2_itlbdmp, :en]
  port :clk => [:stgw2_itlbdmp, :clk]
  port [:stgw2_itlbdmp, :q] => :stgw2_itlbdmp_q
  port :stgw2_itlbdmp_se => [:stgw2_itlbdmp, :se]
  port :stgw2_itlbdmp_si => [:stgw2_itlbdmp, :si]

  instance :preidmp_d1, DffS0, SIZE: 1
  port :pre_itlb_dmp_actxt => [:preidmp_d1, :din]
  port :clk => [:preidmp_d1, :clk]
  port [:preidmp_d1, :q] => :tlu_itlb_dmp_actxt_g
  port :preidmp_d1_se => [:preidmp_d1, :se]
  port :preidmp_d1_si => [:preidmp_d1, :si]

  instance :stgd1_tlbacc, DffS0, SIZE: 1
  port :tlb_access_en_l => [:stgd1_tlbacc, :din]
  port :clk => [:stgd1_tlbacc, :clk]
  port [:stgd1_tlbacc, :q] => :tlb_access_en_l_d1
  port :stgd1_tlbacc_se => [:stgd1_tlbacc, :se]
  port :stgd1_tlbacc_si => [:stgd1_tlbacc, :si]

  instance :tlb_access, DffreS318, SIZE: 8
  port :tlb_access_din => [:tlb_access, :din]
  port :tlb_access_rst => [:tlb_access, :rst]
  port :tlb_access_en => [:tlb_access, :en]
  port :clk => [:tlb_access, :clk]
  port [:tlb_access, :q] => :tlb_access_q
  port :tlb_access_se => [:tlb_access, :se]
  port :tlb_access_si => [:tlb_access, :si]

  instance :dmpvld_d1, DffS76, SIZE: 2
  port :dmpvld_d1_din => [:dmpvld_d1, :din]
  port :clk => [:dmpvld_d1, :clk]
  port [:dmpvld_d1, :q] => :dmpvld_d1_q
  port :dmpvld_d1_se => [:dmpvld_d1, :se]
  port :dmpvld_d1_si => [:dmpvld_d1, :si]

  instance :stack_d1, DffS0, SIZE: 1
  port :stxa_ack => [:stack_d1, :din]
  port :clk => [:stack_d1, :clk]
  port [:stack_d1, :q] => :tlu_lsu_stxa_ack
  port :stack_d1_se => [:stack_d1, :se]
  port :stack_d1_si => [:stack_d1, :si]

  instance :dmp1_ff, DffreS107, SIZE: 1
  port :tlb_wr_vld_g => [:dmp1_ff, :din]
  port :tlb_admp_rst => [:dmp1_ff, :rst]
  port :tlb_admp_en => [:dmp1_ff, :en]
  port :clk => [:dmp1_ff, :clk]
  port [:dmp1_ff, :q] => :tlb_admp_mode
  port :dmp1_ff_se => [:dmp1_ff, :se]
  port :dmp1_ff_si => [:dmp1_ff, :si]

  instance :admp_d1, DffS0, SIZE: 1
  port :tlb_admp_mode => [:admp_d1, :din]
  port :clk => [:admp_d1, :clk]
  port [:admp_d1, :q] => :tlb_admp_mode_d1
  port :admp_d1_se => [:admp_d1, :se]
  port :admp_d1_si => [:admp_d1, :si]

  instance :dmp2_ff, DffreS107, SIZE: 1
  port :tlb_admp_rst => [:dmp2_ff, :din]
  port :tlb_wr_rst => [:dmp2_ff, :rst]
  port :tlb_admp_rst => [:dmp2_ff, :en]
  port :clk => [:dmp2_ff, :clk]
  port [:dmp2_ff, :q] => :tlb_write_mode
  port :dmp2_ff_se => [:dmp2_ff, :se]
  port :dmp2_ff_si => [:dmp2_ff, :si]

  instance :stg_asyncdvld, DffS0, SIZE: 1
  port :tlu_ldxa_async_data_vld => [:stg_asyncdvld, :din]
  port :clk => [:stg_asyncdvld, :clk]
  port [:stg_asyncdvld, :q] => :tlu_lsu_ldxa_async_data_vld
  port :stg_asyncdvld_se => [:stg_asyncdvld, :se]
  port :stg_asyncdvld_si => [:stg_asyncdvld, :si]

  instance :rps0d_d1, DffS0, SIZE: 1
  port :rps0d_d1_din => [:rps0d_d1, :din]
  port :clk => [:rps0d_d1, :clk]
  port [:rps0d_d1, :q] => :mtest_rdps0_sel
  port :rps0d_d1_se => [:rps0d_d1, :se]
  port :rps0d_d1_si => [:rps0d_d1, :si]

  instance :tsbsize_stgd1, DffS73, SIZE: 4
  port :tsb_size => [:tsbsize_stgd1, :din]
  port :clk => [:tsbsize_stgd1, :clk]
  port [:tsbsize_stgd1, :q] => :tsbsize_stgd1_q
  port :tsbsize_stgd1_se => [:tsbsize_stgd1, :se]
  port :tsbsize_stgd1_si => [:tsbsize_stgd1, :si]

  instance :tsbsplit_stgd1, DffS0, SIZE: 1
  port :tsb_split => [:tsbsplit_stgd1, :din]
  port :clk => [:tsbsplit_stgd1, :clk]
  port [:tsbsplit_stgd1, :q] => :tsb_split_d1
  port :tsbsplit_stgd1_se => [:tsbsplit_stgd1, :se]
  port :tsbsplit_stgd1_si => [:tsbsplit_stgd1, :si]

  instance :ps1_stgd1, DffS0, SIZE: 1
  port :ps1 => [:ps1_stgd1, :din]
  port :clk => [:ps1_stgd1, :clk]
  port [:ps1_stgd1, :q] => :ps1_d1
  port :ps1_stgd1_se => [:ps1_stgd1, :se]
  port :ps1_stgd1_si => [:ps1_stgd1, :si]

  instance :va_stgd1, DffS374, SIZE: 24
  port :va => [:va_stgd1, :din]
  port :clk => [:va_stgd1, :clk]
  port [:va_stgd1, :q] => :va_stgd1_q
  port :va_stgd1_se => [:va_stgd1, :se]
  port :va_stgd1_si => [:va_stgd1, :si]

  instance :ctxtcfg_listen, DffS98, SIZE: 6
  port :tlu_ctxt_cfg_w2 => [:ctxtcfg_listen, :din]
  port :clk => [:ctxtcfg_listen, :clk]
  port :ctxtcfg_listen_se => [:ctxtcfg_listen, :se]
  port :ctxtcfg_listen_si => [:ctxtcfg_listen, :si]

  instance :dptrstate_0, DffreS107, SIZE: 1
  port :dptr_state_din => [:dptrstate_0, :din]
  port :dptrstate_0_rst => [:dptrstate_0, :rst]
  port :dptr0_pg64k_en => [:dptrstate_0, :en]
  port :clk => [:dptrstate_0, :clk]
  port [:dptrstate_0, :q] => :dptr0_pg64k_vld
  port :dptrstate_0_se => [:dptrstate_0, :se]
  port :dptrstate_0_si => [:dptrstate_0, :si]

  instance :dptrstate_1, DffreS107, SIZE: 1
  port :dptr_state_din => [:dptrstate_1, :din]
  port :dptrstate_1_rst => [:dptrstate_1, :rst]
  port :dptr1_pg64k_en => [:dptrstate_1, :en]
  port :clk => [:dptrstate_1, :clk]
  port [:dptrstate_1, :q] => :dptr1_pg64k_vld
  port :dptrstate_1_se => [:dptrstate_1, :se]
  port :dptrstate_1_si => [:dptrstate_1, :si]

  instance :dptrstate_2, DffreS107, SIZE: 1
  port :dptr_state_din => [:dptrstate_2, :din]
  port :dptrstate_2_rst => [:dptrstate_2, :rst]
  port :dptr2_pg64k_en => [:dptrstate_2, :en]
  port :clk => [:dptrstate_2, :clk]
  port [:dptrstate_2, :q] => :dptr2_pg64k_vld
  port :dptrstate_2_se => [:dptrstate_2, :se]
  port :dptrstate_2_si => [:dptrstate_2, :si]

  instance :dptrstate_3, DffreS107, SIZE: 1
  port :dptr_state_din => [:dptrstate_3, :din]
  port :dptrstate_3_rst => [:dptrstate_3, :rst]
  port :dptr3_pg64k_en => [:dptrstate_3, :en]
  port :clk => [:dptrstate_3, :clk]
  port [:dptrstate_3, :q] => :dptr3_pg64k_vld
  port :dptrstate_3_se => [:dptrstate_3, :se]
  port :dptrstate_3_si => [:dptrstate_3, :si]

  instance :zctxtps1_0, DffeS114, SIZE: 3
  port :zctxtps1_0_din => [:zctxtps1_0, :din]
  port :zctxtps1_0_en => [:zctxtps1_0, :en]
  port :clk => [:zctxtps1_0, :clk]
  port [:zctxtps1_0, :q] => :zctxtps1_0_q
  port :zctxtps1_0_se => [:zctxtps1_0, :se]
  port :zctxtps1_0_si => [:zctxtps1_0, :si]

  instance :nzctxtps1_0, DffeS114, SIZE: 3
  port :nzctxtps1_0_din => [:nzctxtps1_0, :din]
  port :nzctxtps1_0_en => [:nzctxtps1_0, :en]
  port :clk => [:nzctxtps1_0, :clk]
  port [:nzctxtps1_0, :q] => :nzctxtps1_0_q
  port :nzctxtps1_0_se => [:nzctxtps1_0, :se]
  port :nzctxtps1_0_si => [:nzctxtps1_0, :si]

  instance :zctxtps1_1, DffeS114, SIZE: 3
  port :zctxtps1_1_din => [:zctxtps1_1, :din]
  port :zctxtps1_1_en => [:zctxtps1_1, :en]
  port :clk => [:zctxtps1_1, :clk]
  port [:zctxtps1_1, :q] => :zctxtps1_1_q
  port :zctxtps1_1_se => [:zctxtps1_1, :se]
  port :zctxtps1_1_si => [:zctxtps1_1, :si]

  instance :nzctxtps1_1, DffeS114, SIZE: 3
  port :nzctxtps1_1_din => [:nzctxtps1_1, :din]
  port :nzctxtps1_1_en => [:nzctxtps1_1, :en]
  port :clk => [:nzctxtps1_1, :clk]
  port [:nzctxtps1_1, :q] => :nzctxtps1_1_q
  port :nzctxtps1_1_se => [:nzctxtps1_1, :se]
  port :nzctxtps1_1_si => [:nzctxtps1_1, :si]

  instance :zctxtps1_2, DffeS114, SIZE: 3
  port :zctxtps1_2_din => [:zctxtps1_2, :din]
  port :zctxtps1_2_en => [:zctxtps1_2, :en]
  port :clk => [:zctxtps1_2, :clk]
  port [:zctxtps1_2, :q] => :zctxtps1_2_q
  port :zctxtps1_2_se => [:zctxtps1_2, :se]
  port :zctxtps1_2_si => [:zctxtps1_2, :si]

  instance :nzctxtps1_2, DffeS114, SIZE: 3
  port :nzctxtps1_2_din => [:nzctxtps1_2, :din]
  port :nzctxtps1_2_en => [:nzctxtps1_2, :en]
  port :clk => [:nzctxtps1_2, :clk]
  port [:nzctxtps1_2, :q] => :nzctxtps1_2_q
  port :nzctxtps1_2_se => [:nzctxtps1_2, :se]
  port :nzctxtps1_2_si => [:nzctxtps1_2, :si]

  instance :zctxtps1_3, DffeS114, SIZE: 3
  port :zctxtps1_3_din => [:zctxtps1_3, :din]
  port :zctxtps1_3_en => [:zctxtps1_3, :en]
  port :clk => [:zctxtps1_3, :clk]
  port [:zctxtps1_3, :q] => :zctxtps1_3_q
  port :zctxtps1_3_se => [:zctxtps1_3, :se]
  port :zctxtps1_3_si => [:zctxtps1_3, :si]

  instance :nzctxtps1_3, DffeS114, SIZE: 3
  port :nzctxtps1_3_din => [:nzctxtps1_3, :din]
  port :nzctxtps1_3_en => [:nzctxtps1_3, :en]
  port :clk => [:nzctxtps1_3, :clk]
  port [:nzctxtps1_3, :q] => :nzctxtps1_3_q
  port :nzctxtps1_3_se => [:nzctxtps1_3, :se]
  port :nzctxtps1_3_si => [:nzctxtps1_3, :si]

  instance :nctxt_stgg, DffS0, SIZE: 1
  port :lsu_tlu_nucleus_ctxt_m => [:nctxt_stgg, :din]
  port :clk => [:nctxt_stgg, :clk]
  port [:nctxt_stgg, :q] => :nucleus_ctxt_g
  port :nctxt_stgg_se => [:nctxt_stgg, :se]
  port :nctxt_stgg_si => [:nctxt_stgg, :si]

  instance :tlz_stgm, DffS0, SIZE: 1
  port :thread_tl_zero_e => [:tlz_stgm, :din]
  port :clk => [:tlz_stgm, :clk]
  port [:tlz_stgm, :q] => :thread_tl_zero_m
  port :tlz_stgm_se => [:tlz_stgm, :se]
  port :tlz_stgm_si => [:tlz_stgm, :si]

  instance :pam_stgm, DffS0, SIZE: 1
  port :pstate_am_e => [:pam_stgm, :din]
  port :clk => [:pam_stgm, :clk]
  port [:pam_stgm, :q] => :pstate_am_m
  port :pam_stgm_se => [:pam_stgm, :se]
  port :pam_stgm_si => [:pam_stgm, :si]

  instance :err_inj, DffS73, SIZE: 4
  port :err_inj_ack => [:err_inj, :din]
  port :clk => [:err_inj, :clk]
  port [:err_inj, :q] => :err_inj_q
  port :err_inj_se => [:err_inj, :se]
  port :err_inj_si => [:err_inj, :si]

  behavior do
    clk <= rclk
    local_flush_w <= (((ifu_tlu_flush_w | lsu_mmu_defr_trp_taken_g) | tlu_mmu_early_flush_pipe_w) | lsu_mmu_early_flush_w)
    flush_w_inst_vld_m <= (ifu_tlu_inst_vld_m & (~(lsu_mmu_flush_pipe_w & (thrid_m == thrid_g))))
    priority_squash_m <= (((ifu_mmu_trap_m | ffu_tlu_ill_inst_m) | exu_lsu_priority_trap_m) | spu_tlu_rsrv_illgl_m)
    trp_vld_m <= (flush_w_inst_vld_m & (~priority_squash_m))
    ld_inst_g <= ((ld_inst_unflushed & inst_vld_g) & (~local_flush_w))
    st_inst_g <= (((st_inst_unflushed & inst_vld_g) & (~local_flush_w)) & (~(dmmu_sync_illgl_va_g | immu_sync_illgl_va_g)))
    thread0_sel_g <= ((~thrid_g[1]) & (~thrid_g[0]))
    thread1_sel_g <= ((~thrid_g[1]) & thrid_g[0])
    thread2_sel_g <= (thrid_g[1] & (~thrid_g[0]))
    thread3_sel_g <= (thrid_g[1] & thrid_g[0])
    va_54_eq_0 <= ((~early_va_m[5]) & (~early_va_m[4]))
    va_54_eq_1 <= ((~early_va_m[5]) & early_va_m[4])
    va_54_eq_2 <= (early_va_m[5] & (~early_va_m[4]))
    va_54_eq_3 <= (early_va_m[5] & early_va_m[4])
    sehold_d1 <= (sehold_out & (~rst_tri_en))
    ldxa_l1mx1_sel3 <= (((dmmu_decode_asi58_m | immu_decode_asi50_m) & va_54_eq_3) & (~rst_tri_en))
    dmmu_sync_fsr_m_sel <= ((dmmu_decode_asi58_m & va_54_eq_1) | rst_tri_en)
    dmmu_sync_far_m_sel <= ((dmmu_decode_asi58_m & va_54_eq_2) & (~rst_tri_en))
    immu_sync_fsr_m_sel <= ((immu_decode_asi50_m & va_54_eq_1) & (~rst_tri_en))
    ldxa_l1mx2_sel3 <= ((((dmmu_zctxt_cfg_m | dmmu_nzctxt_cfg_m) | immu_zctxt_cfg_m) | immu_nzctxt_cfg_m) & (~rst_tri_en))
    flush_mmuasi_wr <= (ifu_tlu_flush_w | lsu_mmu_defr_trp_taken_g)
    immu_miss_vld_g <= (immu_miss_g & inst_vld_g)
    dmra_lng_lat_rd <= (((dmmu_data_in_en | dmmu_data_access_en) & tlb_st_inst_g) & (~ifu_lsu_memref_d))
    imra_lng_lat_rd <= (((immu_data_in_en | immu_data_access_en) & tlb_st_inst_g) & (~ifu_lsu_memref_d))
    dmra_ldst <= ((dmmu_tag_access_en | dmmu_tsb_en) | dmmu_ctxt_cfg_en)
    imra_ldst <= ((immu_tag_access_en | immu_tsb_en) | immu_ctxt_cfg_en)
    _dmra_wr_g_1 = ((((lsu_tlu_dmmu_miss_g | lsu_tlu_daccess_excptn_g) | lsu_tlu_daccess_prot_g) & trp_vld_g) & (~flush_mmuasi_wr))
    dmra_wr_g <= ((dmra_ldst & st_inst_g) | _dmra_wr_g_1)
    isfsr_trap <= reduce_or(isfsr_trp_wr)
    imra_wr_g <= (((imra_ldst & st_inst_g) | (immu_miss_vld_g & (~flush_mmuasi_wr))) | isfsr_trap)
    iside_mra_access_rd <= (((~dmra_rw_d) & (~(imra_lng_lat_rd | dmra_lng_lat_rd))) | imra_lng_lat_rd)
    iside_mra_access_wr <= imra_wr_g
    mra_raccess_tid <= mux((dmra_lng_lat_rd | imra_lng_lat_rd), tlb_access_tid_g, thrid_d)
    _idside_nzctxt_accwr_early_m_2 = (((dmmu_nzctxt_cfg_en_m | immu_nzctxt_cfg_en_m) | dmmu_nzctxt_ps0_tsb_en_m) | immu_nzctxt_ps0_tsb_en_m)
    idside_nzctxt_accwr_early_m <= (((_idside_nzctxt_accwr_early_m_2 | dmmu_nzctxt_ps1_tsb_en_m) | immu_nzctxt_ps1_tsb_en_m) & st_inst_m)
    _idside_nzctxt_access_wr_3 = ((((lsu_tlu_daccess_excptn_g | lsu_tlu_daccess_prot_g) | lsu_tlu_dmmu_miss_g) | immu_miss_g) | isfsr_trap)
    _idside_nzctxt_access_wr_4 = ((((dmmu_tag_access_en | immu_tag_access_en) & st_inst_unflushed) & (~tag_access_nctxt_g)) | ((_idside_nzctxt_access_wr_3 & inst_vld_g) & (~tag_access_nctxt_g)))
    idside_nzctxt_access_wr <= (_idside_nzctxt_access_wr_4 | (idside_nzctxt_accwr_early_g & st_wr_g))
    idside_nzctxt_access_rd <= ((idmra_nzctxt_rd_d | (idmra_fault_rd_d & (~tacc_nctxt))) | ((dmra_lng_lat_rd | imra_lng_lat_rd) & (~tacc_anctxt)))
    mra_wr_ptr <= cat(thrid_g, idside_nzctxt_access_wr, iside_mra_access_wr)
    mra_rd_ptr <= cat(mra_raccess_tid, idside_nzctxt_access_rd, iside_mra_access_rd)
    mra_wr_vld <= (dmra_wr_g | imra_wr_g)
    mra_rd_vld <= ((idmra_rd_d | dmra_lng_lat_rd) | imra_lng_lat_rd)
    dmmu_ctxt_cfg_en <= (dmmu_zctxt_cfg_en | dmmu_nzctxt_cfg_en)
    immu_ctxt_cfg_en <= (immu_zctxt_cfg_en | immu_nzctxt_cfg_en)
    st_wr_g <= (st_inst_unflushed & (~local_flush_w))
    mra_itag_acc_en <= (((immu_tag_access_en & st_wr_g) | immu_miss_g) | isfsr_trap)
    mra_dtag_acc_en <= ((((dmmu_tag_access_en & st_wr_g) | lsu_tlu_dmmu_miss_g) | lsu_tlu_daccess_excptn_g) | lsu_tlu_daccess_prot_g)
    _mra_field1_en_5 = (((dmmu_zctxt_ps0_tsb_en | immu_zctxt_ps0_tsb_en) | dmmu_nzctxt_ps0_tsb_en) | immu_nzctxt_ps0_tsb_en)
    mra_field1_en <= (_mra_field1_en_5 & st_wr_g)
    _mra_field2_en_6 = (((dmmu_zctxt_ps1_tsb_en | immu_zctxt_ps1_tsb_en) | dmmu_nzctxt_ps1_tsb_en) | immu_nzctxt_ps1_tsb_en)
    mra_field2_en <= (_mra_field2_en_6 & st_wr_g)
    mra_field3_en <= (mra_itag_acc_en | mra_dtag_acc_en)
    mra_field4_en <= ((dmmu_ctxt_cfg_en | immu_ctxt_cfg_en) & st_wr_g)
    tag_access_wdata_ctxt <= mux(tag_access_wdata_sel_2_2, lsu_tlu_st_rs3_data_b12t0_g, tlu_tag_access_ctxt_g)
    tag_access_nctxt_g <= (tag_access_wdata_ctxt == lit(0, width: 13))
    itacc_nctxt <= mux(thread0_d, itacc_nctxt0, mux(thread1_d, itacc_nctxt1, mux(thread2_d, itacc_nctxt2, itacc_nctxt3)))
    dtacc_nctxt <= mux(thread0_d, dtacc_nctxt0, mux(thread1_d, dtacc_nctxt1, mux(thread2_d, dtacc_nctxt2, dtacc_nctxt3)))
    tacc_nctxt <= mux(iside_mra_access_rd, itacc_nctxt, dtacc_nctxt)
    itacc_anctxt <= mux(thread0_async_g, itacc_nctxt0, mux(thread1_async_g, itacc_nctxt1, mux(thread2_async_g, itacc_nctxt2, itacc_nctxt3)))
    dtacc_anctxt <= mux(thread0_async_g, dtacc_nctxt0, mux(thread1_async_g, dtacc_nctxt1, mux(thread2_async_g, dtacc_nctxt2, dtacc_nctxt3)))
    tacc_anctxt <= mux(imra_lng_lat_rd, itacc_anctxt, dtacc_anctxt)
    tlu_int_asi_load <= (ld_inst_g & alt_space_g)
    tlu_int_asi_store <= (st_inst_g & alt_space_g)
    tlu_int_asi_thrid <= thrid_g
    tlu_int_asi_vld <= alt_space_g
    dmmu_inv_all_asi <= (cat(lsu_tlu_tlb_asi_state_m, lsu_tlu_tlb_ldst_va_m[7..0]) == lit(0x6008, width: 16))
    _dmmu_async_supported_asi_m_7 = ((lsu_tlu_tlb_asi_state_m == lit(92, width: 8)) | (lsu_tlu_tlb_asi_state_m == lit(96, width: 8)))
    _dmmu_async_supported_asi_m_8 = ((_dmmu_async_supported_asi_m_7 | (lsu_tlu_tlb_asi_state_m == lit(93, width: 8))) | (lsu_tlu_tlb_asi_state_m == lit(94, width: 8)))
    dmmu_async_supported_asi_m <= ((_dmmu_async_supported_asi_m_8 | (lsu_tlu_tlb_asi_state_m == lit(95, width: 8))) & tlb_ldst_inst_m)
    _dmmu_async_illgl_va_g_9 = ((((dmmu_data_in_en | dmmu_invalidate_all_en) | immu_invalidate_all_en) | dmmu_data_access_en) | dmmu_tag_read_en)
    dmmu_async_illgl_va_g <= (dmmu_async_supported_asi & (~(_dmmu_async_illgl_va_g_9 | dmmu_demap_en)))
    immu_inv_all_asi <= (cat(lsu_tlu_tlb_asi_state_m, lsu_tlu_tlb_ldst_va_m[7..0]) == lit(0x6000, width: 16))
    _immu_async_supported_asi_m_10 = ((lsu_tlu_tlb_asi_state_m == lit(84, width: 8)) | (lsu_tlu_tlb_asi_state_m == lit(96, width: 8)))
    _immu_async_supported_asi_m_11 = ((_immu_async_supported_asi_m_10 | (lsu_tlu_tlb_asi_state_m == lit(85, width: 8))) | (lsu_tlu_tlb_asi_state_m == lit(86, width: 8)))
    immu_async_supported_asi_m <= ((_immu_async_supported_asi_m_11 | (lsu_tlu_tlb_asi_state_m == lit(87, width: 8))) & tlb_ldst_inst_m)
    _immu_async_illgl_va_g_12 = ((((immu_data_in_en | immu_data_access_en) | immu_tag_read_en) | immu_demap_en) | immu_invalidate_all_en)
    immu_async_illgl_va_g <= (immu_async_supported_asi & (~(_immu_async_illgl_va_g_12 | dmmu_invalidate_all_en)))
    thread0_d <= ((~thrid_d[1]) & (~thrid_d[0]))
    thread1_d <= ((~thrid_d[1]) & thrid_d[0])
    thread2_d <= (thrid_d[1] & (~thrid_d[0]))
    thread3_d <= (thrid_d[1] & thrid_d[0])
    asi_reg_state <= mux(thread0_d, asi_reg0_d1, mux(thread1_d, asi_reg1_d1, mux(thread2_d, asi_reg2_d1, asi_reg3_d1)))
    imm_asi_vld_d <= (~ifu_lsu_imm_asi_d[8])
    asi_state_d <= mux(imm_asi_vld_d, ifu_lsu_imm_asi_d[7..0], asi_reg_state)
    _idmra_rd_d_13 = (((asi_state_d[6..4] == lit(5, width: 3)) | (asi_state_d[6..4] == lit(3, width: 3))) & ifu_tlu_alt_space_d)
    idmra_rd_d <= (_idmra_rd_d_13 & ifu_lsu_memref_d)
    _dmra_rw_d_14 = (((asi_state_d[3..0] == lit(1, width: 4)) | (asi_state_d[3..0] == lit(2, width: 4))) & asi_state_d[5])
    _dmra_rw_d_15 = (((asi_state_d[3..0] == lit(8, width: 4)) | _dmra_rw_d_14) | (asi_state_d[3..0] == lit(9, width: 4)))
    dmra_rw_d <= ((_dmra_rw_d_15 | (asi_state_d[3..0] == lit(10, width: 4))) | (asi_state_d[2..0] == lit(3, width: 3)))
    _idmra_nzctxt_rd_d_16 = (((asi_state_d[3..0] == lit(9, width: 4)) | (asi_state_d[3..0] == lit(10, width: 4))) | (asi_state_d[3..0] == lit(11, width: 4)))
    _idmra_nzctxt_rd_d_17 = ((_idmra_nzctxt_rd_d_16 | (asi_state_d[3..0] == lit(13, width: 4))) | (asi_state_d[3..0] == lit(14, width: 4)))
    _idmra_nzctxt_rd_d_18 = ((asi_state_d[7..4] == lit(3, width: 4)) & (_idmra_nzctxt_rd_d_17 | (asi_state_d[3..0] == lit(15, width: 4))))
    idmra_nzctxt_rd_d <= ((_idmra_nzctxt_rd_d_18 & ifu_tlu_alt_space_d) & ifu_lsu_memref_d)
    _idmra_fault_rd_d_19 = (((asi_state_d[3..0] == lit(8, width: 4)) | (asi_state_d[3..0] == lit(9, width: 4))) | (asi_state_d[3..0] == lit(10, width: 4)))
    _idmra_fault_rd_d_20 = ((_idmra_fault_rd_d_19 | (asi_state_d[3..0] == lit(11, width: 4))) | (asi_state_d[3..0] == lit(0, width: 4)))
    _idmra_fault_rd_d_21 = ((_idmra_fault_rd_d_20 | (asi_state_d[3..0] == lit(1, width: 4))) | (asi_state_d[3..0] == lit(2, width: 4)))
    idmra_fault_rd_d <= ((((asi_state_d[7..4] == lit(5, width: 4)) & _idmra_fault_rd_d_21) & ifu_tlu_alt_space_d) & ifu_lsu_memref_d)
    dmmu_decode_asi58_e <= (((asi_state_e == lit(88, width: 8)) & alt_space_e) & memref_e)
    dmmu_8k_ptr_e <= (((asi_state_e == lit(89, width: 8)) & alt_space_e) & memref_e)
    dmmu_64k_ptr_e <= (((asi_state_e == lit(90, width: 8)) & alt_space_e) & memref_e)
    dmmu_direct_ptr_e <= (((asi_state_e == lit(91, width: 8)) & alt_space_e) & memref_e)
    dmmu_zctxt_ps0_tsb_e <= (((asi_state_e == lit(49, width: 8)) & alt_space_e) & memref_e)
    dmmu_zctxt_ps1_tsb_e <= (((asi_state_e == lit(50, width: 8)) & alt_space_e) & memref_e)
    dmmu_nzctxt_ps0_tsb_e <= (((asi_state_e == lit(57, width: 8)) & alt_space_e) & memref_e)
    dmmu_nzctxt_ps1_tsb_e <= (((asi_state_e == lit(58, width: 8)) & alt_space_e) & memref_e)
    dmmu_zctxt_cfg_e <= (((asi_state_e == lit(51, width: 8)) & alt_space_e) & memref_e)
    dmmu_nzctxt_cfg_e <= (((asi_state_e == lit(59, width: 8)) & alt_space_e) & memref_e)
    immu_decode_asi50_e <= (((asi_state_e == lit(80, width: 8)) & alt_space_e) & memref_e)
    immu_8k_ptr_e <= (((asi_state_e == lit(81, width: 8)) & alt_space_e) & memref_e)
    immu_64k_ptr_e <= (((asi_state_e == lit(82, width: 8)) & alt_space_e) & memref_e)
    immu_zctxt_ps0_tsb_e <= (((asi_state_e == lit(53, width: 8)) & alt_space_e) & memref_e)
    immu_zctxt_ps1_tsb_e <= (((asi_state_e == lit(54, width: 8)) & alt_space_e) & memref_e)
    immu_nzctxt_ps0_tsb_e <= (((asi_state_e == lit(61, width: 8)) & alt_space_e) & memref_e)
    immu_nzctxt_ps1_tsb_e <= (((asi_state_e == lit(62, width: 8)) & alt_space_e) & memref_e)
    immu_zctxt_cfg_e <= (((asi_state_e == lit(55, width: 8)) & alt_space_e) & memref_e)
    immu_nzctxt_cfg_e <= (((asi_state_e == lit(63, width: 8)) & alt_space_e) & memref_e)
    dmmu_tag_target_en_m <= (dmmu_decode_asi58_m & (early_va_m == lit(0, width: 8)))
    dmmu_tag_access_en_m <= (dmmu_decode_asi58_m & (early_va_m == lit(48, width: 8)))
    dmmu_sync_fsr_en_m <= (dmmu_decode_asi58_m & (early_va_m == lit(24, width: 8)))
    dmmu_sync_far_en_m <= (dmmu_decode_asi58_m & (early_va_m == lit(32, width: 8)))
    dmmu_zctxt_ps0_tsb_en_m <= (dmmu_zctxt_ps0_tsb_m & (early_va_m == lit(0, width: 8)))
    dmmu_zctxt_ps1_tsb_en_m <= (dmmu_zctxt_ps1_tsb_m & (early_va_m == lit(0, width: 8)))
    dmmu_nzctxt_ps0_tsb_en_m <= (dmmu_nzctxt_ps0_tsb_m & (early_va_m == lit(0, width: 8)))
    dmmu_nzctxt_ps1_tsb_en_m <= (dmmu_nzctxt_ps1_tsb_m & (early_va_m == lit(0, width: 8)))
    dmmu_zctxt_cfg_en_m <= (dmmu_zctxt_cfg_m & (early_va_m == lit(0, width: 8)))
    dmmu_nzctxt_cfg_en_m <= (dmmu_nzctxt_cfg_m & (early_va_m == lit(0, width: 8)))
    dmmu_8k_ptr_en_m <= (dmmu_8k_ptr_m & (early_va_m == lit(0, width: 8)))
    dmmu_64k_ptr_en_m <= (dmmu_64k_ptr_m & (early_va_m == lit(0, width: 8)))
    dmmu_direct_ptr_en_m <= (dmmu_direct_ptr_m & (early_va_m == lit(0, width: 8)))
    _dmmu_sync_supported_asi_e_22 = ((((dmmu_decode_asi58_e | dmmu_zctxt_ps0_tsb_e) | dmmu_zctxt_ps1_tsb_e) | dmmu_nzctxt_ps0_tsb_e) | dmmu_nzctxt_ps1_tsb_e)
    _dmmu_sync_supported_asi_e_23 = ((((_dmmu_sync_supported_asi_e_22 | dmmu_zctxt_cfg_e) | dmmu_nzctxt_cfg_e) | dmmu_8k_ptr_e) | dmmu_64k_ptr_e)
    dmmu_sync_supported_asi_e <= (_dmmu_sync_supported_asi_e_23 | dmmu_direct_ptr_e)
    _dmmu_sync_illgl_va_m_24 = ((((dmmu_tag_target_en_m | dmmu_tag_access_en_m) | dmmu_sync_fsr_en_m) | dmmu_sync_far_en_m) | dmmu_tsb_en_m)
    _dmmu_sync_illgl_va_m_25 = ((((_dmmu_sync_illgl_va_m_24 | dmmu_ctxt_cfg_en_m) | dmmu_8k_ptr_en_m) | dmmu_64k_ptr_en_m) | dmmu_direct_ptr_en_m)
    dmmu_sync_illgl_va_m <= (dmmu_sync_supported_asi_m & (~_dmmu_sync_illgl_va_m_25))
    dmmu_tsb_en_m <= (((dmmu_zctxt_ps0_tsb_en_m | dmmu_zctxt_ps1_tsb_en_m) | dmmu_nzctxt_ps0_tsb_en_m) | dmmu_nzctxt_ps1_tsb_en_m)
    dmmu_ctxt_cfg_en_m <= (dmmu_zctxt_cfg_en_m | dmmu_nzctxt_cfg_en_m)
    immu_tag_target_en_m <= (immu_decode_asi50_m & (early_va_m == lit(0, width: 8)))
    immu_tag_access_en_m <= (immu_decode_asi50_m & (early_va_m == lit(48, width: 8)))
    immu_sync_fsr_en_m <= (immu_decode_asi50_m & (early_va_m == lit(24, width: 8)))
    immu_zctxt_ps0_tsb_en_m <= (immu_zctxt_ps0_tsb_m & (early_va_m == lit(0, width: 8)))
    immu_zctxt_ps1_tsb_en_m <= (immu_zctxt_ps1_tsb_m & (early_va_m == lit(0, width: 8)))
    immu_nzctxt_ps0_tsb_en_m <= (immu_nzctxt_ps0_tsb_m & (early_va_m == lit(0, width: 8)))
    immu_nzctxt_ps1_tsb_en_m <= (immu_nzctxt_ps1_tsb_m & (early_va_m == lit(0, width: 8)))
    immu_zctxt_cfg_en_m <= (immu_zctxt_cfg_m & (early_va_m == lit(0, width: 8)))
    immu_nzctxt_cfg_en_m <= (immu_nzctxt_cfg_m & (early_va_m == lit(0, width: 8)))
    immu_8k_ptr_en_m <= (immu_8k_ptr_m & (early_va_m == lit(0, width: 8)))
    immu_64k_ptr_en_m <= (immu_64k_ptr_m & (early_va_m == lit(0, width: 8)))
    immu_tsb_en_m <= (((immu_zctxt_ps0_tsb_en_m | immu_zctxt_ps1_tsb_en_m) | immu_nzctxt_ps0_tsb_en_m) | immu_nzctxt_ps1_tsb_en_m)
    immu_ctxt_cfg_en_m <= (immu_zctxt_cfg_en_m | immu_nzctxt_cfg_en_m)
    _immu_sync_supported_asi_e_26 = ((((immu_decode_asi50_e | immu_zctxt_ps0_tsb_e) | immu_zctxt_ps1_tsb_e) | immu_nzctxt_ps0_tsb_e) | immu_nzctxt_ps1_tsb_e)
    immu_sync_supported_asi_e <= ((((_immu_sync_supported_asi_e_26 | immu_zctxt_cfg_e) | immu_nzctxt_cfg_e) | immu_8k_ptr_e) | immu_64k_ptr_e)
    _immu_sync_illgl_va_m_27 = ((((immu_tag_target_en_m | immu_tag_access_en_m) | immu_sync_fsr_en_m) | immu_tsb_en_m) | immu_ctxt_cfg_en_m)
    immu_sync_illgl_va_m <= (immu_sync_supported_asi_m & (~((_immu_sync_illgl_va_m_27 | immu_8k_ptr_en_m) | immu_64k_ptr_en_m)))
    dmmu_tsb_en <= (((dmmu_zctxt_ps0_tsb_en | dmmu_zctxt_ps1_tsb_en) | dmmu_nzctxt_ps0_tsb_en) | dmmu_nzctxt_ps1_tsb_en)
    tlb_ldst_inst_m <= (lsu_tlu_tlb_ld_inst_m | lsu_tlu_tlb_st_inst_m)
    dmmu_data_in_en_m <= ((cat(lsu_tlu_tlb_asi_state_m, lsu_tlu_tlb_ldst_va_m[7..0]) == lit(0x5c00, width: 16)) & tlb_ldst_inst_m)
    dmmu_invalidate_all_en_m <= (dmmu_inv_all_asi & tlb_ldst_inst_m)
    dmmu_data_access_en_m <= ((lsu_tlu_tlb_asi_state_m == lit(93, width: 8)) & tlb_ldst_inst_m)
    dmmu_tag_read_en_m <= ((lsu_tlu_tlb_asi_state_m == lit(94, width: 8)) & tlb_ldst_inst_m)
    dmmu_demap_en_m <= ((lsu_tlu_tlb_asi_state_m == lit(95, width: 8)) & tlb_ldst_inst_m)
    tlu_lng_ltncy_en_l <= ((~lng_ltncy_en_d1) | sehold)
    lng_ltncy_en <= (lsu_tlu_tlb_st_inst_m | lsu_tlu_tlb_ld_inst_m)
    _lng_ltncy_rst_28 = (tlb_st_inst_unflushed & (~(((dmmu_data_in_en | dmmu_data_access_en) | immu_data_in_en) | immu_data_access_en)))
    _lng_ltncy_rst_29 = ((tlb_ld_inst_unflushed | tlb_st_inst_unflushed) & (dmmu_async_illgl_va_g | immu_async_illgl_va_g))
    _lng_ltncy_rst_30 = ((((tlb_ld_inst_unflushed | _lng_ltncy_rst_28) | dmra_lng_lat_rd) | imra_lng_lat_rd) | _lng_ltncy_rst_29)
    lng_ltncy_rst <= (_lng_ltncy_rst_30 | (~rst_l))
    tlb_st_inst_g <= (tlb_st_inst_unflushed & (~(dmmu_async_illgl_va_g | immu_async_illgl_va_g)))
    tlb_ld_inst_g <= (tlb_ld_inst_unflushed & (~(dmmu_async_illgl_va_g | immu_async_illgl_va_g)))
    dmmu_any_sfsr_wr <= (dmmu_sync_fsr_en & st_inst_g)
    dmmu_sfsr_wr_en_l <= (~(dsfsr_asi_wr_en | (dmmu_sfsr_trp_wr & (~priority_squash_g).replicate(4))))
    dmmu_data_in_wr_en <= (dmmu_data_in_en & tlb_st_inst_g)
    dmmu_data_access_wr_en <= (dmmu_data_access_en & tlb_st_inst_g)
    dmmu_data_access_rd_en <= (dmmu_data_access_en & tlb_ld_inst_g)
    dmmu_tag_read_rd_en <= (dmmu_tag_read_en & tlb_ld_inst_g)
    dtlb_rw_index_vld_g <= ((dmmu_data_access_rd_en | dmmu_data_access_wr_en) | dmmu_tag_read_rd_en)
    dtlb_wr_vld_g <= ((dmmu_data_in_wr_en | dmmu_data_access_wr_en) & (~ifu_lsu_memref_d))
    tlb_rd_mode <= (((tlu_itlb_tag_rd_g | tlu_itlb_data_rd_g) | tlu_dtlb_tag_rd_g) | tlu_dtlb_data_rd_g)
    tlu_dtlb_rw_index_vld_g <= (dtlb_rw_index_vld_g | dtlb_rw_index_vld_pend)
    tlu_dtlb_rw_index_g <= ((tlb_ldst_va_g[5..0] & (~((tlb_admp_mode | tlb_write_mode) | tlb_rd_mode_d1)).replicate(6)) | dtlb_rw_index_pend)
    demap_pctxt <= ((~tlb_ldst_va_g[2]) & (~tlb_ldst_va_g[1]))
    demap_sctxt <= ((~tlb_ldst_va_g[2]) & tlb_ldst_va_g[1])
    demap_nctxt <= (tlb_ldst_va_g[2] & (~tlb_ldst_va_g[1]))
    demap_resrv <= ((tlb_ldst_va_g[2] & tlb_ldst_va_g[1]) | (tlb_ldst_va_g[4] & tlb_ldst_va_g[3]))
    ddemap_by_page <= ((dmmu_demap_en & (~tlb_ldst_va_g[4])) & (~tlb_ldst_va_g[3]))
    ddemap_by_ctxt <= ((dmmu_demap_en & (~tlb_ldst_va_g[4])) & tlb_ldst_va_g[3])
    ddemap_all <= ((dmmu_demap_en & tlb_ldst_va_g[4]) & (~tlb_ldst_va_g[3]))
    ddemap_vld <= (((ddemap_by_page | ddemap_by_ctxt) & (~demap_resrv)) | ddemap_all)
    dmmu_inv_all_g <= (dmmu_invalidate_all_en & tlb_st_inst_g)
    idtlb_dmp_thrid_pend <= tlb_access_tid_g
    ldst_asi_tid <= mux(((lsu_tlu_dtlb_done | dmmu_async_illgl_va_g) | immu_async_illgl_va_g), idtlb_dmp_thrid_pend, thrid_g)
    tlu_dtlb_invalidate_all_g <= (dmmu_inv_all_g | (dmmu_inv_all_pend & (~dtlb_done_d1)))
    pre_dtlb_dmp_all <= ((ddemap_all | dtlb_dmp_all_pend) & (~tlu_admp_key_sel))
    pre_dtlb_dmp_pctxt <= (dtlb_dmp_pctxt_pend & (~tlu_admp_key_sel))
    pre_dtlb_dmp_sctxt <= (dtlb_dmp_sctxt_pend & (~tlu_admp_key_sel))
    pre_dtlb_dmp_nctxt <= (dtlb_dmp_nctxt_pend & (~tlu_admp_key_sel))
    pre_dtlb_dmp_actxt <= tlu_admp_key_sel
    tlu_idtlb_dmp_thrid_g <= (tlb_access_tid_g | idtlb_dmp_thrid_pend)
    immu_tsb_en <= (((immu_zctxt_ps0_tsb_en | immu_zctxt_ps1_tsb_en) | immu_nzctxt_ps0_tsb_en) | immu_nzctxt_ps1_tsb_en)
    immu_data_in_en_m <= ((cat(lsu_tlu_tlb_asi_state_m, lsu_tlu_tlb_ldst_va_m[7..0]) == lit(0x5400, width: 16)) & tlb_ldst_inst_m)
    immu_invalidate_all_en_m <= (immu_inv_all_asi & tlb_ldst_inst_m)
    immu_data_access_en_m <= ((lsu_tlu_tlb_asi_state_m == lit(85, width: 8)) & tlb_ldst_inst_m)
    immu_tag_read_en_m <= ((lsu_tlu_tlb_asi_state_m == lit(86, width: 8)) & tlb_ldst_inst_m)
    immu_demap_en_m <= ((lsu_tlu_tlb_asi_state_m == lit(87, width: 8)) & tlb_ldst_inst_m)
    immu_any_sfsr_wr <= (immu_sync_fsr_en & st_inst_g)
    immu_sfsr_wr_en_l <= (~(isfsr_trp_wr | isfsr_asi_wr_en))
    immu_data_in_wr_en <= (immu_data_in_en & tlb_st_inst_g)
    immu_data_access_wr_en <= (immu_data_access_en & tlb_st_inst_g)
    immu_data_access_rd_en <= (immu_data_access_en & tlb_ld_inst_g)
    immu_tag_read_rd_en <= (immu_tag_read_en & tlb_ld_inst_g)
    itlb_rw_index_vld_g <= ((immu_data_access_rd_en | immu_data_access_wr_en) | immu_tag_read_rd_en)
    itlb_wr_vld_g <= ((immu_data_in_wr_en | immu_data_access_wr_en) & (~ifu_lsu_memref_d))
    tlu_itlb_rw_index_vld_g <= (itlb_rw_index_vld_g | (itlb_rw_index_vld_pend & (~itlb_done_d1)))
    tlu_itlb_rw_index_g <= tlu_dtlb_rw_index_g
    idemap_by_page <= ((immu_demap_en & (~tlb_ldst_va_g[4])) & (~tlb_ldst_va_g[3]))
    idemap_by_ctxt <= ((immu_demap_en & (~tlb_ldst_va_g[4])) & tlb_ldst_va_g[3])
    idemap_all <= ((immu_demap_en & tlb_ldst_va_g[4]) & (~tlb_ldst_va_g[3]))
    idemap_vld <= (((idemap_by_page | idemap_by_ctxt) & (~(demap_resrv | demap_sctxt))) | idemap_all)
    immu_inv_all_g <= (immu_invalidate_all_en & tlb_st_inst_g)
    tlu_itlb_dmp_all_g <= ((idemap_all | itlb_dmp_all_pend) & (~tlu_admp_key_sel))
    tlu_itlb_invalidate_all_g <= (immu_inv_all_g | (immu_inv_all_pend & (~itlb_done_d1)))
    tlu_itlb_dmp_pctxt_g <= tlu_dtlb_dmp_pctxt_g
    pre_itlb_dmp_actxt <= tlu_admp_key_sel
    tlu_itlb_dmp_nctxt_g <= tlu_dtlb_dmp_nctxt_g
    _tlu_dmp_key_vld_g_31 = mux((ddemap_all | idemap_all), lit(1, width: 5), mux(tlb_ldst_va_g[6], lit(31, width: 5), lit(30, width: 5)))
    tlu_dmp_key_vld_g <= mux((ddemap_by_ctxt | idemap_by_ctxt), lit(0, width: 5), _tlu_dmp_key_vld_g_31)
    tlu_tte_real_g <= (tlb_ldst_va_g[6] & (~(ddemap_by_ctxt | idemap_by_ctxt)))
    _tlb_access_en_32 = ((((itlb_wr_vld_g | immu_data_access_rd_en) | immu_tag_read_rd_en) | dtlb_wr_vld_g) | dmmu_data_access_rd_en)
    tlb_access_en <= (((((_tlb_access_en_32 | dmmu_tag_read_rd_en) | idemap_vld) | ddemap_vld) | immu_inv_all_g) | dmmu_inv_all_g)
    tlb_access_en_l <= (~tlb_access_en)
    tlb_access_rst <= ((~rst_l) | ((lsu_tlu_dtlb_done | ifu_tlu_itlb_done) & (~(tlb_admp_mode | tlb_admp_mode_d1))))
    tlb_access_rst_l <= (~tlb_access_rst)
    tlu_tlb_access_en_l_d1 <= (tlb_access_en_l_d1 | sehold)
    itlb_tag_rd_en <= (immu_tag_read_rd_en | immu_data_access_rd_en)
    dtlb_tag_rd_en <= (dmmu_tag_read_rd_en | dmmu_data_access_rd_en)
    tlu_dtlb_rd_done <= (lsu_tlu_dtlb_done & (dtlb_data_rd_pend | dtlb_tag_rd_pend))
    itlb_wr_vld_unmsked <= (itlb_wr_vld_g | (itlb_wr_pend & (~itlb_done_d1)))
    pre_itlb_wr_vld_g <= ((itlb_wr_pend & (~itlb_done_d1)) & tlb_write_mode)
    tlu_itlb_wr_vld_g <= pre_itlb_wr_vld_g
    tlu_itlb_data_rd_g <= (immu_data_access_rd_en | (itlb_data_rd_pend & (~itlb_done_d1)))
    tlu_itlb_tag_rd_g <= ((immu_tag_read_rd_en | immu_data_access_rd_en) | (itlb_tag_rd_pend & (~itlb_done_d1)))
    dtlb_wr_vld_unmsked <= (dtlb_wr_vld_g | (dtlb_wr_pend & (~dtlb_done_d1)))
    pre_dtlb_wr_vld_g <= ((dtlb_wr_pend & (~dtlb_done_d1)) & tlb_write_mode)
    tlu_dtlb_data_rd_g <= (dmmu_data_access_rd_en | (dtlb_data_rd_pend & (~dtlb_done_d1)))
    tlu_dtlb_tag_rd_g <= ((dmmu_tag_read_rd_en | dmmu_data_access_rd_en) | (dtlb_tag_rd_pend & (~dtlb_done_d1)))
    dtlb_dmp_vld_g <= ((ddemap_pend & (~dtlb_done_d1)) | (dtlb_wr_vld_unmsked & tlb_admp_mode))
    itlb_dmp_vld_g <= ((idemap_pend & (~itlb_done_d1)) | (itlb_wr_vld_unmsked & tlb_admp_mode))
    tlu_dtlb_dmp_vld_g <= (dtlb_dmp_vld_d1 & (~dtlb_done_d1))
    tlu_itlb_dmp_vld_g <= (itlb_dmp_vld_d1 & (~itlb_done_d1))
    _stxa_ack_33 = ((((itlb_wr_pend | dtlb_wr_pend) & (~(tlb_admp_mode | tlb_admp_mode_d1))) | idemap_pend) | ddemap_pend)
    _stxa_ack_34 = (((_stxa_ack_33 | immu_inv_all_pend) | dmmu_inv_all_pend) & (lsu_tlu_dtlb_done | ifu_tlu_itlb_done))
    _stxa_ack_35 = ((demap_resrv & tlb_st_inst_g) & ((immu_demap_en & (~idemap_all)) | (dmmu_demap_en & (~ddemap_all))))
    _stxa_ack_36 = ((_stxa_ack_34 | _stxa_ack_35) | ((demap_sctxt & tlb_st_inst_g) & (immu_demap_en & (~idemap_all))))
    stxa_ack <= (_stxa_ack_36 | (tlb_st_inst_unflushed & (dmmu_async_illgl_va_g | immu_async_illgl_va_g)))
    tlb_wr_vld_g <= (itlb_wr_vld_unmsked | dtlb_wr_vld_unmsked)
    tlb_admp_en <= ((tlb_wr_vld_g & (~tlb_admp_mode)) & (~tlb_write_mode))
    tlb_admp_rst <= ((~rst_l) | (((itlb_wr_pend | dtlb_wr_pend) & (lsu_tlu_dtlb_done | ifu_tlu_itlb_done)) & tlb_admp_mode))
    _tlb_wr_rst_37 = ((((itlb_wr_pend | dtlb_wr_pend) & (lsu_tlu_dtlb_done | ifu_tlu_itlb_done)) & tlb_write_mode) & (~tlb_admp_mode_d1))
    tlb_wr_rst <= ((~rst_l) | _tlb_wr_rst_37)
    tlu_admp_key_sel <= ((dtlb_wr_vld_g | itlb_wr_vld_g) | tlb_admp_mode)
    tlu_ldxa_async_data_vld <= (tlu_dtlb_rd_done | (tlb_ld_inst_unflushed & (dmmu_async_illgl_va_g | immu_async_illgl_va_g)))
    _tlu_dldxa_data_vld_38 = ((((dmmu_tag_target_en_m | dmmu_8k_ptr_en_m) | dmmu_64k_ptr_en_m) | dmmu_direct_ptr_en_m) | dmmu_tsb_en_m)
    _tlu_dldxa_data_vld_39 = ((((_tlu_dldxa_data_vld_38 | dmmu_tag_access_en_m) | dmmu_sync_fsr_en_m) | dmmu_sync_far_en_m) | dmmu_ctxt_cfg_en_m)
    tlu_dldxa_data_vld <= (_tlu_dldxa_data_vld_39 & ld_inst_m)
    _tlu_ildxa_data_vld_40 = ((((immu_tag_target_en_m | immu_8k_ptr_en_m) | immu_64k_ptr_en_m) | immu_tsb_en_m) | immu_tag_access_en_m)
    tlu_ildxa_data_vld <= (((_tlu_ildxa_data_vld_40 | immu_sync_fsr_en_m) | immu_ctxt_cfg_en_m) & ld_inst_m)
    tlu_ldxa_data_vld <= (tlu_ildxa_data_vld | tlu_dldxa_data_vld)
    lsu_exu_ldxa_m <= (tlu_ldxa_data_vld & (~(dmmu_sync_illgl_va_m | immu_sync_illgl_va_m)))
    tlu_tsb_rd_ps0_sel <= tsb_rd_ps0_sel
    tsb_rd_ps0_sel <= ((((dmmu_8k_ptr_e | immu_8k_ptr_e) | dmmu_direct_8kptr_sel_g) & (~sehold_d1)) | (mtest_rdps0_sel & sehold_d1))
    tsb_size <= mux(tsb_rd_ps0_sel, tlu_dtsb_size_w2, tlu_itsb_size_w2)
    tsb_split <= mux(tsb_rd_ps0_sel, tlu_dtsb_split_w2, tlu_itsb_split_w2)
    tag_access <= tlu_dtag_access_w2
    page_size <= tsb_page_size_g
    pg8k <= (((~page_size[2]) & (~page_size[1])) & (~page_size[0]))
    pg64k <= (((~page_size[2]) & (~page_size[1])) & page_size[0])
    pg4M <= (((~page_size[2]) & page_size[1]) & page_size[0])
    _va_41 = mux(pg64k, tag_access[26..3], mux(pg4M, tag_access[32..9], cat(tag_access[34].replicate(5), tag_access[33..15])))
    va <= mux(pg8k, tag_access[23..0], _va_41)
    ps1 <= (~tsb_rd_ps0_sel)
    tsb_base_d1 <= tlu_tsb_base_w2_d1
    tlu_idtsb_8k_ptr <= cat(tsb_base_d1[34..16], ptr, va_d1[8..0], lit(0, width: 4))
    tsb_page_size_g <= mux(tsb_rd_ps0_sel, tlu_ctxt_cfg_w2[2..0], tlu_ctxt_cfg_w2[5..3])
    daccess_prot_qual <= (((lsu_tlu_daccess_prot_g & (~lsu_tlu_daccess_excptn_g)) & inst_vld_g) & (~(priority_squash_g | flush_mmuasi_wr)))
    dptr0_pg64k_en <= (daccess_prot_qual & thread0_sel_g)
    dptr1_pg64k_en <= (daccess_prot_qual & thread1_sel_g)
    dptr2_pg64k_en <= (daccess_prot_qual & thread2_sel_g)
    dptr3_pg64k_en <= (daccess_prot_qual & thread3_sel_g)
    _dmmu_direct_8kptr_sel_g_42 = (((thread0_e & (~dptr0_pg64k_vld)) | (thread1_e & (~dptr1_pg64k_vld))) | (thread2_e & (~dptr2_pg64k_vld)))
    dmmu_direct_8kptr_sel_g <= (dmmu_direct_ptr_e & (_dmmu_direct_8kptr_sel_g_42 | (thread3_e & (~dptr3_pg64k_vld))))
    dptr_state_din <= dacc_prot_ps1_match
    zctxt_cfg_ps1 <= mux(thread0_sel_g, zctxt_cfg0_ps1, mux(thread1_sel_g, zctxt_cfg1_ps1, mux(thread2_sel_g, zctxt_cfg2_ps1, zctxt_cfg3_ps1)))
    nzctxt_cfg_ps1 <= mux(thread0_sel_g, nzctxt_cfg0_ps1, mux(thread1_sel_g, nzctxt_cfg1_ps1, mux(thread2_sel_g, nzctxt_cfg2_ps1, nzctxt_cfg3_ps1)))
    ctxt_cfg_ps1 <= mux(nucleus_ctxt_g, zctxt_cfg_ps1, nzctxt_cfg_ps1)
    dacc_prot_ps1_match <= (lsu_tlu_tte_pg_sz_g == ctxt_cfg_ps1)
    thread_tl_zero_e <= mux(thread0_e, tlu_lsu_tl_zero[0], mux(thread1_e, tlu_lsu_tl_zero[1], mux(thread2_e, tlu_lsu_tl_zero[2], tlu_lsu_tl_zero[3])))
    _pstate_am_e_43 = (((thread0_e & tlu_lsu_pstate_am[0]) | (thread1_e & tlu_lsu_pstate_am[1])) | (thread2_e & tlu_lsu_pstate_am[2]))
    pstate_am_e <= (_pstate_am_e_43 | (thread3_e & tlu_lsu_pstate_am[3]))
    immu_va_oor_brnchetc_m <= ((exu_tlu_va_oor_m & (~pstate_am_m)) & (~memref_m))
    iside_trap <= (((ifu_tlu_immu_miss_m | immu_va_oor_brnchetc_m) | exu_tlu_va_oor_jl_ret_m) | ifu_tlu_priv_violtn_m)
    sun4r_tte_g <= (~tlb_ldst_va_g[7])
    tlu_sun4r_tte_g <= sun4r_tte_g
    pg_size <= mux(sun4r_tte_g, cat(lsu_tlu_st_rs3_data_b48_g, lsu_tlu_st_rs3_data_g), lsu_tlu_st_rs3_data_b12t0_g[2..0])
    page_8k <= (((~pg_size[2]) & (~pg_size[1])) & (~pg_size[0]))
    page_64k <= (((~pg_size[2]) & (~pg_size[1])) & pg_size[0])
    page_4m <= (((~pg_size[2]) & pg_size[1]) & pg_size[0])
    va_15_13_vld <= page_8k
    va_21_16_vld <= (page_8k | page_64k)
    va_27_22_vld <= ((page_8k | page_64k) | page_4m)
    tlu_tte_tag_g <= cat(va_27_22_vld, va_21_16_vld, va_15_13_vld)
    thread0_async_g <= ((~tlb_access_tid_g[1]) & (~tlb_access_tid_g[0]))
    thread1_async_g <= ((~tlb_access_tid_g[1]) & tlb_access_tid_g[0])
    thread2_async_g <= (tlb_access_tid_g[1] & (~tlb_access_tid_g[0]))
    tlu_tte_wr_pid_g <= mux(thread0_async_g, lsu_pid_state0, mux(thread1_async_g, lsu_pid_state1, mux(thread2_async_g, lsu_pid_state2, lsu_pid_state3)))
    tlu_tlb_tag_invrt_parity <= (i_tag_invrt_par | d_tag_invrt_par)
    i_tag_invrt_par <= (ifu_lsu_error_inj[2] & (immu_data_in_en | immu_data_access_en))
    d_tag_invrt_par <= (ifu_lsu_error_inj[0] & (dmmu_data_in_en | dmmu_data_access_en))
    tlu_tlb_data_invrt_parity <= (i_data_invrt_par | d_data_invrt_par)
    i_data_invrt_par <= (ifu_lsu_error_inj[3] & (immu_data_in_en | immu_data_access_en))
    d_data_invrt_par <= (ifu_lsu_error_inj[1] & (dmmu_data_in_en | dmmu_data_access_en))
    tlb_wr_vld <= (dtlb_wr_vld_g | itlb_wr_vld_g)
    rstff_si <= lit(0, width: 1)
    stg_w_se <= lit(0, width: 1)
    stg_w_si <= lit(0, width: 1)
    stgw_ivld_se <= lit(0, width: 1)
    stgw_ivld_si <= lit(0, width: 1)
    sqshstgw_din <= cat(priority_squash_m, trp_vld_m)
    trp_vld_g <= sqshstgw_q[0]
    priority_squash_g <= sqshstgw_q[1]
    sqshstgw_se <= lit(0, width: 1)
    sqshstgw_si <= lit(0, width: 2)
    thrid_d <= stg_d_q
    stg_d_se <= lit(0, width: 1)
    stg_d_si <= lit(0, width: 2)
    thrid_e <= stg_e_q
    stg_e_se <= lit(0, width: 1)
    stg_e_si <= lit(0, width: 2)
    stg_m_din <= cat(ifu_lsu_ld_inst_e, ifu_lsu_st_inst_e, thrid_e, ifu_lsu_alt_space_e)
    alt_space_m <= stg_m_q[0]
    thrid_m <= stg_m_q[2..1]
    st_inst_m <= stg_m_q[3]
    ld_inst_m <= stg_m_q[4]
    stg_m_se <= lit(0, width: 1)
    stg_m_si <= lit(0, width: 5)
    stg_g_din <= cat(ld_inst_m, st_inst_m, thrid_m, alt_space_m, ifu_tlu_immu_miss_m)
    immu_miss_g <= stg_g_q[0]
    alt_space_g <= stg_g_q[1]
    thrid_g <= stg_g_q[3..2]
    st_inst_unflushed <= stg_g_q[4]
    ld_inst_unflushed <= stg_g_q[5]
    stg_g_se <= lit(0, width: 1)
    stg_g_si <= lit(0, width: 6)
    l1mx1s_stgd1_din <= cat(tlu_ldxa_l1mx1_sel_2_2, tlu_ldxa_l1mx1_sel_1_1, tlu_ldxa_l1mx1_sel_0_0)
    ldxa_l1mx1_sel_out <= l1mx1s_stgd1_q
    l1mx1s_stgd1_se <= lit(0, width: 1)
    l1mx1s_stgd1_si <= lit(0, width: 3)
    seh_d1_se <= lit(0, width: 1)
    seh_d1_si <= lit(0, width: 1)
    ctacc_stgg_se <= lit(0, width: 1)
    ctacc_stgg_si <= lit(0, width: 1)
    itacc_ctxt0_en <= itacc_ctxt_en_0_0
    itacc_ctxt0_se <= lit(0, width: 1)
    itacc_ctxt0_si <= lit(0, width: 1)
    dtacc_ctxt0_en <= dtacc_ctxt_en_0_0
    dtacc_ctxt0_se <= lit(0, width: 1)
    dtacc_ctxt0_si <= lit(0, width: 1)
    itacc_ctxt1_en <= itacc_ctxt_en_1_1
    itacc_ctxt1_se <= lit(0, width: 1)
    itacc_ctxt1_si <= lit(0, width: 1)
    dtacc_ctxt1_en <= dtacc_ctxt_en_1_1
    dtacc_ctxt1_se <= lit(0, width: 1)
    dtacc_ctxt1_si <= lit(0, width: 1)
    itacc_ctxt2_en <= itacc_ctxt_en_2_2
    itacc_ctxt2_se <= lit(0, width: 1)
    itacc_ctxt2_si <= lit(0, width: 1)
    dtacc_ctxt2_en <= dtacc_ctxt_en_2_2
    dtacc_ctxt2_se <= lit(0, width: 1)
    dtacc_ctxt2_si <= lit(0, width: 1)
    itacc_ctxt3_en <= itacc_ctxt_en_3_3
    itacc_ctxt3_se <= lit(0, width: 1)
    itacc_ctxt3_si <= lit(0, width: 1)
    dtacc_ctxt3_en <= dtacc_ctxt_en_3_3
    dtacc_ctxt3_se <= lit(0, width: 1)
    dtacc_ctxt3_si <= lit(0, width: 1)
    stgg_dasi_se <= lit(0, width: 1)
    stgg_dasi_si <= lit(0, width: 1)
    stgg_iasi_se <= lit(0, width: 1)
    stgg_iasi_si <= lit(0, width: 1)
    asi_reg0_d1 <= stgd1_asi0_q
    stgd1_asi0_se <= lit(0, width: 1)
    stgd1_asi0_si <= lit(0, width: 8)
    asi_reg1_d1 <= stgd1_asi1_q
    stgd1_asi1_se <= lit(0, width: 1)
    stgd1_asi1_si <= lit(0, width: 8)
    asi_reg2_d1 <= stgd1_asi2_q
    stgd1_asi2_se <= lit(0, width: 1)
    stgd1_asi2_si <= lit(0, width: 8)
    asi_reg3_d1 <= stgd1_asi3_q
    stgd1_asi3_se <= lit(0, width: 1)
    stgd1_asi3_si <= lit(0, width: 8)
    asi_state_e <= stgd1_asi_q
    stgd1_asi_se <= lit(0, width: 1)
    stgd1_asi_si <= lit(0, width: 8)
    early_va_m <= stgd1_eva_q
    stgd1_eva_se <= lit(0, width: 1)
    stgd1_eva_si <= lit(0, width: 8)
    stgd1_mref_din <= cat(ifu_lsu_memref_d, thread0_d, thread1_d, thread2_d, thread3_d, ifu_tlu_alt_space_d)
    alt_space_e <= stgd1_mref_q[0]
    thread3_e <= stgd1_mref_q[1]
    thread2_e <= stgd1_mref_q[2]
    thread1_e <= stgd1_mref_q[3]
    thread0_e <= stgd1_mref_q[4]
    memref_e <= stgd1_mref_q[5]
    stgd1_mref_se <= lit(0, width: 1)
    stgd1_mref_si <= lit(0, width: 6)
    stgm_mref_se <= lit(0, width: 1)
    stgm_mref_si <= lit(0, width: 1)
    fastasi_m_din <= cat(
      dmmu_8k_ptr_e, dmmu_64k_ptr_e, dmmu_direct_ptr_e, dmmu_decode_asi58_e, immu_decode_asi50_e,
      dmmu_zctxt_ps0_tsb_e, dmmu_zctxt_ps1_tsb_e, dmmu_nzctxt_ps0_tsb_e, dmmu_nzctxt_ps1_tsb_e,
      dmmu_zctxt_cfg_e, dmmu_nzctxt_cfg_e, immu_zctxt_ps0_tsb_e, immu_zctxt_ps1_tsb_e,
      immu_nzctxt_ps0_tsb_e, immu_nzctxt_ps1_tsb_e, immu_zctxt_cfg_e, immu_nzctxt_cfg_e,
      immu_8k_ptr_e, immu_64k_ptr_e
    )
    immu_64k_ptr_m <= fastasi_m_q[0]
    immu_8k_ptr_m <= fastasi_m_q[1]
    immu_nzctxt_cfg_m <= fastasi_m_q[2]
    immu_zctxt_cfg_m <= fastasi_m_q[3]
    immu_nzctxt_ps1_tsb_m <= fastasi_m_q[4]
    immu_nzctxt_ps0_tsb_m <= fastasi_m_q[5]
    immu_zctxt_ps1_tsb_m <= fastasi_m_q[6]
    immu_zctxt_ps0_tsb_m <= fastasi_m_q[7]
    dmmu_nzctxt_cfg_m <= fastasi_m_q[8]
    dmmu_zctxt_cfg_m <= fastasi_m_q[9]
    dmmu_nzctxt_ps1_tsb_m <= fastasi_m_q[10]
    dmmu_nzctxt_ps0_tsb_m <= fastasi_m_q[11]
    dmmu_zctxt_ps1_tsb_m <= fastasi_m_q[12]
    dmmu_zctxt_ps0_tsb_m <= fastasi_m_q[13]
    immu_decode_asi50_m <= fastasi_m_q[14]
    dmmu_decode_asi58_m <= fastasi_m_q[15]
    dmmu_direct_ptr_m <= fastasi_m_q[16]
    dmmu_64k_ptr_m <= fastasi_m_q[17]
    dmmu_8k_ptr_m <= fastasi_m_q[18]
    fastasi_m_se <= lit(0, width: 1)
    fastasi_m_si <= lit(0, width: 19)
    stgm_dsynca_se <= lit(0, width: 1)
    stgm_dsynca_si <= lit(0, width: 1)
    stgm_isynca_se <= lit(0, width: 1)
    stgm_isynca_si <= lit(0, width: 1)
    stgg_illgl_din <= cat(immu_sync_illgl_va_m, dmmu_sync_illgl_va_m)
    dmmu_sync_illgl_va_g <= stgg_illgl_q[0]
    immu_sync_illgl_va_g <= stgg_illgl_q[1]
    stgg_illgl_se <= lit(0, width: 1)
    stgg_illgl_si <= lit(0, width: 2)
    fastasi_g_din <= cat(
      dmmu_tag_access_en_m, dmmu_sync_fsr_en_m, dmmu_sync_far_en_m, dmmu_zctxt_ps0_tsb_en_m,
      dmmu_zctxt_ps1_tsb_en_m, dmmu_nzctxt_ps0_tsb_en_m, dmmu_nzctxt_ps1_tsb_en_m,
      dmmu_zctxt_cfg_en_m, dmmu_nzctxt_cfg_en_m, immu_tag_access_en_m, immu_sync_fsr_en_m,
      immu_zctxt_ps0_tsb_en_m, immu_zctxt_ps1_tsb_en_m, immu_nzctxt_ps0_tsb_en_m,
      immu_nzctxt_ps1_tsb_en_m, immu_zctxt_cfg_en_m, immu_nzctxt_cfg_en_m
    )
    immu_nzctxt_cfg_en <= fastasi_g_q[0]
    immu_zctxt_cfg_en <= fastasi_g_q[1]
    immu_nzctxt_ps1_tsb_en <= fastasi_g_q[2]
    immu_nzctxt_ps0_tsb_en <= fastasi_g_q[3]
    immu_zctxt_ps1_tsb_en <= fastasi_g_q[4]
    immu_zctxt_ps0_tsb_en <= fastasi_g_q[5]
    immu_sync_fsr_en <= fastasi_g_q[6]
    immu_tag_access_en <= fastasi_g_q[7]
    dmmu_nzctxt_cfg_en <= fastasi_g_q[8]
    dmmu_zctxt_cfg_en <= fastasi_g_q[9]
    dmmu_nzctxt_ps1_tsb_en <= fastasi_g_q[10]
    dmmu_nzctxt_ps0_tsb_en <= fastasi_g_q[11]
    dmmu_zctxt_ps1_tsb_en <= fastasi_g_q[12]
    dmmu_zctxt_ps0_tsb_en <= fastasi_g_q[13]
    dmmu_sync_far_en <= fastasi_g_q[14]
    dmmu_sync_fsr_en <= fastasi_g_q[15]
    dmmu_tag_access_en <= fastasi_g_q[16]
    fastasi_g_se <= lit(0, width: 1)
    fastasi_g_si <= lit(0, width: 17)
    stgd1_lltncyen_se <= lit(0, width: 1)
    stgd1_lltncyen_si <= lit(0, width: 1)
    dtlbacc_stgg_din <= cat(lsu_tlu_tlb_ldst_va_m[10..3], lsu_tlu_tlb_access_tid_m)
    tlb_access_tid_g <= dtlbacc_stgg_q[1..0]
    tlb_ldst_va_g <= dtlbacc_stgg_q[9..2]
    dtlbacc_stgg_se <= lit(0, width: 1)
    dtlbacc_stgg_si <= lit(0, width: 10)
    dtlbaccr_stgg_din <= cat(
      dmmu_data_in_en_m, dmmu_data_access_en_m, dmmu_tag_read_en_m, dmmu_demap_en_m,
      dmmu_invalidate_all_en_m, lsu_tlu_tlb_ld_inst_m, lsu_tlu_tlb_st_inst_m
    )
    tlb_st_inst_unflushed <= dtlbaccr_stgg_q[0]
    tlb_ld_inst_unflushed <= dtlbaccr_stgg_q[1]
    dmmu_invalidate_all_en <= dtlbaccr_stgg_q[2]
    dmmu_demap_en <= dtlbaccr_stgg_q[3]
    dmmu_tag_read_en <= dtlbaccr_stgg_q[4]
    dmmu_data_access_en <= dtlbaccr_stgg_q[5]
    dmmu_data_in_en <= dtlbaccr_stgg_q[6]
    dtlbaccr_stgg_se <= lit(0, width: 1)
    dtlbaccr_stgg_si <= lit(0, width: 7)
    stgw2_dtlbctl_se <= lit(0, width: 1)
    stgw2_dtlbctl_si <= lit(0, width: 1)
    stgw2_dtlbidx_din <= tlb_ldst_va_g[5..0]
    dtlb_rw_index_pend <= stgw2_dtlbidx_q
    stgw2_dtlbidx_se <= lit(0, width: 1)
    stgw2_dtlbidx_si <= lit(0, width: 6)
    stgd1_rmode_se <= lit(0, width: 1)
    stgd1_rmode_si <= lit(0, width: 1)
    stgd1_ddone_se <= lit(0, width: 1)
    stgd1_ddone_si <= lit(0, width: 1)
    stgd1_idone_se <= lit(0, width: 1)
    stgd1_idone_si <= lit(0, width: 1)
    stgw2_dtlbdmp_din <= cat(ddemap_all, demap_pctxt, demap_sctxt, demap_nctxt, dmmu_inv_all_g)
    dmmu_inv_all_pend <= stgw2_dtlbdmp_q[0]
    dtlb_dmp_nctxt_pend <= stgw2_dtlbdmp_q[1]
    dtlb_dmp_sctxt_pend <= stgw2_dtlbdmp_q[2]
    dtlb_dmp_pctxt_pend <= stgw2_dtlbdmp_q[3]
    dtlb_dmp_all_pend <= stgw2_dtlbdmp_q[4]
    stgw2_dtlbdmp_se <= lit(0, width: 1)
    stgw2_dtlbdmp_si <= lit(0, width: 5)
    stg_w2_din <= cat(ldst_asi_tid, idtlb_dmp_thrid_pend)
    tlu_lsu_stxa_ack_tid <= stg_w2_q[1..0]
    tlu_lsu_ldxa_tid_w2 <= stg_w2_q[3..2]
    stg_w2_se <= lit(0, width: 1)
    stg_w2_si <= lit(0, width: 4)
    dmp_stgd1_din <= cat(
      pre_dtlb_dmp_all, pre_dtlb_dmp_pctxt, pre_dtlb_dmp_sctxt, pre_dtlb_dmp_nctxt,
      pre_dtlb_dmp_actxt
    )
    tlu_dtlb_dmp_actxt_g <= dmp_stgd1_q[0]
    tlu_dtlb_dmp_nctxt_g <= dmp_stgd1_q[1]
    tlu_dtlb_dmp_sctxt_g <= dmp_stgd1_q[2]
    tlu_dtlb_dmp_pctxt_g <= dmp_stgd1_q[3]
    tlu_dtlb_dmp_all_g <= dmp_stgd1_q[4]
    dmp_stgd1_se <= lit(0, width: 1)
    dmp_stgd1_si <= lit(0, width: 5)
    itlbacc_stgg_din <= cat(
      immu_data_in_en_m, immu_data_access_en_m, immu_tag_read_en_m, immu_demap_en_m,
      immu_invalidate_all_en_m
    )
    immu_invalidate_all_en <= itlbacc_stgg_q[0]
    immu_demap_en <= itlbacc_stgg_q[1]
    immu_tag_read_en <= itlbacc_stgg_q[2]
    immu_data_access_en <= itlbacc_stgg_q[3]
    immu_data_in_en <= itlbacc_stgg_q[4]
    itlbacc_stgg_se <= lit(0, width: 1)
    itlbacc_stgg_si <= lit(0, width: 5)
    stgw2_itlbctl_se <= lit(0, width: 1)
    stgw2_itlbctl_si <= lit(0, width: 1)
    stgw2_itlbdmp_din <= cat(idemap_by_ctxt, idemap_all, immu_inv_all_g)
    immu_inv_all_pend <= stgw2_itlbdmp_q[0]
    itlb_dmp_all_pend <= stgw2_itlbdmp_q[1]
    itlb_dmp_by_ctxt_pend <= stgw2_itlbdmp_q[2]
    stgw2_itlbdmp_se <= lit(0, width: 1)
    stgw2_itlbdmp_si <= lit(0, width: 3)
    preidmp_d1_se <= lit(0, width: 1)
    preidmp_d1_si <= lit(0, width: 1)
    stgd1_tlbacc_se <= lit(0, width: 1)
    stgd1_tlbacc_si <= lit(0, width: 1)
    tlb_access_din <= cat(
      itlb_wr_vld_g, immu_data_access_rd_en, itlb_tag_rd_en, dtlb_wr_vld_g, dmmu_data_access_rd_en,
      dtlb_tag_rd_en, idemap_vld, ddemap_vld
    )
    ddemap_pend <= tlb_access_q[0]
    idemap_pend <= tlb_access_q[1]
    dtlb_tag_rd_pend <= tlb_access_q[2]
    dtlb_data_rd_pend <= tlb_access_q[3]
    dtlb_wr_pend <= tlb_access_q[4]
    itlb_tag_rd_pend <= tlb_access_q[5]
    itlb_data_rd_pend <= tlb_access_q[6]
    itlb_wr_pend <= tlb_access_q[7]
    tlb_access_se <= lit(0, width: 1)
    tlb_access_si <= lit(0, width: 8)
    dmpvld_d1_din <= cat(dtlb_dmp_vld_g, itlb_dmp_vld_g)
    itlb_dmp_vld_d1 <= dmpvld_d1_q[0]
    dtlb_dmp_vld_d1 <= dmpvld_d1_q[1]
    dmpvld_d1_se <= lit(0, width: 1)
    dmpvld_d1_si <= lit(0, width: 2)
    stack_d1_se <= lit(0, width: 1)
    stack_d1_si <= lit(0, width: 1)
    dmp1_ff_se <= lit(0, width: 1)
    dmp1_ff_si <= lit(0, width: 1)
    admp_d1_se <= lit(0, width: 1)
    admp_d1_si <= lit(0, width: 1)
    dmp2_ff_se <= lit(0, width: 1)
    dmp2_ff_si <= lit(0, width: 1)
    stg_asyncdvld_se <= lit(0, width: 1)
    stg_asyncdvld_si <= lit(0, width: 1)
    rps0d_d1_din <= lit(0, width: 1)
    rps0d_d1_se <= lit(0, width: 1)
    rps0d_d1_si <= lit(0, width: 1)
    tsb_size_d1 <= tsbsize_stgd1_q
    tsbsize_stgd1_se <= lit(0, width: 1)
    tsbsize_stgd1_si <= lit(0, width: 4)
    tsbsplit_stgd1_se <= lit(0, width: 1)
    tsbsplit_stgd1_si <= lit(0, width: 1)
    ps1_stgd1_se <= lit(0, width: 1)
    ps1_stgd1_si <= lit(0, width: 1)
    va_d1 <= va_stgd1_q
    va_stgd1_se <= lit(0, width: 1)
    va_stgd1_si <= lit(0, width: 24)
    ctxtcfg_listen_se <= lit(0, width: 1)
    ctxtcfg_listen_si <= lit(0, width: 6)
    dptrstate_0_rst <= (~rst_l)
    dptrstate_0_se <= lit(0, width: 1)
    dptrstate_0_si <= lit(0, width: 1)
    dptrstate_1_rst <= (~rst_l)
    dptrstate_1_se <= lit(0, width: 1)
    dptrstate_1_si <= lit(0, width: 1)
    dptrstate_2_rst <= (~rst_l)
    dptrstate_2_se <= lit(0, width: 1)
    dptrstate_2_si <= lit(0, width: 1)
    dptrstate_3_rst <= (~rst_l)
    dptrstate_3_se <= lit(0, width: 1)
    dptrstate_3_si <= lit(0, width: 1)
    zctxtps1_0_din <= lsu_tlu_st_rs3_data_b12t0_g[10..8]
    zctxtps1_0_en <= dzctxt_cfg_wr_en_0_0
    zctxt_cfg0_ps1 <= zctxtps1_0_q
    zctxtps1_0_se <= lit(0, width: 1)
    zctxtps1_0_si <= lit(0, width: 3)
    nzctxtps1_0_din <= lsu_tlu_st_rs3_data_b12t0_g[10..8]
    nzctxtps1_0_en <= dnzctxt_cfg_wr_en_0_0
    nzctxt_cfg0_ps1 <= nzctxtps1_0_q
    nzctxtps1_0_se <= lit(0, width: 1)
    nzctxtps1_0_si <= lit(0, width: 3)
    zctxtps1_1_din <= lsu_tlu_st_rs3_data_b12t0_g[10..8]
    zctxtps1_1_en <= dzctxt_cfg_wr_en_1_1
    zctxt_cfg1_ps1 <= zctxtps1_1_q
    zctxtps1_1_se <= lit(0, width: 1)
    zctxtps1_1_si <= lit(0, width: 3)
    nzctxtps1_1_din <= lsu_tlu_st_rs3_data_b12t0_g[10..8]
    nzctxtps1_1_en <= dnzctxt_cfg_wr_en_1_1
    nzctxt_cfg1_ps1 <= nzctxtps1_1_q
    nzctxtps1_1_se <= lit(0, width: 1)
    nzctxtps1_1_si <= lit(0, width: 3)
    zctxtps1_2_din <= lsu_tlu_st_rs3_data_b12t0_g[10..8]
    zctxtps1_2_en <= dzctxt_cfg_wr_en_2_2
    zctxt_cfg2_ps1 <= zctxtps1_2_q
    zctxtps1_2_se <= lit(0, width: 1)
    zctxtps1_2_si <= lit(0, width: 3)
    nzctxtps1_2_din <= lsu_tlu_st_rs3_data_b12t0_g[10..8]
    nzctxtps1_2_en <= dnzctxt_cfg_wr_en_2_2
    nzctxt_cfg2_ps1 <= nzctxtps1_2_q
    nzctxtps1_2_se <= lit(0, width: 1)
    nzctxtps1_2_si <= lit(0, width: 3)
    zctxtps1_3_din <= lsu_tlu_st_rs3_data_b12t0_g[10..8]
    zctxtps1_3_en <= dzctxt_cfg_wr_en_3_3
    zctxt_cfg3_ps1 <= zctxtps1_3_q
    zctxtps1_3_se <= lit(0, width: 1)
    zctxtps1_3_si <= lit(0, width: 3)
    nzctxtps1_3_din <= lsu_tlu_st_rs3_data_b12t0_g[10..8]
    nzctxtps1_3_en <= dnzctxt_cfg_wr_en_3_3
    nzctxt_cfg3_ps1 <= nzctxtps1_3_q
    nzctxtps1_3_se <= lit(0, width: 1)
    nzctxtps1_3_si <= lit(0, width: 3)
    nctxt_stgg_se <= lit(0, width: 1)
    nctxt_stgg_si <= lit(0, width: 1)
    tlz_stgm_se <= lit(0, width: 1)
    tlz_stgm_si <= lit(0, width: 1)
    pam_stgm_se <= lit(0, width: 1)
    pam_stgm_si <= lit(0, width: 1)
    lsu_ifu_inj_ack <= err_inj_q
    err_inj_se <= lit(0, width: 1)
    err_inj_si <= lit(0, width: 4)
    tlu_slxa_thrd_sel_0_0 <= ((~thrid_m[1]) & (~thrid_m[0]))
    tlu_slxa_thrd_sel_1_1 <= ((~thrid_m[1]) & thrid_m[0])
    tlu_slxa_thrd_sel_2_2 <= (thrid_m[1] & (~thrid_m[0]))
    tlu_slxa_thrd_sel_3_3 <= (thrid_m[1] & thrid_m[0])
    tlu_slxa_thrd_sel <= cat(tlu_slxa_thrd_sel_3_3, tlu_slxa_thrd_sel_2_2, tlu_slxa_thrd_sel_1_1, tlu_slxa_thrd_sel_0_0)
    tlu_ldxa_l1mx1_sel_0_0 <= (((((dmmu_decode_asi58_m | immu_decode_asi50_m) & va_54_eq_0) & (~sehold_d1)) | rst_tri_en) | (ldxa_l1mx1_sel_d1_0_0 & sehold_d1))
    _tlu_ldxa_l1mx1_sel_1_1_44 = (((dmmu_zctxt_ps0_tsb_e | dmmu_nzctxt_ps0_tsb_e) | immu_zctxt_ps0_tsb_e) | immu_nzctxt_ps0_tsb_e)
    tlu_ldxa_l1mx1_sel_1_1 <= (((_tlu_ldxa_l1mx1_sel_1_1_44 & (~sehold_d1)) & (~rst_tri_en)) | (ldxa_l1mx1_sel_d1_1_1 & sehold_d1))
    _tlu_ldxa_l1mx1_sel_2_2_45 = (((dmmu_zctxt_ps1_tsb_e | dmmu_nzctxt_ps1_tsb_e) | immu_zctxt_ps1_tsb_e) | immu_nzctxt_ps1_tsb_e)
    tlu_ldxa_l1mx1_sel_2_2 <= (((_tlu_ldxa_l1mx1_sel_2_2_45 & (~sehold_d1)) & (~rst_tri_en)) | (ldxa_l1mx1_sel_d1_2_2 & sehold_d1))
    tlu_ldxa_l1mx1_sel_3_3 <= (~reduce_or(cat(tlu_ldxa_l1mx1_sel_2_2, tlu_ldxa_l1mx1_sel_1_1)))
    tlu_ldxa_l1mx1_sel <= cat(
      tlu_ldxa_l1mx1_sel_3_3, tlu_ldxa_l1mx1_sel_2_2, tlu_ldxa_l1mx1_sel_1_1, tlu_ldxa_l1mx1_sel_0_0
    )
    ldxa_l1mx1_sel_d1_0_0 <= ldxa_l1mx1_sel_out[0]
    ldxa_l1mx1_sel_d1_1_1 <= (ldxa_l1mx1_sel_out[1] & (~rst_tri_en))
    ldxa_l1mx1_sel_d1_2_2 <= (ldxa_l1mx1_sel_out[2] & (~rst_tri_en))
    ldxa_l1mx1_sel_d1 <= cat(ldxa_l1mx1_sel_d1_2_2, ldxa_l1mx1_sel_d1_1_1, ldxa_l1mx1_sel_d1_0_0)
    tlu_ldxa_l1mx2_sel_3_3 <= (~reduce_or(cat(immu_sync_fsr_m_sel, dmmu_sync_far_m_sel, dmmu_sync_fsr_m_sel)))
    tlu_ldxa_l1mx2_sel <= cat(tlu_ldxa_l1mx2_sel_3_3, immu_sync_fsr_m_sel, dmmu_sync_far_m_sel, dmmu_sync_fsr_m_sel)
    _tlu_ldxa_l2mx1_sel_0_0_46 = cat(
      ldxa_l1mx1_sel3, cat(ldxa_l1mx1_sel_d1_2_2, ldxa_l1mx1_sel_d1_1_1),
      (tlu_ldxa_l1mx1_sel_0_0 & (~rst_tri_en))
    )
    tlu_ldxa_l2mx1_sel_0_0 <= reduce_or(_tlu_ldxa_l2mx1_sel_0_0_46)
    tlu_ldxa_l2mx1_sel_1_1 <= reduce_or(cat(ldxa_l1mx2_sel3, cat(immu_sync_fsr_m_sel, dmmu_sync_far_m_sel, dmmu_sync_fsr_m_sel)))
    tlu_ldxa_l2mx1_sel_2_2 <= (~reduce_or(cat(tlu_ldxa_l2mx1_sel_1_1, tlu_ldxa_l2mx1_sel_0_0)))
    tlu_ldxa_l2mx1_sel <= cat(tlu_ldxa_l2mx1_sel_2_2, tlu_ldxa_l2mx1_sel_1_1, tlu_ldxa_l2mx1_sel_0_0)
    isfsr_trp_wr_0_0 <= (immu_sfsr_trp_wr[0] & (~flush_mmuasi_wr))
    isfsr_trp_wr_1_1 <= (immu_sfsr_trp_wr[1] & (~flush_mmuasi_wr))
    isfsr_trp_wr_2_2 <= (immu_sfsr_trp_wr[2] & (~flush_mmuasi_wr))
    isfsr_trp_wr_3_3 <= (immu_sfsr_trp_wr[3] & (~flush_mmuasi_wr))
    isfsr_trp_wr <= cat(isfsr_trp_wr_3_3, isfsr_trp_wr_2_2, isfsr_trp_wr_1_1, isfsr_trp_wr_0_0)
    mra_byte_wen_1_0 <= mra_field4_en.replicate(2)
    mra_byte_wen_7_2 <= mra_field3_en.replicate(6)
    mra_byte_wen_13_8 <= mra_field2_en.replicate(6)
    mra_byte_wen_19_14 <= mra_field1_en.replicate(6)
    mra_byte_wen <= cat(mra_byte_wen_19_14, mra_byte_wen_13_8, mra_byte_wen_7_2, mra_byte_wen_1_0)
    tag_access_wdata_sel_0_0 <= ((~(tag_access_wdata_sel_1_1 | tag_access_wdata_sel_2_2)) | rst_tri_en)
    tag_access_wdata_sel_1_1 <= (tlu_itag_acc_sel_g & (~rst_tri_en))
    tag_access_wdata_sel_2_2 <= (((dmra_ldst | imra_ldst) & st_wr_g) & (~rst_tri_en))
    tag_access_wdata_sel <= cat(tag_access_wdata_sel_2_2, tag_access_wdata_sel_1_1, tag_access_wdata_sel_0_0)
    itacc_ctxt_en_0_0 <= ((thread0_sel_g & mra_itag_acc_en) & mra_wr_vld)
    itacc_ctxt_en_1_1 <= ((thread1_sel_g & mra_itag_acc_en) & mra_wr_vld)
    itacc_ctxt_en_2_2 <= ((thread2_sel_g & mra_itag_acc_en) & mra_wr_vld)
    itacc_ctxt_en_3_3 <= ((thread3_sel_g & mra_itag_acc_en) & mra_wr_vld)
    itacc_ctxt_en <= cat(itacc_ctxt_en_3_3, itacc_ctxt_en_2_2, itacc_ctxt_en_1_1, itacc_ctxt_en_0_0)
    dtacc_ctxt_en_0_0 <= ((thread0_sel_g & mra_dtag_acc_en) & mra_wr_vld)
    dtacc_ctxt_en_1_1 <= ((thread1_sel_g & mra_dtag_acc_en) & mra_wr_vld)
    dtacc_ctxt_en_2_2 <= ((thread2_sel_g & mra_dtag_acc_en) & mra_wr_vld)
    dtacc_ctxt_en_3_3 <= ((thread3_sel_g & mra_dtag_acc_en) & mra_wr_vld)
    dtacc_ctxt_en <= cat(dtacc_ctxt_en_3_3, dtacc_ctxt_en_2_2, dtacc_ctxt_en_1_1, dtacc_ctxt_en_0_0)
    dsfsr_asi_wr_en_0_0 <= ((dmmu_sync_fsr_en & st_inst_g) & thread0_sel_g)
    dsfsr_asi_wr_en_1_1 <= ((dmmu_sync_fsr_en & st_inst_g) & thread1_sel_g)
    dsfsr_asi_wr_en_2_2 <= ((dmmu_sync_fsr_en & st_inst_g) & thread2_sel_g)
    dsfsr_asi_wr_en_3_3 <= ((dmmu_sync_fsr_en & st_inst_g) & thread3_sel_g)
    dsfsr_asi_wr_en <= cat(dsfsr_asi_wr_en_3_3, dsfsr_asi_wr_en_2_2, dsfsr_asi_wr_en_1_1, dsfsr_asi_wr_en_0_0)
    _dmmu_sfar_wr_en_l_0_0_47 = (((dmmu_sync_far_en & st_inst_g) & thread0_sel_g) | (dmmu_sfsr_trp_wr[0] & (~priority_squash_g)))
    dmmu_sfar_wr_en_l_0_0 <= (~_dmmu_sfar_wr_en_l_0_0_47)
    _dmmu_sfar_wr_en_l_1_1_48 = (((dmmu_sync_far_en & st_inst_g) & thread1_sel_g) | (dmmu_sfsr_trp_wr[1] & (~priority_squash_g)))
    dmmu_sfar_wr_en_l_1_1 <= (~_dmmu_sfar_wr_en_l_1_1_48)
    _dmmu_sfar_wr_en_l_2_2_49 = (((dmmu_sync_far_en & st_inst_g) & thread2_sel_g) | (dmmu_sfsr_trp_wr[2] & (~priority_squash_g)))
    dmmu_sfar_wr_en_l_2_2 <= (~_dmmu_sfar_wr_en_l_2_2_49)
    _dmmu_sfar_wr_en_l_3_3_50 = (((dmmu_sync_far_en & st_inst_g) & thread3_sel_g) | (dmmu_sfsr_trp_wr[3] & (~priority_squash_g)))
    dmmu_sfar_wr_en_l_3_3 <= (~_dmmu_sfar_wr_en_l_3_3_50)
    dmmu_sfar_wr_en_l <= cat(dmmu_sfar_wr_en_l_3_3, dmmu_sfar_wr_en_l_2_2, dmmu_sfar_wr_en_l_1_1, dmmu_sfar_wr_en_l_0_0)
    isfsr_asi_wr_en_0_0 <= ((immu_sync_fsr_en & st_inst_g) & thread0_sel_g)
    isfsr_asi_wr_en_1_1 <= ((immu_sync_fsr_en & st_inst_g) & thread1_sel_g)
    isfsr_asi_wr_en_2_2 <= ((immu_sync_fsr_en & st_inst_g) & thread2_sel_g)
    isfsr_asi_wr_en_3_3 <= ((immu_sync_fsr_en & st_inst_g) & thread3_sel_g)
    isfsr_asi_wr_en <= cat(isfsr_asi_wr_en_3_3, isfsr_asi_wr_en_2_2, isfsr_asi_wr_en_1_1, isfsr_asi_wr_en_0_0)
    immu_tsb_rd_en_0_0 <= ((immu_tsb_en & ld_inst_g) & thread0_sel_g)
    immu_tsb_rd_en_1_1 <= ((immu_tsb_en & ld_inst_g) & thread1_sel_g)
    immu_tsb_rd_en_2_2 <= ((immu_tsb_en & ld_inst_g) & thread2_sel_g)
    immu_tsb_rd_en_3_3 <= ((immu_tsb_en & ld_inst_g) & thread3_sel_g)
    immu_tsb_rd_en <= cat(immu_tsb_rd_en_3_3, immu_tsb_rd_en_2_2, immu_tsb_rd_en_1_1, immu_tsb_rd_en_0_0)
    ptr_0_0 <= mux(tsb_size_d1.uge(lit(1, width: 4)), va_d1[9], mux(tsb_split_d1, ps1_d1, tsb_base_d1[0]))
    ptr_1_1 <= mux(tsb_size_d1.uge(lit(2, width: 4)), va_d1[10], mux(((tsb_size_d1 == lit(1, width: 4)) & tsb_split_d1), ps1_d1, tsb_base_d1[1]))
    ptr_2_2 <= mux(tsb_size_d1.uge(lit(3, width: 4)), va_d1[11], mux(((tsb_size_d1 == lit(2, width: 4)) & tsb_split_d1), ps1_d1, tsb_base_d1[2]))
    ptr_3_3 <= mux(tsb_size_d1.uge(lit(4, width: 4)), va_d1[12], mux(((tsb_size_d1 == lit(3, width: 4)) & tsb_split_d1), ps1_d1, tsb_base_d1[3]))
    ptr_4_4 <= mux(tsb_size_d1.uge(lit(5, width: 4)), va_d1[13], mux(((tsb_size_d1 == lit(4, width: 4)) & tsb_split_d1), ps1_d1, tsb_base_d1[4]))
    ptr_5_5 <= mux(tsb_size_d1.uge(lit(6, width: 4)), va_d1[14], mux(((tsb_size_d1 == lit(5, width: 4)) & tsb_split_d1), ps1_d1, tsb_base_d1[5]))
    ptr_6_6 <= mux(tsb_size_d1.uge(lit(7, width: 4)), va_d1[15], mux(((tsb_size_d1 == lit(6, width: 4)) & tsb_split_d1), ps1_d1, tsb_base_d1[6]))
    ptr_7_7 <= mux(tsb_size_d1.uge(lit(8, width: 4)), va_d1[16], mux(((tsb_size_d1 == lit(7, width: 4)) & tsb_split_d1), ps1_d1, tsb_base_d1[7]))
    ptr_8_8 <= mux(tsb_size_d1.uge(lit(9, width: 4)), va_d1[17], mux(((tsb_size_d1 == lit(8, width: 4)) & tsb_split_d1), ps1_d1, tsb_base_d1[8]))
    ptr_9_9 <= mux(tsb_size_d1.uge(lit(10, width: 4)), va_d1[18], mux(((tsb_size_d1 == lit(9, width: 4)) & tsb_split_d1), ps1_d1, tsb_base_d1[9]))
    ptr_10_10 <= mux(tsb_size_d1.uge(lit(11, width: 4)), va_d1[19], mux(((tsb_size_d1 == lit(10, width: 4)) & tsb_split_d1), ps1_d1, tsb_base_d1[10]))
    ptr_11_11 <= mux(tsb_size_d1.uge(lit(12, width: 4)), va_d1[20], mux(((tsb_size_d1 == lit(11, width: 4)) & tsb_split_d1), ps1_d1, tsb_base_d1[11]))
    ptr_12_12 <= mux(tsb_size_d1.uge(lit(13, width: 4)), va_d1[21], mux(((tsb_size_d1 == lit(12, width: 4)) & tsb_split_d1), ps1_d1, tsb_base_d1[12]))
    ptr_13_13 <= mux(tsb_size_d1.uge(lit(14, width: 4)), va_d1[22], mux(((tsb_size_d1 == lit(13, width: 4)) & tsb_split_d1), ps1_d1, tsb_base_d1[13]))
    ptr_14_14 <= mux((tsb_size_d1 == lit(15, width: 4)), va_d1[23], mux(((tsb_size_d1 == lit(14, width: 4)) & tsb_split_d1), ps1_d1, tsb_base_d1[14]))
    ptr_15_15 <= mux(((tsb_size_d1 == lit(15, width: 4)) & tsb_split_d1), ps1_d1, tsb_base_d1[15])
    ptr <= cat(
      ptr_15_15, ptr_14_14, ptr_13_13, ptr_12_12, ptr_11_11, ptr_10_10, ptr_9_9, ptr_8_8, ptr_7_7,
      ptr_6_6, ptr_5_5, ptr_4_4, ptr_3_3, ptr_2_2, ptr_1_1, ptr_0_0
    )
    dzctxt_cfg_wr_en_0_0 <= ((dmmu_zctxt_cfg_en & st_inst_g) & thread0_sel_g)
    dzctxt_cfg_wr_en_1_1 <= ((dmmu_zctxt_cfg_en & st_inst_g) & thread1_sel_g)
    dzctxt_cfg_wr_en_2_2 <= ((dmmu_zctxt_cfg_en & st_inst_g) & thread2_sel_g)
    dzctxt_cfg_wr_en_3_3 <= ((dmmu_zctxt_cfg_en & st_inst_g) & thread3_sel_g)
    dzctxt_cfg_wr_en <= cat(dzctxt_cfg_wr_en_3_3, dzctxt_cfg_wr_en_2_2, dzctxt_cfg_wr_en_1_1, dzctxt_cfg_wr_en_0_0)
    dnzctxt_cfg_wr_en_0_0 <= ((dmmu_nzctxt_cfg_en & st_inst_g) & thread0_sel_g)
    dnzctxt_cfg_wr_en_1_1 <= ((dmmu_nzctxt_cfg_en & st_inst_g) & thread1_sel_g)
    dnzctxt_cfg_wr_en_2_2 <= ((dmmu_nzctxt_cfg_en & st_inst_g) & thread2_sel_g)
    dnzctxt_cfg_wr_en_3_3 <= ((dmmu_nzctxt_cfg_en & st_inst_g) & thread3_sel_g)
    dnzctxt_cfg_wr_en <= cat(dnzctxt_cfg_wr_en_3_3, dnzctxt_cfg_wr_en_2_2, dnzctxt_cfg_wr_en_1_1, dnzctxt_cfg_wr_en_0_0)
    tlu_tag_access_ctxt_sel_m_0_0 <= (iside_trap & thread_tl_zero_m)
    tlu_tag_access_ctxt_sel_m_1_1 <= (iside_trap & (~thread_tl_zero_m))
    tlu_tag_access_ctxt_sel_m_2_2 <= (~iside_trap)
    tlu_tag_access_ctxt_sel_m <= cat(
      tlu_tag_access_ctxt_sel_m_2_2, tlu_tag_access_ctxt_sel_m_1_1, tlu_tag_access_ctxt_sel_m_0_0
    )
    err_inj_ack_0_0 <= (tlb_wr_vld & d_tag_invrt_par)
    err_inj_ack_1_1 <= (tlb_wr_vld & d_data_invrt_par)
    err_inj_ack_2_2 <= (tlb_wr_vld & i_tag_invrt_par)
    err_inj_ack_3_3 <= (tlb_wr_vld & i_data_invrt_par)
    err_inj_ack <= cat(err_inj_ack_3_3, err_inj_ack_2_2, err_inj_ack_1_1, err_inj_ack_0_0)
    so <= lit(0, width: 1)
  end
end
