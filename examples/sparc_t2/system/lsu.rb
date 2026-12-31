# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu.v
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

# design/sys/iop/spc/lsu/rtl/lsu.v:35 (fixed configuration)
class Lsu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu"
  end

  input :l2clk
  input :scan_in
  input :wmr_scan_in
  input :tcu_pce_ov
  input :spc_aclk_wmr
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :tcu_array_wr_inhibit
  input :tcu_se_scancollar_in
  input :tcu_se_scancollar_out
  input :lb_scan_en_wmr
  output :scan_out
  output :wmr_scan_out
  input :const_cpuid, width: 3
  input :ifu_lsu_if_vld
  input :ifu_lsu_if_tid, width: 3
  input :ifu_lsu_if_addr, width: 6
  output :lsu_ifu_ctxt_data, width: 13
  output :lsu_ifu_tid_w, width: 3
  output :lsu_ifu_wr_p0ctxt
  output :lsu_ifu_wr_p1ctxt
  output :lsu_ifu_wr_pid
  output :lsu_immu_enable, width: 8
  output :lsu_ic_enable, width: 8
  output :lsu_ifu_ld_index, width: 6
  output :lsu_ifu_direct_map
  output :lsu_ifu_no_miss, width: 8
  output :lsu_cpx_data, width: 128
  output :lsu_cpx_cpkt, width: 18
  output :lsu_cpx_valid
  input :dec_lsu_tg_d
  input :dec_ld_inst_d
  input :dec_ld_inst_e
  input :dec_st_inst_e
  input :dec_fpldst_inst_e
  input :dec_fsr_ldst_e
  input :dec_ldst_dbl_e
  input :dec_pref_inst_e
  input :dec_flush_inst_e
  input :dec_memstbar_inst_e
  input :dec_sr_inst_e
  input :dec_pr_inst_e
  input :dec_hpr_inst_e
  input :dec_casa_inst_e
  input :dec_ldstub_inst_e
  input :dec_swap_inst_e
  input :dec_altspace_d
  input :dec_sign_ext_e
  input :dec_ldst_sz_e, width: 2
  input :dec_lsu_rd_e, width: 5
  input :dec_sraddr_e, width: 5
  input :dec_imm_asi_vld_d
  input :dec_imm_asi_d, width: 8
  input :dec_frf_r2_addr_e, width: 2
  input :dec_flush_lm
  input :dec_flush_lb
  input :dec_lsu_tid0_d, width: 2
  input :dec_lsu_tid1_d, width: 2
  output :lsu_block_store_stall
  output :lsu_block_store_rd, width: 2
  output :lsu_block_store_tid, width: 3
  output :lsu_cpq_stall
  output :lsu_sync, width: 8
  output :lsu_complete, width: 8
  output :lsu_stb_alloc, width: 8
  output :lsu_stb_dealloc, width: 8
  output :lsu_block_store_kill, width: 8
  input :tlu_flush_lsu_b
  input :tlu_pstate_cle, width: 8
  input :tlu_asi_0, width: 8
  input :tlu_asi_1, width: 8
  input :tlu_asi_0_tid, width: 2
  input :tlu_asi_1_tid, width: 2
  input :tlu_asi_0_valid
  input :tlu_asi_1_valid
  input :tlu_lsu_hpstate_hpriv, width: 8
  input :tlu_lsu_pstate_priv, width: 8
  input :tlu_tl_gt_0, width: 8
  input :tlu_lsu_clear_ctl_reg_, width: 8
  input :tlu_tte, width: 55
  input :tlu_cerer_dttp
  input :tlu_cerer_dttm
  input :tlu_cerer_dtdp
  input :tlu_cerer_dcvp
  input :tlu_cerer_dctp
  input :tlu_cerer_dctm
  input :tlu_cerer_dcdp
  input :tlu_cerer_dcl2c
  input :tlu_cerer_dcl2u
  input :tlu_cerer_dcl2nd
  input :tlu_cerer_sbdlc
  input :tlu_cerer_sbdlu
  input :tlu_cerer_sbapp
  input :tlu_cerer_sbdiou
  input :tlu_cerer_sbdpc
  input :tlu_cerer_sbdpu
  input :tlu_cerer_l2c_socc
  input :tlu_cerer_l2u_socu
  output :lsu_stb_empty, width: 8
  output :lsu_trap_flush, width: 8
  output :lsu_tlb_bypass_b
  output :lsu_tlb_real_b
  output :lsu_align_b
  output :lsu_lddf_align_b
  output :lsu_stdf_align_b
  output :lsu_dae_invalid_asi_b
  output :lsu_dae_nc_page_b
  output :lsu_dae_nfo_page_b
  output :lsu_dae_priv_viol_b
  output :lsu_dae_so_page
  output :lsu_priv_action_b
  output :lsu_va_watchpoint_b
  output :lsu_pa_watchpoint_b
  output :lsu_tlb_miss_b_
  output :lsu_illegal_inst_b
  output :lsu_daccess_prot_b
  output :lsu_perfmon_trap_b
  output :lsu_perfmon_trap_g
  output :lsu_priv_action_g
  output :lsu_tid_g, width: 3
  output :lsu_tlu_dsfsr_ct_b, width: 2
  output :lsu_sync_inst_b
  output :lsu_tlu_twocycle_m
  output :lsu_asi_error_inject, width: 32
  output :lsu_dcmh_err_g
  output :lsu_dcvp_err_g
  output :lsu_dctp_err_g
  output :lsu_dcdp_err_g
  output :lsu_dcl2c_err_g
  output :lsu_dcl2u_err_g
  output :lsu_dcl2nd_err_g
  output :lsu_dcsoc_err_g
  output :lsu_dcerr_tid_g, width: 3
  output :lsu_dcerr_sfar_g, width: 9
  output :lsu_sbdlc_err_g
  output :lsu_sbdlu_err_g
  output :lsu_sbdpc_err_g
  output :lsu_sbdpu_err_g
  output :lsu_sbapp_err_g
  output :lsu_sbdiou_err_g
  output :lsu_stberr_tid_g, width: 3
  output :lsu_stberr_index_g, width: 3
  output :lsu_stberr_priv_g, width: 2
  output :lsu_stb_flush_g
  output :lsu_dttp_err_b
  output :lsu_dtdp_err_b
  output :lsu_dtmh_err_b
  output :lsu_ext_interrupt
  output :lsu_ext_int_type, width: 2
  output :lsu_ext_int_vec, width: 6
  output :lsu_ext_int_tid, width: 3
  input :mmu_dtlb_reload
  output :lsu_mmu_va_b, width: 48
  output :lsu_context_b, width: 13
  input :exu_lsu_rs2_e, width: 8
  input :exu_lsu_address_e, width: 48
  input :exu_lsu_store_data_e, width: 64
  input :exu_lsu_va_error_m, width: 2
  input :exu_ecc_m, width: 2
  output :lsu_exu_ld_data_b, width: 64
  output :lsu_exu_ld_vld_w
  output :lsu_exu_ld_b
  output :lsu_exu_rd_m, width: 5
  output :lsu_exu_tid_m, width: 3
  output :lsu_exu_address_e, width: 35
  output :lsu_sel_lsu_addr_e
  input :fgu_lsu_fst_data_fx1, width: 64
  input :fgu_fst_ecc_error_fx2
  input :fgu_fdiv_stall
  output :lsu_fgu_fld_data_b, width: 64
  output :lsu_fgu_fld_vld_w
  output :lsu_fgu_fld_b
  output :lsu_fgu_fld_addr_b, width: 5
  output :lsu_fgu_fld_tid_b, width: 3
  output :lsu_fgu_fld_32b_b
  output :lsu_fgu_fld_odd32b_b
  output :lsu_fgu_fsr_load_b
  output :lsu_fgu_exception_w
  output :lsu_block_store_m
  output :lsu_frf_read_pending
  input :pmu_lsu_dcmiss_trap_m
  input :pmu_lsu_dtmiss_trap_m
  input :pmu_lsu_l2dmiss_trap_m, width: 8
  output :lsu_pmu_mem_type_b, width: 3
  input :l15_lsu_grant
  output :lsu_l15_lock
  output :lsu_l15_valid
  output :lsu_l15_addr, width: 40
  output :lsu_l15_cpkt, width: 26
  output :lsu_l15_data, width: 64
  input :cpx_spc_data_cx, width: 146
  input :tlu_rngf_cdbus, width: 65
  input :tlu_rngf_cdbus_error
  input :rngl_lsu_cdbus, width: 65
  output :lsu_rngf_cdbus, width: 65
  output :lsu_rngl_cdbus, width: 65
  input :lbist_run
  input :mbi_addr, width: 9
  input :mbi_run
  input :mbi_wdata, width: 8
  input :mbi_ptag_data
  input :mbi_cmpsel, width: 2
  input :mbi_dca_read_en
  input :mbi_dca_write_en
  output :lsu_mbi_dca_fail
  input :mbi_dta_read_en
  input :mbi_dta_write_en
  output :lsu_mbi_dta_fail
  input :mbi_dva_read_en
  input :mbi_dva_write_en
  output :lsu_mbi_dva_fail
  input :mbi_lru_read_en
  input :mbi_lru_write_en
  output :lsu_mbi_lru_fail
  input :mbi_dtb_read_en
  input :mbi_dtb_write_en
  output :lsu_mbi_dtb_fail
  input :mbi_stb_cam_read_en
  input :mbi_stb_cam_write_en
  output :lsu_mbi_stb_cam_fail
  input :mbi_stb_ram_read_en
  input :mbi_stb_ram_write_en
  output :lsu_mbi_stb_ram_fail
  input :mbi_cpq_read_en
  input :mbi_cpq_write_en
  output :lsu_mbi_cpq_fail
  input :mbi_cambist_run
  input :mbi_cambist_shift
  input :mbi_dis_clr_ubit
  input :mbi_init_to_zero
  input :mbi_dtb_cam_en_pre
  input :mbi_repl_write
  input :mbi_dtb_demap_en
  input :mbi_demap_type, width: 2
  output :lsu_mbi_tlb_data_cmp
  output :lsu_mbi_tlb_cam_hit
  output :lsu_mbi_tlb_cam_mhit
  output :lsu_mbi_tlb_ctxt0_hit
  output :lsu_mbi_tlb_valid
  output :lsu_mbi_tlb_used
  input :mbi_scm_cam_en_pre
  output :lsu_mbi_scm_hit
  output :lsu_mbi_scm_mhit
  output :lsu_mbi_scm_hit_ptr, width: 3
  output :lsu_mbi_scm_praw
  input :dmo_coresel
  input :dmo_dcmuxctl
  output :dcc_dmo_parity, width: 4
  output :lsu_ic_pmen
  output :lsu_ifu_cmu_pmen
  output :lsu_ifu_ftu_pmen
  output :lsu_ifu_ibu_pmen
  output :lsu_dec_pmen
  output :lsu_pku_pmen
  output :lsu_exu_pmen
  output :lsu_fgu_pmen
  output :lsu_tlu_pmen
  output :lsu_gkt_pmen
  output :lsu_spu_pmen
  output :lsu_mmu_pmen
  output :lsu_pmu_pmen
  output :lsu_misc_pmen
  output :lsu_asi_clken
  input :efu_spc_fuse_data
  input :efu_spc_fuse_dxfer_en
  input :efu_spc_fuse_dclr
  input :slow_cmp_sync_en
  input :cmp_slow_sync_en
  output :spc_efu_fuse_ddata
  output :spc_efu_fuse_dxfer_en
  input :vnw_ary

  wire :tcu_aclk
  wire :tcu_bclk
  wire :pce
  wire :rd_pce
  wire :wr_pce
  wire :bist_clk_mux_sel
  wire :spc_pcx_data_pa, width: 130
  wire :lsu_dc_pmen
  wire :lsu_asi_pwr_mgmt, width: 16
  wire :lsu_lsu_pmen
  wire :arc_scanin
  wire :arc_scanout
  wire :ard_scanin
  wire :ard_scanout
  wire :dcd_scanin
  wire :dcd_scanout
  wire :dac_bist_cmp_data, width: 8
  wire :dac_scanin
  wire :dac_scanout
  wire :cache_way_hit_top_b, width: 4
  wire :dcache_bypass_e_
  wire :dcc_dca_bypass_e_
  wire :dcache_clk_en_e
  wire :dcc_dca_clk_en_e
  wire :dcache_rclk_en_m
  wire :dcc_dca_rclk_en_m
  wire :dcache_wclk_en_e
  wire :dcc_dca_wclk_en_e
  wire :exu_lsu_address_e_rep0, width: 7
  wire :dcc_dca_fill_addr_e, width: 8
  wire :dcc_alt_addr_sel_e
  wire :dcc_dca_rvld_e
  wire :dcc_dca_wvld_e
  wire :dcp_parity, width: 16
  wire :dcp_fill_data_e, width: 128
  wire :dcc_dca_fill_way_e, width: 2
  wire :dcc_dca_byte_wr_en_e, width: 16
  wire :dcc_alt_rsel_way_m, width: 4
  wire :dcc_alt_way_sel_m
  wire :tlb_cache_way_hit_b, width: 4
  wire :dca_scanin
  wire :dca_scanout
  wire :dca_ld_data_b, width: 64
  wire :dca_rparity_b, width: 8
  wire :dca_perr_w0_b
  wire :dca_perr_w1_b
  wire :dca_perr_w2_b
  wire :dca_perr_w3_b
  wire :lmd_fill_or_byp_data_m_rep1, width: 64
  wire :dca_msb_w0_b, width: 8
  wire :dca_msb_w1_b, width: 8
  wire :dca_msb_w2_b, width: 8
  wire :dca_msb_w3_b, width: 8
  wire :hdr_sram_rvalue, width: 7
  wire :hdr_sram_rid, width: 2
  wire :hdr_sram_wr_en
  wire :hdr_sram_red_clr
  wire :dca_fuse_repair_value, width: 6
  wire :dca_fuse_repair_en_unused
  wire :dca_fuse_repair_en
  wire :dcc_mbi_run
  wire :lru_unused, width: 4
  wire :lru_parity_unused, width: 4
  wire :lru_rdata_m, width: 24
  wire :lru_scanin
  wire :lru_scanout
  wire :tgc_dva_rd_addr_e, width: 5
  wire :dcc_lru_rvld_e
  wire :dcc_lru_wr_addr_w, width: 5
  wire :dcc_lru_wvld_w
  wire :dcc_lru_wen_w, width: 4
  wire :dcc_lru_wdata_w, width: 6
  wire :tlb_pgnum, width: 27
  wire :sbd_st_predata_b_rep0, width: 48
  wire :tlb_tte_ie_b_rep01
  wire :tgc_cache_way_vld2_m, width: 4
  wire :cache_way_hit_bot_b, width: 4
  wire :dcc_scanin
  wire :dcc_scanout
  wire :dcs_wmr_scanin
  wire :dcs_wmr_scanout
  wire :dcs_scanin
  wire :dcs_scanout
  wire :sbd_st_data2_b_rep0, width: 64
  wire :stb_ram_data_rep0, width: 64
  wire :lmd_scanin
  wire :lmd_scanout
  wire :lmd_fill_way_m, width: 2
  wire :lmd_fill_addr_m, width: 7
  wire :lmc_scanin
  wire :lmc_scanout
  wire :dcc_ld_miss_ctl, width: 21
  wire :stb_cam_hit_rep0
  wire :lmd_fill_addr_e, width: 37
  wire :cid_tid_unbuf, width: 3
  wire :sbc_pic_kill_store_p4_
  wire :pic_scanin
  wire :pic_scanout
  wire :cic_cpq_wptr, width: 5
  wire :cic_cpq_wr_en
  wire :cic_cpq_rptr, width: 5
  wire :cic_cpq_rd_en
  wire :cpq_din, width: 152
  wire :cpq_scanin
  wire :cpq_scanout
  wire :cpq_dout, width: 152
  wire :cid_cpq_wdata, width: 146
  wire :cpq_rdata, width: 146
  wire :cpq_unused, width: 6
  wire :cid_scanin
  wire :cid_scanout
  wire :cic_mbi_run
  wire :red_scanin
  wire :red_scanout
  wire :cic_scanin
  wire :cic_scanout
  wire :cid_atomic_unbuf
  wire :asc_scanin
  wire :asc_scanout
  wire :asd_scanin
  wire :asd_scanout
  wire :pid_scanin
  wire :pid_scanout
  wire :stb_ram_data_corr, width: 64
  wire :stb_cam_data_rep0, width: 45
  wire :sbs0_scanin
  wire :sbs0_scanout
  wire :tlb_tte_ie_b_rep00
  wire :sbc_cam_wvld_m, width: 8
  wire :sbc_st_sel_p3, width: 8
  wire :lsu_block_store_b, width: 8
  wire :cic_st_ack, width: 8
  wire :cic_st_dequeue, width: 8
  wire :cic_rmo_dequeue, width: 8
  wire :dcc_sync_inst_w, width: 8
  wire :dcc_asi_rtn_vld, width: 8
  wire :sbs0_stb_wptr_m, width: 3
  wire :sbs0_stb_rptr, width: 3
  wire :sbs0_state_vld, width: 8
  wire :sbs0_state_ced, width: 8
  wire :sbs_state_asi_rngf, width: 8
  wire :sbs_pcx_pst_ie_p4, width: 8
  wire :sbs_all_commited, width: 8
  wire :sbs_stb_empty, width: 8
  wire :sbs_stb_full, width: 8
  wire :sbs_bst_req, width: 8
  wire :sbc_bst_sel, width: 8
  wire :sbc_st_addr_new, width: 8
  wire :sbs_asi_indet_req, width: 8
  wire :sbs_asi_indet_retire, width: 8
  wire :sbs_rmo_st_p4, width: 8
  wire :sbs_blk_st_p4, width: 8
  wire :sbs0_st_type, width: 2
  wire :sbs_asi_rq_vld, width: 8
  wire :sbs_atm_rq_vld, width: 8
  wire :sbs_pcx_rq_vld, width: 8
  wire :sbs1_scanin
  wire :sbs1_scanout
  wire :sbs1_stb_wptr_m, width: 3
  wire :sbs1_stb_rptr, width: 3
  wire :sbs1_state_vld, width: 8
  wire :sbs1_state_ced, width: 8
  wire :sbs1_st_type, width: 2
  wire :sbs2_scanin
  wire :sbs2_scanout
  wire :sbs2_stb_wptr_m, width: 3
  wire :sbs2_stb_rptr, width: 3
  wire :sbs2_state_vld, width: 8
  wire :sbs2_state_ced, width: 8
  wire :sbs2_st_type, width: 2
  wire :sbs3_scanin
  wire :sbs3_scanout
  wire :sbs3_stb_wptr_m, width: 3
  wire :sbs3_stb_rptr, width: 3
  wire :sbs3_state_vld, width: 8
  wire :sbs3_state_ced, width: 8
  wire :sbs3_st_type, width: 2
  wire :sbs4_scanin
  wire :sbs4_scanout
  wire :sbs4_stb_wptr_m, width: 3
  wire :sbs4_stb_rptr, width: 3
  wire :sbs4_state_vld, width: 8
  wire :sbs4_state_ced, width: 8
  wire :sbs4_st_type, width: 2
  wire :sbs5_scanin
  wire :sbs5_scanout
  wire :sbs5_stb_wptr_m, width: 3
  wire :sbs5_stb_rptr, width: 3
  wire :sbs5_state_vld, width: 8
  wire :sbs5_state_ced, width: 8
  wire :sbs5_st_type, width: 2
  wire :sbs6_scanin
  wire :sbs6_scanout
  wire :sbs6_stb_wptr_m, width: 3
  wire :sbs6_stb_rptr, width: 3
  wire :sbs6_state_vld, width: 8
  wire :sbs6_state_ced, width: 8
  wire :sbs6_st_type, width: 2
  wire :sbs7_scanin
  wire :sbs7_scanout
  wire :sbs7_stb_wptr_m, width: 3
  wire :sbs7_stb_rptr, width: 3
  wire :sbs7_state_vld, width: 8
  wire :sbs7_state_ced, width: 8
  wire :sbs7_st_type, width: 2
  wire :sbc_scanin
  wire :sbc_scanout
  wire :spd_scanin
  wire :spd_scanout
  wire :sec_scanin
  wire :sec_scanout
  wire :sec_corr_bit, width: 64
  wire :stb_cecc_err
  wire :stb_uecc_err
  wire :sed_scanin
  wire :sed_scanout
  wire :bist_cmp_data_rep0, width: 8
  wire :sbc_mbi_run
  wire :sbd_scanin
  wire :sbd_scanout
  wire :exu_lsu_store_data_e_rep0, width: 64
  wire :stb_st_addr_m, width: 37
  wire :dcc_ldst_bmask, width: 8
  wire :dcc_stb_cam_vld_m
  wire :sbc_cam_tid, width: 3
  wire :stb_cam_line_en_b, width: 8
  wire :sbc_cam_rwptr, width: 6
  wire :sbc_cam_wptr_vld_m
  wire :sbc_cam_rptr_vld
  wire :dcc_stb_quad_ld_cam
  wire :stb_cam_scanin
  wire :stb_cam_scanout
  wire :stb_cam_data, width: 45
  wire :stb_ld_part_raw
  wire :stb_cam_hit_ptr, width: 3
  wire :stb_cam_hit
  wire :stb_cam_mhit
  wire :sbc_ram_rptr, width: 6
  wire :sbc_ram_rptr_vld
  wire :sbc_ram_wptr_vld_b
  wire :sbc_ram_wptr, width: 6
  wire :stb_ram_din, width: 84
  wire :stb_ram_scanin
  wire :stb_ram_scanout
  wire :stb_ram_dout, width: 84
  wire :sbd_st_datab_b, width: 64
  wire :sed_ecc_b, width: 14
  wire :sbc_stb_ctl_data, width: 3
  wire :stb_cparity
  wire :stb_ram_rd_data, width: 64
  wire :stb_ram_unused, width: 2
  wire :stb_ram_rd_ecc, width: 14
  wire :stb_ram_rd_ctl, width: 3
  wire :stb_ram_rd_cparity
  wire :dta_clken
  wire :dcc_dta_clken
  wire :dta_rdata_w0_m, width: 30
  wire :dta_rdata_w1_m, width: 30
  wire :dta_rdata_w2_m, width: 30
  wire :dta_rdata_w3_m, width: 30
  wire :dta_scanin
  wire :dta_scanout
  wire :dcc_dta_fill_addr_e, width: 7
  wire :dcc_dta_index1_sel_e
  wire :dcc_dta_fill_way_e, width: 2
  wire :dcc_dta_rvld_e
  wire :dcc_dta_wvld_e
  wire :dcc_dta_parity
  wire :dva_valid2_m, width: 16
  wire :dva_valid_m, width: 16
  wire :dva_scanin
  wire :dva_scanout
  wire :dcc_dva_rvld_e
  wire :dcc_dva_wr_addr_e, width: 5
  wire :dcc_dva_wvld_e
  wire :dcc_dva_bit_wen_e, width: 16
  wire :tgc_dva_din, width: 32
  wire :tgc_scanin
  wire :tgc_scanout
  wire :lsu_va_m, width: 48
  wire :tgd_scanin
  wire :tgd_scanout
  wire :tte_ubit
  wire :tld_ubit
  wire :dcc_tlb_bypass
  wire :tlc_wr_u_en
  wire :dcc_tlb_rd_e
  wire :tld_rw_index, width: 7
  wire :tlc_rw_index_vld
  wire :dcc_tlb_lookup
  wire :tlc_demap
  wire :tlc_demap_context
  wire :tlc_demap_all
  wire :tlc_demap_real
  wire :tgd_tag_c1, width: 13
  wire :tld_tag_pid, width: 3
  wire :tld_tag_real
  wire :tld_tag_valid
  wire :tgd_tag_c0, width: 13
  wire :tld_tag_mask, width: 3
  wire :tld_data, width: 38
  wire :tlc_dis_clr_ubit
  wire :dta_rdata_w0_rep, width: 29
  wire :dta_rdata_w1_rep, width: 29
  wire :dta_rdata_w2_rep, width: 29
  wire :dta_rdata_w3_rep, width: 29
  wire :tgc_cache_way_vld_m, width: 4
  wire :tlb_cache_hit_b
  wire :tlb_scanin
  wire :tlb_scanout
  wire :tld_scanin
  wire :tld_scanout
  wire :dcs_pid_e, width: 3
  wire :dcc_tlb_real
  wire :tlc_scanin
  wire :tlc_scanout
  wire :tld_mbi_dtb_write_en
  wire :tld_mbi_repl_write
  wire :tld_mbi_dis_clr_ubit
  wire :tld_mbi_dtb_demap_en
  wire :tld_mbi_demap_type, width: 2
  wire :ard_retl_ctl_1f
  wire :ard_retl_vld_1f
  wire :ard_retl_rd_1f
  wire :ard_retl_tid_1f, width: 3
  wire :ard_retl_ack_1f
  wire :ard_retl_exc_1f, width: 2
  wire :ard_retf_ctl_1f
  wire :ard_retf_vld_1f
  wire :ard_retf_rd_1f
  wire :ard_retf_tid_1f, width: 3
  wire :ard_retf_ack_1f
  wire :ard_retf_exc_1f, width: 2
  wire :arc_retl_vld_2f
  wire :arc_retf_vld_2f
  wire :arc_sel_fast
  wire :arc_pid_ctl_2f, width: 7
  wire :ard_pid_data, width: 64
  wire :dac_byte_one_extend, width: 7
  wire :dac_byte_sel_data, width: 7
  wire :dac_swap7_byte0_l
  wire :dac_swap7_byte3_l
  wire :dac_swap7_byte4_l
  wire :dac_swap7_byte7_l
  wire :dac_swap6_byte1_l
  wire :dac_swap6_byte2_l
  wire :dac_swap6_byte5_l
  wire :dac_swap6_byte6_l
  wire :dac_swap5_byte1_l
  wire :dac_swap5_byte2_l
  wire :dac_swap5_byte5_l
  wire :dac_swap5_byte6_l
  wire :dac_swap4_byte0_l
  wire :dac_swap4_byte3_l
  wire :dac_swap4_byte4_l
  wire :dac_swap4_byte7_l
  wire :dac_swap3_byte0_r
  wire :dac_swap3_byte3_r
  wire :dac_swap3_byte4_r
  wire :dac_swap3_byte7_r
  wire :dac_swap2_byte1_r
  wire :dac_swap2_byte2_r
  wire :dac_swap2_byte5_r
  wire :dac_swap2_byte6_r
  wire :dac_swap1_byte0_r
  wire :dac_swap1_byte1_r
  wire :dac_swap1_byte2_r
  wire :dac_swap1_byte3_r
  wire :dac_swap1_byte4_r
  wire :dac_swap1_byte5_r
  wire :dac_swap1_byte6_r
  wire :dac_swap1_byte7_r
  wire :dac_swap0_byte0_r
  wire :dac_swap0_byte1_r
  wire :dac_swap0_byte2_r
  wire :dac_swap0_byte3_r
  wire :dac_swap0_byte4_r
  wire :dac_swap0_byte5_r
  wire :dac_swap0_byte6_r
  wire :dac_swap0_byte7_r
  wire :dcd_dca_data_compare, width: 2
  wire :dcs_memref_m
  wire :lsu_mmu_va_m, width: 48
  wire :dcc_ld_inst_vld_m
  wire :dcc_l2fill_vld_m
  wire :dcc_lendian_pre_m
  wire :dcc_bendian_byp_m
  wire :dcc_baddr_m, width: 3
  wire :dcc_ld_sz_m, width: 2
  wire :dcc_signed_m
  wire :lmc_asi_bypass_m
  wire :lmc_byp_vld_m
  wire :lmd_misc_msb_m, width: 8
  wire :bist_wdata_1, width: 8
  wire :lsu_lsu_pmen_
  wire :lmd_fill_data_e, width: 128
  wire :dcc_parity_invert, width: 8
  wire :tlc_use_primary_context_c0
  wire :tlc_use_secondary_context_c0
  wire :tld_tid, width: 3
  wire :tlc_wr_or_demap
  wire :tld_va_m_eq_zero
  wire :lmd_sz_m, width: 2
  wire :lmd_fpld_m
  wire :lmd_sxt_fsr_m
  wire :lmd_rd_m, width: 5
  wire :lmd_fpodd32b_m
  wire :lmd_fp32b_m
  wire :lmd_bendian_m
  wire :lmd_ld_addr_m, width: 3
  wire :lmd_fill_way_e, width: 2
  wire :lmd_wrtag_parity_e
  wire :lmc_cpq_tid_m, width: 3
  wire :lmc_thrd_byp_sel_e, width: 8
  wire :lmc_byp_tid_m, width: 3
  wire :lmc_pref_issued, width: 8
  wire :lmc_bld_annul
  wire :lmc_bld_last_e
  wire :lmc_bld_miss_e
  wire :lmc_full_raw_w
  wire :lmc_ld_stall
  wire :lmc_l2_err_noup
  wire :lmc_l2_uerr
  wire :tlb_tte_cp_b
  wire :tlb_tte_wbit_b
  wire :tlb_tte_ebit_b
  wire :tlb_tte_pbit_b
  wire :tlb_tte_nfo_b
  wire :tlb_cam_hit
  wire :tlb_cam_mhit
  wire :tlb_pgsize, width: 3
  wire :tlb_context0_hit
  wire :tlb_tag_parity
  wire :tlb_tte_data_parity
  wire :dcs_asi_d, width: 8
  wire :dcs_wpt_mask_m, width: 8
  wire :dcs_wpt_enable_m, width: 2
  wire :dcs_wpt_mode_m, width: 2
  wire :dcs_dc_enable, width: 8
  wire :dcs_dmmu_enable_d
  wire :lsu_va_b, width: 21
  wire :cic_l2fill_vld_e
  wire :cic_cpq_ld_sel
  wire :cic_invalidate_e
  wire :cic_xinval_e
  wire :cic_st_update_e
  wire :cic_rtn_cmplt
  wire :cic_oddrd_e
  wire :cic_inv_wen_e, width: 16
  wire :cic_cpq_stall
  wire :cid_tid, width: 3
  wire :cid_xway, width: 2
  wire :cid_st_addr, width: 8
  wire :cid_st_way, width: 2
  wire :cid_st_bmask, width: 8
  wire :cid_inv_index, width: 5
  wire :cid_ncache
  wire :cid_atomic
  wire :cid_l2miss
  wire :sbc_bst_in_prog_m
  wire :sbc_tid_m, width: 3
  wire :lsu_block_store_alloc, width: 8
  wire :tgd_w0_parity_b
  wire :tgd_w1_parity_b
  wire :tgd_w2_parity_b
  wire :tgd_w3_parity_b
  wire :tgd_va_wp_47_16
  wire :tgd_va_wp_15_3
  wire :tgd_pa_wp_39_16
  wire :tgd_pa_wp_15_3
  wire :tgd_prty_256m_b
  wire :tgd_prty_4m_b
  wire :tgd_prty_64k_b
  wire :tgd_prty_8k_b
  wire :tgd_prty_ctxt0_b
  wire :tgd_prty_ctxt1_b
  wire :tgc_verr_b, width: 4
  wire :bist_cmp_data, width: 8
  wire :bist_cmpsel_1, width: 2
  wire :bist_addr_1, width: 4
  wire :bist_srm_rd_1
  wire :bist_scm_rd_1
  wire :dcc_exception_flush_b
  wire :dcc_asi_load_m
  wire :dcc_asi_load_b
  wire :dcc_asi_store_b
  wire :dcc_asi_iomap_m
  wire :dcc_asi_iomap_b
  wire :dcc_asi_rngf_b
  wire :dcc_asi_indet_b
  wire :dcc_binit_st_b
  wire :dcc_dva_din_e
  wire :dcc_dva_din2_e
  wire :dcc_cache_diag_wr_m
  wire :dcc_cache_diag_wr_b
  wire :dcc_bmask_parity_b
  wire :dcc_ld_miss_b
  wire :dcc_early_ld_b
  wire :dcc_ctxt_tid0_d, width: 2
  wire :dcc_ctxt_tid1_d, width: 2
  wire :dcc_ctxt_tg_d
  wire :dcc_tid_e, width: 3
  wire :dcc_tid_m, width: 3
  wire :dcc_tid_b, width: 3
  wire :dcc_asi_m, width: 8
  wire :dcc_ld_inst_unqual_e
  wire :dcc_pref_inst_m
  wire :dcc_std_inst_m
  wire :dcc_ldstub_inst_m
  wire :dcc_atomic_b
  wire :dcc_casa_inst_b
  wire :dcc_pst_asi_b
  wire :dcc_tte_vld_m
  wire :dcc_ldst_sz_m, width: 2
  wire :dcc_fp32b_sel_m
  wire :dcc_blk_inst_m
  wire :dcc_blk_inst_b
  wire :dcc_ldbl_b
  wire :dcc_ncache_b
  wire :dcc_st_rq_type_w, width: 2
  wire :dcc_sync_pipe_w
  wire :dcc_priv_b
  wire :dcc_hpriv_b
  wire :dcc_pctxt_sel_e
  wire :dcc_sctxt_sel_e
  wire :dcc_ld_miss_ldd
  wire :dcc_asi_reload_sel, width: 8
  wire :dcc_wr_wtchpt, width: 8
  wire :dcc_wr_lsu_ctl_reg, width: 8
  wire :dcc_wr_pwr_mgmt
  wire :dcc_ceter_wr_w
  wire :dcc_p0ctxt_rd_m
  wire :dcc_p1ctxt_rd_m
  wire :dcc_s0ctxt_rd_m
  wire :dcc_s1ctxt_rd_m
  wire :dcc_pid_rd_m
  wire :dcc_wtchpt_sel_m
  wire :dcc_demap_asi_m
  wire :dcc_wtchpt_rd_b
  wire :dcc_rd_lsu_ctl_reg_b
  wire :dcc_rd_diag_reg_b
  wire :dcc_rd_diag_dca_b
  wire :dcc_rd_core_id_b
  wire :dcc_rd_intr_id_b
  wire :dcc_rd_dt_diag_m
  wire :dcc_rd_dt_diag_b
  wire :dcc_stb_diag_rd_m
  wire :dcc_rd_error_inj_b
  wire :dcc_rd_pwr_mgmt_b
  wire :dcc_wr_error_inj_m
  wire :dcc_wr_error_inj_w
  wire :dcc_tlb_data_read_b
  wire :dcc_tlb_tag0_read_b
  wire :dcc_tlb_tag1_read_b
  wire :dcc_tlb_rw_index_e
  wire :dcc_rd_rhs_asi_b
  wire :dcc_lsu_asi_rd_b
  wire :dcc_lsu_asi_sel_w
  wire :dcc_stb_diag_sel_w3
  wire :dcc_stb_data_rd_w3
  wire :dcc_stb_ecc_rd_w3
  wire :dcc_stb_ctl_rd_w3
  wire :dcc_stb_addr_sel_w3
  wire :dcc_stb_ptr_rd_w3
  wire :dcc_direct_map
  wire :dcc_dcs_memref_e
  wire :dcc_perror_b
  wire :dcc_perr_enc_b, width: 2
  wire :lsu_va_w, width: 10
  wire :dcc_sbd_e_clken
  wire :dcc_sbd_m_clken
  wire :dcc_ldst_m_clken
  wire :dcc_asi_rtn_excp
  wire :dcc_asi_rtn_rd
  wire :asc_wr_p0ctxt, width: 8
  wire :asc_wr_p1ctxt, width: 8
  wire :asc_wr_s0ctxt, width: 8
  wire :asc_wr_s1ctxt, width: 8
  wire :asc_wr_pid, width: 8
  wire :asc_wrasi, width: 8
  wire :tgd_ldxa_asi_data_b, width: 64
  wire :dcs_context0_e, width: 13
  wire :dcs_context1_e, width: 13
  wire :dcs_ldxa_asi_data_w, width: 64
  wire :dcs_watchpoint_m, width: 45
  wire :lmc_lmq_enable_b, width: 8
  wire :lmc_lmq_bypass_en, width: 8
  wire :lmc_pcx_sel_p4, width: 8
  wire :lmc_byp_sel_e, width: 8
  wire :lmc_thrd_byp_sel_m, width: 8
  wire :lmc_lmq0_byp_sel, width: 5
  wire :lmc_lmq1_byp_sel, width: 5
  wire :lmc_lmq2_byp_sel, width: 5
  wire :lmc_lmq3_byp_sel, width: 5
  wire :lmc_lmq4_byp_sel, width: 5
  wire :lmc_lmq5_byp_sel, width: 5
  wire :lmc_lmq6_byp_sel, width: 5
  wire :lmc_lmq7_byp_sel, width: 5
  wire :lmc_bld_addr54, width: 2
  wire :lmc_bld_req
  wire :lmc_bld_req_
  wire :lmc_lmd_ncache_b
  wire :lmc_rd_update, width: 8
  wire :lmc_ld_unfilled, width: 8
  wire :lmc_bist_or_diag_e
  wire :lmc_byp_data_hi
  wire :lmc_byp_data_enable
  wire :stb_st_addr_b, width: 27
  wire :sbd_st_addr_b, width: 37
  wire :stb_ldxa_asi_data_w, width: 64
  wire :cid_fill_data_e, width: 128
  wire :cid_st_data_sel
  wire :cic_diag_data_sel_e
  wire :lmc_mbi_run
  wire :lmd_addrb2
  wire :lmd_asi_ld, width: 8
  wire :lmd_asi_indet, width: 8
  wire :lmd_sec_cmp_b, width: 8
  wire :lmd_fill_sz_b0_e
  wire :lmd_rd_e, width: 2
  wire :lmd_bypass_data_m, width: 64
  wire :lmd_fill_or_byp_data_m, width: 64
  wire :lmd_pcx_rqtyp, width: 3
  wire :lmd_pcx_nc
  wire :lmd_pcx_pref
  wire :lmd_pcx_rway, width: 2
  wire :lmd_pcx_addr, width: 40
  wire :lmd_asi_rngf
  wire :lmd_asi_type, width: 2
  wire :lmd_asi_asi, width: 8
  wire :lmd_sz_b1
  wire :lmd_sz_b0
  wire :lmd_ldbl
  wire :lmd_dc_err_e, width: 2
  wire :pic_casa_squash_req
  wire :pic_early_ld_b_sel_p3
  wire :pic_no_load_p3
  wire :pic_asi_busy
  wire :cic_cpq_ld_rdy
  wire :cic_cpq_ld_rdy_
  wire :cic_div_stall_d
  wire :cic_xinval, width: 8
  wire :cic_set_inval
  wire :cic_ext_interrupt
  wire :cid_err, width: 2
  wire :cid_dcsoc_err_e
  wire :sbc_st_atom_p3, width: 8
  wire :sbc_rawp_rst, width: 8
  wire :sbc_st_sel_tid_p4, width: 3
  wire :sbc_force_inv
  wire :lmc_pcx_rq_vld
  wire :lmc_asi_rq_vld
  wire :lmc_ld_rq_p3
  wire :lmc_ld_vld_p4
  wire :lmc_ld_no_req_p4
  wire :lmc_ld_inv_p4
  wire :lmc_ld_tid, width: 3
  wire :lmc_ldd_vld, width: 8
  wire :lmc_ld_sz, width: 5
  wire :lmc_ld_inst_w
  wire :lmc_asi_indet_retire
  wire :sbc_asi_rq_p3
  wire :sbc_pcx_rq_p3
  wire :sbc_st_atomic_p2
  wire :sbc_st_rq_p2
  wire :sbc_indet_block_p3
  wire :asc_pid_ack
  wire :lsu_ring_ctl
  wire :pic_ld_pcx_sel_p4
  wire :pic_st_pcx_sel_p3
  wire :pic_st_pcx_sel_p4
  wire :pic_st_asi_sel_p3
  wire :pic_st_asi_p4
  wire :pic_ld_asi_p4
  wire :pic_st_sel_p3
  wire :pic_asi_sel_p4
  wire :pic_asi_req
  wire :cic_byp_sel
  wire :cic_d1_sel
  wire :cic_cpq_sel
  wire :cic_fifo_sel
  wire :cic_fifo_clken
  wire :cid_pkt_type, width: 5
  wire :cid_cpuid, width: 3
  wire :cid_xinval
  wire :cid_pref
  wire :cid_st_vector, width: 16
  wire :cid_inv_vec, width: 18
  wire :cid_rmo_ack
  wire :cid_set_inval
  wire :cid_set_icinval
  wire :cid_d1_rtntyp, width: 5
  wire :cid_d1_tid, width: 3
  wire :cid_d1_cpuid, width: 3
  wire :cid_d1_wv
  wire :cid_d1_rmo
  wire :cid_d1_pref
  wire :cid_d1_inval, width: 2
  wire :cid_cpq_cmp_1
  wire :cid_cpq_cmp_2
  wire :cid_cpq_cmp_3
  wire :bist_cmpsel_2
  wire :asd_p2a_vld
  wire :asd_p2a_fast
  wire :asd_ring_ctl, width: 8
  wire :asd_ring_asi, width: 8
  wire :asd_ring_addr, width: 6
  wire :sbc_pid_kill_store_p4_
  wire :asc_ring_ctl
  wire :asc_ring_data
  wire :asc_ring_local
  wire :asc_ring_fast
  wire :pid_asi_pkt, width: 128
  wire :sbc_st_pcx_nc
  wire :sbc_st_asi_fs
  wire :sbc_pcx_bmask, width: 8
  wire :sbc_pcx_addr, width: 3
  wire :sbc_pcx_rmo_st
  wire :sbc_pcx_blk_st
  wire :sbc_st_type_p4, width: 3
  wire :sbc_rmo_st_b
  wire :sbc_bst_in_prog_b
  wire :sbc_fgu_ecc_b
  wire :sbc_bst_rd_err
  wire :sbc_sbs_kill_store_p4_
  wire :sbc_tte_vld_b
  wire :sbc_blk_inst_b
  wire :spd_st_line_match
  wire :stb_ram_ctl, width: 3
  wire :stb_cam_perr
  wire :sed_bist_cmp_0
  wire :sed_bist_cmp_1
  wire :sed_bist_cmp_2
  wire :sed_bist_cmp_3
  wire :sbc_thread_b, width: 8
  wire :sbc_st_int_sel_m
  wire :sbc_std_le_m
  wire :sbc_st_le_if_ie_m
  wire :sbc_st_le_not_ie_m
  wire :sbc_st_sz_m, width: 2
  wire :sbc_inv_addr_prty
  wire :sbc_inv_ecc, width: 7
  wire :sbc_twocycle_inst_w
  wire :sbc_cam_line_en_m, width: 8
  wire :sbc_diag_wptr_w3, width: 3
  wire :sbc_spd_clken
  wire :sbc_ramout_clken
  wire :sbc_tidb_eq_tidw
  wire :sbc_load_bst_addr
  wire :sbc_bst_offset, width: 3
  wire :stb_ram_cparity
  wire :stb_cparity_calc
  wire :sed_c1_lo, width: 2
  wire :sed_c1_hi, width: 2
  wire :sed_c2_lo, width: 2
  wire :sed_c2_hi, width: 2
  wire :sed_c4_lo, width: 2
  wire :sed_c4_hi, width: 2
  wire :sed_c8_lo, width: 2
  wire :sed_c8_hi, width: 2
  wire :sed_c16_lo, width: 2
  wire :sed_c16_hi, width: 2
  wire :sed_cf_lo, width: 3
  wire :sed_cf_hi, width: 3
  wire :sed_c32_hi
  wire :sed_c32_lo
  wire :sec_st_sz_dw_std_le_b
  wire :sec_st_sz_dw_le_not_ie_b
  wire :sec_st_sz_dw_be_not_ie_b
  wire :sec_st_sz_word_le_not_ie_b
  wire :sec_st_sz_word_be_not_ie_b
  wire :sec_st_sz_hw_le_not_ie_b
  wire :sec_st_sz_hw_be_not_ie_b
  wire :sec_st_sz_dw_le_if_ie_b
  wire :sec_st_sz_dw_be_if_ie_b
  wire :sec_st_sz_word_le_if_ie_b
  wire :sec_st_sz_word_be_if_ie_b
  wire :sec_st_sz_hw_le_if_ie_b
  wire :sec_st_sz_hw_be_if_ie_b
  wire :sec_st_sz_byte_b
  wire :sbd_st_data_b, width: 64
  wire :stb_ram_data, width: 64
  wire :tlb_pgnum_crit, width: 27
  wire :tlb_tte_ie_b
  wire :sbd_st_data2_b, width: 64
  wire :sbd_st_predata_b, width: 48
  wire :tgd_bist_compare
  wire :tgc_way_sel_m, width: 2
  wire :bist_dta_cmp_en
  wire :tlb_tte_data, width: 38
  wire :tlb_tte_tag, width: 66
  wire :tlb_tte_u_bit
  wire :tld_prty_256m
  wire :tld_prty_4m
  wire :tld_prty_64k
  wire :tld_prty_8k
  wire :tld_prty_ctxt0
  wire :tld_prty_ctxt1
  wire :tld_tag_c0, width: 13
  wire :tld_tag_c1, width: 13
  wire :tlc_sel_tte_tag
  wire :tlc_sel_demap_tag_c0
  wire :tlc_sel_demap_tag_c1
  wire :tlc_sel_write_tag
  wire :tlc_sel_dm_tag
  wire :tlc_sel_wr_dm_bist
  wire :tlc_write_next
  wire :tlc_tte0_clken
  wire :tlc_tte1_clken
  wire :tlc_tag_error_inj
  wire :tlc_data_error_inj
  wire :tlc_mbi_run
  wire :tld_demap_control0, width: 3
  wire :tld_demap_control1, width: 4
  wire :tld_use_secondary_context0
  wire :tld_index_valid
  wire :arc_arc_pid_ctl_2f, width: 7
  wire :arc_lsu_tid_g, width: 3
  wire :ard_ard_retl_tid_1f, width: 3
  wire :ard_ard_retl_exc_1f, width: 2
  wire :ard_ard_retf_tid_1f, width: 3
  wire :ard_ard_retf_exc_1f, width: 2
  wire :ard_ard_pid_data, width: 64
  wire :dcd_lsu_exu_ld_data_b, width: 64
  wire :dcd_lsu_fgu_fld_data_b, width: 64
  wire :dcd_dcd_dca_data_compare, width: 2
  wire :dcd_lsu_mmu_va_b, width: 48
  wire :dac_dac_byte_one_extend, width: 7
  wire :dac_dac_byte_sel_data, width: 7
  wire :dac_dac_bist_cmp_data, width: 8
  wire :dca_dcache_rd_addr_e, width: 8
  wire :dca_dcache_wdata_e, width: 144
  wire :dca_dcache_rdata_b, width: 64
  wire :dca_dcache_rparity_b, width: 8
  wire :dca_dcache_rdata_msb_w0_b, width: 8
  wire :dca_dcache_rdata_msb_w1_b, width: 8
  wire :dca_dcache_rdata_msb_w2_b, width: 8
  wire :dca_dcache_rdata_msb_w3_b, width: 8
  wire :dca_fuse_dca_repair_value, width: 6
  wire :dca_fuse_dca_repair_en, width: 2
  wire :dca_dca_fuse_repair_value, width: 6
  wire :dca_dca_fuse_repair_en, width: 2
  wire :dcp_dcp_fill_data_e, width: 128
  wire :dcp_dcp_parity, width: 16
  wire :lru_din, width: 32
  wire :lru_bit_wen, width: 32
  wire :lru_dout, width: 32
  wire :dcc_lmd_fill_addr_e, width: 8
  wire :dcc_tlb_pgnum_b39
  wire :dcc_lsu_va_m, width: 16
  wire :dcc_lsu_va_b, width: 18
  wire :dcc_sbd_st_data_b, width: 2
  wire :dcc_mbi_cmpsel
  wire :dcc_dcc_dca_fill_way_e, width: 2
  wire :dcc_dcc_dca_fill_addr_e, width: 8
  wire :dcc_dcc_dca_byte_wr_en_e, width: 16
  wire :dcc_dcc_parity_invert, width: 8
  wire :dcc_dcc_alt_rsel_way_m, width: 4
  wire :dcc_dcc_dta_fill_addr_e, width: 7
  wire :dcc_dcc_dta_fill_way_e, width: 2
  wire :dcc_dcc_dva_wr_addr_e, width: 5
  wire :dcc_dcc_dva_bit_wen_e, width: 16
  wire :dcc_dcc_lru_wdata_w, width: 6
  wire :dcc_dcc_lru_wen_w, width: 4
  wire :dcc_dcc_lru_wr_addr_w, width: 5
  wire :dcc_dcc_ldst_bmask, width: 8
  wire :dcc_dcc_ctxt_tid0_d, width: 2
  wire :dcc_dcc_ctxt_tid1_d, width: 2
  wire :dcc_dcc_tid_e, width: 3
  wire :dcc_dcc_tid_m, width: 3
  wire :dcc_dcc_tid_b, width: 3
  wire :dcc_dcc_asi_m, width: 8
  wire :dcc_dcc_baddr_m, width: 3
  wire :dcc_dcc_ldst_sz_m, width: 2
  wire :dcc_dcc_ld_sz_m, width: 2
  wire :dcc_dcc_st_rq_type_w, width: 2
  wire :dcc_dcc_ld_miss_ctl, width: 21
  wire :dcc_dcc_sync_inst_w, width: 8
  wire :dcc_dcc_asi_reload_sel, width: 8
  wire :dcc_dcc_wr_wtchpt, width: 8
  wire :dcc_dcc_wr_lsu_ctl_reg, width: 8
  wire :dcc_dcc_perr_enc_b, width: 2
  wire :dcc_dcc_dmo_parity, width: 4
  wire :dcc_lsu_va_w, width: 10
  wire :dcc_dcc_asi_rtn_vld, width: 8
  wire :dcc_lsu_exu_tid_m, width: 3
  wire :dcc_lsu_exu_rd_m, width: 5
  wire :dcc_lsu_fgu_fld_tid_b, width: 3
  wire :dcc_lsu_fgu_fld_addr_b, width: 5
  wire :dcc_lsu_sync, width: 8
  wire :dcc_lsu_complete, width: 8
  wire :dcc_lsu_tlu_dsfsr_ct_b, width: 2
  wire :dcc_lsu_pmu_mem_type_b, width: 3
  wire :dcs_asd_asi_data, width: 13
  wire :dcs_lsu_va_m, width: 21
  wire :dcs_lsu_va_b, width: 21
  wire :dcs_dcs_asi_d, width: 8
  wire :dcs_dcs_context0_e, width: 13
  wire :dcs_dcs_context1_e, width: 13
  wire :dcs_dcs_pid_e, width: 3
  wire :dcs_dcs_ldxa_asi_data_w, width: 64
  wire :dcs_dcs_watchpoint_m, width: 45
  wire :dcs_dcs_dc_enable, width: 8
  wire :dcs_dcs_wpt_mask_m, width: 8
  wire :dcs_dcs_wpt_enable_m, width: 2
  wire :dcs_dcs_wpt_mode_m, width: 2
  wire :dcs_lsu_immu_enable, width: 8
  wire :dcs_lsu_ic_enable, width: 8
  wire :dcs_lsu_context_b, width: 13
  wire :dcs_lsu_asi_error_inject, width: 32
  wire :dcs_lsu_asi_pwr_mgmt, width: 16
  wire :lmd_sbd_st_addr_b, width: 2
  wire :lmd_lsu_va_b, width: 13
  wire :lmd_lsu_cpx_cpkt, width: 3
  wire :lmd_lmd_asi_ld, width: 8
  wire :lmd_lmd_asi_indet, width: 8
  wire :lmd_lmd_sec_cmp_b, width: 8
  wire :lmd_lmd_ld_addr_m, width: 3
  wire :lmd_lmd_fill_way_e, width: 2
  wire :lmd_lmd_fill_way_m, width: 2
  wire :lmd_lmd_sz_m, width: 2
  wire :lmd_lmd_rd_e, width: 2
  wire :lmd_lmd_rd_m, width: 5
  wire :lmd_lmd_bypass_data_m, width: 64
  wire :lmd_lmd_fill_data_e, width: 128
  wire :lmd_lmd_fill_or_byp_data_m, width: 64
  wire :lmd_lmd_misc_msb_m, width: 8
  wire :lmd_lmd_fill_addr_e, width: 37
  wire :lmd_lmd_fill_addr_m, width: 7
  wire :lmd_lmd_pcx_rqtyp, width: 3
  wire :lmd_lmd_pcx_rway, width: 2
  wire :lmd_lmd_pcx_addr, width: 40
  wire :lmd_lmd_asi_type, width: 2
  wire :lmd_lmd_asi_asi, width: 8
  wire :lmd_lmd_dc_err_e, width: 2
  wire :lmd_lsu_ifu_ld_index, width: 6
  wire :lmd_lsu_ext_int_type, width: 2
  wire :lmd_lsu_ext_int_vec, width: 6
  wire :lmd_lsu_ext_int_tid, width: 3
  wire :lmc_dcc_ld_miss_ctl_b43
  wire :lmc_lmd_fill_addr_b3_e
  wire :lmc_tlb_pgnum_b39
  wire :lmc_sbd_st_data_b_62
  wire :lmc_lmc_lmq_enable_b, width: 8
  wire :lmc_lmc_pcx_sel_p4, width: 8
  wire :lmc_lmc_ld_tid, width: 3
  wire :lmc_lmc_byp_sel_e, width: 8
  wire :lmc_lmc_cpq_tid_m, width: 3
  wire :lmc_lmc_lmq_bypass_en, width: 8
  wire :lmc_lmc_bld_addr54, width: 2
  wire :lmc_lmc_rd_update, width: 8
  wire :lmc_lmc_pref_issued, width: 8
  wire :lmc_lmc_ldd_vld, width: 8
  wire :lmc_lmc_ld_unfilled, width: 8
  wire :lmc_lmc_ld_sz, width: 5
  wire :lmc_lmc_thrd_byp_sel_e, width: 8
  wire :lmc_lmc_thrd_byp_sel_m, width: 8
  wire :lmc_lmc_byp_tid_m, width: 3
  wire :lmc_lmc_lmq0_byp_sel, width: 5
  wire :lmc_lmc_lmq1_byp_sel, width: 5
  wire :lmc_lmc_lmq2_byp_sel, width: 5
  wire :lmc_lmc_lmq3_byp_sel, width: 5
  wire :lmc_lmc_lmq4_byp_sel, width: 5
  wire :lmc_lmc_lmq5_byp_sel, width: 5
  wire :lmc_lmc_lmq6_byp_sel, width: 5
  wire :lmc_lmc_lmq7_byp_sel, width: 5
  wire :lmc_lsu_ifu_no_miss, width: 8
  wire :lmc_lsu_dcerr_tid_g, width: 3
  wire :lmc_lsu_stberr_tid_g, width: 3
  wire :cpq_dout_2, width: 152
  wire :cid_cid_fill_data_e, width: 128
  wire :cid_cid_pkt_type, width: 5
  wire :cid_cid_tid, width: 3
  wire :cid_cid_tid_unbuf, width: 3
  wire :cid_cid_cpuid, width: 3
  wire :cid_cid_err, width: 2
  wire :cid_cid_xway, width: 2
  wire :cid_cid_st_addr, width: 8
  wire :cid_cid_st_vector, width: 16
  wire :cid_cid_st_bmask, width: 8
  wire :cid_cid_st_way, width: 2
  wire :cid_cid_inv_vec, width: 18
  wire :cid_cid_inv_index, width: 5
  wire :cid_cid_cpq_wdata, width: 146
  wire :cid_cid_d1_rtntyp, width: 5
  wire :cid_cid_d1_tid, width: 3
  wire :cid_cid_d1_cpuid, width: 3
  wire :cid_cid_d1_inval, width: 2
  wire :cid_lsu_cpx_data, width: 128
  wire :cid_lsu_cpx_cpkt, width: 18
  wire :red_hdr_sram_rvalue, width: 7
  wire :red_hdr_sram_rid, width: 2
  wire :red_sram_hdr_read_data, width: 7
  wire :cic_cpx_pkt_vld
  wire :cic_cid_st_addr, width: 2
  wire :cic_mbi_addr, width: 5
  wire :cic_cic_cpq_wptr, width: 5
  wire :cic_cic_cpq_rptr, width: 5
  wire :cic_cic_xinval, width: 8
  wire :cic_cic_st_dequeue, width: 8
  wire :cic_cic_rmo_dequeue, width: 8
  wire :cic_cic_st_ack, width: 8
  wire :cic_cic_inv_wen_e, width: 16
  wire :asc_asc_wr_p0ctxt, width: 8
  wire :asc_asc_wr_p1ctxt, width: 8
  wire :asc_asc_wr_s0ctxt, width: 8
  wire :asc_asc_wr_s1ctxt, width: 8
  wire :asc_asc_wr_pid, width: 8
  wire :asc_asc_wrasi, width: 8
  wire :asc_lsu_ifu_tid_w, width: 3
  wire :asd_lsu_rngf_cdbus, width: 65
  wire :asd_lsu_rngl_cdbus, width: 65
  wire :asd_lsu_ifu_ctxt_data, width: 13
  wire :asd_asd_ring_ctl, width: 8
  wire :asd_asd_ring_asi, width: 8
  wire :asd_asd_ring_addr, width: 6
  wire :pid_spc_pcx_data_pa, width: 130
  wire :pid_pid_asi_pkt, width: 128
  wire :sbs0_sbc_cam_wvld_m
  wire :sbs0_sbc_st_sel_p3
  wire :sbs0_sbc_bst_sel
  wire :sbs0_sbc_st_addr_new
  wire :sbs0_sbc_bst_b
  wire :sbs0_dcc_sync_inst_w
  wire :sbs0_cic_st_ack
  wire :sbs0_cic_st_dequeue
  wire :sbs0_cic_rmo_dequeue
  wire :sbs0_dcc_asi_rtn_vld
  wire :sbs0_sbs_stb_wptr_m, width: 3
  wire :sbs0_sbs_stb_rptr, width: 3
  wire :sbs0_sbs_pcx_rq_vld
  wire :sbs0_sbs_atm_rq_vld
  wire :sbs0_sbs_asi_rq_vld
  wire :sbs0_sbs_state_vld, width: 8
  wire :sbs0_sbs_state_ced, width: 8
  wire :sbs0_sbs_state_asi_rngf
  wire :sbs0_sbs_pcx_pst_ie_p4
  wire :sbs0_sbs_all_commited
  wire :sbs0_sbs_stb_empty
  wire :sbs0_sbs_stb_full
  wire :sbs0_sbs_bst_req
  wire :sbs0_sbs_sync
  wire :sbs0_sbs_asi_indet_req
  wire :sbs0_sbs_asi_indet_retire
  wire :sbs0_sbs_rmo_st_p4
  wire :sbs0_sbs_blk_st_p4
  wire :sbs0_sbs_st_type, width: 2
  wire :sbs0_lsu_stb_alloc
  wire :sbs0_lsu_stb_dealloc
  wire :sbs0_lsu_block_store_kill
  wire :sbs0_lsu_stb_empty
  wire :sbs1_sbc_cam_wvld_m
  wire :sbs1_sbc_st_sel_p3
  wire :sbs1_sbc_bst_sel
  wire :sbs1_sbc_st_addr_new
  wire :sbs1_sbc_bst_b
  wire :sbs1_dcc_sync_inst_w
  wire :sbs1_cic_st_ack
  wire :sbs1_cic_st_dequeue
  wire :sbs1_cic_rmo_dequeue
  wire :sbs1_dcc_asi_rtn_vld
  wire :sbs1_sbs_stb_wptr_m, width: 3
  wire :sbs1_sbs_stb_rptr, width: 3
  wire :sbs1_sbs_pcx_rq_vld
  wire :sbs1_sbs_atm_rq_vld
  wire :sbs1_sbs_asi_rq_vld
  wire :sbs1_sbs_state_vld, width: 8
  wire :sbs1_sbs_state_ced, width: 8
  wire :sbs1_sbs_state_asi_rngf
  wire :sbs1_sbs_pcx_pst_ie_p4
  wire :sbs1_sbs_all_commited
  wire :sbs1_sbs_stb_empty
  wire :sbs1_sbs_stb_full
  wire :sbs1_sbs_bst_req
  wire :sbs1_sbs_sync
  wire :sbs1_sbs_asi_indet_req
  wire :sbs1_sbs_asi_indet_retire
  wire :sbs1_sbs_rmo_st_p4
  wire :sbs1_sbs_blk_st_p4
  wire :sbs1_sbs_st_type, width: 2
  wire :sbs1_lsu_stb_alloc
  wire :sbs1_lsu_stb_dealloc
  wire :sbs1_lsu_block_store_kill
  wire :sbs1_lsu_stb_empty
  wire :sbs2_sbc_cam_wvld_m
  wire :sbs2_sbc_st_sel_p3
  wire :sbs2_sbc_bst_sel
  wire :sbs2_sbc_st_addr_new
  wire :sbs2_sbc_bst_b
  wire :sbs2_dcc_sync_inst_w
  wire :sbs2_cic_st_ack
  wire :sbs2_cic_st_dequeue
  wire :sbs2_cic_rmo_dequeue
  wire :sbs2_dcc_asi_rtn_vld
  wire :sbs2_sbs_stb_wptr_m, width: 3
  wire :sbs2_sbs_stb_rptr, width: 3
  wire :sbs2_sbs_pcx_rq_vld
  wire :sbs2_sbs_atm_rq_vld
  wire :sbs2_sbs_asi_rq_vld
  wire :sbs2_sbs_state_vld, width: 8
  wire :sbs2_sbs_state_ced, width: 8
  wire :sbs2_sbs_state_asi_rngf
  wire :sbs2_sbs_pcx_pst_ie_p4
  wire :sbs2_sbs_all_commited
  wire :sbs2_sbs_stb_empty
  wire :sbs2_sbs_stb_full
  wire :sbs2_sbs_bst_req
  wire :sbs2_sbs_sync
  wire :sbs2_sbs_asi_indet_req
  wire :sbs2_sbs_asi_indet_retire
  wire :sbs2_sbs_rmo_st_p4
  wire :sbs2_sbs_blk_st_p4
  wire :sbs2_sbs_st_type, width: 2
  wire :sbs2_lsu_stb_alloc
  wire :sbs2_lsu_stb_dealloc
  wire :sbs2_lsu_block_store_kill
  wire :sbs2_lsu_stb_empty
  wire :sbs3_sbc_cam_wvld_m
  wire :sbs3_sbc_st_sel_p3
  wire :sbs3_sbc_bst_sel
  wire :sbs3_sbc_st_addr_new
  wire :sbs3_sbc_bst_b
  wire :sbs3_dcc_sync_inst_w
  wire :sbs3_cic_st_ack
  wire :sbs3_cic_st_dequeue
  wire :sbs3_cic_rmo_dequeue
  wire :sbs3_dcc_asi_rtn_vld
  wire :sbs3_sbs_stb_wptr_m, width: 3
  wire :sbs3_sbs_stb_rptr, width: 3
  wire :sbs3_sbs_pcx_rq_vld
  wire :sbs3_sbs_atm_rq_vld
  wire :sbs3_sbs_asi_rq_vld
  wire :sbs3_sbs_state_vld, width: 8
  wire :sbs3_sbs_state_ced, width: 8
  wire :sbs3_sbs_state_asi_rngf
  wire :sbs3_sbs_pcx_pst_ie_p4
  wire :sbs3_sbs_all_commited
  wire :sbs3_sbs_stb_empty
  wire :sbs3_sbs_stb_full
  wire :sbs3_sbs_bst_req
  wire :sbs3_sbs_sync
  wire :sbs3_sbs_asi_indet_req
  wire :sbs3_sbs_asi_indet_retire
  wire :sbs3_sbs_rmo_st_p4
  wire :sbs3_sbs_blk_st_p4
  wire :sbs3_sbs_st_type, width: 2
  wire :sbs3_lsu_stb_alloc
  wire :sbs3_lsu_stb_dealloc
  wire :sbs3_lsu_block_store_kill
  wire :sbs3_lsu_stb_empty
  wire :sbs4_sbc_cam_wvld_m
  wire :sbs4_sbc_st_sel_p3
  wire :sbs4_sbc_bst_sel
  wire :sbs4_sbc_st_addr_new
  wire :sbs4_sbc_bst_b
  wire :sbs4_dcc_sync_inst_w
  wire :sbs4_cic_st_ack
  wire :sbs4_cic_st_dequeue
  wire :sbs4_cic_rmo_dequeue
  wire :sbs4_dcc_asi_rtn_vld
  wire :sbs4_sbs_stb_wptr_m, width: 3
  wire :sbs4_sbs_stb_rptr, width: 3
  wire :sbs4_sbs_pcx_rq_vld
  wire :sbs4_sbs_atm_rq_vld
  wire :sbs4_sbs_asi_rq_vld
  wire :sbs4_sbs_state_vld, width: 8
  wire :sbs4_sbs_state_ced, width: 8
  wire :sbs4_sbs_state_asi_rngf
  wire :sbs4_sbs_pcx_pst_ie_p4
  wire :sbs4_sbs_all_commited
  wire :sbs4_sbs_stb_empty
  wire :sbs4_sbs_stb_full
  wire :sbs4_sbs_bst_req
  wire :sbs4_sbs_sync
  wire :sbs4_sbs_asi_indet_req
  wire :sbs4_sbs_asi_indet_retire
  wire :sbs4_sbs_rmo_st_p4
  wire :sbs4_sbs_blk_st_p4
  wire :sbs4_sbs_st_type, width: 2
  wire :sbs4_lsu_stb_alloc
  wire :sbs4_lsu_stb_dealloc
  wire :sbs4_lsu_block_store_kill
  wire :sbs4_lsu_stb_empty
  wire :sbs5_sbc_cam_wvld_m
  wire :sbs5_sbc_st_sel_p3
  wire :sbs5_sbc_bst_sel
  wire :sbs5_sbc_st_addr_new
  wire :sbs5_sbc_bst_b
  wire :sbs5_dcc_sync_inst_w
  wire :sbs5_cic_st_ack
  wire :sbs5_cic_st_dequeue
  wire :sbs5_cic_rmo_dequeue
  wire :sbs5_dcc_asi_rtn_vld
  wire :sbs5_sbs_stb_wptr_m, width: 3
  wire :sbs5_sbs_stb_rptr, width: 3
  wire :sbs5_sbs_pcx_rq_vld
  wire :sbs5_sbs_atm_rq_vld
  wire :sbs5_sbs_asi_rq_vld
  wire :sbs5_sbs_state_vld, width: 8
  wire :sbs5_sbs_state_ced, width: 8
  wire :sbs5_sbs_state_asi_rngf
  wire :sbs5_sbs_pcx_pst_ie_p4
  wire :sbs5_sbs_all_commited
  wire :sbs5_sbs_stb_empty
  wire :sbs5_sbs_stb_full
  wire :sbs5_sbs_bst_req
  wire :sbs5_sbs_sync
  wire :sbs5_sbs_asi_indet_req
  wire :sbs5_sbs_asi_indet_retire
  wire :sbs5_sbs_rmo_st_p4
  wire :sbs5_sbs_blk_st_p4
  wire :sbs5_sbs_st_type, width: 2
  wire :sbs5_lsu_stb_alloc
  wire :sbs5_lsu_stb_dealloc
  wire :sbs5_lsu_block_store_kill
  wire :sbs5_lsu_stb_empty
  wire :sbs6_sbc_cam_wvld_m
  wire :sbs6_sbc_st_sel_p3
  wire :sbs6_sbc_bst_sel
  wire :sbs6_sbc_st_addr_new
  wire :sbs6_sbc_bst_b
  wire :sbs6_dcc_sync_inst_w
  wire :sbs6_cic_st_ack
  wire :sbs6_cic_st_dequeue
  wire :sbs6_cic_rmo_dequeue
  wire :sbs6_dcc_asi_rtn_vld
  wire :sbs6_sbs_stb_wptr_m, width: 3
  wire :sbs6_sbs_stb_rptr, width: 3
  wire :sbs6_sbs_pcx_rq_vld
  wire :sbs6_sbs_atm_rq_vld
  wire :sbs6_sbs_asi_rq_vld
  wire :sbs6_sbs_state_vld, width: 8
  wire :sbs6_sbs_state_ced, width: 8
  wire :sbs6_sbs_state_asi_rngf
  wire :sbs6_sbs_pcx_pst_ie_p4
  wire :sbs6_sbs_all_commited
  wire :sbs6_sbs_stb_empty
  wire :sbs6_sbs_stb_full
  wire :sbs6_sbs_bst_req
  wire :sbs6_sbs_sync
  wire :sbs6_sbs_asi_indet_req
  wire :sbs6_sbs_asi_indet_retire
  wire :sbs6_sbs_rmo_st_p4
  wire :sbs6_sbs_blk_st_p4
  wire :sbs6_sbs_st_type, width: 2
  wire :sbs6_lsu_stb_alloc
  wire :sbs6_lsu_stb_dealloc
  wire :sbs6_lsu_block_store_kill
  wire :sbs6_lsu_stb_empty
  wire :sbs7_sbc_cam_wvld_m
  wire :sbs7_sbc_st_sel_p3
  wire :sbs7_sbc_bst_sel
  wire :sbs7_sbc_st_addr_new
  wire :sbs7_sbc_bst_b
  wire :sbs7_dcc_sync_inst_w
  wire :sbs7_cic_st_ack
  wire :sbs7_cic_st_dequeue
  wire :sbs7_cic_rmo_dequeue
  wire :sbs7_dcc_asi_rtn_vld
  wire :sbs7_sbs_stb_wptr_m, width: 3
  wire :sbs7_sbs_stb_rptr, width: 3
  wire :sbs7_sbs_pcx_rq_vld
  wire :sbs7_sbs_atm_rq_vld
  wire :sbs7_sbs_asi_rq_vld
  wire :sbs7_sbs_state_vld, width: 8
  wire :sbs7_sbs_state_ced, width: 8
  wire :sbs7_sbs_state_asi_rngf
  wire :sbs7_sbs_pcx_pst_ie_p4
  wire :sbs7_sbs_all_commited
  wire :sbs7_sbs_stb_empty
  wire :sbs7_sbs_stb_full
  wire :sbs7_sbs_bst_req
  wire :sbs7_sbs_sync
  wire :sbs7_sbs_asi_indet_req
  wire :sbs7_sbs_asi_indet_retire
  wire :sbs7_sbs_rmo_st_p4
  wire :sbs7_sbs_blk_st_p4
  wire :sbs7_sbs_st_type, width: 2
  wire :sbs7_lsu_stb_alloc
  wire :sbs7_lsu_stb_dealloc
  wire :sbs7_lsu_block_store_kill
  wire :sbs7_lsu_stb_empty
  wire :sbc_lsu_va_b, width: 3
  wire :sbc_lsu_asi_error_inject_b31
  wire :sbc_lsu_asi_error_inject_b17
  wire :sbc_lsu_asi_error_inject_b19
  wire :sbc_lsu_asi_error_inject, width: 7
  wire :sbc_stb_cam_data, width: 8
  wire :sbc_stb_cam_addr_b39
  wire :sbc_tlb_pgnum_b39
  wire :sbc_mbi_addr, width: 6
  wire :sbc_mbi_wdata, width: 3
  wire :sbc_sbc_thread_b, width: 8
  wire :sbc_sbc_st_sz_m, width: 2
  wire :sbc_sbc_inv_ecc, width: 7
  wire :sbc_sbc_stb_ctl_data, width: 3
  wire :sbc_sbc_cam_wvld_m, width: 8
  wire :sbc_sbc_cam_rwptr, width: 6
  wire :sbc_sbc_cam_line_en_m, width: 8
  wire :sbc_sbc_ram_wptr, width: 6
  wire :sbc_sbc_ram_rptr, width: 6
  wire :sbc_sbc_cam_tid, width: 3
  wire :sbc_sbc_diag_wptr_w3, width: 3
  wire :sbc_sbc_st_sel_p3, width: 8
  wire :sbc_sbc_bst_sel, width: 8
  wire :sbc_sbc_st_sel_tid_p4, width: 3
  wire :sbc_sbc_pcx_bmask, width: 8
  wire :sbc_sbc_pcx_addr, width: 3
  wire :sbc_sbc_st_addr_new, width: 8
  wire :sbc_sbc_tid_m, width: 3
  wire :sbc_sbc_st_atom_p3, width: 8
  wire :sbc_sbc_bst_offset, width: 3
  wire :sbc_sbc_rawp_rst, width: 8
  wire :sbc_sbc_st_type_p4, width: 3
  wire :sbc_lsu_block_store_rd, width: 2
  wire :sbc_lsu_block_store_tid, width: 3
  wire :sbc_lsu_block_store_alloc, width: 8
  wire :sbc_lsu_block_store_b, width: 8
  wire :sbc_lsu_stberr_index_g, width: 3
  wire :sbc_lsu_stberr_priv_g, width: 2
  wire :sbc_lsu_mbi_scm_hit_ptr, width: 3
  wire :spd_stb_cam_line_en_b, width: 8
  wire :sec_mbi_wdata_b3
  wire :sec_corr_bit_2, width: 64
  wire :sed_stb_ram_data, width: 64
  wire :sed_stb_ram_data_corr, width: 64
  wire :sed_stb_ram_ctl, width: 3
  wire :sed_sed_ecc_b, width: 14
  wire :sed_sed_c1_lo, width: 2
  wire :sed_sed_c1_hi, width: 2
  wire :sed_sed_c2_lo, width: 2
  wire :sed_sed_c2_hi, width: 2
  wire :sed_sed_c4_lo, width: 2
  wire :sed_sed_c4_hi, width: 2
  wire :sed_sed_c8_lo, width: 2
  wire :sed_sed_c8_hi, width: 2
  wire :sed_sed_c16_lo, width: 2
  wire :sed_sed_c16_hi, width: 2
  wire :sed_sed_cf_lo, width: 3
  wire :sed_sed_cf_hi, width: 3
  wire :sed_stb_ldxa_asi_data_w, width: 64
  wire :sbd_lsu_va_m, width: 45
  wire :sbd_stb_cam_data, width: 34
  wire :sbd_sbd_st_data_b, width: 64
  wire :sbd_sbd_st_data2_b, width: 64
  wire :sbd_sbd_st_datab_b, width: 64
  wire :sbd_sbd_st_predata_b, width: 48
  wire :sbd_sbd_st_addr_b, width: 37
  wire :sbd_stb_st_addr_m, width: 37
  wire :sbd_stb_st_addr_b, width: 27
  wire :stb_cam_stb_cam_rw_ptr, width: 3
  wire :stb_cam_stb_cam_rw_tid, width: 3
  wire :stb_cam_stb_camwr_data, width: 45
  wire :stb_cam_stb_rdata_ramc, width: 45
  wire :stb_cam_stb_cam_hit_ptr, width: 3
  wire :stb_ram_dout_2, width: 84
  wire :dta_wrtag_x, width: 30
  wire :dta_rdtag_w0_y, width: 30
  wire :dta_rdtag_w1_y, width: 30
  wire :dta_rdtag_w2_y, width: 30
  wire :dta_rdtag_w3_y, width: 30
  wire :dva_bit_wen, width: 32
  wire :dva_dout, width: 32
  wire :tgc_lsu_va_m, width: 2
  wire :tgc_lsu_va_b12to11_m, width: 2
  wire :tgc_exu_lsu_address_e, width: 5
  wire :tgc_tgc_cache_way_vld_m, width: 4
  wire :tgc_tgc_cache_way_vld2_m, width: 4
  wire :tgc_tgc_verr_b, width: 4
  wire :tgc_tgc_way_sel_m, width: 2
  wire :tgc_tgc_dva_rd_addr_e, width: 5
  wire :tgc_tgc_dva_din, width: 32
  wire :tgc_bist_wdata_1, width: 8
  wire :tgc_bist_cmp_data, width: 8
  wire :tgc_bist_cmpsel_1, width: 2
  wire :tgc_bist_addr_1, width: 4
  wire :tgd_lsu_va_m, width: 45
  wire :tgd_dta_rdata_w0_rep, width: 29
  wire :tgd_dta_rdata_w1_rep, width: 29
  wire :tgd_dta_rdata_w2_rep, width: 29
  wire :tgd_dta_rdata_w3_rep, width: 29
  wire :tgd_tgd_tag_c0, width: 13
  wire :tgd_tgd_tag_c1, width: 13
  wire :tgd_tlb_pgsize, width: 3
  wire :tgd_tgd_ldxa_asi_data_b, width: 64
  wire :tlb_tte_tag_2, width: 66
  wire :tlb_tlb_va, width: 2
  wire :tlb_cache_way_hit, width: 4
  wire :tlb_tlb_pgnum_crit, width: 27
  wire :tlb_tlb_pgnum, width: 27
  wire :tlb_tlb_tte_data, width: 38
  wire :tlb_tlb_tte_tag, width: 66
  wire :tld_default_tag, width: 43
  wire :tld_mbi_addr, width: 7
  wire :tld_tld_mbi_demap_type, width: 2
  wire :tld_tld_tag_pid, width: 3
  wire :tld_tld_tag_c0, width: 13
  wire :tld_tld_tag_c1, width: 13
  wire :tld_tld_tag_mask, width: 3
  wire :tld_tld_data, width: 38
  wire :tld_tld_demap_control0, width: 3
  wire :tld_tld_demap_control1, width: 4
  wire :tld_tld_tid, width: 3
  wire :tld_tld_rw_index, width: 7
  wire :tld_lsu_va_m, width: 48
  wire :tld_lsu_mmu_va_m, width: 48
  wire :tld_lsu_exu_address_e, width: 35
  wire :tlc_lsu_asi_error_inject_b31
  wire :tlc_lsu_asi_error_inject_b27
  wire :tlc_lsu_asi_error_inject_b26
  wire :rep_lmd_fill_or_byp_data_m_rep1, width: 64
  wire :rep_stb_ram_data_rep0, width: 64
  wire :rep_stb_cam_data_rep0, width: 45
  wire :rep_sbd_st_data2_b_rep0, width: 64
  wire :rep_sbd_st_predata_b_rep0, width: 48
  wire :rep_bist_cmp_data_rep0, width: 8
  wire :rep_cache_way_hit_top_b, width: 4
  wire :rep_cache_way_hit_bot_b, width: 4
  wire :rep_exu_lsu_store_data_e_rep0, width: 64
  wire :rep_exu_lsu_address_e, width: 7
  wire :rep_exu_lsu_address_e_rep0, width: 7
  wire :cpq_unused_1_0, width: 2
  wire :cpq_unused_5_2, width: 4
  wire :cpq_rdata_0_0
  wire :cpq_rdata_1_1
  wire :cpq_rdata_2_2
  wire :cpq_rdata_3_3
  wire :cpq_rdata_4_4
  wire :cpq_rdata_5_5
  wire :cpq_rdata_6_6
  wire :cpq_rdata_7_7
  wire :cpq_rdata_8_8
  wire :cpq_rdata_9_9
  wire :cpq_rdata_10_10
  wire :cpq_rdata_11_11
  wire :cpq_rdata_12_12
  wire :cpq_rdata_13_13
  wire :cpq_rdata_14_14
  wire :cpq_rdata_15_15
  wire :cpq_rdata_16_16
  wire :cpq_rdata_17_17
  wire :cpq_rdata_18_18
  wire :cpq_rdata_19_19
  wire :cpq_rdata_20_20
  wire :cpq_rdata_21_21
  wire :cpq_rdata_22_22
  wire :cpq_rdata_23_23
  wire :cpq_rdata_24_24
  wire :cpq_rdata_25_25
  wire :cpq_rdata_26_26
  wire :cpq_rdata_27_27
  wire :cpq_rdata_28_28
  wire :cpq_rdata_29_29
  wire :cpq_rdata_30_30
  wire :cpq_rdata_31_31
  wire :cpq_rdata_32_32
  wire :cpq_rdata_33_33
  wire :cpq_rdata_34_34
  wire :cpq_rdata_35_35
  wire :cpq_rdata_36_36
  wire :cpq_rdata_37_37
  wire :cpq_rdata_38_38
  wire :cpq_rdata_39_39
  wire :cpq_rdata_40_40
  wire :cpq_rdata_41_41
  wire :cpq_rdata_42_42
  wire :cpq_rdata_43_43
  wire :cpq_rdata_44_44
  wire :cpq_rdata_45_45
  wire :cpq_rdata_46_46
  wire :cpq_rdata_47_47
  wire :cpq_rdata_48_48
  wire :cpq_rdata_49_49
  wire :cpq_rdata_50_50
  wire :cpq_rdata_51_51
  wire :cpq_rdata_52_52
  wire :cpq_rdata_53_53
  wire :cpq_rdata_54_54
  wire :cpq_rdata_55_55
  wire :cpq_rdata_56_56
  wire :cpq_rdata_57_57
  wire :cpq_rdata_58_58
  wire :cpq_rdata_59_59
  wire :cpq_rdata_60_60
  wire :cpq_rdata_61_61
  wire :cpq_rdata_62_62
  wire :cpq_rdata_63_63
  wire :cpq_rdata_64_64
  wire :cpq_rdata_65_65
  wire :cpq_rdata_66_66
  wire :cpq_rdata_67_67
  wire :cpq_rdata_68_68
  wire :cpq_rdata_69_69
  wire :cpq_rdata_70_70
  wire :cpq_rdata_71_71
  wire :cpq_rdata_72_72
  wire :cpq_rdata_73_73
  wire :cpq_rdata_74_74
  wire :cpq_rdata_75_75
  wire :cpq_rdata_76_76
  wire :cpq_rdata_77_77
  wire :cpq_rdata_78_78
  wire :cpq_rdata_79_79
  wire :cpq_rdata_80_80
  wire :cpq_rdata_81_81
  wire :cpq_rdata_82_82
  wire :cpq_rdata_83_83
  wire :cpq_rdata_84_84
  wire :cpq_rdata_85_85
  wire :cpq_rdata_86_86
  wire :cpq_rdata_87_87
  wire :cpq_rdata_88_88
  wire :cpq_rdata_89_89
  wire :cpq_rdata_90_90
  wire :cpq_rdata_91_91
  wire :cpq_rdata_92_92
  wire :cpq_rdata_93_93
  wire :cpq_rdata_94_94
  wire :cpq_rdata_95_95
  wire :cpq_rdata_96_96
  wire :cpq_rdata_97_97
  wire :cpq_rdata_98_98
  wire :cpq_rdata_99_99
  wire :cpq_rdata_100_100
  wire :cpq_rdata_101_101
  wire :cpq_rdata_102_102
  wire :cpq_rdata_103_103
  wire :cpq_rdata_104_104
  wire :cpq_rdata_105_105
  wire :cpq_rdata_106_106
  wire :cpq_rdata_107_107
  wire :cpq_rdata_108_108
  wire :cpq_rdata_109_109
  wire :cpq_rdata_110_110
  wire :cpq_rdata_111_111
  wire :cpq_rdata_112_112
  wire :cpq_rdata_113_113
  wire :cpq_rdata_114_114
  wire :cpq_rdata_115_115
  wire :cpq_rdata_116_116
  wire :cpq_rdata_117_117
  wire :cpq_rdata_118_118
  wire :cpq_rdata_119_119
  wire :cpq_rdata_120_120
  wire :cpq_rdata_121_121
  wire :cpq_rdata_122_122
  wire :cpq_rdata_123_123
  wire :cpq_rdata_124_124
  wire :cpq_rdata_125_125
  wire :cpq_rdata_126_126
  wire :cpq_rdata_127_127
  wire :cpq_rdata_128_128
  wire :cpq_rdata_129_129
  wire :cpq_rdata_130_130
  wire :cpq_rdata_131_131
  wire :cpq_rdata_132_132
  wire :cpq_rdata_133_133
  wire :cpq_rdata_134_134
  wire :cpq_rdata_135_135
  wire :cpq_rdata_136_136
  wire :cpq_rdata_137_137
  wire :cpq_rdata_138_138
  wire :cpq_rdata_139_139
  wire :cpq_rdata_140_140
  wire :cpq_rdata_141_141
  wire :cpq_rdata_142_142
  wire :cpq_rdata_143_143
  wire :cpq_rdata_144_144
  wire :cpq_rdata_145_145
  wire :stb_ram_rd_ctl_0_0
  wire :stb_ram_rd_ctl_1_1
  wire :stb_ram_rd_ctl_2_2
  wire :stb_ram_rd_data_0_0
  wire :stb_ram_rd_data_1_1
  wire :stb_ram_rd_data_2_2
  wire :stb_ram_rd_data_3_3
  wire :stb_ram_rd_data_4_4
  wire :stb_ram_rd_data_5_5
  wire :stb_ram_rd_data_6_6
  wire :stb_ram_rd_data_7_7
  wire :stb_ram_rd_data_8_8
  wire :stb_ram_rd_data_9_9
  wire :stb_ram_rd_data_10_10
  wire :stb_ram_rd_data_11_11
  wire :stb_ram_rd_data_12_12
  wire :stb_ram_rd_data_13_13
  wire :stb_ram_rd_data_14_14
  wire :stb_ram_rd_data_15_15
  wire :stb_ram_rd_data_16_16
  wire :stb_ram_rd_data_17_17
  wire :stb_ram_rd_data_18_18
  wire :stb_ram_rd_data_19_19
  wire :stb_ram_rd_data_20_20
  wire :stb_ram_rd_data_21_21
  wire :stb_ram_rd_data_22_22
  wire :stb_ram_rd_data_23_23
  wire :stb_ram_rd_data_24_24
  wire :stb_ram_rd_data_25_25
  wire :stb_ram_rd_data_26_26
  wire :stb_ram_rd_data_27_27
  wire :stb_ram_rd_data_28_28
  wire :stb_ram_rd_data_29_29
  wire :stb_ram_rd_data_30_30
  wire :stb_ram_rd_data_31_31
  wire :stb_ram_rd_data_32_32
  wire :stb_ram_rd_data_33_33
  wire :stb_ram_rd_data_34_34
  wire :stb_ram_rd_data_35_35
  wire :stb_ram_rd_data_36_36
  wire :stb_ram_rd_data_37_37
  wire :stb_ram_rd_data_38_38
  wire :stb_ram_rd_data_39_39
  wire :stb_ram_rd_data_40_40
  wire :stb_ram_rd_data_41_41
  wire :stb_ram_rd_data_42_42
  wire :stb_ram_rd_data_43_43
  wire :stb_ram_rd_data_44_44
  wire :stb_ram_rd_data_45_45
  wire :stb_ram_rd_data_46_46
  wire :stb_ram_rd_data_47_47
  wire :stb_ram_rd_data_48_48
  wire :stb_ram_rd_data_49_49
  wire :stb_ram_rd_data_50_50
  wire :stb_ram_rd_data_51_51
  wire :stb_ram_rd_data_52_52
  wire :stb_ram_rd_data_53_53
  wire :stb_ram_rd_data_54_54
  wire :stb_ram_rd_data_55_55
  wire :stb_ram_rd_data_56_56
  wire :stb_ram_rd_data_57_57
  wire :stb_ram_rd_data_58_58
  wire :stb_ram_rd_data_59_59
  wire :stb_ram_rd_data_60_60
  wire :stb_ram_rd_data_61_61
  wire :stb_ram_rd_data_62_62
  wire :stb_ram_rd_data_63_63
  wire :stb_ram_rd_ecc_0_0
  wire :stb_ram_rd_ecc_1_1
  wire :stb_ram_rd_ecc_2_2
  wire :stb_ram_rd_ecc_3_3
  wire :stb_ram_rd_ecc_4_4
  wire :stb_ram_rd_ecc_5_5
  wire :stb_ram_rd_ecc_6_6
  wire :stb_ram_rd_ecc_7_7
  wire :stb_ram_rd_ecc_8_8
  wire :stb_ram_rd_ecc_9_9
  wire :stb_ram_rd_ecc_10_10
  wire :stb_ram_rd_ecc_11_11
  wire :stb_ram_rd_ecc_12_12
  wire :stb_ram_rd_ecc_13_13
  wire :lru_rdata_m_5_0, width: 6
  wire :lru_rdata_m_11_6, width: 6
  wire :lru_rdata_m_17_12, width: 6
  wire :lru_rdata_m_23_18, width: 6
  wire :lru_parity_unused_0_0
  wire :lru_parity_unused_1_1
  wire :lru_parity_unused_2_2
  wire :lru_parity_unused_3_3
  wire :lru_unused_0_0
  wire :lru_unused_1_1
  wire :lru_unused_2_2
  wire :lru_unused_3_3

  instance :arc, LsuArcCtl
  port :l2clk => [:arc, :l2clk]
  port :arc_scanin => [:arc, :scan_in]
  port :tcu_pce_ov => [:arc, :tcu_pce_ov]
  port :tcu_scan_en => [:arc, :tcu_scan_en]
  port :spc_aclk => [:arc, :spc_aclk]
  port :spc_bclk => [:arc, :spc_bclk]
  port [:arc, :scan_out] => :arc_scanout
  port :ard_retl_ctl_1f => [:arc, :ard_retl_ctl_1f]
  port :ard_retl_vld_1f => [:arc, :ard_retl_vld_1f]
  port :ard_retl_rd_1f => [:arc, :ard_retl_rd_1f]
  port :ard_retl_tid_1f => [:arc, :ard_retl_tid_1f]
  port :ard_retl_ack_1f => [:arc, :ard_retl_ack_1f]
  port :ard_retl_exc_1f => [:arc, :ard_retl_exc_1f]
  port :ard_retf_ctl_1f => [:arc, :ard_retf_ctl_1f]
  port :ard_retf_vld_1f => [:arc, :ard_retf_vld_1f]
  port :ard_retf_rd_1f => [:arc, :ard_retf_rd_1f]
  port :ard_retf_tid_1f => [:arc, :ard_retf_tid_1f]
  port :ard_retf_ack_1f => [:arc, :ard_retf_ack_1f]
  port :ard_retf_exc_1f => [:arc, :ard_retf_exc_1f]
  port :lsu_asi_clken => [:arc, :lsu_asi_clken]
  port :tlu_rngf_cdbus_error => [:arc, :tlu_rngf_cdbus_error]
  port [:arc, :arc_retl_vld_2f] => :arc_retl_vld_2f
  port [:arc, :arc_retf_vld_2f] => :arc_retf_vld_2f
  port [:arc, :arc_sel_fast] => :arc_sel_fast
  port [:arc, :arc_pid_ctl_2f] => :arc_arc_pid_ctl_2f
  port [:arc, :lsu_priv_action_g] => :lsu_priv_action_g
  port [:arc, :lsu_tid_g] => :arc_lsu_tid_g

  instance :ard, LsuArdDp
  port :l2clk => [:ard, :l2clk]
  port :ard_scanin => [:ard, :scan_in]
  port :tcu_pce_ov => [:ard, :tcu_pce_ov]
  port :tcu_scan_en => [:ard, :tcu_scan_en]
  port :spc_aclk => [:ard, :spc_aclk]
  port :spc_bclk => [:ard, :spc_bclk]
  port [:ard, :scan_out] => :ard_scanout
  port :rngl_lsu_cdbus => [:ard, :rngl_lsu_cdbus]
  port :tlu_rngf_cdbus => [:ard, :tlu_rngf_cdbus]
  port :arc_retl_vld_2f => [:ard, :arc_retl_vld_2f]
  port :arc_retf_vld_2f => [:ard, :arc_retf_vld_2f]
  port :arc_sel_fast => [:ard, :arc_sel_fast]
  port :lsu_asi_clken => [:ard, :lsu_asi_clken]
  port [:ard, :ard_retl_ctl_1f] => :ard_retl_ctl_1f
  port [:ard, :ard_retl_vld_1f] => :ard_retl_vld_1f
  port [:ard, :ard_retl_rd_1f] => :ard_retl_rd_1f
  port [:ard, :ard_retl_tid_1f] => :ard_ard_retl_tid_1f
  port [:ard, :ard_retl_ack_1f] => :ard_retl_ack_1f
  port [:ard, :ard_retl_exc_1f] => :ard_ard_retl_exc_1f
  port [:ard, :ard_retf_ctl_1f] => :ard_retf_ctl_1f
  port [:ard, :ard_retf_vld_1f] => :ard_retf_vld_1f
  port [:ard, :ard_retf_rd_1f] => :ard_retf_rd_1f
  port [:ard, :ard_retf_tid_1f] => :ard_ard_retf_tid_1f
  port [:ard, :ard_retf_ack_1f] => :ard_retf_ack_1f
  port [:ard, :ard_retf_exc_1f] => :ard_ard_retf_exc_1f
  port [:ard, :ard_pid_data] => :ard_ard_pid_data

  instance :dcd, LsuDcdDp
  port :l2clk => [:dcd, :l2clk]
  port :dcd_scanin => [:dcd, :scan_in]
  port :tcu_pce_ov => [:dcd, :tcu_pce_ov]
  port :tcu_scan_en => [:dcd, :tcu_scan_en]
  port :spc_aclk => [:dcd, :spc_aclk]
  port :spc_bclk => [:dcd, :spc_bclk]
  port [:dcd, :scan_out] => :dcd_scanout
  port :dca_ld_data_b => [:dcd, :dca_ld_data_b]
  port :dac_byte_one_extend => [:dcd, :dac_byte_one_extend]
  port :dac_byte_sel_data => [:dcd, :dac_byte_sel_data]
  port :dac_swap7_byte0_l => [:dcd, :dac_swap7_byte0_l]
  port :dac_swap7_byte3_l => [:dcd, :dac_swap7_byte3_l]
  port :dac_swap7_byte4_l => [:dcd, :dac_swap7_byte4_l]
  port :dac_swap7_byte7_l => [:dcd, :dac_swap7_byte7_l]
  port :dac_swap6_byte1_l => [:dcd, :dac_swap6_byte1_l]
  port :dac_swap6_byte2_l => [:dcd, :dac_swap6_byte2_l]
  port :dac_swap6_byte5_l => [:dcd, :dac_swap6_byte5_l]
  port :dac_swap6_byte6_l => [:dcd, :dac_swap6_byte6_l]
  port :dac_swap5_byte1_l => [:dcd, :dac_swap5_byte1_l]
  port :dac_swap5_byte2_l => [:dcd, :dac_swap5_byte2_l]
  port :dac_swap5_byte5_l => [:dcd, :dac_swap5_byte5_l]
  port :dac_swap5_byte6_l => [:dcd, :dac_swap5_byte6_l]
  port :dac_swap4_byte0_l => [:dcd, :dac_swap4_byte0_l]
  port :dac_swap4_byte3_l => [:dcd, :dac_swap4_byte3_l]
  port :dac_swap4_byte4_l => [:dcd, :dac_swap4_byte4_l]
  port :dac_swap4_byte7_l => [:dcd, :dac_swap4_byte7_l]
  port :dac_swap3_byte0_r => [:dcd, :dac_swap3_byte0_r]
  port :dac_swap3_byte3_r => [:dcd, :dac_swap3_byte3_r]
  port :dac_swap3_byte4_r => [:dcd, :dac_swap3_byte4_r]
  port :dac_swap3_byte7_r => [:dcd, :dac_swap3_byte7_r]
  port :dac_swap2_byte1_r => [:dcd, :dac_swap2_byte1_r]
  port :dac_swap2_byte2_r => [:dcd, :dac_swap2_byte2_r]
  port :dac_swap2_byte5_r => [:dcd, :dac_swap2_byte5_r]
  port :dac_swap2_byte6_r => [:dcd, :dac_swap2_byte6_r]
  port :dac_swap1_byte0_r => [:dcd, :dac_swap1_byte0_r]
  port :dac_swap1_byte1_r => [:dcd, :dac_swap1_byte1_r]
  port :dac_swap1_byte2_r => [:dcd, :dac_swap1_byte2_r]
  port :dac_swap1_byte3_r => [:dcd, :dac_swap1_byte3_r]
  port :dac_swap1_byte4_r => [:dcd, :dac_swap1_byte4_r]
  port :dac_swap1_byte5_r => [:dcd, :dac_swap1_byte5_r]
  port :dac_swap1_byte6_r => [:dcd, :dac_swap1_byte6_r]
  port :dac_swap1_byte7_r => [:dcd, :dac_swap1_byte7_r]
  port :dac_swap0_byte0_r => [:dcd, :dac_swap0_byte0_r]
  port :dac_swap0_byte1_r => [:dcd, :dac_swap0_byte1_r]
  port :dac_swap0_byte2_r => [:dcd, :dac_swap0_byte2_r]
  port :dac_swap0_byte3_r => [:dcd, :dac_swap0_byte3_r]
  port :dac_swap0_byte4_r => [:dcd, :dac_swap0_byte4_r]
  port :dac_swap0_byte5_r => [:dcd, :dac_swap0_byte5_r]
  port :dac_swap0_byte6_r => [:dcd, :dac_swap0_byte6_r]
  port :dac_swap0_byte7_r => [:dcd, :dac_swap0_byte7_r]
  port [:dcd, :lsu_exu_ld_data_b] => :dcd_lsu_exu_ld_data_b
  port [:dcd, :lsu_fgu_fld_data_b] => :dcd_lsu_fgu_fld_data_b
  port :dac_bist_cmp_data => [:dcd, :bist_cmp_data]
  port [:dcd, :dcd_dca_data_compare] => :dcd_dcd_dca_data_compare
  port :dcs_memref_m => [:dcd, :dcs_memref_m]
  port :lsu_mmu_va_m => [:dcd, :lsu_mmu_va_m]
  port [:dcd, :lsu_mmu_va_b] => :dcd_lsu_mmu_va_b

  instance :dac, LsuDacCtl
  port :dcc_ld_inst_vld_m => [:dac, :dcc_ld_inst_vld_m]
  port :dcc_l2fill_vld_m => [:dac, :dcc_l2fill_vld_m]
  port :dcc_lendian_pre_m => [:dac, :dcc_lendian_pre_m]
  port :dcc_bendian_byp_m => [:dac, :dcc_bendian_byp_m]
  port :dcc_baddr_m => [:dac, :dcc_baddr_m]
  port :dcc_ld_sz_m => [:dac, :dcc_ld_sz_m]
  port :dcc_signed_m => [:dac, :dcc_signed_m]
  port :lmc_asi_bypass_m => [:dac, :lmc_asi_bypass_m]
  port :lmc_byp_vld_m => [:dac, :lmc_byp_vld_m]
  port :cache_way_hit_top_b => [:dac, :tlb_cache_way_hit_b]
  port :lmd_misc_msb_m => [:dac, :lmd_misc_msb_m]
  port :dca_msb_w0_b => [:dac, :dca_msb_w0_b]
  port :dca_msb_w1_b => [:dac, :dca_msb_w1_b]
  port :dca_msb_w2_b => [:dac, :dca_msb_w2_b]
  port :dca_msb_w3_b => [:dac, :dca_msb_w3_b]
  port [:dac, :dac_swap7_byte0_l] => :dac_swap7_byte0_l
  port [:dac, :dac_swap7_byte3_l] => :dac_swap7_byte3_l
  port [:dac, :dac_swap7_byte4_l] => :dac_swap7_byte4_l
  port [:dac, :dac_swap7_byte7_l] => :dac_swap7_byte7_l
  port [:dac, :dac_swap6_byte1_l] => :dac_swap6_byte1_l
  port [:dac, :dac_swap6_byte2_l] => :dac_swap6_byte2_l
  port [:dac, :dac_swap6_byte5_l] => :dac_swap6_byte5_l
  port [:dac, :dac_swap6_byte6_l] => :dac_swap6_byte6_l
  port [:dac, :dac_swap5_byte1_l] => :dac_swap5_byte1_l
  port [:dac, :dac_swap5_byte2_l] => :dac_swap5_byte2_l
  port [:dac, :dac_swap5_byte5_l] => :dac_swap5_byte5_l
  port [:dac, :dac_swap5_byte6_l] => :dac_swap5_byte6_l
  port [:dac, :dac_swap4_byte0_l] => :dac_swap4_byte0_l
  port [:dac, :dac_swap4_byte3_l] => :dac_swap4_byte3_l
  port [:dac, :dac_swap4_byte4_l] => :dac_swap4_byte4_l
  port [:dac, :dac_swap4_byte7_l] => :dac_swap4_byte7_l
  port [:dac, :dac_swap3_byte0_r] => :dac_swap3_byte0_r
  port [:dac, :dac_swap3_byte3_r] => :dac_swap3_byte3_r
  port [:dac, :dac_swap3_byte4_r] => :dac_swap3_byte4_r
  port [:dac, :dac_swap3_byte7_r] => :dac_swap3_byte7_r
  port [:dac, :dac_swap2_byte1_r] => :dac_swap2_byte1_r
  port [:dac, :dac_swap2_byte2_r] => :dac_swap2_byte2_r
  port [:dac, :dac_swap2_byte5_r] => :dac_swap2_byte5_r
  port [:dac, :dac_swap2_byte6_r] => :dac_swap2_byte6_r
  port [:dac, :dac_swap1_byte0_r] => :dac_swap1_byte0_r
  port [:dac, :dac_swap1_byte1_r] => :dac_swap1_byte1_r
  port [:dac, :dac_swap1_byte2_r] => :dac_swap1_byte2_r
  port [:dac, :dac_swap1_byte3_r] => :dac_swap1_byte3_r
  port [:dac, :dac_swap1_byte4_r] => :dac_swap1_byte4_r
  port [:dac, :dac_swap1_byte5_r] => :dac_swap1_byte5_r
  port [:dac, :dac_swap1_byte6_r] => :dac_swap1_byte6_r
  port [:dac, :dac_swap1_byte7_r] => :dac_swap1_byte7_r
  port [:dac, :dac_swap0_byte0_r] => :dac_swap0_byte0_r
  port [:dac, :dac_swap0_byte1_r] => :dac_swap0_byte1_r
  port [:dac, :dac_swap0_byte2_r] => :dac_swap0_byte2_r
  port [:dac, :dac_swap0_byte3_r] => :dac_swap0_byte3_r
  port [:dac, :dac_swap0_byte4_r] => :dac_swap0_byte4_r
  port [:dac, :dac_swap0_byte5_r] => :dac_swap0_byte5_r
  port [:dac, :dac_swap0_byte6_r] => :dac_swap0_byte6_r
  port [:dac, :dac_swap0_byte7_r] => :dac_swap0_byte7_r
  port [:dac, :dac_byte_one_extend] => :dac_dac_byte_one_extend
  port [:dac, :dac_byte_sel_data] => :dac_dac_byte_sel_data
  port :l2clk => [:dac, :l2clk]
  port :dac_scanin => [:dac, :scan_in]
  port :tcu_pce_ov => [:dac, :tcu_pce_ov]
  port :tcu_scan_en => [:dac, :tcu_scan_en]
  port :spc_aclk => [:dac, :spc_aclk]
  port :spc_bclk => [:dac, :spc_bclk]
  port [:dac, :scan_out] => :dac_scanout
  port :lbist_run => [:dac, :lbist_run]
  port :mbi_run => [:dac, :mbi_run]
  port :bist_wdata_1 => [:dac, :bist_wdata_1]
  port [:dac, :dac_bist_cmp_data] => :dac_dac_bist_cmp_data
  port :lsu_lsu_pmen_ => [:dac, :lsu_lsu_pmen_]
  port :dmo_coresel => [:dac, :dmo_coresel]
  port :dmo_dcmuxctl => [:dac, :dmo_dcmuxctl]

  instance :dca, N2DcaSp9kbCust
  port :dca_dcache_rd_addr_e => [:dca, :dcache_rd_addr_e]
  port :dcc_dca_fill_addr_e => [:dca, :dcache_alt_addr_e]
  port :dcc_alt_addr_sel_e => [:dca, :dcache_alt_addr_sel_e]
  port :dcc_dca_rvld_e => [:dca, :dcache_rvld_e]
  port :dcc_dca_wvld_e => [:dca, :dcache_wvld_e]
  port :dcache_clk_en_e => [:dca, :dcache_clk_en_e]
  port :dcache_wclk_en_e => [:dca, :dcache_wclk_en_e]
  port :dcache_rclk_en_m => [:dca, :dcache_rclk_en_m]
  port :dca_dcache_wdata_e => [:dca, :dcache_wdata_e]
  port :dcc_dca_fill_way_e => [:dca, :dcache_wr_way_e]
  port :dcc_dca_byte_wr_en_e => [:dca, :dcache_byte_wr_en_e]
  port :dcc_alt_rsel_way_m => [:dca, :dcache_alt_rsel_way_m]
  port :tlb_cache_way_hit_b => [:dca, :dcache_rsel_way_b]
  port :dcc_alt_way_sel_m => [:dca, :dcache_alt_way_sel_m]
  port :lmd_fill_or_byp_data_m_rep1 => [:dca, :lsu_l2fill_or_byp_data_m]
  port :dcache_bypass_e_ => [:dca, :dcache_bypass_e_]
  port [:dca, :dcache_rdata_b] => :dca_dcache_rdata_b
  port [:dca, :dcache_rparity_b] => :dca_dcache_rparity_b
  port [:dca, :dcache_perr_w0_b] => :dca_perr_w0_b
  port [:dca, :dcache_perr_w1_b] => :dca_perr_w1_b
  port [:dca, :dcache_perr_w2_b] => :dca_perr_w2_b
  port [:dca, :dcache_perr_w3_b] => :dca_perr_w3_b
  port [:dca, :dcache_rdata_msb_w0_b] => :dca_dcache_rdata_msb_w0_b
  port [:dca, :dcache_rdata_msb_w1_b] => :dca_dcache_rdata_msb_w1_b
  port [:dca, :dcache_rdata_msb_w2_b] => :dca_dcache_rdata_msb_w2_b
  port [:dca, :dcache_rdata_msb_w3_b] => :dca_dcache_rdata_msb_w3_b
  port :l2clk => [:dca, :l2clk]
  port :dca_scanin => [:dca, :scan_in]
  port :tcu_pce_ov => [:dca, :tcu_pce_ov]
  port :tcu_aclk => [:dca, :tcu_aclk]
  port :tcu_bclk => [:dca, :tcu_bclk]
  port :tcu_array_wr_inhibit => [:dca, :tcu_array_wr_inhibit]
  port :tcu_scan_en => [:dca, :tcu_scan_en]
  port :tcu_se_scancollar_in => [:dca, :tcu_se_scancollar_in]
  port :tcu_se_scancollar_out => [:dca, :tcu_se_scancollar_out]
  port [:dca, :scan_out] => :dca_scanout
  port :dca_fuse_dca_repair_value => [:dca, :fuse_dca_repair_value]
  port :dca_fuse_dca_repair_en => [:dca, :fuse_dca_repair_en]
  port :hdr_sram_rid => [:dca, :fuse_dca_rid]
  port :hdr_sram_wr_en => [:dca, :fuse_dca_wen]
  port :hdr_sram_red_clr => [:dca, :fuse_red_reset]
  port [:dca, :dca_fuse_repair_value] => :dca_dca_fuse_repair_value
  port [:dca, :dca_fuse_repair_en] => :dca_dca_fuse_repair_en
  port :vnw_ary => [:dca, :vnw_ary]

  instance :dcp, LsuDcpDp
  port :lmd_fill_data_e => [:dcp, :lmd_fill_data_e]
  port :dcc_parity_invert => [:dcp, :dcc_parity_invert]
  port :dcc_mbi_run => [:dcp, :mbi_run]
  port :mbi_wdata => [:dcp, :mbi_wdata]
  port [:dcp, :dcp_fill_data_e] => :dcp_dcp_fill_data_e
  port [:dcp, :dcp_parity] => :dcp_dcp_parity

  instance :lru, N2DvaDp32x32Cust
  port :l2clk => [:lru, :l2clk]
  port :tcu_pce_ov => [:lru, :tcu_pce_ov]
  port :tcu_se_scancollar_in => [:lru, :tcu_se_scancollar_in]
  port :tcu_scan_en => [:lru, :tcu_scan_en]
  port :tcu_array_wr_inhibit => [:lru, :tcu_array_wr_inhibit]
  port :tcu_aclk => [:lru, :tcu_aclk]
  port :tcu_bclk => [:lru, :tcu_bclk]
  port :pce => [:lru, :pce]
  port :lru_scanin => [:lru, :scan_in]
  port :tgc_dva_rd_addr_e => [:lru, :rd_addr]
  port :dcc_lru_wr_addr_w => [:lru, :wr_addr]
  port :lru_din => [:lru, :din]
  port :lru_bit_wen => [:lru, :bit_wen]
  port :dcc_lru_rvld_e => [:lru, :rd_en]
  port :dcc_lru_wvld_w => [:lru, :wr_en]
  port [:lru, :dout] => :lru_dout
  port [:lru, :scan_out] => :lru_scanout

  instance :dcc, LsuDccCtl
  port :dec_lsu_tg_d => [:dcc, :dec_lsu_tg_d]
  port :dec_ld_inst_d => [:dcc, :dec_ld_inst_d]
  port :dec_ld_inst_e => [:dcc, :dec_ld_inst_e]
  port :dec_st_inst_e => [:dcc, :dec_st_inst_e]
  port :dec_fpldst_inst_e => [:dcc, :dec_fpldst_inst_e]
  port :dec_fsr_ldst_e => [:dcc, :dec_fsr_ldst_e]
  port :dec_ldst_dbl_e => [:dcc, :dec_ldst_dbl_e]
  port :dec_pref_inst_e => [:dcc, :dec_pref_inst_e]
  port :dec_flush_inst_e => [:dcc, :dec_flush_inst_e]
  port :dec_memstbar_inst_e => [:dcc, :dec_memstbar_inst_e]
  port :dec_sr_inst_e => [:dcc, :dec_sr_inst_e]
  port :dec_pr_inst_e => [:dcc, :dec_pr_inst_e]
  port :dec_hpr_inst_e => [:dcc, :dec_hpr_inst_e]
  port :dec_casa_inst_e => [:dcc, :dec_casa_inst_e]
  port :dec_ldstub_inst_e => [:dcc, :dec_ldstub_inst_e]
  port :dec_swap_inst_e => [:dcc, :dec_swap_inst_e]
  port :dec_altspace_d => [:dcc, :dec_altspace_d]
  port :dec_sign_ext_e => [:dcc, :dec_sign_ext_e]
  port :dec_ldst_sz_e => [:dcc, :dec_ldst_sz_e]
  port :dec_lsu_rd_e => [:dcc, :dec_lsu_rd_e]
  port :dec_sraddr_e => [:dcc, :dec_sraddr_e]
  port :dec_imm_asi_vld_d => [:dcc, :dec_imm_asi_vld_d]
  port :dec_imm_asi_d => [:dcc, :dec_imm_asi_d]
  port :dec_flush_lm => [:dcc, :dec_flush_lm]
  port :dec_flush_lb => [:dcc, :dec_flush_lb]
  port :dec_lsu_tid0_d => [:dcc, :dec_lsu_tid0_d]
  port :dec_lsu_tid1_d => [:dcc, :dec_lsu_tid1_d]
  port :tlu_pstate_cle => [:dcc, :tlu_pstate_cle]
  port :tlu_asi_0_tid => [:dcc, :tlu_asi_0_tid]
  port :tlu_asi_1_tid => [:dcc, :tlu_asi_1_tid]
  port :tlu_asi_0_valid => [:dcc, :tlu_asi_0_valid]
  port :tlu_asi_1_valid => [:dcc, :tlu_asi_1_valid]
  port :tlu_flush_lsu_b => [:dcc, :tlu_flush_lsu_b]
  port :tlu_lsu_hpstate_hpriv => [:dcc, :tlu_lsu_hpstate_hpriv]
  port :tlu_lsu_pstate_priv => [:dcc, :tlu_lsu_pstate_priv]
  port :tlu_tl_gt_0 => [:dcc, :tlu_tl_gt_0]
  port :tlu_lsu_clear_ctl_reg_ => [:dcc, :tlu_lsu_clear_ctl_reg_]
  port :tlu_cerer_dttp => [:dcc, :tlu_cerer_dttp]
  port :tlu_cerer_dttm => [:dcc, :tlu_cerer_dttm]
  port :tlu_cerer_dtdp => [:dcc, :tlu_cerer_dtdp]
  port :tlu_cerer_dcvp => [:dcc, :tlu_cerer_dcvp]
  port :tlu_cerer_dctp => [:dcc, :tlu_cerer_dctp]
  port :tlu_cerer_dctm => [:dcc, :tlu_cerer_dctm]
  port :tlu_cerer_dcdp => [:dcc, :tlu_cerer_dcdp]
  port :tlc_use_primary_context_c0 => [:dcc, :tlc_use_primary_context_c0]
  port :tlc_use_secondary_context_c0 => [:dcc, :tlc_use_secondary_context_c0]
  port :tld_tid => [:dcc, :tld_tid]
  port :tlc_wr_or_demap => [:dcc, :tlc_wr_or_demap]
  port :tld_va_m_eq_zero => [:dcc, :tld_va_m_eq_zero]
  port :exu_lsu_va_error_m => [:dcc, :exu_lsu_va_error_m]
  port :exu_ecc_m => [:dcc, :exu_ecc_m]
  port :exu_lsu_rs2_e => [:dcc, :exu_lsu_rs2_e]
  port :fgu_fst_ecc_error_fx2 => [:dcc, :fgu_fst_ecc_error_fx2]
  port :lmd_sz_m => [:dcc, :lmd_sz_m]
  port :lmd_fpld_m => [:dcc, :lmd_fpld_m]
  port :lmd_sxt_fsr_m => [:dcc, :lmd_sxt_fsr_m]
  port :lmd_rd_m => [:dcc, :lmd_rd_m]
  port :lmd_fpodd32b_m => [:dcc, :lmd_fpodd32b_m]
  port :lmd_fp32b_m => [:dcc, :lmd_fp32b_m]
  port :lmd_bendian_m => [:dcc, :lmd_bendian_m]
  port :dcc_lmd_fill_addr_e => [:dcc, :lmd_fill_addr_e]
  port :lmd_ld_addr_m => [:dcc, :lmd_ld_addr_m]
  port :lmd_fill_way_e => [:dcc, :lmd_fill_way_e]
  port :lmd_wrtag_parity_e => [:dcc, :lmd_wrtag_parity_e]
  port :lmc_cpq_tid_m => [:dcc, :lmc_cpq_tid_m]
  port :lmc_thrd_byp_sel_e => [:dcc, :lmc_thrd_byp_sel_e]
  port :lmc_byp_tid_m => [:dcc, :lmc_byp_tid_m]
  port :lmc_byp_vld_m => [:dcc, :lmc_byp_vld_m]
  port :lmc_asi_bypass_m => [:dcc, :lmc_asi_bypass_m]
  port :lmc_pref_issued => [:dcc, :lmc_pref_issued]
  port :lmc_bld_annul => [:dcc, :lmc_bld_annul]
  port :lmc_bld_last_e => [:dcc, :lmc_bld_last_e]
  port :lmc_bld_miss_e => [:dcc, :lmc_bld_miss_e]
  port :lmc_full_raw_w => [:dcc, :lmc_full_raw_w]
  port :lmc_ld_stall => [:dcc, :lmc_ld_stall]
  port :lmc_l2_err_noup => [:dcc, :lmc_l2_err_noup]
  port :lmc_l2_uerr => [:dcc, :lmc_l2_uerr]
  port :tlb_tte_ie_b_rep01 => [:dcc, :tlb_tte_ie_b]
  port :tlb_tte_cp_b => [:dcc, :tlb_tte_cp_b]
  port :tlb_tte_wbit_b => [:dcc, :tlb_tte_wbit_b]
  port :tlb_tte_ebit_b => [:dcc, :tlb_tte_ebit_b]
  port :tlb_tte_pbit_b => [:dcc, :tlb_tte_pbit_b]
  port :tlb_tte_nfo_b => [:dcc, :tlb_tte_nfo_b]
  port :cache_way_hit_bot_b => [:dcc, :tlb_cache_way_hit_b]
  port :tlb_cache_hit_b => [:dcc, :tlb_cache_hit_b]
  port :dcc_tlb_pgnum_b39 => [:dcc, :tlb_pgnum_b39]
  port :tlb_cam_hit => [:dcc, :tlb_cam_hit]
  port :tlb_cam_mhit => [:dcc, :tlb_cam_mhit]
  port :tlb_pgsize => [:dcc, :tlb_pgsize]
  port :tlb_context0_hit => [:dcc, :tlb_context0_hit]
  port :tlb_tag_parity => [:dcc, :tlb_tag_parity]
  port :tlb_tte_data_parity => [:dcc, :tlb_tte_data_parity]
  port :dcs_asi_d => [:dcc, :dcs_asi_d]
  port :dcs_wpt_mask_m => [:dcc, :dcs_wpt_mask_m]
  port :dcs_wpt_enable_m => [:dcc, :dcs_wpt_enable_m]
  port :dcs_wpt_mode_m => [:dcc, :dcs_wpt_mode_m]
  port :dcs_dc_enable => [:dcc, :dcs_dc_enable]
  port :dcs_dmmu_enable_d => [:dcc, :dcs_dmmu_enable_d]
  port :dcc_lsu_va_m => [:dcc, :lsu_va_m]
  port :dcc_lsu_va_b => [:dcc, :lsu_va_b]
  port :cic_l2fill_vld_e => [:dcc, :cic_l2fill_vld_e]
  port :cic_cpq_ld_sel => [:dcc, :cic_cpq_ld_sel]
  port :cic_invalidate_e => [:dcc, :cic_invalidate_e]
  port :cic_xinval_e => [:dcc, :cic_xinval_e]
  port :cic_st_update_e => [:dcc, :cic_st_update_e]
  port :cic_rtn_cmplt => [:dcc, :cic_rtn_cmplt]
  port :cic_oddrd_e => [:dcc, :cic_oddrd_e]
  port :cic_inv_wen_e => [:dcc, :cic_inv_wen_e]
  port :cic_cpq_stall => [:dcc, :cic_cpq_stall]
  port :cid_tid => [:dcc, :cid_tid]
  port :cid_xway => [:dcc, :cid_xway]
  port :cid_st_addr => [:dcc, :cid_st_addr]
  port :cid_st_way => [:dcc, :cid_st_way]
  port :cid_st_bmask => [:dcc, :cid_st_bmask]
  port :cid_inv_index => [:dcc, :cid_inv_index]
  port :cid_ncache => [:dcc, :cid_ncache]
  port :cid_atomic => [:dcc, :cid_atomic]
  port :cid_l2miss => [:dcc, :cid_l2miss]
  port :stb_cam_hit => [:dcc, :stb_cam_hit]
  port :sbc_bst_in_prog_m => [:dcc, :sbc_bst_in_prog_m]
  port :sbc_tid_m => [:dcc, :sbc_tid_m]
  port :lsu_block_store_alloc => [:dcc, :lsu_block_store_alloc]
  port :lsu_block_store_kill => [:dcc, :lsu_block_store_kill]
  port :dcc_sbd_st_data_b => [:dcc, :sbd_st_data_b]
  port :tgd_w0_parity_b => [:dcc, :tgd_w0_parity_b]
  port :tgd_w1_parity_b => [:dcc, :tgd_w1_parity_b]
  port :tgd_w2_parity_b => [:dcc, :tgd_w2_parity_b]
  port :tgd_w3_parity_b => [:dcc, :tgd_w3_parity_b]
  port :tgd_va_wp_47_16 => [:dcc, :tgd_va_wp_47_16]
  port :tgd_va_wp_15_3 => [:dcc, :tgd_va_wp_15_3]
  port :tgd_pa_wp_39_16 => [:dcc, :tgd_pa_wp_39_16]
  port :tgd_pa_wp_15_3 => [:dcc, :tgd_pa_wp_15_3]
  port :tgd_prty_256m_b => [:dcc, :tgd_prty_256m_b]
  port :tgd_prty_4m_b => [:dcc, :tgd_prty_4m_b]
  port :tgd_prty_64k_b => [:dcc, :tgd_prty_64k_b]
  port :tgd_prty_8k_b => [:dcc, :tgd_prty_8k_b]
  port :tgd_prty_ctxt0_b => [:dcc, :tgd_prty_ctxt0_b]
  port :tgd_prty_ctxt1_b => [:dcc, :tgd_prty_ctxt1_b]
  port :tgc_cache_way_vld2_m => [:dcc, :tgc_cache_way_vld_m]
  port :tgc_verr_b => [:dcc, :tgc_verr_b]
  port :dca_perr_w0_b => [:dcc, :dca_perr_w0_b]
  port :dca_perr_w1_b => [:dcc, :dca_perr_w1_b]
  port :dca_perr_w2_b => [:dcc, :dca_perr_w2_b]
  port :dca_perr_w3_b => [:dcc, :dca_perr_w3_b]
  port :dca_rparity_b => [:dcc, :dca_rparity_b]
  port :lru_rdata_m => [:dcc, :lru_rdata_m]
  port :ifu_lsu_if_vld => [:dcc, :ifu_lsu_if_vld]
  port :ifu_lsu_if_tid => [:dcc, :ifu_lsu_if_tid]
  port :ifu_lsu_if_addr => [:dcc, :ifu_lsu_if_addr]
  port :arc_pid_ctl_2f => [:dcc, :arc_pid_ctl_2f]
  port :dcd_dca_data_compare => [:dcc, :dcd_dca_data_compare]
  port :lbist_run => [:dcc, :lbist_run]
  port :mbi_addr => [:dcc, :mbi_addr]
  port :mbi_wdata => [:dcc, :mbi_wdata]
  port :mbi_run => [:dcc, :mbi_run]
  port :mbi_dca_read_en => [:dcc, :mbi_dca_read_en]
  port :mbi_dca_write_en => [:dcc, :mbi_dca_write_en]
  port :dcc_mbi_cmpsel => [:dcc, :mbi_cmpsel]
  port :mbi_dta_read_en => [:dcc, :mbi_dta_read_en]
  port :mbi_dta_write_en => [:dcc, :mbi_dta_write_en]
  port :mbi_dva_read_en => [:dcc, :mbi_dva_read_en]
  port :mbi_dva_write_en => [:dcc, :mbi_dva_write_en]
  port :mbi_lru_read_en => [:dcc, :mbi_lru_read_en]
  port :mbi_lru_write_en => [:dcc, :mbi_lru_write_en]
  port :mbi_dtb_read_en => [:dcc, :mbi_dtb_read_en]
  port :mbi_dtb_cam_en_pre => [:dcc, :mbi_dtb_cam_en_pre]
  port :mbi_scm_cam_en_pre => [:dcc, :mbi_scm_cam_en_pre]
  port :dmo_dcmuxctl => [:dcc, :dmo_dcmuxctl]
  port :bist_cmp_data => [:dcc, :bist_cmp_data]
  port :bist_cmpsel_1 => [:dcc, :bist_cmpsel_1]
  port :bist_addr_1 => [:dcc, :bist_addr_1]
  port :bist_srm_rd_1 => [:dcc, :bist_srm_rd_1]
  port :bist_scm_rd_1 => [:dcc, :bist_scm_rd_1]
  port :lsu_trap_flush => [:dcc, :lsu_trap_flush]
  port [:dcc, :dcc_exception_flush_b] => :dcc_exception_flush_b
  port [:dcc, :dcc_asi_load_m] => :dcc_asi_load_m
  port [:dcc, :dcc_asi_load_b] => :dcc_asi_load_b
  port [:dcc, :dcc_asi_store_b] => :dcc_asi_store_b
  port [:dcc, :dcc_asi_iomap_m] => :dcc_asi_iomap_m
  port [:dcc, :dcc_asi_iomap_b] => :dcc_asi_iomap_b
  port [:dcc, :dcc_asi_rngf_b] => :dcc_asi_rngf_b
  port [:dcc, :dcc_asi_indet_b] => :dcc_asi_indet_b
  port [:dcc, :dcc_binit_st_b] => :dcc_binit_st_b
  port [:dcc, :dcc_dca_rvld_e] => :dcc_dca_rvld_e
  port [:dcc, :dcc_dca_wvld_e] => :dcc_dca_wvld_e
  port [:dcc, :dcc_dca_clk_en_e] => :dcc_dca_clk_en_e
  port [:dcc, :dcc_dca_wclk_en_e] => :dcc_dca_wclk_en_e
  port [:dcc, :dcc_dca_rclk_en_m] => :dcc_dca_rclk_en_m
  port [:dcc, :dcc_dca_bypass_e_] => :dcc_dca_bypass_e_
  port [:dcc, :dcc_dca_fill_way_e] => :dcc_dcc_dca_fill_way_e
  port [:dcc, :dcc_dca_fill_addr_e] => :dcc_dcc_dca_fill_addr_e
  port [:dcc, :dcc_dca_byte_wr_en_e] => :dcc_dcc_dca_byte_wr_en_e
  port [:dcc, :dcc_parity_invert] => :dcc_dcc_parity_invert
  port [:dcc, :dcc_dta_parity] => :dcc_dta_parity
  port [:dcc, :dcc_alt_addr_sel_e] => :dcc_alt_addr_sel_e
  port [:dcc, :dcc_alt_way_sel_m] => :dcc_alt_way_sel_m
  port [:dcc, :dcc_alt_rsel_way_m] => :dcc_dcc_alt_rsel_way_m
  port [:dcc, :dcc_dta_fill_addr_e] => :dcc_dcc_dta_fill_addr_e
  port [:dcc, :dcc_dta_fill_way_e] => :dcc_dcc_dta_fill_way_e
  port [:dcc, :dcc_dta_wvld_e] => :dcc_dta_wvld_e
  port [:dcc, :dcc_dta_rvld_e] => :dcc_dta_rvld_e
  port [:dcc, :dcc_dta_index1_sel_e] => :dcc_dta_index1_sel_e
  port [:dcc, :dcc_dta_clken] => :dcc_dta_clken
  port [:dcc, :dcc_dva_wvld_e] => :dcc_dva_wvld_e
  port [:dcc, :dcc_dva_rvld_e] => :dcc_dva_rvld_e
  port [:dcc, :dcc_dva_din_e] => :dcc_dva_din_e
  port [:dcc, :dcc_dva_din2_e] => :dcc_dva_din2_e
  port [:dcc, :dcc_dva_wr_addr_e] => :dcc_dcc_dva_wr_addr_e
  port [:dcc, :dcc_dva_bit_wen_e] => :dcc_dcc_dva_bit_wen_e
  port [:dcc, :dcc_cache_diag_wr_m] => :dcc_cache_diag_wr_m
  port [:dcc, :dcc_cache_diag_wr_b] => :dcc_cache_diag_wr_b
  port [:dcc, :dcc_lru_rvld_e] => :dcc_lru_rvld_e
  port [:dcc, :dcc_lru_wvld_w] => :dcc_lru_wvld_w
  port [:dcc, :dcc_lru_wdata_w] => :dcc_dcc_lru_wdata_w
  port [:dcc, :dcc_lru_wen_w] => :dcc_dcc_lru_wen_w
  port [:dcc, :dcc_lru_wr_addr_w] => :dcc_dcc_lru_wr_addr_w
  port [:dcc, :dcc_ldst_bmask] => :dcc_dcc_ldst_bmask
  port [:dcc, :dcc_bmask_parity_b] => :dcc_bmask_parity_b
  port [:dcc, :dcc_ld_miss_b] => :dcc_ld_miss_b
  port [:dcc, :dcc_early_ld_b] => :dcc_early_ld_b
  port [:dcc, :dcc_stb_quad_ld_cam] => :dcc_stb_quad_ld_cam
  port [:dcc, :dcc_l2fill_vld_m] => :dcc_l2fill_vld_m
  port [:dcc, :dcc_ctxt_tid0_d] => :dcc_dcc_ctxt_tid0_d
  port [:dcc, :dcc_ctxt_tid1_d] => :dcc_dcc_ctxt_tid1_d
  port [:dcc, :dcc_ctxt_tg_d] => :dcc_ctxt_tg_d
  port [:dcc, :dcc_tid_e] => :dcc_dcc_tid_e
  port [:dcc, :dcc_tid_m] => :dcc_dcc_tid_m
  port [:dcc, :dcc_tid_b] => :dcc_dcc_tid_b
  port [:dcc, :dcc_asi_m] => :dcc_dcc_asi_m
  port [:dcc, :dcc_ld_inst_unqual_e] => :dcc_ld_inst_unqual_e
  port [:dcc, :dcc_ld_inst_vld_m] => :dcc_ld_inst_vld_m
  port [:dcc, :dcc_stb_cam_vld_m] => :dcc_stb_cam_vld_m
  port [:dcc, :dcc_baddr_m] => :dcc_dcc_baddr_m
  port [:dcc, :dcc_signed_m] => :dcc_signed_m
  port [:dcc, :dcc_pref_inst_m] => :dcc_pref_inst_m
  port [:dcc, :dcc_std_inst_m] => :dcc_std_inst_m
  port [:dcc, :dcc_ldstub_inst_m] => :dcc_ldstub_inst_m
  port [:dcc, :dcc_atomic_b] => :dcc_atomic_b
  port [:dcc, :dcc_casa_inst_b] => :dcc_casa_inst_b
  port [:dcc, :dcc_lendian_pre_m] => :dcc_lendian_pre_m
  port [:dcc, :dcc_bendian_byp_m] => :dcc_bendian_byp_m
  port [:dcc, :dcc_pst_asi_b] => :dcc_pst_asi_b
  port [:dcc, :dcc_tte_vld_m] => :dcc_tte_vld_m
  port [:dcc, :dcc_ldst_sz_m] => :dcc_dcc_ldst_sz_m
  port [:dcc, :dcc_ld_sz_m] => :dcc_dcc_ld_sz_m
  port [:dcc, :dcc_fp32b_sel_m] => :dcc_fp32b_sel_m
  port [:dcc, :dcc_blk_inst_m] => :dcc_blk_inst_m
  port [:dcc, :dcc_blk_inst_b] => :dcc_blk_inst_b
  port [:dcc, :dcc_ldbl_b] => :dcc_ldbl_b
  port [:dcc, :dcc_ncache_b] => :dcc_ncache_b
  port [:dcc, :dcc_st_rq_type_w] => :dcc_dcc_st_rq_type_w
  port [:dcc, :dcc_sync_pipe_w] => :dcc_sync_pipe_w
  port [:dcc, :dcc_priv_b] => :dcc_priv_b
  port [:dcc, :dcc_hpriv_b] => :dcc_hpriv_b
  port [:dcc, :dcc_pctxt_sel_e] => :dcc_pctxt_sel_e
  port [:dcc, :dcc_sctxt_sel_e] => :dcc_sctxt_sel_e
  port [:dcc, :dcc_ld_miss_ldd] => :dcc_ld_miss_ldd
  port [:dcc, :dcc_ld_miss_ctl] => :dcc_dcc_ld_miss_ctl
  port [:dcc, :dcc_sync_inst_w] => :dcc_dcc_sync_inst_w
  port [:dcc, :dcc_asi_reload_sel] => :dcc_dcc_asi_reload_sel
  port [:dcc, :dcc_wr_wtchpt] => :dcc_dcc_wr_wtchpt
  port [:dcc, :dcc_wr_lsu_ctl_reg] => :dcc_dcc_wr_lsu_ctl_reg
  port [:dcc, :dcc_wr_pwr_mgmt] => :dcc_wr_pwr_mgmt
  port [:dcc, :dcc_ceter_wr_w] => :dcc_ceter_wr_w
  port [:dcc, :dcc_p0ctxt_rd_m] => :dcc_p0ctxt_rd_m
  port [:dcc, :dcc_p1ctxt_rd_m] => :dcc_p1ctxt_rd_m
  port [:dcc, :dcc_s0ctxt_rd_m] => :dcc_s0ctxt_rd_m
  port [:dcc, :dcc_s1ctxt_rd_m] => :dcc_s1ctxt_rd_m
  port [:dcc, :dcc_pid_rd_m] => :dcc_pid_rd_m
  port [:dcc, :dcc_wtchpt_sel_m] => :dcc_wtchpt_sel_m
  port [:dcc, :dcc_demap_asi_m] => :dcc_demap_asi_m
  port [:dcc, :dcc_wtchpt_rd_b] => :dcc_wtchpt_rd_b
  port [:dcc, :dcc_rd_lsu_ctl_reg_b] => :dcc_rd_lsu_ctl_reg_b
  port [:dcc, :dcc_rd_diag_reg_b] => :dcc_rd_diag_reg_b
  port [:dcc, :dcc_rd_diag_dca_b] => :dcc_rd_diag_dca_b
  port [:dcc, :dcc_rd_core_id_b] => :dcc_rd_core_id_b
  port [:dcc, :dcc_rd_intr_id_b] => :dcc_rd_intr_id_b
  port [:dcc, :dcc_rd_dt_diag_m] => :dcc_rd_dt_diag_m
  port [:dcc, :dcc_rd_dt_diag_b] => :dcc_rd_dt_diag_b
  port [:dcc, :dcc_stb_diag_rd_m] => :dcc_stb_diag_rd_m
  port [:dcc, :dcc_rd_error_inj_b] => :dcc_rd_error_inj_b
  port [:dcc, :dcc_rd_pwr_mgmt_b] => :dcc_rd_pwr_mgmt_b
  port [:dcc, :dcc_wr_error_inj_m] => :dcc_wr_error_inj_m
  port [:dcc, :dcc_wr_error_inj_w] => :dcc_wr_error_inj_w
  port [:dcc, :dcc_tlb_data_read_b] => :dcc_tlb_data_read_b
  port [:dcc, :dcc_tlb_tag0_read_b] => :dcc_tlb_tag0_read_b
  port [:dcc, :dcc_tlb_tag1_read_b] => :dcc_tlb_tag1_read_b
  port [:dcc, :dcc_tlb_rw_index_e] => :dcc_tlb_rw_index_e
  port [:dcc, :dcc_rd_rhs_asi_b] => :dcc_rd_rhs_asi_b
  port [:dcc, :dcc_lsu_asi_rd_b] => :dcc_lsu_asi_rd_b
  port [:dcc, :dcc_lsu_asi_sel_w] => :dcc_lsu_asi_sel_w
  port [:dcc, :dcc_stb_diag_sel_w3] => :dcc_stb_diag_sel_w3
  port [:dcc, :dcc_stb_data_rd_w3] => :dcc_stb_data_rd_w3
  port [:dcc, :dcc_stb_ecc_rd_w3] => :dcc_stb_ecc_rd_w3
  port [:dcc, :dcc_stb_ctl_rd_w3] => :dcc_stb_ctl_rd_w3
  port [:dcc, :dcc_stb_addr_sel_w3] => :dcc_stb_addr_sel_w3
  port [:dcc, :dcc_stb_ptr_rd_w3] => :dcc_stb_ptr_rd_w3
  port [:dcc, :dcc_direct_map] => :dcc_direct_map
  port [:dcc, :dcc_dcs_memref_e] => :dcc_dcs_memref_e
  port [:dcc, :dcc_tlb_lookup] => :dcc_tlb_lookup
  port [:dcc, :dcc_tlb_bypass] => :dcc_tlb_bypass
  port [:dcc, :dcc_tlb_real] => :dcc_tlb_real
  port [:dcc, :dcc_tlb_rd_e] => :dcc_tlb_rd_e
  port [:dcc, :dcc_perror_b] => :dcc_perror_b
  port [:dcc, :dcc_perr_enc_b] => :dcc_dcc_perr_enc_b
  port [:dcc, :dcc_dmo_parity] => :dcc_dcc_dmo_parity
  port [:dcc, :lsu_va_w] => :dcc_lsu_va_w
  port [:dcc, :dcc_sbd_e_clken] => :dcc_sbd_e_clken
  port [:dcc, :dcc_sbd_m_clken] => :dcc_sbd_m_clken
  port [:dcc, :dcc_ldst_m_clken] => :dcc_ldst_m_clken
  port [:dcc, :dcc_asi_rtn_vld] => :dcc_dcc_asi_rtn_vld
  port [:dcc, :dcc_asi_rtn_excp] => :dcc_asi_rtn_excp
  port [:dcc, :dcc_asi_rtn_rd] => :dcc_asi_rtn_rd
  port [:dcc, :lsu_exu_ld_vld_w] => :lsu_exu_ld_vld_w
  port [:dcc, :lsu_exu_ld_b] => :lsu_exu_ld_b
  port [:dcc, :lsu_exu_tid_m] => :dcc_lsu_exu_tid_m
  port [:dcc, :lsu_exu_rd_m] => :dcc_lsu_exu_rd_m
  port [:dcc, :lsu_fgu_fld_vld_w] => :lsu_fgu_fld_vld_w
  port [:dcc, :lsu_fgu_fld_b] => :lsu_fgu_fld_b
  port [:dcc, :lsu_fgu_fld_32b_b] => :lsu_fgu_fld_32b_b
  port [:dcc, :lsu_fgu_fld_odd32b_b] => :lsu_fgu_fld_odd32b_b
  port [:dcc, :lsu_fgu_fsr_load_b] => :lsu_fgu_fsr_load_b
  port [:dcc, :lsu_fgu_fld_tid_b] => :dcc_lsu_fgu_fld_tid_b
  port [:dcc, :lsu_fgu_fld_addr_b] => :dcc_lsu_fgu_fld_addr_b
  port [:dcc, :lsu_fgu_exception_w] => :lsu_fgu_exception_w
  port [:dcc, :lsu_sync] => :dcc_lsu_sync
  port [:dcc, :lsu_complete] => :dcc_lsu_complete
  port [:dcc, :lsu_cpq_stall] => :lsu_cpq_stall
  port [:dcc, :lsu_tlu_twocycle_m] => :lsu_tlu_twocycle_m
  port [:dcc, :lsu_tlb_bypass_b] => :lsu_tlb_bypass_b
  port [:dcc, :lsu_tlb_real_b] => :lsu_tlb_real_b
  port [:dcc, :lsu_align_b] => :lsu_align_b
  port [:dcc, :lsu_lddf_align_b] => :lsu_lddf_align_b
  port [:dcc, :lsu_stdf_align_b] => :lsu_stdf_align_b
  port [:dcc, :lsu_dae_invalid_asi_b] => :lsu_dae_invalid_asi_b
  port [:dcc, :lsu_dae_nc_page_b] => :lsu_dae_nc_page_b
  port [:dcc, :lsu_dae_nfo_page_b] => :lsu_dae_nfo_page_b
  port [:dcc, :lsu_dae_priv_viol_b] => :lsu_dae_priv_viol_b
  port [:dcc, :lsu_dae_so_page] => :lsu_dae_so_page
  port [:dcc, :lsu_priv_action_b] => :lsu_priv_action_b
  port [:dcc, :lsu_va_watchpoint_b] => :lsu_va_watchpoint_b
  port [:dcc, :lsu_pa_watchpoint_b] => :lsu_pa_watchpoint_b
  port [:dcc, :lsu_illegal_inst_b] => :lsu_illegal_inst_b
  port [:dcc, :lsu_daccess_prot_b] => :lsu_daccess_prot_b
  port [:dcc, :lsu_tlb_miss_b_] => :lsu_tlb_miss_b_
  port [:dcc, :lsu_perfmon_trap_b] => :lsu_perfmon_trap_b
  port [:dcc, :lsu_perfmon_trap_g] => :lsu_perfmon_trap_g
  port [:dcc, :lsu_tlu_dsfsr_ct_b] => :dcc_lsu_tlu_dsfsr_ct_b
  port [:dcc, :lsu_sync_inst_b] => :lsu_sync_inst_b
  port [:dcc, :lsu_dttp_err_b] => :lsu_dttp_err_b
  port [:dcc, :lsu_dtdp_err_b] => :lsu_dtdp_err_b
  port [:dcc, :lsu_dtmh_err_b] => :lsu_dtmh_err_b
  port [:dcc, :lsu_ifu_direct_map] => :lsu_ifu_direct_map
  port [:dcc, :dcc_mbi_run] => :dcc_mbi_run
  port [:dcc, :lsu_mbi_dca_fail] => :lsu_mbi_dca_fail
  port [:dcc, :lsu_mbi_lru_fail] => :lsu_mbi_lru_fail
  port :pmu_lsu_dcmiss_trap_m => [:dcc, :pmu_lsu_dcmiss_trap_m]
  port :pmu_lsu_dtmiss_trap_m => [:dcc, :pmu_lsu_dtmiss_trap_m]
  port :pmu_lsu_l2dmiss_trap_m => [:dcc, :pmu_lsu_l2dmiss_trap_m]
  port [:dcc, :lsu_pmu_mem_type_b] => :dcc_lsu_pmu_mem_type_b
  port :lsu_dc_pmen => [:dcc, :lsu_dc_pmen]
  port :lsu_lsu_pmen => [:dcc, :lsu_lsu_pmen]
  port [:dcc, :lsu_lsu_pmen_] => :lsu_lsu_pmen_
  port :l2clk => [:dcc, :l2clk]
  port :dcc_scanin => [:dcc, :scan_in]
  port :tcu_pce_ov => [:dcc, :tcu_pce_ov]
  port :tcu_scan_en => [:dcc, :tcu_scan_en]
  port :spc_aclk => [:dcc, :spc_aclk]
  port :spc_bclk => [:dcc, :spc_bclk]
  port [:dcc, :scan_out] => :dcc_scanout

  instance :dcs, LsuDcsDp
  port :l2clk => [:dcs, :l2clk]
  port :dcs_scanin => [:dcs, :scan_in]
  port :dcs_wmr_scanin => [:dcs, :wmr_scan_in]
  port :tcu_pce_ov => [:dcs, :tcu_pce_ov]
  port :tcu_scan_en => [:dcs, :tcu_scan_en]
  port :spc_aclk_wmr => [:dcs, :spc_aclk_wmr]
  port :spc_aclk => [:dcs, :spc_aclk]
  port :spc_bclk => [:dcs, :spc_bclk]
  port :lb_scan_en_wmr => [:dcs, :lb_scan_en_wmr]
  port [:dcs, :scan_out] => :dcs_scanout
  port [:dcs, :wmr_scan_out] => :dcs_wmr_scanout
  port :const_cpuid => [:dcs, :const_cpuid]
  port :dec_lsu_tid0_d => [:dcs, :dec_lsu_tid0_d]
  port :dec_lsu_tid1_d => [:dcs, :dec_lsu_tid1_d]
  port :dec_lsu_tg_d => [:dcs, :dec_lsu_tg_d]
  port :dcc_ld_inst_unqual_e => [:dcs, :dcc_ld_inst_unqual_e]
  port :dcc_ctxt_tid0_d => [:dcs, :dcc_ctxt_tid0_d]
  port :dcc_ctxt_tid1_d => [:dcs, :dcc_ctxt_tid1_d]
  port :dcc_ctxt_tg_d => [:dcs, :dcc_ctxt_tg_d]
  port :dcc_tid_m => [:dcs, :dcc_tid_m]
  port :dcc_tid_b => [:dcs, :dcc_tid_b]
  port :dcc_asi_reload_sel => [:dcs, :dcc_asi_reload_sel]
  port :dcc_wr_wtchpt => [:dcs, :dcc_wr_wtchpt]
  port :dcc_wr_lsu_ctl_reg => [:dcs, :dcc_wr_lsu_ctl_reg]
  port :dcc_wr_pwr_mgmt => [:dcs, :dcc_wr_pwr_mgmt]
  port :dcc_rd_lsu_ctl_reg_b => [:dcs, :dcc_rd_lsu_ctl_reg_b]
  port :dcc_rd_diag_reg_b => [:dcs, :dcc_rd_diag_reg_b]
  port :dcc_rd_core_id_b => [:dcs, :dcc_rd_core_id_b]
  port :dcc_rd_intr_id_b => [:dcs, :dcc_rd_intr_id_b]
  port :dcc_rd_rhs_asi_b => [:dcs, :dcc_rd_rhs_asi_b]
  port :dcc_rd_diag_dca_b => [:dcs, :dcc_rd_diag_dca_b]
  port :dcc_rd_error_inj_b => [:dcs, :dcc_rd_error_inj_b]
  port :dcc_rd_pwr_mgmt_b => [:dcs, :dcc_rd_pwr_mgmt_b]
  port :dcc_wr_error_inj_w => [:dcs, :dcc_wr_error_inj_w]
  port :dcc_p0ctxt_rd_m => [:dcs, :dcc_p0ctxt_rd_m]
  port :dcc_p1ctxt_rd_m => [:dcs, :dcc_p1ctxt_rd_m]
  port :dcc_s0ctxt_rd_m => [:dcs, :dcc_s0ctxt_rd_m]
  port :dcc_s1ctxt_rd_m => [:dcs, :dcc_s1ctxt_rd_m]
  port :dcc_pid_rd_m => [:dcs, :dcc_pid_rd_m]
  port :dcc_wtchpt_sel_m => [:dcs, :dcc_wtchpt_sel_m]
  port :dcc_wtchpt_rd_b => [:dcs, :dcc_wtchpt_rd_b]
  port :dcc_pctxt_sel_e => [:dcs, :dcc_pctxt_sel_e]
  port :dcc_sctxt_sel_e => [:dcs, :dcc_sctxt_sel_e]
  port :dcc_dcs_memref_e => [:dcs, :dcc_dcs_memref_e]
  port :dcc_direct_map => [:dcs, :dcc_direct_map]
  port :dcc_asi_store_b => [:dcs, :dcc_asi_store_b]
  port :dcc_asi_load_m => [:dcs, :dcc_asi_load_m]
  port :dcc_asi_load_b => [:dcs, :dcc_asi_load_b]
  port :lsu_ifu_direct_map => [:dcs, :lsu_ifu_direct_map]
  port :asc_wr_p0ctxt => [:dcs, :asc_wr_p0ctxt]
  port :asc_wr_p1ctxt => [:dcs, :asc_wr_p1ctxt]
  port :asc_wr_s0ctxt => [:dcs, :asc_wr_s0ctxt]
  port :asc_wr_s1ctxt => [:dcs, :asc_wr_s1ctxt]
  port :asc_wr_pid => [:dcs, :asc_wr_pid]
  port :asc_wrasi => [:dcs, :asc_wrasi]
  port :tlu_asi_0 => [:dcs, :tlu_asi_0]
  port :tlu_asi_1 => [:dcs, :tlu_asi_1]
  port :tlu_lsu_clear_ctl_reg_ => [:dcs, :tlu_lsu_clear_ctl_reg_]
  port :dca_rparity_b => [:dcs, :dca_rparity_b]
  port :sbd_st_predata_b_rep0 => [:dcs, :sbd_st_data_b]
  port :tgd_ldxa_asi_data_b => [:dcs, :tgd_ldxa_asi_data_b]
  port :dcs_asd_asi_data => [:dcs, :asd_asi_data]
  port :dcs_lsu_va_m => [:dcs, :lsu_va_m]
  port [:dcs, :lsu_va_b] => :dcs_lsu_va_b
  port [:dcs, :dcs_asi_d] => :dcs_dcs_asi_d
  port [:dcs, :dcs_context0_e] => :dcs_dcs_context0_e
  port [:dcs, :dcs_context1_e] => :dcs_dcs_context1_e
  port [:dcs, :dcs_pid_e] => :dcs_dcs_pid_e
  port [:dcs, :dcs_ldxa_asi_data_w] => :dcs_dcs_ldxa_asi_data_w
  port [:dcs, :dcs_watchpoint_m] => :dcs_dcs_watchpoint_m
  port [:dcs, :dcs_dc_enable] => :dcs_dcs_dc_enable
  port [:dcs, :dcs_wpt_mask_m] => :dcs_dcs_wpt_mask_m
  port [:dcs, :dcs_wpt_enable_m] => :dcs_dcs_wpt_enable_m
  port [:dcs, :dcs_wpt_mode_m] => :dcs_dcs_wpt_mode_m
  port [:dcs, :dcs_dmmu_enable_d] => :dcs_dmmu_enable_d
  port [:dcs, :lsu_immu_enable] => :dcs_lsu_immu_enable
  port [:dcs, :lsu_ic_enable] => :dcs_lsu_ic_enable
  port [:dcs, :lsu_context_b] => :dcs_lsu_context_b
  port [:dcs, :lsu_asi_error_inject] => :dcs_lsu_asi_error_inject
  port [:dcs, :lsu_asi_pwr_mgmt] => :dcs_lsu_asi_pwr_mgmt
  port [:dcs, :dcs_memref_m] => :dcs_memref_m

  instance :lmd, LsuLmdDp
  port :lmc_lmq_enable_b => [:lmd, :lmc_lmq_enable_b]
  port :lmc_lmq_bypass_en => [:lmd, :lmc_lmq_bypass_en]
  port :lmc_pcx_sel_p4 => [:lmd, :lmc_pcx_sel_p4]
  port :lmc_byp_sel_e => [:lmd, :lmc_byp_sel_e]
  port :lmc_thrd_byp_sel_m => [:lmd, :lmc_thrd_byp_sel_m]
  port :lmc_lmq0_byp_sel => [:lmd, :lmc_lmq0_byp_sel]
  port :lmc_lmq1_byp_sel => [:lmd, :lmc_lmq1_byp_sel]
  port :lmc_lmq2_byp_sel => [:lmd, :lmc_lmq2_byp_sel]
  port :lmc_lmq3_byp_sel => [:lmd, :lmc_lmq3_byp_sel]
  port :lmc_lmq4_byp_sel => [:lmd, :lmc_lmq4_byp_sel]
  port :lmc_lmq5_byp_sel => [:lmd, :lmc_lmq5_byp_sel]
  port :lmc_lmq6_byp_sel => [:lmd, :lmc_lmq6_byp_sel]
  port :lmc_lmq7_byp_sel => [:lmd, :lmc_lmq7_byp_sel]
  port :lmc_bld_addr54 => [:lmd, :lmc_bld_addr54]
  port :lmc_bld_req => [:lmd, :lmc_bld_req]
  port :lmc_bld_req_ => [:lmd, :lmc_bld_req_]
  port :lmc_lmd_ncache_b => [:lmd, :lmc_lmd_ncache_b]
  port :lmc_rd_update => [:lmd, :lmc_rd_update]
  port :lmc_ld_unfilled => [:lmd, :lmc_ld_unfilled]
  port :lmc_bist_or_diag_e => [:lmd, :lmc_bist_or_diag_e]
  port :lmc_byp_data_hi => [:lmd, :lmc_byp_data_hi]
  port :lmc_byp_data_enable => [:lmd, :lmc_byp_data_enable]
  port :dcc_ld_miss_ctl => [:lmd, :dcc_ld_miss_ctl]
  port :dcc_perr_enc_b => [:lmd, :dcc_perr_enc_b]
  port :dcc_l2fill_vld_m => [:lmd, :dcc_l2fill_vld_m]
  port :dcc_cache_diag_wr_b => [:lmd, :dcc_cache_diag_wr_b]
  port :stb_ram_data_rep0 => [:lmd, :stb_ram_data]
  port :ard_pid_data => [:lmd, :ard_pid_data]
  port :stb_st_addr_b => [:lmd, :stb_st_addr_b]
  port :lmd_sbd_st_addr_b => [:lmd, :sbd_st_addr_b]
  port :sbd_st_data2_b_rep0 => [:lmd, :sbd_st_data_b]
  port :stb_ldxa_asi_data_w => [:lmd, :stb_ldxa_asi_data_w]
  port :lmd_lsu_va_b => [:lmd, :lsu_va_b]
  port :lsu_va_w => [:lmd, :lsu_va_w]
  port :cid_fill_data_e => [:lmd, :cid_fill_data_e]
  port :cid_st_data_sel => [:lmd, :cid_st_data_sel]
  port :cid_tid => [:lmd, :cid_tid]
  port :lmd_lsu_cpx_cpkt => [:lmd, :lsu_cpx_cpkt]
  port :dcs_ldxa_asi_data_w => [:lmd, :dcs_ldxa_asi_data_w]
  port :cic_diag_data_sel_e => [:lmd, :cic_diag_data_sel_e]
  port :mbi_wdata => [:lmd, :mbi_wdata]
  port :lmc_mbi_run => [:lmd, :lmc_mbi_run]
  port [:lmd, :lmd_addrb2] => :lmd_addrb2
  port [:lmd, :lmd_asi_ld] => :lmd_lmd_asi_ld
  port [:lmd, :lmd_asi_indet] => :lmd_lmd_asi_indet
  port [:lmd, :lmd_sec_cmp_b] => :lmd_lmd_sec_cmp_b
  port [:lmd, :lmd_ld_addr_m] => :lmd_lmd_ld_addr_m
  port [:lmd, :lmd_fill_sz_b0_e] => :lmd_fill_sz_b0_e
  port [:lmd, :lmd_bendian_m] => :lmd_bendian_m
  port [:lmd, :lmd_sxt_fsr_m] => :lmd_sxt_fsr_m
  port [:lmd, :lmd_fill_way_e] => :lmd_lmd_fill_way_e
  port [:lmd, :lmd_fill_way_m] => :lmd_lmd_fill_way_m
  port [:lmd, :lmd_sz_m] => :lmd_lmd_sz_m
  port [:lmd, :lmd_fpld_m] => :lmd_fpld_m
  port [:lmd, :lmd_rd_e] => :lmd_lmd_rd_e
  port [:lmd, :lmd_rd_m] => :lmd_lmd_rd_m
  port [:lmd, :lmd_fpodd32b_m] => :lmd_fpodd32b_m
  port [:lmd, :lmd_fp32b_m] => :lmd_fp32b_m
  port [:lmd, :lmd_bypass_data_m] => :lmd_lmd_bypass_data_m
  port [:lmd, :lmd_fill_data_e] => :lmd_lmd_fill_data_e
  port [:lmd, :lmd_fill_or_byp_data_m] => :lmd_lmd_fill_or_byp_data_m
  port [:lmd, :lmd_misc_msb_m] => :lmd_lmd_misc_msb_m
  port [:lmd, :lmd_fill_addr_e] => :lmd_lmd_fill_addr_e
  port [:lmd, :lmd_fill_addr_m] => :lmd_lmd_fill_addr_m
  port [:lmd, :lmd_wrtag_parity_e] => :lmd_wrtag_parity_e
  port [:lmd, :lmd_pcx_rqtyp] => :lmd_lmd_pcx_rqtyp
  port [:lmd, :lmd_pcx_nc] => :lmd_pcx_nc
  port [:lmd, :lmd_pcx_pref] => :lmd_pcx_pref
  port [:lmd, :lmd_pcx_rway] => :lmd_lmd_pcx_rway
  port [:lmd, :lmd_pcx_addr] => :lmd_lmd_pcx_addr
  port [:lmd, :lmd_asi_rngf] => :lmd_asi_rngf
  port [:lmd, :lmd_asi_type] => :lmd_lmd_asi_type
  port [:lmd, :lmd_asi_asi] => :lmd_lmd_asi_asi
  port [:lmd, :lmd_sz_b1] => :lmd_sz_b1
  port [:lmd, :lmd_sz_b0] => :lmd_sz_b0
  port [:lmd, :lmd_ldbl] => :lmd_ldbl
  port [:lmd, :lmd_dc_err_e] => :lmd_lmd_dc_err_e
  port [:lmd, :lsu_ifu_ld_index] => :lmd_lsu_ifu_ld_index
  port [:lmd, :lsu_ext_int_type] => :lmd_lsu_ext_int_type
  port [:lmd, :lsu_ext_int_vec] => :lmd_lsu_ext_int_vec
  port [:lmd, :lsu_ext_int_tid] => :lmd_lsu_ext_int_tid
  port :l2clk => [:lmd, :l2clk]
  port :lmd_scanin => [:lmd, :scan_in]
  port :tcu_pce_ov => [:lmd, :tcu_pce_ov]
  port :tcu_scan_en => [:lmd, :tcu_scan_en]
  port :spc_aclk => [:lmd, :spc_aclk]
  port :spc_bclk => [:lmd, :spc_bclk]
  port [:lmd, :scan_out] => :lmd_scanout

  instance :lmc, LsuLmcCtl
  port :l2clk => [:lmc, :l2clk]
  port :lmc_scanin => [:lmc, :scan_in]
  port :tcu_pce_ov => [:lmc, :tcu_pce_ov]
  port :tcu_scan_en => [:lmc, :tcu_scan_en]
  port :spc_aclk => [:lmc, :spc_aclk]
  port :spc_bclk => [:lmc, :spc_bclk]
  port [:lmc, :scan_out] => :lmc_scanout
  port :dcc_tid_m => [:lmc, :dcc_tid_m]
  port :dcc_ld_inst_vld_m => [:lmc, :dcc_ld_inst_vld_m]
  port :dcc_pref_inst_m => [:lmc, :dcc_pref_inst_m]
  port :dcc_ld_miss_b => [:lmc, :dcc_ld_miss_b]
  port :dcc_ld_miss_ldd => [:lmc, :dcc_ld_miss_ldd]
  port :dcc_asi_load_b => [:lmc, :dcc_asi_load_b]
  port :dcc_asi_iomap_b => [:lmc, :dcc_asi_iomap_b]
  port :dcc_blk_inst_b => [:lmc, :dcc_blk_inst_b]
  port :dcc_ldbl_b => [:lmc, :dcc_ldbl_b]
  port :dcc_ncache_b => [:lmc, :dcc_ncache_b]
  port :lmc_dcc_ld_miss_ctl_b43 => [:lmc, :dcc_ld_miss_ctl_b43]
  port :dcc_atomic_b => [:lmc, :dcc_atomic_b]
  port :dcc_casa_inst_b => [:lmc, :dcc_casa_inst_b]
  port :dcc_lsu_asi_rd_b => [:lmc, :dcc_lsu_asi_rd_b]
  port :dcc_lsu_asi_sel_w => [:lmc, :dcc_lsu_asi_sel_w]
  port :dcc_ceter_wr_w => [:lmc, :dcc_ceter_wr_w]
  port :dcc_stb_diag_sel_w3 => [:lmc, :dcc_stb_diag_sel_w3]
  port :dcc_exception_flush_b => [:lmc, :dcc_exception_flush_b]
  port :dcc_perror_b => [:lmc, :dcc_perror_b]
  port :dcc_sync_pipe_w => [:lmc, :dcc_sync_pipe_w]
  port :dcc_cache_diag_wr_b => [:lmc, :dcc_cache_diag_wr_b]
  port :dcc_asi_rtn_vld => [:lmc, :dcc_asi_rtn_vld]
  port :dcc_asi_rtn_excp => [:lmc, :dcc_asi_rtn_excp]
  port :dcc_asi_rtn_rd => [:lmc, :dcc_asi_rtn_rd]
  port :pic_casa_squash_req => [:lmc, :pic_casa_squash_req]
  port :pic_early_ld_b_sel_p3 => [:lmc, :pic_early_ld_b_sel_p3]
  port :pic_no_load_p3 => [:lmc, :pic_no_load_p3]
  port :pic_asi_busy => [:lmc, :pic_asi_busy]
  port :lmd_pcx_pref => [:lmc, :lmd_pcx_pref]
  port :lmd_asi_ld => [:lmc, :lmd_asi_ld]
  port :lmd_asi_indet => [:lmc, :lmd_asi_indet]
  port :lmd_sec_cmp_b => [:lmc, :lmd_sec_cmp_b]
  port :lmd_addrb2 => [:lmc, :lmd_addrb2]
  port :lmd_sz_b1 => [:lmc, :lmd_sz_b1]
  port :lmd_sz_b0 => [:lmc, :lmd_sz_b0]
  port :lmd_ldbl => [:lmc, :lmd_ldbl]
  port :lmd_rd_e => [:lmc, :lmd_rd_e]
  port :lmd_dc_err_e => [:lmc, :lmd_dc_err_e]
  port :lmc_lmd_fill_addr_b3_e => [:lmc, :lmd_fill_addr_b3_e]
  port :lmd_fill_sz_b0_e => [:lmc, :lmd_fill_sz_b0_e]
  port :lmc_tlb_pgnum_b39 => [:lmc, :tlb_pgnum_b39]
  port :tlb_cam_mhit => [:lmc, :tlb_cam_mhit]
  port :tlu_flush_lsu_b => [:lmc, :tlu_flush_lsu_b]
  port :tlu_cerer_sbdlc => [:lmc, :tlu_cerer_sbdlc]
  port :tlu_cerer_sbdlu => [:lmc, :tlu_cerer_sbdlu]
  port :tlu_cerer_dcl2c => [:lmc, :tlu_cerer_dcl2c]
  port :tlu_cerer_dcl2u => [:lmc, :tlu_cerer_dcl2u]
  port :tlu_cerer_dcl2nd => [:lmc, :tlu_cerer_dcl2nd]
  port :tlu_cerer_l2c_socc => [:lmc, :tlu_cerer_l2c_socc]
  port :tlu_cerer_l2u_socu => [:lmc, :tlu_cerer_l2u_socu]
  port :dec_flush_lm => [:lmc, :dec_flush_lm]
  port :dec_flush_lb => [:lmc, :dec_flush_lb]
  port :dec_ld_inst_d => [:lmc, :dec_ld_inst_d]
  port :cic_l2fill_vld_e => [:lmc, :cic_l2fill_vld_e]
  port :cic_cpq_ld_rdy => [:lmc, :cic_cpq_ld_rdy]
  port :cic_cpq_ld_rdy_ => [:lmc, :cic_cpq_ld_rdy_]
  port :cic_div_stall_d => [:lmc, :cic_div_stall_d]
  port :cic_oddrd_e => [:lmc, :cic_oddrd_e]
  port :cic_xinval_e => [:lmc, :cic_xinval_e]
  port :cic_xinval => [:lmc, :cic_xinval]
  port :cic_set_inval => [:lmc, :cic_set_inval]
  port :cic_rtn_cmplt => [:lmc, :cic_rtn_cmplt]
  port :cic_cpq_stall => [:lmc, :cic_cpq_stall]
  port :cic_ext_interrupt => [:lmc, :cic_ext_interrupt]
  port :cid_tid_unbuf => [:lmc, :cid_tid]
  port :cid_err => [:lmc, :cid_err]
  port :cid_dcsoc_err_e => [:lmc, :cid_dcsoc_err_e]
  port :cid_l2miss => [:lmc, :cid_l2miss]
  port :stb_cam_hit_rep0 => [:lmc, :stb_cam_hit]
  port :stb_cam_mhit => [:lmc, :stb_cam_mhit]
  port :stb_ld_part_raw => [:lmc, :stb_ld_part_raw]
  port :stb_cecc_err => [:lmc, :stb_cecc_err]
  port :stb_uecc_err => [:lmc, :stb_uecc_err]
  port :lmc_sbd_st_data_b_62 => [:lmc, :sbd_st_data_b_62]
  port :sbs_all_commited => [:lmc, :sbs_all_commited]
  port :sbc_st_atom_p3 => [:lmc, :sbc_st_atom_p3]
  port :sbc_rawp_rst => [:lmc, :sbc_rawp_rst]
  port :sbc_st_sel_tid_p4 => [:lmc, :sbc_st_sel_tid_p4]
  port :sbc_force_inv => [:lmc, :sbc_force_inv]
  port :sbc_pic_kill_store_p4_ => [:lmc, :sbc_kill_store_p4_]
  port :lsu_lsu_pmen => [:lmc, :lsu_lsu_pmen]
  port [:lmc, :lmc_lmq_enable_b] => :lmc_lmc_lmq_enable_b
  port [:lmc, :lmc_pcx_sel_p4] => :lmc_lmc_pcx_sel_p4
  port [:lmc, :lmc_pcx_rq_vld] => :lmc_pcx_rq_vld
  port [:lmc, :lmc_asi_rq_vld] => :lmc_asi_rq_vld
  port [:lmc, :lmc_ld_rq_p3] => :lmc_ld_rq_p3
  port [:lmc, :lmc_ld_vld_p4] => :lmc_ld_vld_p4
  port [:lmc, :lmc_ld_no_req_p4] => :lmc_ld_no_req_p4
  port [:lmc, :lmc_ld_inv_p4] => :lmc_ld_inv_p4
  port [:lmc, :lmc_ld_tid] => :lmc_lmc_ld_tid
  port [:lmc, :lmc_byp_sel_e] => :lmc_lmc_byp_sel_e
  port [:lmc, :lmc_cpq_tid_m] => :lmc_lmc_cpq_tid_m
  port [:lmc, :lmc_lmq_bypass_en] => :lmc_lmc_lmq_bypass_en
  port [:lmc, :lmc_asi_bypass_m] => :lmc_asi_bypass_m
  port [:lmc, :lmc_bld_addr54] => :lmc_lmc_bld_addr54
  port [:lmc, :lmc_bld_req] => :lmc_bld_req
  port [:lmc, :lmc_bld_req_] => :lmc_bld_req_
  port [:lmc, :lmc_bld_annul] => :lmc_bld_annul
  port [:lmc, :lmc_bld_miss_e] => :lmc_bld_miss_e
  port [:lmc, :lmc_bld_last_e] => :lmc_bld_last_e
  port [:lmc, :lmc_rd_update] => :lmc_lmc_rd_update
  port [:lmc, :lmc_pref_issued] => :lmc_lmc_pref_issued
  port [:lmc, :lmc_ldd_vld] => :lmc_lmc_ldd_vld
  port [:lmc, :lmc_ld_unfilled] => :lmc_lmc_ld_unfilled
  port [:lmc, :lmc_lmd_ncache_b] => :lmc_lmd_ncache_b
  port [:lmc, :lmc_ld_sz] => :lmc_lmc_ld_sz
  port [:lmc, :lmc_ld_inst_w] => :lmc_ld_inst_w
  port [:lmc, :lmc_full_raw_w] => :lmc_full_raw_w
  port [:lmc, :lmc_ld_stall] => :lmc_ld_stall
  port [:lmc, :lmc_l2_err_noup] => :lmc_l2_err_noup
  port [:lmc, :lmc_l2_uerr] => :lmc_l2_uerr
  port [:lmc, :lmc_byp_data_hi] => :lmc_byp_data_hi
  port [:lmc, :lmc_byp_data_enable] => :lmc_byp_data_enable
  port [:lmc, :lmc_thrd_byp_sel_e] => :lmc_lmc_thrd_byp_sel_e
  port [:lmc, :lmc_thrd_byp_sel_m] => :lmc_lmc_thrd_byp_sel_m
  port [:lmc, :lmc_byp_tid_m] => :lmc_lmc_byp_tid_m
  port [:lmc, :lmc_byp_vld_m] => :lmc_byp_vld_m
  port [:lmc, :lmc_lmq0_byp_sel] => :lmc_lmc_lmq0_byp_sel
  port [:lmc, :lmc_lmq1_byp_sel] => :lmc_lmc_lmq1_byp_sel
  port [:lmc, :lmc_lmq2_byp_sel] => :lmc_lmc_lmq2_byp_sel
  port [:lmc, :lmc_lmq3_byp_sel] => :lmc_lmc_lmq3_byp_sel
  port [:lmc, :lmc_lmq4_byp_sel] => :lmc_lmc_lmq4_byp_sel
  port [:lmc, :lmc_lmq5_byp_sel] => :lmc_lmc_lmq5_byp_sel
  port [:lmc, :lmc_lmq6_byp_sel] => :lmc_lmc_lmq6_byp_sel
  port [:lmc, :lmc_lmq7_byp_sel] => :lmc_lmc_lmq7_byp_sel
  port [:lmc, :lmc_asi_indet_retire] => :lmc_asi_indet_retire
  port [:lmc, :lsu_ifu_no_miss] => :lmc_lsu_ifu_no_miss
  port [:lmc, :lsu_dcmh_err_g] => :lsu_dcmh_err_g
  port [:lmc, :lsu_dcvp_err_g] => :lsu_dcvp_err_g
  port [:lmc, :lsu_dctp_err_g] => :lsu_dctp_err_g
  port [:lmc, :lsu_dcdp_err_g] => :lsu_dcdp_err_g
  port [:lmc, :lsu_dcerr_tid_g] => :lmc_lsu_dcerr_tid_g
  port [:lmc, :lsu_dcl2c_err_g] => :lsu_dcl2c_err_g
  port [:lmc, :lsu_dcl2u_err_g] => :lsu_dcl2u_err_g
  port [:lmc, :lsu_dcl2nd_err_g] => :lsu_dcl2nd_err_g
  port [:lmc, :lsu_sbdlc_err_g] => :lsu_sbdlc_err_g
  port [:lmc, :lsu_sbdlu_err_g] => :lsu_sbdlu_err_g
  port [:lmc, :lsu_stberr_tid_g] => :lmc_lsu_stberr_tid_g
  port :lbist_run => [:lmc, :lbist_run]
  port :mbi_run => [:lmc, :mbi_run]
  port [:lmc, :lmc_mbi_run] => :lmc_mbi_run
  port [:lmc, :lmc_bist_or_diag_e] => :lmc_bist_or_diag_e

  instance :pic, LsuPicCtl
  port :l2clk => [:pic, :l2clk]
  port :pic_scanin => [:pic, :scan_in]
  port :tcu_pce_ov => [:pic, :tcu_pce_ov]
  port :tcu_scan_en => [:pic, :tcu_scan_en]
  port :spc_aclk => [:pic, :spc_aclk]
  port :spc_bclk => [:pic, :spc_bclk]
  port [:pic, :scan_out] => :pic_scanout
  port :lmc_pcx_rq_vld => [:pic, :lmc_pcx_rq_vld]
  port :lmc_asi_rq_vld => [:pic, :lmc_asi_rq_vld]
  port :lmc_ld_rq_p3 => [:pic, :lmc_ld_rq_p3]
  port :lmc_ld_no_req_p4 => [:pic, :lmc_ld_no_req_p4]
  port :tlb_cache_hit_b => [:pic, :tlb_cache_hit_b]
  port :dcc_early_ld_b => [:pic, :dcc_early_ld_b]
  port :sbc_asi_rq_p3 => [:pic, :sbc_asi_rq_p3]
  port :sbc_pcx_rq_p3 => [:pic, :sbc_pcx_rq_p3]
  port :sbc_st_atomic_p2 => [:pic, :sbc_st_atomic_p2]
  port :sbc_st_rq_p2 => [:pic, :sbc_st_rq_p2]
  port :sbc_pic_kill_store_p4_ => [:pic, :sbc_pic_kill_store_p4_]
  port :sbc_indet_block_p3 => [:pic, :sbc_indet_block_p3]
  port :sbs_stb_full => [:pic, :sbs_stb_full]
  port :asc_pid_ack => [:pic, :asc_pid_ack]
  port :dcc_asi_rtn_vld => [:pic, :dcc_asi_rtn_vld]
  port :lsu_ring_ctl => [:pic, :lsu_ring_ctl]
  port :lsu_misc_pmen => [:pic, :lsu_misc_pmen]
  port [:pic, :pic_ld_pcx_sel_p4] => :pic_ld_pcx_sel_p4
  port [:pic, :pic_st_pcx_sel_p3] => :pic_st_pcx_sel_p3
  port [:pic, :pic_st_pcx_sel_p4] => :pic_st_pcx_sel_p4
  port [:pic, :pic_st_asi_sel_p3] => :pic_st_asi_sel_p3
  port [:pic, :pic_st_asi_p4] => :pic_st_asi_p4
  port [:pic, :pic_ld_asi_p4] => :pic_ld_asi_p4
  port [:pic, :pic_st_sel_p3] => :pic_st_sel_p3
  port [:pic, :pic_asi_sel_p4] => :pic_asi_sel_p4
  port [:pic, :pic_asi_req] => :pic_asi_req
  port [:pic, :pic_casa_squash_req] => :pic_casa_squash_req
  port [:pic, :pic_early_ld_b_sel_p3] => :pic_early_ld_b_sel_p3
  port [:pic, :pic_no_load_p3] => :pic_no_load_p3
  port [:pic, :pic_asi_busy] => :pic_asi_busy
  port :l15_lsu_grant => [:pic, :l15_lsu_grant]
  port [:pic, :lsu_l15_valid] => :lsu_l15_valid
  port [:pic, :lsu_l15_lock] => :lsu_l15_lock
  port [:pic, :lsu_asi_clken] => :lsu_asi_clken

  instance :cpq, N2ComDp32x152Cust
  port :cic_cpq_wptr => [:cpq, :wr_adr]
  port :cic_cpq_wr_en => [:cpq, :wr_en]
  port :cic_cpq_rptr => [:cpq, :rd_adr]
  port :cic_cpq_rd_en => [:cpq, :rd_en]
  port :cpq_din => [:cpq, :din]
  port [:cpq, :dout] => :cpq_dout_2
  port :l2clk => [:cpq, :rdclk]
  port :l2clk => [:cpq, :wrclk]
  port :cpq_scanin => [:cpq, :scan_in]
  port :tcu_pce_ov => [:cpq, :tcu_pce_ov]
  port :tcu_aclk => [:cpq, :tcu_aclk]
  port :tcu_bclk => [:cpq, :tcu_bclk]
  port :tcu_array_wr_inhibit => [:cpq, :tcu_array_wr_inhibit]
  port :tcu_se_scancollar_in => [:cpq, :tcu_se_scancollar_in]
  port :bist_clk_mux_sel => [:cpq, :bist_clk_mux_sel]
  port :rd_pce => [:cpq, :rd_pce]
  port :wr_pce => [:cpq, :wr_pce]
  port [:cpq, :scan_out] => :cpq_scanout

  instance :cid, LsuCidDp
  port :cpq_rdata => [:cid, :cpq_rdata]
  port :cpx_spc_data_cx => [:cid, :cpx_spc_data_cx]
  port :cic_byp_sel => [:cid, :cic_byp_sel]
  port :cic_d1_sel => [:cid, :cic_d1_sel]
  port :cic_cpq_sel => [:cid, :cic_cpq_sel]
  port :cic_fifo_sel => [:cid, :cic_fifo_sel]
  port :cic_fifo_clken => [:cid, :cic_fifo_clken]
  port [:cid, :cid_fill_data_e] => :cid_cid_fill_data_e
  port [:cid, :cid_l2miss] => :cid_l2miss
  port [:cid, :cid_pkt_type] => :cid_cid_pkt_type
  port [:cid, :cid_tid] => :cid_cid_tid
  port [:cid, :cid_tid_unbuf] => :cid_cid_tid_unbuf
  port [:cid, :cid_cpuid] => :cid_cid_cpuid
  port [:cid, :cid_st_data_sel] => :cid_st_data_sel
  port [:cid, :cid_xinval] => :cid_xinval
  port [:cid, :cid_pref] => :cid_pref
  port [:cid, :cid_err] => :cid_cid_err
  port [:cid, :cid_xway] => :cid_cid_xway
  port [:cid, :cid_st_addr] => :cid_cid_st_addr
  port [:cid, :cid_st_vector] => :cid_cid_st_vector
  port [:cid, :cid_st_bmask] => :cid_cid_st_bmask
  port [:cid, :cid_st_way] => :cid_cid_st_way
  port [:cid, :cid_inv_vec] => :cid_cid_inv_vec
  port [:cid, :cid_inv_index] => :cid_cid_inv_index
  port [:cid, :cid_ncache] => :cid_ncache
  port [:cid, :cid_atomic] => :cid_atomic
  port [:cid, :cid_atomic_unbuf] => :cid_atomic_unbuf
  port [:cid, :cid_rmo_ack] => :cid_rmo_ack
  port [:cid, :cid_set_inval] => :cid_set_inval
  port [:cid, :cid_set_icinval] => :cid_set_icinval
  port [:cid, :cid_cpq_wdata] => :cid_cid_cpq_wdata
  port [:cid, :cid_dcsoc_err_e] => :cid_dcsoc_err_e
  port [:cid, :cid_d1_rtntyp] => :cid_cid_d1_rtntyp
  port [:cid, :cid_d1_tid] => :cid_cid_d1_tid
  port [:cid, :cid_d1_cpuid] => :cid_cid_d1_cpuid
  port [:cid, :cid_d1_wv] => :cid_d1_wv
  port [:cid, :cid_d1_rmo] => :cid_d1_rmo
  port [:cid, :cid_d1_pref] => :cid_d1_pref
  port [:cid, :cid_d1_inval] => :cid_cid_d1_inval
  port [:cid, :cid_cpq_cmp_1] => :cid_cpq_cmp_1
  port [:cid, :cid_cpq_cmp_2] => :cid_cpq_cmp_2
  port [:cid, :cid_cpq_cmp_3] => :cid_cpq_cmp_3
  port [:cid, :lsu_cpx_data] => :cid_lsu_cpx_data
  port [:cid, :lsu_cpx_cpkt] => :cid_lsu_cpx_cpkt
  port [:cid, :lsu_cpx_valid] => :lsu_cpx_valid
  port :l2clk => [:cid, :l2clk]
  port :cid_scanin => [:cid, :scan_in]
  port :tcu_pce_ov => [:cid, :tcu_pce_ov]
  port :tcu_scan_en => [:cid, :tcu_scan_en]
  port :tcu_se_scancollar_out => [:cid, :tcu_se_scancollar_out]
  port :spc_aclk => [:cid, :spc_aclk]
  port :spc_bclk => [:cid, :spc_bclk]
  port [:cid, :scan_out] => :cid_scanout
  port :const_cpuid => [:cid, :const_cpuid]
  port :cic_mbi_run => [:cid, :mbi_run]
  port :mbi_wdata => [:cid, :mbi_wdata]
  port :bist_wdata_1 => [:cid, :bist_wdata_1]
  port :bist_cmpsel_2 => [:cid, :bist_cmpsel_2]

  instance :red, LsuRedCtl
  port :efu_spc_fuse_data => [:red, :efu_spc_fuse_data]
  port :efu_spc_fuse_dxfer_en => [:red, :efu_spc_fuse_dxfer_en]
  port :efu_spc_fuse_dclr => [:red, :efu_spc_fuse_dclr]
  port :slow_cmp_sync_en => [:red, :io_cmp_sync_en]
  port :cmp_slow_sync_en => [:red, :cmp_io_sync_en]
  port [:red, :spc_efu_fuse_ddata] => :spc_efu_fuse_ddata
  port [:red, :spc_efu_fuse_dxfer_en] => :spc_efu_fuse_dxfer_en
  port [:red, :hdr_sram_rvalue] => :red_hdr_sram_rvalue
  port [:red, :hdr_sram_rid] => :red_hdr_sram_rid
  port [:red, :hdr_sram_wr_en] => :hdr_sram_wr_en
  port [:red, :hdr_sram_red_clr] => :hdr_sram_red_clr
  port :red_sram_hdr_read_data => [:red, :sram_hdr_read_data]
  port :l2clk => [:red, :l2clk]
  port :tcu_pce_ov => [:red, :tcu_pce_ov]
  port :spc_aclk => [:red, :spc_aclk]
  port :spc_bclk => [:red, :spc_bclk]
  port :tcu_scan_en => [:red, :tcu_scan_en]
  port :red_scanin => [:red, :scan_in]
  port [:red, :scan_out] => :red_scanout

  instance :cic, LsuCicCtl
  port :l2clk => [:cic, :l2clk]
  port :cic_scanin => [:cic, :scan_in]
  port :tcu_pce_ov => [:cic, :tcu_pce_ov]
  port :tcu_scan_en => [:cic, :tcu_scan_en]
  port :spc_aclk => [:cic, :spc_aclk]
  port :spc_bclk => [:cic, :spc_bclk]
  port [:cic, :scan_out] => :cic_scanout
  port :const_cpuid => [:cic, :const_cpuid]
  port :cic_cpx_pkt_vld => [:cic, :cpx_pkt_vld]
  port :cid_d1_rtntyp => [:cic, :cid_d1_rtntyp]
  port :cid_d1_wv => [:cic, :cid_d1_wv]
  port :cid_d1_tid => [:cic, :cid_d1_tid]
  port :cid_d1_rmo => [:cic, :cid_d1_rmo]
  port :cid_d1_pref => [:cic, :cid_d1_pref]
  port :cid_d1_cpuid => [:cic, :cid_d1_cpuid]
  port :cid_d1_inval => [:cic, :cid_d1_inval]
  port :cid_tid_unbuf => [:cic, :cid_tid]
  port :cid_cpuid => [:cic, :cid_cpuid]
  port :cid_pkt_type => [:cic, :cid_pkt_type]
  port :cid_xinval => [:cic, :cid_xinval]
  port :cid_pref => [:cic, :cid_pref]
  port :cid_inv_vec => [:cic, :cid_inv_vec]
  port :cid_atomic_unbuf => [:cic, :cid_atomic]
  port :cid_rmo_ack => [:cic, :cid_rmo_ack]
  port :cid_set_inval => [:cic, :cid_set_inval]
  port :cid_set_icinval => [:cic, :cid_set_icinval]
  port :cic_cid_st_addr => [:cic, :cid_st_addr]
  port :cid_st_vector => [:cic, :cid_st_vector]
  port :cid_cpq_cmp_1 => [:cic, :cid_cpq_cmp_1]
  port :cid_cpq_cmp_2 => [:cic, :cid_cpq_cmp_2]
  port :cid_cpq_cmp_3 => [:cic, :cid_cpq_cmp_3]
  port :dcc_cache_diag_wr_b => [:cic, :dcc_cache_diag_wr_b]
  port :dec_ld_inst_d => [:cic, :dec_ld_inst_d]
  port :fgu_fdiv_stall => [:cic, :fgu_fdiv_stall]
  port :lmc_ldd_vld => [:cic, :lmc_ldd_vld]
  port :sbc_bst_sel => [:cic, :sbc_bst_sel]
  port :mbi_run => [:cic, :mbi_run]
  port :mbi_cpq_read_en => [:cic, :mbi_cpq_read_en]
  port :mbi_cpq_write_en => [:cic, :mbi_cpq_write_en]
  port :cic_mbi_addr => [:cic, :mbi_addr]
  port :lbist_run => [:cic, :lbist_run]
  port [:cic, :cic_cpq_wptr] => :cic_cic_cpq_wptr
  port [:cic, :cic_cpq_rptr] => :cic_cic_cpq_rptr
  port [:cic, :cic_cpq_rd_en] => :cic_cpq_rd_en
  port [:cic, :cic_cpq_wr_en] => :cic_cpq_wr_en
  port [:cic, :cic_d1_sel] => :cic_d1_sel
  port [:cic, :cic_cpq_sel] => :cic_cpq_sel
  port [:cic, :cic_fifo_sel] => :cic_fifo_sel
  port [:cic, :cic_byp_sel] => :cic_byp_sel
  port [:cic, :cic_fifo_clken] => :cic_fifo_clken
  port [:cic, :cic_l2fill_vld_e] => :cic_l2fill_vld_e
  port [:cic, :cic_cpq_ld_rdy] => :cic_cpq_ld_rdy
  port [:cic, :cic_cpq_ld_rdy_] => :cic_cpq_ld_rdy_
  port [:cic, :cic_cpq_ld_sel] => :cic_cpq_ld_sel
  port [:cic, :cic_div_stall_d] => :cic_div_stall_d
  port [:cic, :cic_st_update_e] => :cic_st_update_e
  port [:cic, :cic_rtn_cmplt] => :cic_rtn_cmplt
  port [:cic, :cic_invalidate_e] => :cic_invalidate_e
  port [:cic, :cic_xinval_e] => :cic_xinval_e
  port [:cic, :cic_set_inval] => :cic_set_inval
  port [:cic, :cic_xinval] => :cic_cic_xinval
  port [:cic, :cic_oddrd_e] => :cic_oddrd_e
  port [:cic, :cic_st_dequeue] => :cic_cic_st_dequeue
  port [:cic, :cic_rmo_dequeue] => :cic_cic_rmo_dequeue
  port [:cic, :cic_st_ack] => :cic_cic_st_ack
  port [:cic, :cic_inv_wen_e] => :cic_cic_inv_wen_e
  port [:cic, :cic_cpq_stall] => :cic_cpq_stall
  port [:cic, :cic_diag_data_sel_e] => :cic_diag_data_sel_e
  port [:cic, :cic_ext_interrupt] => :cic_ext_interrupt
  port [:cic, :lsu_dcsoc_err_g] => :lsu_dcsoc_err_g
  port [:cic, :lsu_ext_interrupt] => :lsu_ext_interrupt
  port [:cic, :cic_mbi_run] => :cic_mbi_run
  port [:cic, :lsu_mbi_cpq_fail] => :lsu_mbi_cpq_fail

  instance :asc, LsuAscCtl
  port :l2clk => [:asc, :l2clk]
  port :asc_scanin => [:asc, :scan_in]
  port :tcu_pce_ov => [:asc, :tcu_pce_ov]
  port :tcu_scan_en => [:asc, :tcu_scan_en]
  port :spc_aclk => [:asc, :spc_aclk]
  port :spc_bclk => [:asc, :spc_bclk]
  port [:asc, :scan_out] => :asc_scanout
  port :asd_p2a_vld => [:asc, :asd_p2a_vld]
  port :asd_p2a_fast => [:asc, :asd_p2a_fast]
  port :asd_ring_ctl => [:asc, :asd_ring_ctl]
  port :asd_ring_asi => [:asc, :asd_ring_asi]
  port :asd_ring_addr => [:asc, :asd_ring_addr]
  port :lsu_asi_clken => [:asc, :lsu_asi_clken]
  port :sbc_pid_kill_store_p4_ => [:asc, :sbc_pid_kill_store_p4_]
  port :pic_st_asi_p4 => [:asc, :pic_st_asi_p4]
  port [:asc, :asc_ring_ctl] => :asc_ring_ctl
  port [:asc, :asc_ring_data] => :asc_ring_data
  port [:asc, :asc_ring_local] => :asc_ring_local
  port [:asc, :asc_ring_fast] => :asc_ring_fast
  port [:asc, :asc_wr_p0ctxt] => :asc_asc_wr_p0ctxt
  port [:asc, :asc_wr_p1ctxt] => :asc_asc_wr_p1ctxt
  port [:asc, :asc_wr_s0ctxt] => :asc_asc_wr_s0ctxt
  port [:asc, :asc_wr_s1ctxt] => :asc_asc_wr_s1ctxt
  port [:asc, :asc_wr_pid] => :asc_asc_wr_pid
  port [:asc, :asc_wrasi] => :asc_asc_wrasi
  port [:asc, :asc_pid_ack] => :asc_pid_ack
  port [:asc, :lsu_ring_ctl] => :lsu_ring_ctl
  port [:asc, :lsu_ifu_tid_w] => :asc_lsu_ifu_tid_w
  port [:asc, :lsu_ifu_wr_p0ctxt] => :lsu_ifu_wr_p0ctxt
  port [:asc, :lsu_ifu_wr_p1ctxt] => :lsu_ifu_wr_p1ctxt
  port [:asc, :lsu_ifu_wr_pid] => :lsu_ifu_wr_pid

  instance :asd, LsuAsdDp
  port :l2clk => [:asd, :l2clk]
  port :asd_scanin => [:asd, :scan_in]
  port :tcu_pce_ov => [:asd, :tcu_pce_ov]
  port :tcu_scan_en => [:asd, :tcu_scan_en]
  port :spc_aclk => [:asd, :spc_aclk]
  port :spc_bclk => [:asd, :spc_bclk]
  port [:asd, :scan_out] => :asd_scanout
  port :pid_asi_pkt => [:asd, :pid_asi_pkt]
  port :asc_ring_ctl => [:asd, :asc_ring_ctl]
  port :asc_ring_data => [:asd, :asc_ring_data]
  port :asc_ring_local => [:asd, :asc_ring_local]
  port :asc_ring_fast => [:asd, :asc_ring_fast]
  port :lsu_asi_clken => [:asd, :lsu_asi_clken]
  port :lsu_ring_ctl => [:asd, :lsu_ring_ctl]
  port [:asd, :asd_p2a_vld] => :asd_p2a_vld
  port [:asd, :asd_p2a_fast] => :asd_p2a_fast
  port [:asd, :lsu_rngf_cdbus] => :asd_lsu_rngf_cdbus
  port [:asd, :lsu_rngl_cdbus] => :asd_lsu_rngl_cdbus
  port [:asd, :lsu_ifu_ctxt_data] => :asd_lsu_ifu_ctxt_data
  port [:asd, :asd_ring_ctl] => :asd_asd_ring_ctl
  port [:asd, :asd_ring_asi] => :asd_asd_ring_asi
  port [:asd, :asd_ring_addr] => :asd_asd_ring_addr

  instance :pid, LsuPidDp
  port :l2clk => [:pid, :l2clk]
  port :pid_scanin => [:pid, :scan_in]
  port :tcu_pce_ov => [:pid, :tcu_pce_ov]
  port :tcu_scan_en => [:pid, :tcu_scan_en]
  port :spc_aclk => [:pid, :spc_aclk]
  port :spc_bclk => [:pid, :spc_bclk]
  port [:pid, :scan_out] => :pid_scanout
  port :const_cpuid => [:pid, :const_cpuid]
  port :lmd_bypass_data_m => [:pid, :lmd_bypass_data_m]
  port :lmc_ld_tid => [:pid, :lmc_ld_tid]
  port :lmc_ld_sz => [:pid, :lmc_ld_sz]
  port :lmd_pcx_rqtyp => [:pid, :lmd_pcx_rqtyp]
  port :lmd_pcx_nc => [:pid, :lmd_pcx_nc]
  port :lmd_pcx_pref => [:pid, :lmd_pcx_pref]
  port :lmd_pcx_rway => [:pid, :lmd_pcx_rway]
  port :lmd_pcx_addr => [:pid, :lmd_pcx_addr]
  port :lmd_asi_rngf => [:pid, :lmd_asi_rngf]
  port :lmd_asi_type => [:pid, :lmd_asi_type]
  port :lmd_asi_asi => [:pid, :lmd_asi_asi]
  port :lmc_ld_vld_p4 => [:pid, :lmc_ld_vld_p4]
  port :lmc_ld_inv_p4 => [:pid, :lmc_ld_inv_p4]
  port :sbc_st_sel_tid_p4 => [:pid, :sbc_st_sel_tid_p4]
  port :sbc_st_pcx_nc => [:pid, :sbc_st_pcx_nc]
  port :sbc_st_asi_fs => [:pid, :sbc_st_asi_fs]
  port :sbc_pcx_bmask => [:pid, :sbc_pcx_bmask]
  port :sbc_pcx_addr => [:pid, :sbc_pcx_addr]
  port :sbc_pcx_rmo_st => [:pid, :sbc_pcx_rmo_st]
  port :sbc_pcx_blk_st => [:pid, :sbc_pcx_blk_st]
  port :sbc_pid_kill_store_p4_ => [:pid, :sbc_pid_kill_store_p4_]
  port :sbc_force_inv => [:pid, :sbc_force_inv]
  port :sbc_st_type_p4 => [:pid, :sbc_st_type_p4]
  port :stb_cam_data_rep0 => [:pid, :stb_cam_data]
  port :stb_ram_data_corr => [:pid, :stb_ram_data]
  port :pic_ld_pcx_sel_p4 => [:pid, :pic_ld_pcx_sel_p4]
  port :pic_st_pcx_sel_p4 => [:pid, :pic_st_pcx_sel_p4]
  port :pic_st_asi_p4 => [:pid, :pic_st_asi_p4]
  port :pic_ld_asi_p4 => [:pid, :pic_ld_asi_p4]
  port :pic_asi_sel_p4 => [:pid, :pic_asi_sel_p4]
  port :pic_asi_req => [:pid, :pic_asi_req]
  port [:pid, :spc_pcx_data_pa] => :pid_spc_pcx_data_pa
  port [:pid, :pid_asi_pkt] => :pid_pid_asi_pkt

  instance :sbs0, LsuSbsCtl
  port :l2clk => [:sbs0, :l2clk]
  port :sbs0_scanin => [:sbs0, :scan_in]
  port :tcu_pce_ov => [:sbs0, :tcu_pce_ov]
  port :tcu_scan_en => [:sbs0, :tcu_scan_en]
  port :spc_aclk => [:sbs0, :spc_aclk]
  port :spc_bclk => [:sbs0, :spc_bclk]
  port [:sbs0, :scan_out] => :sbs0_scanout
  port :sbs0_sbc_cam_wvld_m => [:sbs0, :sbc_cam_wvld_m]
  port :sbs0_sbc_st_sel_p3 => [:sbs0, :sbc_st_sel_p3]
  port :sbs0_sbc_bst_sel => [:sbs0, :sbc_bst_sel]
  port :sbc_rmo_st_b => [:sbs0, :sbc_rmo_st_b]
  port :sbs0_sbc_st_addr_new => [:sbs0, :sbc_st_addr_new]
  port :sbs0_sbc_bst_b => [:sbs0, :sbc_bst_b]
  port :sbc_bst_in_prog_b => [:sbs0, :sbc_bst_in_prog_b]
  port :sbc_fgu_ecc_b => [:sbs0, :sbc_fgu_ecc_b]
  port :sbc_bst_rd_err => [:sbs0, :sbc_bst_rd_err]
  port :sbc_sbs_kill_store_p4_ => [:sbs0, :sbc_sbs_kill_store_p4_]
  port :sbc_tte_vld_b => [:sbs0, :sbc_tte_vld_b]
  port :sbc_blk_inst_b => [:sbs0, :sbc_blk_inst_b]
  port :dec_flush_lm => [:sbs0, :dec_flush_lm]
  port :dec_flush_lb => [:sbs0, :dec_flush_lb]
  port :tlu_flush_lsu_b => [:sbs0, :tlu_flush_lsu_b]
  port :spd_st_line_match => [:sbs0, :spd_st_line_match]
  port :dcc_asi_store_b => [:sbs0, :dcc_asi_store_b]
  port :dcc_asi_iomap_b => [:sbs0, :dcc_asi_iomap_b]
  port :dcc_asi_rngf_b => [:sbs0, :dcc_asi_rngf_b]
  port :dcc_asi_indet_b => [:sbs0, :dcc_asi_indet_b]
  port :sbs0_dcc_sync_inst_w => [:sbs0, :dcc_sync_inst_w]
  port :dcc_casa_inst_b => [:sbs0, :dcc_casa_inst_b]
  port :dcc_pst_asi_b => [:sbs0, :dcc_pst_asi_b]
  port :dcc_st_rq_type_w => [:sbs0, :dcc_st_rq_type_w]
  port :dcc_exception_flush_b => [:sbs0, :dcc_exception_flush_b]
  port :tlb_tte_ie_b_rep00 => [:sbs0, :tlb_tte_ie_b]
  port :sbs0_cic_st_ack => [:sbs0, :cic_st_ack]
  port :sbs0_cic_st_dequeue => [:sbs0, :cic_st_dequeue]
  port :sbs0_cic_rmo_dequeue => [:sbs0, :cic_rmo_dequeue]
  port :pic_st_sel_p3 => [:sbs0, :pic_st_sel_p3]
  port :sbs0_dcc_asi_rtn_vld => [:sbs0, :dcc_asi_rtn_vld]
  port :dcc_asi_rtn_excp => [:sbs0, :dcc_asi_rtn_excp]
  port :dcc_asi_rtn_rd => [:sbs0, :dcc_asi_rtn_rd]
  port :lsu_lsu_pmen_ => [:sbs0, :lsu_lsu_pmen_]
  port [:sbs0, :sbs_stb_wptr_m] => :sbs0_sbs_stb_wptr_m
  port [:sbs0, :sbs_stb_rptr] => :sbs0_sbs_stb_rptr
  port [:sbs0, :sbs_pcx_rq_vld] => :sbs0_sbs_pcx_rq_vld
  port [:sbs0, :sbs_atm_rq_vld] => :sbs0_sbs_atm_rq_vld
  port [:sbs0, :sbs_asi_rq_vld] => :sbs0_sbs_asi_rq_vld
  port [:sbs0, :sbs_state_vld] => :sbs0_sbs_state_vld
  port [:sbs0, :sbs_state_ced] => :sbs0_sbs_state_ced
  port [:sbs0, :sbs_state_asi_rngf] => :sbs0_sbs_state_asi_rngf
  port [:sbs0, :sbs_pcx_pst_ie_p4] => :sbs0_sbs_pcx_pst_ie_p4
  port [:sbs0, :sbs_all_commited] => :sbs0_sbs_all_commited
  port [:sbs0, :sbs_stb_empty] => :sbs0_sbs_stb_empty
  port [:sbs0, :sbs_stb_full] => :sbs0_sbs_stb_full
  port [:sbs0, :sbs_bst_req] => :sbs0_sbs_bst_req
  port [:sbs0, :sbs_sync] => :sbs0_sbs_sync
  port [:sbs0, :sbs_asi_indet_req] => :sbs0_sbs_asi_indet_req
  port [:sbs0, :sbs_asi_indet_retire] => :sbs0_sbs_asi_indet_retire
  port [:sbs0, :sbs_rmo_st_p4] => :sbs0_sbs_rmo_st_p4
  port [:sbs0, :sbs_blk_st_p4] => :sbs0_sbs_blk_st_p4
  port [:sbs0, :sbs_st_type] => :sbs0_sbs_st_type
  port [:sbs0, :lsu_stb_alloc] => :sbs0_lsu_stb_alloc
  port [:sbs0, :lsu_stb_dealloc] => :sbs0_lsu_stb_dealloc
  port [:sbs0, :lsu_block_store_kill] => :sbs0_lsu_block_store_kill
  port [:sbs0, :lsu_stb_empty] => :sbs0_lsu_stb_empty

  instance :sbs1, LsuSbsCtl
  port :l2clk => [:sbs1, :l2clk]
  port :sbs1_scanin => [:sbs1, :scan_in]
  port :tcu_pce_ov => [:sbs1, :tcu_pce_ov]
  port :tcu_scan_en => [:sbs1, :tcu_scan_en]
  port :spc_aclk => [:sbs1, :spc_aclk]
  port :spc_bclk => [:sbs1, :spc_bclk]
  port [:sbs1, :scan_out] => :sbs1_scanout
  port :sbs1_sbc_cam_wvld_m => [:sbs1, :sbc_cam_wvld_m]
  port :sbs1_sbc_st_sel_p3 => [:sbs1, :sbc_st_sel_p3]
  port :sbs1_sbc_bst_sel => [:sbs1, :sbc_bst_sel]
  port :sbc_rmo_st_b => [:sbs1, :sbc_rmo_st_b]
  port :sbs1_sbc_st_addr_new => [:sbs1, :sbc_st_addr_new]
  port :sbs1_sbc_bst_b => [:sbs1, :sbc_bst_b]
  port :sbc_bst_in_prog_b => [:sbs1, :sbc_bst_in_prog_b]
  port :sbc_fgu_ecc_b => [:sbs1, :sbc_fgu_ecc_b]
  port :sbc_bst_rd_err => [:sbs1, :sbc_bst_rd_err]
  port :sbc_sbs_kill_store_p4_ => [:sbs1, :sbc_sbs_kill_store_p4_]
  port :sbc_tte_vld_b => [:sbs1, :sbc_tte_vld_b]
  port :sbc_blk_inst_b => [:sbs1, :sbc_blk_inst_b]
  port :dec_flush_lm => [:sbs1, :dec_flush_lm]
  port :dec_flush_lb => [:sbs1, :dec_flush_lb]
  port :tlu_flush_lsu_b => [:sbs1, :tlu_flush_lsu_b]
  port :spd_st_line_match => [:sbs1, :spd_st_line_match]
  port :dcc_asi_store_b => [:sbs1, :dcc_asi_store_b]
  port :dcc_asi_iomap_b => [:sbs1, :dcc_asi_iomap_b]
  port :dcc_asi_rngf_b => [:sbs1, :dcc_asi_rngf_b]
  port :dcc_asi_indet_b => [:sbs1, :dcc_asi_indet_b]
  port :sbs1_dcc_sync_inst_w => [:sbs1, :dcc_sync_inst_w]
  port :dcc_casa_inst_b => [:sbs1, :dcc_casa_inst_b]
  port :dcc_pst_asi_b => [:sbs1, :dcc_pst_asi_b]
  port :dcc_st_rq_type_w => [:sbs1, :dcc_st_rq_type_w]
  port :dcc_exception_flush_b => [:sbs1, :dcc_exception_flush_b]
  port :tlb_tte_ie_b_rep00 => [:sbs1, :tlb_tte_ie_b]
  port :sbs1_cic_st_ack => [:sbs1, :cic_st_ack]
  port :sbs1_cic_st_dequeue => [:sbs1, :cic_st_dequeue]
  port :sbs1_cic_rmo_dequeue => [:sbs1, :cic_rmo_dequeue]
  port :pic_st_sel_p3 => [:sbs1, :pic_st_sel_p3]
  port :sbs1_dcc_asi_rtn_vld => [:sbs1, :dcc_asi_rtn_vld]
  port :dcc_asi_rtn_excp => [:sbs1, :dcc_asi_rtn_excp]
  port :dcc_asi_rtn_rd => [:sbs1, :dcc_asi_rtn_rd]
  port :lsu_lsu_pmen_ => [:sbs1, :lsu_lsu_pmen_]
  port [:sbs1, :sbs_stb_wptr_m] => :sbs1_sbs_stb_wptr_m
  port [:sbs1, :sbs_stb_rptr] => :sbs1_sbs_stb_rptr
  port [:sbs1, :sbs_pcx_rq_vld] => :sbs1_sbs_pcx_rq_vld
  port [:sbs1, :sbs_atm_rq_vld] => :sbs1_sbs_atm_rq_vld
  port [:sbs1, :sbs_asi_rq_vld] => :sbs1_sbs_asi_rq_vld
  port [:sbs1, :sbs_state_vld] => :sbs1_sbs_state_vld
  port [:sbs1, :sbs_state_ced] => :sbs1_sbs_state_ced
  port [:sbs1, :sbs_state_asi_rngf] => :sbs1_sbs_state_asi_rngf
  port [:sbs1, :sbs_pcx_pst_ie_p4] => :sbs1_sbs_pcx_pst_ie_p4
  port [:sbs1, :sbs_all_commited] => :sbs1_sbs_all_commited
  port [:sbs1, :sbs_stb_empty] => :sbs1_sbs_stb_empty
  port [:sbs1, :sbs_stb_full] => :sbs1_sbs_stb_full
  port [:sbs1, :sbs_bst_req] => :sbs1_sbs_bst_req
  port [:sbs1, :sbs_sync] => :sbs1_sbs_sync
  port [:sbs1, :sbs_asi_indet_req] => :sbs1_sbs_asi_indet_req
  port [:sbs1, :sbs_asi_indet_retire] => :sbs1_sbs_asi_indet_retire
  port [:sbs1, :sbs_rmo_st_p4] => :sbs1_sbs_rmo_st_p4
  port [:sbs1, :sbs_blk_st_p4] => :sbs1_sbs_blk_st_p4
  port [:sbs1, :sbs_st_type] => :sbs1_sbs_st_type
  port [:sbs1, :lsu_stb_alloc] => :sbs1_lsu_stb_alloc
  port [:sbs1, :lsu_stb_dealloc] => :sbs1_lsu_stb_dealloc
  port [:sbs1, :lsu_block_store_kill] => :sbs1_lsu_block_store_kill
  port [:sbs1, :lsu_stb_empty] => :sbs1_lsu_stb_empty

  instance :sbs2, LsuSbsCtl
  port :l2clk => [:sbs2, :l2clk]
  port :sbs2_scanin => [:sbs2, :scan_in]
  port :tcu_pce_ov => [:sbs2, :tcu_pce_ov]
  port :tcu_scan_en => [:sbs2, :tcu_scan_en]
  port :spc_aclk => [:sbs2, :spc_aclk]
  port :spc_bclk => [:sbs2, :spc_bclk]
  port [:sbs2, :scan_out] => :sbs2_scanout
  port :sbs2_sbc_cam_wvld_m => [:sbs2, :sbc_cam_wvld_m]
  port :sbs2_sbc_st_sel_p3 => [:sbs2, :sbc_st_sel_p3]
  port :sbs2_sbc_bst_sel => [:sbs2, :sbc_bst_sel]
  port :sbc_rmo_st_b => [:sbs2, :sbc_rmo_st_b]
  port :sbs2_sbc_st_addr_new => [:sbs2, :sbc_st_addr_new]
  port :sbs2_sbc_bst_b => [:sbs2, :sbc_bst_b]
  port :sbc_bst_in_prog_b => [:sbs2, :sbc_bst_in_prog_b]
  port :sbc_fgu_ecc_b => [:sbs2, :sbc_fgu_ecc_b]
  port :sbc_bst_rd_err => [:sbs2, :sbc_bst_rd_err]
  port :sbc_sbs_kill_store_p4_ => [:sbs2, :sbc_sbs_kill_store_p4_]
  port :sbc_tte_vld_b => [:sbs2, :sbc_tte_vld_b]
  port :sbc_blk_inst_b => [:sbs2, :sbc_blk_inst_b]
  port :dec_flush_lm => [:sbs2, :dec_flush_lm]
  port :dec_flush_lb => [:sbs2, :dec_flush_lb]
  port :tlu_flush_lsu_b => [:sbs2, :tlu_flush_lsu_b]
  port :spd_st_line_match => [:sbs2, :spd_st_line_match]
  port :dcc_asi_store_b => [:sbs2, :dcc_asi_store_b]
  port :dcc_asi_iomap_b => [:sbs2, :dcc_asi_iomap_b]
  port :dcc_asi_rngf_b => [:sbs2, :dcc_asi_rngf_b]
  port :dcc_asi_indet_b => [:sbs2, :dcc_asi_indet_b]
  port :sbs2_dcc_sync_inst_w => [:sbs2, :dcc_sync_inst_w]
  port :dcc_casa_inst_b => [:sbs2, :dcc_casa_inst_b]
  port :dcc_pst_asi_b => [:sbs2, :dcc_pst_asi_b]
  port :dcc_st_rq_type_w => [:sbs2, :dcc_st_rq_type_w]
  port :dcc_exception_flush_b => [:sbs2, :dcc_exception_flush_b]
  port :tlb_tte_ie_b_rep00 => [:sbs2, :tlb_tte_ie_b]
  port :sbs2_cic_st_ack => [:sbs2, :cic_st_ack]
  port :sbs2_cic_st_dequeue => [:sbs2, :cic_st_dequeue]
  port :sbs2_cic_rmo_dequeue => [:sbs2, :cic_rmo_dequeue]
  port :pic_st_sel_p3 => [:sbs2, :pic_st_sel_p3]
  port :sbs2_dcc_asi_rtn_vld => [:sbs2, :dcc_asi_rtn_vld]
  port :dcc_asi_rtn_excp => [:sbs2, :dcc_asi_rtn_excp]
  port :dcc_asi_rtn_rd => [:sbs2, :dcc_asi_rtn_rd]
  port :lsu_lsu_pmen_ => [:sbs2, :lsu_lsu_pmen_]
  port [:sbs2, :sbs_stb_wptr_m] => :sbs2_sbs_stb_wptr_m
  port [:sbs2, :sbs_stb_rptr] => :sbs2_sbs_stb_rptr
  port [:sbs2, :sbs_pcx_rq_vld] => :sbs2_sbs_pcx_rq_vld
  port [:sbs2, :sbs_atm_rq_vld] => :sbs2_sbs_atm_rq_vld
  port [:sbs2, :sbs_asi_rq_vld] => :sbs2_sbs_asi_rq_vld
  port [:sbs2, :sbs_state_vld] => :sbs2_sbs_state_vld
  port [:sbs2, :sbs_state_ced] => :sbs2_sbs_state_ced
  port [:sbs2, :sbs_state_asi_rngf] => :sbs2_sbs_state_asi_rngf
  port [:sbs2, :sbs_pcx_pst_ie_p4] => :sbs2_sbs_pcx_pst_ie_p4
  port [:sbs2, :sbs_all_commited] => :sbs2_sbs_all_commited
  port [:sbs2, :sbs_stb_empty] => :sbs2_sbs_stb_empty
  port [:sbs2, :sbs_stb_full] => :sbs2_sbs_stb_full
  port [:sbs2, :sbs_bst_req] => :sbs2_sbs_bst_req
  port [:sbs2, :sbs_sync] => :sbs2_sbs_sync
  port [:sbs2, :sbs_asi_indet_req] => :sbs2_sbs_asi_indet_req
  port [:sbs2, :sbs_asi_indet_retire] => :sbs2_sbs_asi_indet_retire
  port [:sbs2, :sbs_rmo_st_p4] => :sbs2_sbs_rmo_st_p4
  port [:sbs2, :sbs_blk_st_p4] => :sbs2_sbs_blk_st_p4
  port [:sbs2, :sbs_st_type] => :sbs2_sbs_st_type
  port [:sbs2, :lsu_stb_alloc] => :sbs2_lsu_stb_alloc
  port [:sbs2, :lsu_stb_dealloc] => :sbs2_lsu_stb_dealloc
  port [:sbs2, :lsu_block_store_kill] => :sbs2_lsu_block_store_kill
  port [:sbs2, :lsu_stb_empty] => :sbs2_lsu_stb_empty

  instance :sbs3, LsuSbsCtl
  port :l2clk => [:sbs3, :l2clk]
  port :sbs3_scanin => [:sbs3, :scan_in]
  port :tcu_pce_ov => [:sbs3, :tcu_pce_ov]
  port :tcu_scan_en => [:sbs3, :tcu_scan_en]
  port :spc_aclk => [:sbs3, :spc_aclk]
  port :spc_bclk => [:sbs3, :spc_bclk]
  port [:sbs3, :scan_out] => :sbs3_scanout
  port :sbs3_sbc_cam_wvld_m => [:sbs3, :sbc_cam_wvld_m]
  port :sbs3_sbc_st_sel_p3 => [:sbs3, :sbc_st_sel_p3]
  port :sbs3_sbc_bst_sel => [:sbs3, :sbc_bst_sel]
  port :sbc_rmo_st_b => [:sbs3, :sbc_rmo_st_b]
  port :sbs3_sbc_st_addr_new => [:sbs3, :sbc_st_addr_new]
  port :sbs3_sbc_bst_b => [:sbs3, :sbc_bst_b]
  port :sbc_bst_in_prog_b => [:sbs3, :sbc_bst_in_prog_b]
  port :sbc_fgu_ecc_b => [:sbs3, :sbc_fgu_ecc_b]
  port :sbc_bst_rd_err => [:sbs3, :sbc_bst_rd_err]
  port :sbc_sbs_kill_store_p4_ => [:sbs3, :sbc_sbs_kill_store_p4_]
  port :sbc_tte_vld_b => [:sbs3, :sbc_tte_vld_b]
  port :sbc_blk_inst_b => [:sbs3, :sbc_blk_inst_b]
  port :dec_flush_lm => [:sbs3, :dec_flush_lm]
  port :dec_flush_lb => [:sbs3, :dec_flush_lb]
  port :tlu_flush_lsu_b => [:sbs3, :tlu_flush_lsu_b]
  port :spd_st_line_match => [:sbs3, :spd_st_line_match]
  port :dcc_asi_store_b => [:sbs3, :dcc_asi_store_b]
  port :dcc_asi_iomap_b => [:sbs3, :dcc_asi_iomap_b]
  port :dcc_asi_rngf_b => [:sbs3, :dcc_asi_rngf_b]
  port :dcc_asi_indet_b => [:sbs3, :dcc_asi_indet_b]
  port :sbs3_dcc_sync_inst_w => [:sbs3, :dcc_sync_inst_w]
  port :dcc_casa_inst_b => [:sbs3, :dcc_casa_inst_b]
  port :dcc_pst_asi_b => [:sbs3, :dcc_pst_asi_b]
  port :dcc_st_rq_type_w => [:sbs3, :dcc_st_rq_type_w]
  port :dcc_exception_flush_b => [:sbs3, :dcc_exception_flush_b]
  port :tlb_tte_ie_b_rep00 => [:sbs3, :tlb_tte_ie_b]
  port :sbs3_cic_st_ack => [:sbs3, :cic_st_ack]
  port :sbs3_cic_st_dequeue => [:sbs3, :cic_st_dequeue]
  port :sbs3_cic_rmo_dequeue => [:sbs3, :cic_rmo_dequeue]
  port :pic_st_sel_p3 => [:sbs3, :pic_st_sel_p3]
  port :sbs3_dcc_asi_rtn_vld => [:sbs3, :dcc_asi_rtn_vld]
  port :dcc_asi_rtn_excp => [:sbs3, :dcc_asi_rtn_excp]
  port :dcc_asi_rtn_rd => [:sbs3, :dcc_asi_rtn_rd]
  port :lsu_lsu_pmen_ => [:sbs3, :lsu_lsu_pmen_]
  port [:sbs3, :sbs_stb_wptr_m] => :sbs3_sbs_stb_wptr_m
  port [:sbs3, :sbs_stb_rptr] => :sbs3_sbs_stb_rptr
  port [:sbs3, :sbs_pcx_rq_vld] => :sbs3_sbs_pcx_rq_vld
  port [:sbs3, :sbs_atm_rq_vld] => :sbs3_sbs_atm_rq_vld
  port [:sbs3, :sbs_asi_rq_vld] => :sbs3_sbs_asi_rq_vld
  port [:sbs3, :sbs_state_vld] => :sbs3_sbs_state_vld
  port [:sbs3, :sbs_state_ced] => :sbs3_sbs_state_ced
  port [:sbs3, :sbs_state_asi_rngf] => :sbs3_sbs_state_asi_rngf
  port [:sbs3, :sbs_pcx_pst_ie_p4] => :sbs3_sbs_pcx_pst_ie_p4
  port [:sbs3, :sbs_all_commited] => :sbs3_sbs_all_commited
  port [:sbs3, :sbs_stb_empty] => :sbs3_sbs_stb_empty
  port [:sbs3, :sbs_stb_full] => :sbs3_sbs_stb_full
  port [:sbs3, :sbs_bst_req] => :sbs3_sbs_bst_req
  port [:sbs3, :sbs_sync] => :sbs3_sbs_sync
  port [:sbs3, :sbs_asi_indet_req] => :sbs3_sbs_asi_indet_req
  port [:sbs3, :sbs_asi_indet_retire] => :sbs3_sbs_asi_indet_retire
  port [:sbs3, :sbs_rmo_st_p4] => :sbs3_sbs_rmo_st_p4
  port [:sbs3, :sbs_blk_st_p4] => :sbs3_sbs_blk_st_p4
  port [:sbs3, :sbs_st_type] => :sbs3_sbs_st_type
  port [:sbs3, :lsu_stb_alloc] => :sbs3_lsu_stb_alloc
  port [:sbs3, :lsu_stb_dealloc] => :sbs3_lsu_stb_dealloc
  port [:sbs3, :lsu_block_store_kill] => :sbs3_lsu_block_store_kill
  port [:sbs3, :lsu_stb_empty] => :sbs3_lsu_stb_empty

  instance :sbs4, LsuSbsCtl
  port :l2clk => [:sbs4, :l2clk]
  port :sbs4_scanin => [:sbs4, :scan_in]
  port :tcu_pce_ov => [:sbs4, :tcu_pce_ov]
  port :tcu_scan_en => [:sbs4, :tcu_scan_en]
  port :spc_aclk => [:sbs4, :spc_aclk]
  port :spc_bclk => [:sbs4, :spc_bclk]
  port [:sbs4, :scan_out] => :sbs4_scanout
  port :sbs4_sbc_cam_wvld_m => [:sbs4, :sbc_cam_wvld_m]
  port :sbs4_sbc_st_sel_p3 => [:sbs4, :sbc_st_sel_p3]
  port :sbs4_sbc_bst_sel => [:sbs4, :sbc_bst_sel]
  port :sbc_rmo_st_b => [:sbs4, :sbc_rmo_st_b]
  port :sbs4_sbc_st_addr_new => [:sbs4, :sbc_st_addr_new]
  port :sbs4_sbc_bst_b => [:sbs4, :sbc_bst_b]
  port :sbc_bst_in_prog_b => [:sbs4, :sbc_bst_in_prog_b]
  port :sbc_fgu_ecc_b => [:sbs4, :sbc_fgu_ecc_b]
  port :sbc_bst_rd_err => [:sbs4, :sbc_bst_rd_err]
  port :sbc_sbs_kill_store_p4_ => [:sbs4, :sbc_sbs_kill_store_p4_]
  port :sbc_tte_vld_b => [:sbs4, :sbc_tte_vld_b]
  port :sbc_blk_inst_b => [:sbs4, :sbc_blk_inst_b]
  port :dec_flush_lm => [:sbs4, :dec_flush_lm]
  port :dec_flush_lb => [:sbs4, :dec_flush_lb]
  port :tlu_flush_lsu_b => [:sbs4, :tlu_flush_lsu_b]
  port :spd_st_line_match => [:sbs4, :spd_st_line_match]
  port :dcc_asi_store_b => [:sbs4, :dcc_asi_store_b]
  port :dcc_asi_iomap_b => [:sbs4, :dcc_asi_iomap_b]
  port :dcc_asi_rngf_b => [:sbs4, :dcc_asi_rngf_b]
  port :dcc_asi_indet_b => [:sbs4, :dcc_asi_indet_b]
  port :sbs4_dcc_sync_inst_w => [:sbs4, :dcc_sync_inst_w]
  port :dcc_casa_inst_b => [:sbs4, :dcc_casa_inst_b]
  port :dcc_pst_asi_b => [:sbs4, :dcc_pst_asi_b]
  port :dcc_st_rq_type_w => [:sbs4, :dcc_st_rq_type_w]
  port :dcc_exception_flush_b => [:sbs4, :dcc_exception_flush_b]
  port :tlb_tte_ie_b_rep00 => [:sbs4, :tlb_tte_ie_b]
  port :sbs4_cic_st_ack => [:sbs4, :cic_st_ack]
  port :sbs4_cic_st_dequeue => [:sbs4, :cic_st_dequeue]
  port :sbs4_cic_rmo_dequeue => [:sbs4, :cic_rmo_dequeue]
  port :pic_st_sel_p3 => [:sbs4, :pic_st_sel_p3]
  port :sbs4_dcc_asi_rtn_vld => [:sbs4, :dcc_asi_rtn_vld]
  port :dcc_asi_rtn_excp => [:sbs4, :dcc_asi_rtn_excp]
  port :dcc_asi_rtn_rd => [:sbs4, :dcc_asi_rtn_rd]
  port :lsu_lsu_pmen_ => [:sbs4, :lsu_lsu_pmen_]
  port [:sbs4, :sbs_stb_wptr_m] => :sbs4_sbs_stb_wptr_m
  port [:sbs4, :sbs_stb_rptr] => :sbs4_sbs_stb_rptr
  port [:sbs4, :sbs_pcx_rq_vld] => :sbs4_sbs_pcx_rq_vld
  port [:sbs4, :sbs_atm_rq_vld] => :sbs4_sbs_atm_rq_vld
  port [:sbs4, :sbs_asi_rq_vld] => :sbs4_sbs_asi_rq_vld
  port [:sbs4, :sbs_state_vld] => :sbs4_sbs_state_vld
  port [:sbs4, :sbs_state_ced] => :sbs4_sbs_state_ced
  port [:sbs4, :sbs_state_asi_rngf] => :sbs4_sbs_state_asi_rngf
  port [:sbs4, :sbs_pcx_pst_ie_p4] => :sbs4_sbs_pcx_pst_ie_p4
  port [:sbs4, :sbs_all_commited] => :sbs4_sbs_all_commited
  port [:sbs4, :sbs_stb_empty] => :sbs4_sbs_stb_empty
  port [:sbs4, :sbs_stb_full] => :sbs4_sbs_stb_full
  port [:sbs4, :sbs_bst_req] => :sbs4_sbs_bst_req
  port [:sbs4, :sbs_sync] => :sbs4_sbs_sync
  port [:sbs4, :sbs_asi_indet_req] => :sbs4_sbs_asi_indet_req
  port [:sbs4, :sbs_asi_indet_retire] => :sbs4_sbs_asi_indet_retire
  port [:sbs4, :sbs_rmo_st_p4] => :sbs4_sbs_rmo_st_p4
  port [:sbs4, :sbs_blk_st_p4] => :sbs4_sbs_blk_st_p4
  port [:sbs4, :sbs_st_type] => :sbs4_sbs_st_type
  port [:sbs4, :lsu_stb_alloc] => :sbs4_lsu_stb_alloc
  port [:sbs4, :lsu_stb_dealloc] => :sbs4_lsu_stb_dealloc
  port [:sbs4, :lsu_block_store_kill] => :sbs4_lsu_block_store_kill
  port [:sbs4, :lsu_stb_empty] => :sbs4_lsu_stb_empty

  instance :sbs5, LsuSbsCtl
  port :l2clk => [:sbs5, :l2clk]
  port :sbs5_scanin => [:sbs5, :scan_in]
  port :tcu_pce_ov => [:sbs5, :tcu_pce_ov]
  port :tcu_scan_en => [:sbs5, :tcu_scan_en]
  port :spc_aclk => [:sbs5, :spc_aclk]
  port :spc_bclk => [:sbs5, :spc_bclk]
  port [:sbs5, :scan_out] => :sbs5_scanout
  port :sbs5_sbc_cam_wvld_m => [:sbs5, :sbc_cam_wvld_m]
  port :sbs5_sbc_st_sel_p3 => [:sbs5, :sbc_st_sel_p3]
  port :sbs5_sbc_bst_sel => [:sbs5, :sbc_bst_sel]
  port :sbc_rmo_st_b => [:sbs5, :sbc_rmo_st_b]
  port :sbs5_sbc_st_addr_new => [:sbs5, :sbc_st_addr_new]
  port :sbs5_sbc_bst_b => [:sbs5, :sbc_bst_b]
  port :sbc_bst_in_prog_b => [:sbs5, :sbc_bst_in_prog_b]
  port :sbc_fgu_ecc_b => [:sbs5, :sbc_fgu_ecc_b]
  port :sbc_bst_rd_err => [:sbs5, :sbc_bst_rd_err]
  port :sbc_sbs_kill_store_p4_ => [:sbs5, :sbc_sbs_kill_store_p4_]
  port :sbc_tte_vld_b => [:sbs5, :sbc_tte_vld_b]
  port :sbc_blk_inst_b => [:sbs5, :sbc_blk_inst_b]
  port :dec_flush_lm => [:sbs5, :dec_flush_lm]
  port :dec_flush_lb => [:sbs5, :dec_flush_lb]
  port :tlu_flush_lsu_b => [:sbs5, :tlu_flush_lsu_b]
  port :spd_st_line_match => [:sbs5, :spd_st_line_match]
  port :dcc_asi_store_b => [:sbs5, :dcc_asi_store_b]
  port :dcc_asi_iomap_b => [:sbs5, :dcc_asi_iomap_b]
  port :dcc_asi_rngf_b => [:sbs5, :dcc_asi_rngf_b]
  port :dcc_asi_indet_b => [:sbs5, :dcc_asi_indet_b]
  port :sbs5_dcc_sync_inst_w => [:sbs5, :dcc_sync_inst_w]
  port :dcc_casa_inst_b => [:sbs5, :dcc_casa_inst_b]
  port :dcc_pst_asi_b => [:sbs5, :dcc_pst_asi_b]
  port :dcc_st_rq_type_w => [:sbs5, :dcc_st_rq_type_w]
  port :dcc_exception_flush_b => [:sbs5, :dcc_exception_flush_b]
  port :tlb_tte_ie_b_rep00 => [:sbs5, :tlb_tte_ie_b]
  port :sbs5_cic_st_ack => [:sbs5, :cic_st_ack]
  port :sbs5_cic_st_dequeue => [:sbs5, :cic_st_dequeue]
  port :sbs5_cic_rmo_dequeue => [:sbs5, :cic_rmo_dequeue]
  port :pic_st_sel_p3 => [:sbs5, :pic_st_sel_p3]
  port :sbs5_dcc_asi_rtn_vld => [:sbs5, :dcc_asi_rtn_vld]
  port :dcc_asi_rtn_excp => [:sbs5, :dcc_asi_rtn_excp]
  port :dcc_asi_rtn_rd => [:sbs5, :dcc_asi_rtn_rd]
  port :lsu_lsu_pmen_ => [:sbs5, :lsu_lsu_pmen_]
  port [:sbs5, :sbs_stb_wptr_m] => :sbs5_sbs_stb_wptr_m
  port [:sbs5, :sbs_stb_rptr] => :sbs5_sbs_stb_rptr
  port [:sbs5, :sbs_pcx_rq_vld] => :sbs5_sbs_pcx_rq_vld
  port [:sbs5, :sbs_atm_rq_vld] => :sbs5_sbs_atm_rq_vld
  port [:sbs5, :sbs_asi_rq_vld] => :sbs5_sbs_asi_rq_vld
  port [:sbs5, :sbs_state_vld] => :sbs5_sbs_state_vld
  port [:sbs5, :sbs_state_ced] => :sbs5_sbs_state_ced
  port [:sbs5, :sbs_state_asi_rngf] => :sbs5_sbs_state_asi_rngf
  port [:sbs5, :sbs_pcx_pst_ie_p4] => :sbs5_sbs_pcx_pst_ie_p4
  port [:sbs5, :sbs_all_commited] => :sbs5_sbs_all_commited
  port [:sbs5, :sbs_stb_empty] => :sbs5_sbs_stb_empty
  port [:sbs5, :sbs_stb_full] => :sbs5_sbs_stb_full
  port [:sbs5, :sbs_bst_req] => :sbs5_sbs_bst_req
  port [:sbs5, :sbs_sync] => :sbs5_sbs_sync
  port [:sbs5, :sbs_asi_indet_req] => :sbs5_sbs_asi_indet_req
  port [:sbs5, :sbs_asi_indet_retire] => :sbs5_sbs_asi_indet_retire
  port [:sbs5, :sbs_rmo_st_p4] => :sbs5_sbs_rmo_st_p4
  port [:sbs5, :sbs_blk_st_p4] => :sbs5_sbs_blk_st_p4
  port [:sbs5, :sbs_st_type] => :sbs5_sbs_st_type
  port [:sbs5, :lsu_stb_alloc] => :sbs5_lsu_stb_alloc
  port [:sbs5, :lsu_stb_dealloc] => :sbs5_lsu_stb_dealloc
  port [:sbs5, :lsu_block_store_kill] => :sbs5_lsu_block_store_kill
  port [:sbs5, :lsu_stb_empty] => :sbs5_lsu_stb_empty

  instance :sbs6, LsuSbsCtl
  port :l2clk => [:sbs6, :l2clk]
  port :sbs6_scanin => [:sbs6, :scan_in]
  port :tcu_pce_ov => [:sbs6, :tcu_pce_ov]
  port :tcu_scan_en => [:sbs6, :tcu_scan_en]
  port :spc_aclk => [:sbs6, :spc_aclk]
  port :spc_bclk => [:sbs6, :spc_bclk]
  port [:sbs6, :scan_out] => :sbs6_scanout
  port :sbs6_sbc_cam_wvld_m => [:sbs6, :sbc_cam_wvld_m]
  port :sbs6_sbc_st_sel_p3 => [:sbs6, :sbc_st_sel_p3]
  port :sbs6_sbc_bst_sel => [:sbs6, :sbc_bst_sel]
  port :sbc_rmo_st_b => [:sbs6, :sbc_rmo_st_b]
  port :sbs6_sbc_st_addr_new => [:sbs6, :sbc_st_addr_new]
  port :sbs6_sbc_bst_b => [:sbs6, :sbc_bst_b]
  port :sbc_bst_in_prog_b => [:sbs6, :sbc_bst_in_prog_b]
  port :sbc_fgu_ecc_b => [:sbs6, :sbc_fgu_ecc_b]
  port :sbc_bst_rd_err => [:sbs6, :sbc_bst_rd_err]
  port :sbc_sbs_kill_store_p4_ => [:sbs6, :sbc_sbs_kill_store_p4_]
  port :sbc_tte_vld_b => [:sbs6, :sbc_tte_vld_b]
  port :sbc_blk_inst_b => [:sbs6, :sbc_blk_inst_b]
  port :dec_flush_lm => [:sbs6, :dec_flush_lm]
  port :dec_flush_lb => [:sbs6, :dec_flush_lb]
  port :tlu_flush_lsu_b => [:sbs6, :tlu_flush_lsu_b]
  port :spd_st_line_match => [:sbs6, :spd_st_line_match]
  port :dcc_asi_store_b => [:sbs6, :dcc_asi_store_b]
  port :dcc_asi_iomap_b => [:sbs6, :dcc_asi_iomap_b]
  port :dcc_asi_rngf_b => [:sbs6, :dcc_asi_rngf_b]
  port :dcc_asi_indet_b => [:sbs6, :dcc_asi_indet_b]
  port :sbs6_dcc_sync_inst_w => [:sbs6, :dcc_sync_inst_w]
  port :dcc_casa_inst_b => [:sbs6, :dcc_casa_inst_b]
  port :dcc_pst_asi_b => [:sbs6, :dcc_pst_asi_b]
  port :dcc_st_rq_type_w => [:sbs6, :dcc_st_rq_type_w]
  port :dcc_exception_flush_b => [:sbs6, :dcc_exception_flush_b]
  port :tlb_tte_ie_b_rep00 => [:sbs6, :tlb_tte_ie_b]
  port :sbs6_cic_st_ack => [:sbs6, :cic_st_ack]
  port :sbs6_cic_st_dequeue => [:sbs6, :cic_st_dequeue]
  port :sbs6_cic_rmo_dequeue => [:sbs6, :cic_rmo_dequeue]
  port :pic_st_sel_p3 => [:sbs6, :pic_st_sel_p3]
  port :sbs6_dcc_asi_rtn_vld => [:sbs6, :dcc_asi_rtn_vld]
  port :dcc_asi_rtn_excp => [:sbs6, :dcc_asi_rtn_excp]
  port :dcc_asi_rtn_rd => [:sbs6, :dcc_asi_rtn_rd]
  port :lsu_lsu_pmen_ => [:sbs6, :lsu_lsu_pmen_]
  port [:sbs6, :sbs_stb_wptr_m] => :sbs6_sbs_stb_wptr_m
  port [:sbs6, :sbs_stb_rptr] => :sbs6_sbs_stb_rptr
  port [:sbs6, :sbs_pcx_rq_vld] => :sbs6_sbs_pcx_rq_vld
  port [:sbs6, :sbs_atm_rq_vld] => :sbs6_sbs_atm_rq_vld
  port [:sbs6, :sbs_asi_rq_vld] => :sbs6_sbs_asi_rq_vld
  port [:sbs6, :sbs_state_vld] => :sbs6_sbs_state_vld
  port [:sbs6, :sbs_state_ced] => :sbs6_sbs_state_ced
  port [:sbs6, :sbs_state_asi_rngf] => :sbs6_sbs_state_asi_rngf
  port [:sbs6, :sbs_pcx_pst_ie_p4] => :sbs6_sbs_pcx_pst_ie_p4
  port [:sbs6, :sbs_all_commited] => :sbs6_sbs_all_commited
  port [:sbs6, :sbs_stb_empty] => :sbs6_sbs_stb_empty
  port [:sbs6, :sbs_stb_full] => :sbs6_sbs_stb_full
  port [:sbs6, :sbs_bst_req] => :sbs6_sbs_bst_req
  port [:sbs6, :sbs_sync] => :sbs6_sbs_sync
  port [:sbs6, :sbs_asi_indet_req] => :sbs6_sbs_asi_indet_req
  port [:sbs6, :sbs_asi_indet_retire] => :sbs6_sbs_asi_indet_retire
  port [:sbs6, :sbs_rmo_st_p4] => :sbs6_sbs_rmo_st_p4
  port [:sbs6, :sbs_blk_st_p4] => :sbs6_sbs_blk_st_p4
  port [:sbs6, :sbs_st_type] => :sbs6_sbs_st_type
  port [:sbs6, :lsu_stb_alloc] => :sbs6_lsu_stb_alloc
  port [:sbs6, :lsu_stb_dealloc] => :sbs6_lsu_stb_dealloc
  port [:sbs6, :lsu_block_store_kill] => :sbs6_lsu_block_store_kill
  port [:sbs6, :lsu_stb_empty] => :sbs6_lsu_stb_empty

  instance :sbs7, LsuSbsCtl
  port :l2clk => [:sbs7, :l2clk]
  port :sbs7_scanin => [:sbs7, :scan_in]
  port :tcu_pce_ov => [:sbs7, :tcu_pce_ov]
  port :tcu_scan_en => [:sbs7, :tcu_scan_en]
  port :spc_aclk => [:sbs7, :spc_aclk]
  port :spc_bclk => [:sbs7, :spc_bclk]
  port [:sbs7, :scan_out] => :sbs7_scanout
  port :sbs7_sbc_cam_wvld_m => [:sbs7, :sbc_cam_wvld_m]
  port :sbs7_sbc_st_sel_p3 => [:sbs7, :sbc_st_sel_p3]
  port :sbs7_sbc_bst_sel => [:sbs7, :sbc_bst_sel]
  port :sbc_rmo_st_b => [:sbs7, :sbc_rmo_st_b]
  port :sbs7_sbc_st_addr_new => [:sbs7, :sbc_st_addr_new]
  port :sbs7_sbc_bst_b => [:sbs7, :sbc_bst_b]
  port :sbc_bst_in_prog_b => [:sbs7, :sbc_bst_in_prog_b]
  port :sbc_fgu_ecc_b => [:sbs7, :sbc_fgu_ecc_b]
  port :sbc_bst_rd_err => [:sbs7, :sbc_bst_rd_err]
  port :sbc_sbs_kill_store_p4_ => [:sbs7, :sbc_sbs_kill_store_p4_]
  port :sbc_tte_vld_b => [:sbs7, :sbc_tte_vld_b]
  port :sbc_blk_inst_b => [:sbs7, :sbc_blk_inst_b]
  port :dec_flush_lm => [:sbs7, :dec_flush_lm]
  port :dec_flush_lb => [:sbs7, :dec_flush_lb]
  port :tlu_flush_lsu_b => [:sbs7, :tlu_flush_lsu_b]
  port :spd_st_line_match => [:sbs7, :spd_st_line_match]
  port :dcc_asi_store_b => [:sbs7, :dcc_asi_store_b]
  port :dcc_asi_iomap_b => [:sbs7, :dcc_asi_iomap_b]
  port :dcc_asi_rngf_b => [:sbs7, :dcc_asi_rngf_b]
  port :dcc_asi_indet_b => [:sbs7, :dcc_asi_indet_b]
  port :sbs7_dcc_sync_inst_w => [:sbs7, :dcc_sync_inst_w]
  port :dcc_casa_inst_b => [:sbs7, :dcc_casa_inst_b]
  port :dcc_pst_asi_b => [:sbs7, :dcc_pst_asi_b]
  port :dcc_st_rq_type_w => [:sbs7, :dcc_st_rq_type_w]
  port :dcc_exception_flush_b => [:sbs7, :dcc_exception_flush_b]
  port :tlb_tte_ie_b_rep00 => [:sbs7, :tlb_tte_ie_b]
  port :sbs7_cic_st_ack => [:sbs7, :cic_st_ack]
  port :sbs7_cic_st_dequeue => [:sbs7, :cic_st_dequeue]
  port :sbs7_cic_rmo_dequeue => [:sbs7, :cic_rmo_dequeue]
  port :pic_st_sel_p3 => [:sbs7, :pic_st_sel_p3]
  port :sbs7_dcc_asi_rtn_vld => [:sbs7, :dcc_asi_rtn_vld]
  port :dcc_asi_rtn_excp => [:sbs7, :dcc_asi_rtn_excp]
  port :dcc_asi_rtn_rd => [:sbs7, :dcc_asi_rtn_rd]
  port :lsu_lsu_pmen_ => [:sbs7, :lsu_lsu_pmen_]
  port [:sbs7, :sbs_stb_wptr_m] => :sbs7_sbs_stb_wptr_m
  port [:sbs7, :sbs_stb_rptr] => :sbs7_sbs_stb_rptr
  port [:sbs7, :sbs_pcx_rq_vld] => :sbs7_sbs_pcx_rq_vld
  port [:sbs7, :sbs_atm_rq_vld] => :sbs7_sbs_atm_rq_vld
  port [:sbs7, :sbs_asi_rq_vld] => :sbs7_sbs_asi_rq_vld
  port [:sbs7, :sbs_state_vld] => :sbs7_sbs_state_vld
  port [:sbs7, :sbs_state_ced] => :sbs7_sbs_state_ced
  port [:sbs7, :sbs_state_asi_rngf] => :sbs7_sbs_state_asi_rngf
  port [:sbs7, :sbs_pcx_pst_ie_p4] => :sbs7_sbs_pcx_pst_ie_p4
  port [:sbs7, :sbs_all_commited] => :sbs7_sbs_all_commited
  port [:sbs7, :sbs_stb_empty] => :sbs7_sbs_stb_empty
  port [:sbs7, :sbs_stb_full] => :sbs7_sbs_stb_full
  port [:sbs7, :sbs_bst_req] => :sbs7_sbs_bst_req
  port [:sbs7, :sbs_sync] => :sbs7_sbs_sync
  port [:sbs7, :sbs_asi_indet_req] => :sbs7_sbs_asi_indet_req
  port [:sbs7, :sbs_asi_indet_retire] => :sbs7_sbs_asi_indet_retire
  port [:sbs7, :sbs_rmo_st_p4] => :sbs7_sbs_rmo_st_p4
  port [:sbs7, :sbs_blk_st_p4] => :sbs7_sbs_blk_st_p4
  port [:sbs7, :sbs_st_type] => :sbs7_sbs_st_type
  port [:sbs7, :lsu_stb_alloc] => :sbs7_lsu_stb_alloc
  port [:sbs7, :lsu_stb_dealloc] => :sbs7_lsu_stb_dealloc
  port [:sbs7, :lsu_block_store_kill] => :sbs7_lsu_block_store_kill
  port [:sbs7, :lsu_stb_empty] => :sbs7_lsu_stb_empty

  instance :sbc, LsuSbcCtl
  port :l2clk => [:sbc, :l2clk]
  port :sbc_scanin => [:sbc, :scan_in]
  port :tcu_pce_ov => [:sbc, :tcu_pce_ov]
  port :tcu_scan_en => [:sbc, :tcu_scan_en]
  port :spc_aclk => [:sbc, :spc_aclk]
  port :spc_bclk => [:sbc, :spc_bclk]
  port [:sbc, :scan_out] => :sbc_scanout
  port :dec_st_inst_e => [:sbc, :dec_st_inst_e]
  port :dec_fpldst_inst_e => [:sbc, :dec_fpldst_inst_e]
  port :dec_flush_lm => [:sbc, :dec_flush_lm]
  port :dec_flush_lb => [:sbc, :dec_flush_lb]
  port :dec_frf_r2_addr_e => [:sbc, :dec_frf_r2_addr_e]
  port :dcc_lendian_pre_m => [:sbc, :dcc_lendian_pre_m]
  port :dcc_tte_vld_m => [:sbc, :dcc_tte_vld_m]
  port :dcc_ldst_sz_m => [:sbc, :dcc_ldst_sz_m]
  port :dcc_tid_e => [:sbc, :dcc_tid_e]
  port :dcc_blk_inst_m => [:sbc, :dcc_blk_inst_m]
  port :dcc_std_inst_m => [:sbc, :dcc_std_inst_m]
  port :dcc_asi_load_m => [:sbc, :dcc_asi_load_m]
  port :dcc_binit_st_b => [:sbc, :dcc_binit_st_b]
  port :dcc_casa_inst_b => [:sbc, :dcc_casa_inst_b]
  port :dcc_exception_flush_b => [:sbc, :dcc_exception_flush_b]
  port :dcc_priv_b => [:sbc, :dcc_priv_b]
  port :dcc_hpriv_b => [:sbc, :dcc_hpriv_b]
  port :dcc_stb_diag_rd_m => [:sbc, :dcc_stb_diag_rd_m]
  port :dcc_wr_error_inj_m => [:sbc, :dcc_wr_error_inj_m]
  port :dcc_sync_pipe_w => [:sbc, :dcc_sync_pipe_w]
  port :sbc_lsu_va_b => [:sbc, :lsu_va_b]
  port :sbc_lsu_asi_error_inject_b31 => [:sbc, :lsu_asi_error_inject_b31]
  port :sbc_lsu_asi_error_inject_b17 => [:sbc, :lsu_asi_error_inject_b17]
  port :sbc_lsu_asi_error_inject_b19 => [:sbc, :lsu_asi_error_inject_b19]
  port :sbc_lsu_asi_error_inject => [:sbc, :lsu_asi_error_inject]
  port :lsu_lsu_pmen => [:sbc, :lsu_lsu_pmen]
  port :tlu_flush_lsu_b => [:sbc, :tlu_flush_lsu_b]
  port :tlu_cerer_sbdpc => [:sbc, :tlu_cerer_sbdpc]
  port :tlu_cerer_sbdpu => [:sbc, :tlu_cerer_sbdpu]
  port :tlu_cerer_sbapp => [:sbc, :tlu_cerer_sbapp]
  port :tlu_cerer_sbdiou => [:sbc, :tlu_cerer_sbdiou]
  port :sbs0_stb_wptr_m => [:sbc, :sbs0_stb_wptr_m]
  port :sbs1_stb_wptr_m => [:sbc, :sbs1_stb_wptr_m]
  port :sbs2_stb_wptr_m => [:sbc, :sbs2_stb_wptr_m]
  port :sbs3_stb_wptr_m => [:sbc, :sbs3_stb_wptr_m]
  port :sbs4_stb_wptr_m => [:sbc, :sbs4_stb_wptr_m]
  port :sbs5_stb_wptr_m => [:sbc, :sbs5_stb_wptr_m]
  port :sbs6_stb_wptr_m => [:sbc, :sbs6_stb_wptr_m]
  port :sbs7_stb_wptr_m => [:sbc, :sbs7_stb_wptr_m]
  port :sbs0_stb_rptr => [:sbc, :sbs0_stb_rptr]
  port :sbs1_stb_rptr => [:sbc, :sbs1_stb_rptr]
  port :sbs2_stb_rptr => [:sbc, :sbs2_stb_rptr]
  port :sbs3_stb_rptr => [:sbc, :sbs3_stb_rptr]
  port :sbs4_stb_rptr => [:sbc, :sbs4_stb_rptr]
  port :sbs5_stb_rptr => [:sbc, :sbs5_stb_rptr]
  port :sbs6_stb_rptr => [:sbc, :sbs6_stb_rptr]
  port :sbs7_stb_rptr => [:sbc, :sbs7_stb_rptr]
  port :sbs_pcx_rq_vld => [:sbc, :sbs_pcx_rq_vld]
  port :sbs_atm_rq_vld => [:sbc, :sbs_atm_rq_vld]
  port :sbs_asi_rq_vld => [:sbc, :sbs_asi_rq_vld]
  port :sbs0_state_vld => [:sbc, :sbs0_state_vld]
  port :sbs1_state_vld => [:sbc, :sbs1_state_vld]
  port :sbs2_state_vld => [:sbc, :sbs2_state_vld]
  port :sbs3_state_vld => [:sbc, :sbs3_state_vld]
  port :sbs4_state_vld => [:sbc, :sbs4_state_vld]
  port :sbs5_state_vld => [:sbc, :sbs5_state_vld]
  port :sbs6_state_vld => [:sbc, :sbs6_state_vld]
  port :sbs7_state_vld => [:sbc, :sbs7_state_vld]
  port :sbs0_state_ced => [:sbc, :sbs0_state_ced]
  port :sbs1_state_ced => [:sbc, :sbs1_state_ced]
  port :sbs2_state_ced => [:sbc, :sbs2_state_ced]
  port :sbs3_state_ced => [:sbc, :sbs3_state_ced]
  port :sbs4_state_ced => [:sbc, :sbs4_state_ced]
  port :sbs5_state_ced => [:sbc, :sbs5_state_ced]
  port :sbs6_state_ced => [:sbc, :sbs6_state_ced]
  port :sbs7_state_ced => [:sbc, :sbs7_state_ced]
  port :sbs0_st_type => [:sbc, :sbs0_st_type]
  port :sbs1_st_type => [:sbc, :sbs1_st_type]
  port :sbs2_st_type => [:sbc, :sbs2_st_type]
  port :sbs3_st_type => [:sbc, :sbs3_st_type]
  port :sbs4_st_type => [:sbc, :sbs4_st_type]
  port :sbs5_st_type => [:sbc, :sbs5_st_type]
  port :sbs6_st_type => [:sbc, :sbs6_st_type]
  port :sbs7_st_type => [:sbc, :sbs7_st_type]
  port :sbs_state_asi_rngf => [:sbc, :sbs_state_asi_rngf]
  port :sbs_pcx_pst_ie_p4 => [:sbc, :sbs_pcx_pst_ie_p4]
  port :sbs_bst_req => [:sbc, :sbs_bst_req]
  port :sbs_asi_indet_req => [:sbc, :sbs_asi_indet_req]
  port :sbs_asi_indet_retire => [:sbc, :sbs_asi_indet_retire]
  port :sbs_rmo_st_p4 => [:sbc, :sbs_rmo_st_p4]
  port :sbs_blk_st_p4 => [:sbc, :sbs_blk_st_p4]
  port :sbs_stb_empty => [:sbc, :sbs_stb_empty]
  port :stb_cam_hit_rep0 => [:sbc, :stb_cam_hit]
  port :stb_cam_mhit => [:sbc, :stb_cam_mhit]
  port :stb_ld_part_raw => [:sbc, :stb_ld_part_raw]
  port :stb_cam_hit_ptr => [:sbc, :stb_cam_hit_ptr]
  port :sbc_stb_cam_data => [:sbc, :stb_cam_data]
  port :sbc_stb_cam_addr_b39 => [:sbc, :stb_cam_addr_b39]
  port :stb_cecc_err => [:sbc, :stb_cecc_err]
  port :stb_uecc_err => [:sbc, :stb_uecc_err]
  port :stb_ram_ctl => [:sbc, :stb_ram_ctl]
  port :stb_cam_perr => [:sbc, :stb_cam_perr]
  port :lmd_asi_asi => [:sbc, :lmd_asi_asi]
  port :lmd_asi_type => [:sbc, :lmd_asi_type]
  port :lmc_ld_inst_w => [:sbc, :lmc_ld_inst_w]
  port :lmc_asi_indet_retire => [:sbc, :lmc_asi_indet_retire]
  port :pic_st_pcx_sel_p3 => [:sbc, :pic_st_pcx_sel_p3]
  port :pic_st_asi_sel_p3 => [:sbc, :pic_st_asi_sel_p3]
  port :pic_asi_sel_p4 => [:sbc, :pic_asi_sel_p4]
  port :sbc_tlb_pgnum_b39 => [:sbc, :tlb_pgnum_b39]
  port :tlb_tte_ie_b_rep00 => [:sbc, :tlb_tte_ie_b]
  port :tlb_cam_mhit => [:sbc, :tlb_cam_mhit]
  port :fgu_fst_ecc_error_fx2 => [:sbc, :fgu_fst_ecc_error_fx2]
  port :sed_bist_cmp_0 => [:sbc, :sed_bist_cmp_0]
  port :sed_bist_cmp_1 => [:sbc, :sed_bist_cmp_1]
  port :sed_bist_cmp_2 => [:sbc, :sed_bist_cmp_2]
  port :sed_bist_cmp_3 => [:sbc, :sed_bist_cmp_3]
  port :lbist_run => [:sbc, :lbist_run]
  port :mbi_run => [:sbc, :mbi_run]
  port :sbc_mbi_addr => [:sbc, :mbi_addr]
  port :sbc_mbi_wdata => [:sbc, :mbi_wdata]
  port :mbi_stb_cam_read_en => [:sbc, :mbi_stb_cam_read_en]
  port :mbi_stb_cam_write_en => [:sbc, :mbi_stb_cam_write_en]
  port :mbi_stb_ram_read_en => [:sbc, :mbi_stb_ram_read_en]
  port :mbi_stb_ram_write_en => [:sbc, :mbi_stb_ram_write_en]
  port [:sbc, :bist_srm_rd_1] => :bist_srm_rd_1
  port [:sbc, :bist_scm_rd_1] => :bist_scm_rd_1
  port [:sbc, :sbc_thread_b] => :sbc_sbc_thread_b
  port [:sbc, :sbc_st_int_sel_m] => :sbc_st_int_sel_m
  port [:sbc, :sbc_std_le_m] => :sbc_std_le_m
  port [:sbc, :sbc_st_le_if_ie_m] => :sbc_st_le_if_ie_m
  port [:sbc, :sbc_st_le_not_ie_m] => :sbc_st_le_not_ie_m
  port [:sbc, :sbc_st_sz_m] => :sbc_sbc_st_sz_m
  port [:sbc, :sbc_inv_addr_prty] => :sbc_inv_addr_prty
  port [:sbc, :sbc_inv_ecc] => :sbc_sbc_inv_ecc
  port [:sbc, :sbc_stb_ctl_data] => :sbc_sbc_stb_ctl_data
  port [:sbc, :sbc_twocycle_inst_w] => :sbc_twocycle_inst_w
  port [:sbc, :sbc_tte_vld_b] => :sbc_tte_vld_b
  port [:sbc, :sbc_cam_wvld_m] => :sbc_sbc_cam_wvld_m
  port [:sbc, :sbc_cam_wptr_vld_m] => :sbc_cam_wptr_vld_m
  port [:sbc, :sbc_cam_rptr_vld] => :sbc_cam_rptr_vld
  port [:sbc, :sbc_cam_rwptr] => :sbc_sbc_cam_rwptr
  port [:sbc, :sbc_cam_line_en_m] => :sbc_sbc_cam_line_en_m
  port [:sbc, :sbc_ram_wptr_vld_b] => :sbc_ram_wptr_vld_b
  port [:sbc, :sbc_ram_rptr_vld] => :sbc_ram_rptr_vld
  port [:sbc, :sbc_ram_wptr] => :sbc_sbc_ram_wptr
  port [:sbc, :sbc_ram_rptr] => :sbc_sbc_ram_rptr
  port [:sbc, :sbc_cam_tid] => :sbc_sbc_cam_tid
  port [:sbc, :sbc_diag_wptr_w3] => :sbc_sbc_diag_wptr_w3
  port [:sbc, :sbc_st_rq_p2] => :sbc_st_rq_p2
  port [:sbc, :sbc_st_atomic_p2] => :sbc_st_atomic_p2
  port [:sbc, :sbc_pcx_rq_p3] => :sbc_pcx_rq_p3
  port [:sbc, :sbc_asi_rq_p3] => :sbc_asi_rq_p3
  port [:sbc, :sbc_st_sel_p3] => :sbc_sbc_st_sel_p3
  port [:sbc, :sbc_bst_sel] => :sbc_sbc_bst_sel
  port [:sbc, :sbc_st_sel_tid_p4] => :sbc_sbc_st_sel_tid_p4
  port [:sbc, :sbc_st_pcx_nc] => :sbc_st_pcx_nc
  port [:sbc, :sbc_pcx_bmask] => :sbc_sbc_pcx_bmask
  port [:sbc, :sbc_pcx_addr] => :sbc_sbc_pcx_addr
  port [:sbc, :sbc_pcx_rmo_st] => :sbc_pcx_rmo_st
  port [:sbc, :sbc_pcx_blk_st] => :sbc_pcx_blk_st
  port [:sbc, :sbc_st_asi_fs] => :sbc_st_asi_fs
  port [:sbc, :sbc_st_addr_new] => :sbc_sbc_st_addr_new
  port [:sbc, :sbc_spd_clken] => :sbc_spd_clken
  port [:sbc, :sbc_ramout_clken] => :sbc_ramout_clken
  port [:sbc, :sbc_tidb_eq_tidw] => :sbc_tidb_eq_tidw
  port [:sbc, :sbc_tid_m] => :sbc_sbc_tid_m
  port [:sbc, :sbc_st_atom_p3] => :sbc_sbc_st_atom_p3
  port [:sbc, :sbc_load_bst_addr] => :sbc_load_bst_addr
  port [:sbc, :sbc_bst_in_prog_m] => :sbc_bst_in_prog_m
  port [:sbc, :sbc_bst_in_prog_b] => :sbc_bst_in_prog_b
  port [:sbc, :sbc_bst_offset] => :sbc_sbc_bst_offset
  port [:sbc, :sbc_rmo_st_b] => :sbc_rmo_st_b
  port [:sbc, :sbc_rawp_rst] => :sbc_sbc_rawp_rst
  port [:sbc, :sbc_fgu_ecc_b] => :sbc_fgu_ecc_b
  port [:sbc, :sbc_bst_rd_err] => :sbc_bst_rd_err
  port [:sbc, :sbc_pid_kill_store_p4_] => :sbc_pid_kill_store_p4_
  port [:sbc, :sbc_pic_kill_store_p4_] => :sbc_pic_kill_store_p4_
  port [:sbc, :sbc_sbs_kill_store_p4_] => :sbc_sbs_kill_store_p4_
  port [:sbc, :sbc_force_inv] => :sbc_force_inv
  port [:sbc, :sbc_st_type_p4] => :sbc_sbc_st_type_p4
  port [:sbc, :sbc_blk_inst_b] => :sbc_blk_inst_b
  port [:sbc, :sbc_indet_block_p3] => :sbc_indet_block_p3
  port [:sbc, :lsu_block_store_stall] => :lsu_block_store_stall
  port [:sbc, :lsu_block_store_rd] => :sbc_lsu_block_store_rd
  port [:sbc, :lsu_block_store_tid] => :sbc_lsu_block_store_tid
  port [:sbc, :lsu_block_store_alloc] => :sbc_lsu_block_store_alloc
  port [:sbc, :lsu_block_store_b] => :sbc_lsu_block_store_b
  port [:sbc, :lsu_block_store_m] => :lsu_block_store_m
  port [:sbc, :lsu_sbdpc_err_g] => :lsu_sbdpc_err_g
  port [:sbc, :lsu_sbdpu_err_g] => :lsu_sbdpu_err_g
  port [:sbc, :lsu_sbapp_err_g] => :lsu_sbapp_err_g
  port [:sbc, :lsu_sbdiou_err_g] => :lsu_sbdiou_err_g
  port [:sbc, :lsu_stberr_index_g] => :sbc_lsu_stberr_index_g
  port [:sbc, :lsu_stberr_priv_g] => :sbc_lsu_stberr_priv_g
  port [:sbc, :lsu_stb_flush_g] => :lsu_stb_flush_g
  port [:sbc, :lsu_frf_read_pending] => :lsu_frf_read_pending
  port [:sbc, :sbc_mbi_run] => :sbc_mbi_run
  port [:sbc, :lsu_mbi_stb_cam_fail] => :lsu_mbi_stb_cam_fail
  port [:sbc, :lsu_mbi_stb_ram_fail] => :lsu_mbi_stb_ram_fail
  port [:sbc, :lsu_mbi_scm_hit] => :lsu_mbi_scm_hit
  port [:sbc, :lsu_mbi_scm_mhit] => :lsu_mbi_scm_mhit
  port [:sbc, :lsu_mbi_scm_hit_ptr] => :sbc_lsu_mbi_scm_hit_ptr
  port [:sbc, :lsu_mbi_scm_praw] => :lsu_mbi_scm_praw

  instance :spd, LsuSpdDp
  port :sbd_st_addr_b => [:spd, :sbd_st_addr_b]
  port :sbc_st_addr_new => [:spd, :sbc_st_addr_new]
  port :sbc_thread_b => [:spd, :sbc_thread_b]
  port :sbc_spd_clken => [:spd, :sbc_spd_clken]
  port :sbc_tidb_eq_tidw => [:spd, :sbc_tidb_eq_tidw]
  port :sbc_inv_addr_prty => [:spd, :sbc_inv_addr_prty]
  port :sbc_cam_line_en_m => [:spd, :sbc_cam_line_en_m]
  port :stb_cam_data => [:spd, :stb_cam_data]
  port :stb_ram_cparity => [:spd, :stb_ram_cparity]
  port :dcc_bmask_parity_b => [:spd, :dcc_bmask_parity_b]
  port [:spd, :spd_st_line_match] => :spd_st_line_match
  port [:spd, :stb_cam_perr] => :stb_cam_perr
  port [:spd, :stb_cparity_calc] => :stb_cparity_calc
  port [:spd, :stb_cam_line_en_b] => :spd_stb_cam_line_en_b
  port :l2clk => [:spd, :l2clk]
  port :spd_scanin => [:spd, :scan_in]
  port :tcu_pce_ov => [:spd, :tcu_pce_ov]
  port :tcu_scan_en => [:spd, :tcu_scan_en]
  port :tcu_se_scancollar_in => [:spd, :tcu_se_scancollar_in]
  port :spc_aclk => [:spd, :spc_aclk]
  port :spc_bclk => [:spd, :spc_bclk]
  port [:spd, :scan_out] => :spd_scanout

  instance :sec, LsuSecCtl
  port :sed_c1_lo => [:sec, :sed_c1_lo]
  port :sed_c1_hi => [:sec, :sed_c1_hi]
  port :sed_c2_lo => [:sec, :sed_c2_lo]
  port :sed_c2_hi => [:sec, :sed_c2_hi]
  port :sed_c4_lo => [:sec, :sed_c4_lo]
  port :sed_c4_hi => [:sec, :sed_c4_hi]
  port :sed_c8_lo => [:sec, :sed_c8_lo]
  port :sed_c8_hi => [:sec, :sed_c8_hi]
  port :sed_c16_lo => [:sec, :sed_c16_lo]
  port :sed_c16_hi => [:sec, :sed_c16_hi]
  port :sed_cf_lo => [:sec, :sed_cf_lo]
  port :sed_cf_hi => [:sec, :sed_cf_hi]
  port :sed_c32_hi => [:sec, :sed_c32_hi]
  port :sed_c32_lo => [:sec, :sed_c32_lo]
  port :sbc_twocycle_inst_w => [:sec, :sbc_twocycle_inst_w]
  port :stb_cparity_calc => [:sec, :stb_cparity_calc]
  port :sbc_st_sz_m => [:sec, :sbc_st_sz_m]
  port :sbc_std_le_m => [:sec, :sbc_std_le_m]
  port :sbc_st_le_if_ie_m => [:sec, :sbc_st_le_if_ie_m]
  port :sbc_st_le_not_ie_m => [:sec, :sbc_st_le_not_ie_m]
  port :sbc_spd_clken => [:sec, :sbc_spd_clken]
  port :mbi_run => [:sec, :mbi_run]
  port :sec_mbi_wdata_b3 => [:sec, :mbi_wdata_b3]
  port [:sec, :cecc_err] => :stb_cecc_err
  port [:sec, :uecc_err] => :stb_uecc_err
  port [:sec, :corr_bit] => :sec_corr_bit_2
  port [:sec, :stb_cparity] => :stb_cparity
  port [:sec, :sec_st_sz_dw_std_le_b] => :sec_st_sz_dw_std_le_b
  port [:sec, :sec_st_sz_dw_le_not_ie_b] => :sec_st_sz_dw_le_not_ie_b
  port [:sec, :sec_st_sz_dw_be_not_ie_b] => :sec_st_sz_dw_be_not_ie_b
  port [:sec, :sec_st_sz_word_le_not_ie_b] => :sec_st_sz_word_le_not_ie_b
  port [:sec, :sec_st_sz_word_be_not_ie_b] => :sec_st_sz_word_be_not_ie_b
  port [:sec, :sec_st_sz_hw_le_not_ie_b] => :sec_st_sz_hw_le_not_ie_b
  port [:sec, :sec_st_sz_hw_be_not_ie_b] => :sec_st_sz_hw_be_not_ie_b
  port [:sec, :sec_st_sz_dw_le_if_ie_b] => :sec_st_sz_dw_le_if_ie_b
  port [:sec, :sec_st_sz_dw_be_if_ie_b] => :sec_st_sz_dw_be_if_ie_b
  port [:sec, :sec_st_sz_word_le_if_ie_b] => :sec_st_sz_word_le_if_ie_b
  port [:sec, :sec_st_sz_word_be_if_ie_b] => :sec_st_sz_word_be_if_ie_b
  port [:sec, :sec_st_sz_hw_le_if_ie_b] => :sec_st_sz_hw_le_if_ie_b
  port [:sec, :sec_st_sz_hw_be_if_ie_b] => :sec_st_sz_hw_be_if_ie_b
  port [:sec, :sec_st_sz_byte_b] => :sec_st_sz_byte_b
  port :l2clk => [:sec, :l2clk]
  port :sec_scanin => [:sec, :scan_in]
  port :tcu_pce_ov => [:sec, :tcu_pce_ov]
  port :tcu_scan_en => [:sec, :tcu_scan_en]
  port :spc_aclk => [:sec, :spc_aclk]
  port :spc_bclk => [:sec, :spc_bclk]
  port [:sec, :scan_out] => :sec_scanout

  instance :sed, LsuSedDp
  port :sbc_ramout_clken => [:sed, :sbc_ramout_clken]
  port :sbc_diag_wptr_w3 => [:sed, :sbc_diag_wptr_w3]
  port :sbc_inv_ecc => [:sed, :sbc_inv_ecc]
  port :stb_ram_rd_data => [:sed, :stb_ram_rd_data]
  port :sec_corr_bit => [:sed, :sec_corr_bit]
  port :stb_ram_rd_ecc => [:sed, :stb_ram_rd_ecc]
  port :stb_ram_rd_cparity => [:sed, :stb_ram_rd_cparity]
  port :stb_ram_rd_ctl => [:sed, :stb_ram_rd_ctl]
  port :sbd_st_data_b => [:sed, :sbd_st_data_b]
  port :stb_cam_data_rep0 => [:sed, :stb_cam_data]
  port :dcc_stb_data_rd_w3 => [:sed, :dcc_stb_data_rd_w3]
  port :dcc_stb_ecc_rd_w3 => [:sed, :dcc_stb_ecc_rd_w3]
  port :dcc_stb_ctl_rd_w3 => [:sed, :dcc_stb_ctl_rd_w3]
  port :dcc_stb_addr_sel_w3 => [:sed, :dcc_stb_addr_sel_w3]
  port :dcc_stb_ptr_rd_w3 => [:sed, :dcc_stb_ptr_rd_w3]
  port :sbc_mbi_run => [:sed, :mbi_run]
  port :mbi_wdata => [:sed, :mbi_wdata]
  port :bist_cmp_data_rep0 => [:sed, :bist_cmp_data]
  port [:sed, :stb_ram_data] => :sed_stb_ram_data
  port [:sed, :stb_ram_data_corr] => :sed_stb_ram_data_corr
  port [:sed, :stb_ram_ctl] => :sed_stb_ram_ctl
  port [:sed, :stb_ram_cparity] => :stb_ram_cparity
  port [:sed, :sed_ecc_b] => :sed_sed_ecc_b
  port [:sed, :sed_c1_lo] => :sed_sed_c1_lo
  port [:sed, :sed_c1_hi] => :sed_sed_c1_hi
  port [:sed, :sed_c2_lo] => :sed_sed_c2_lo
  port [:sed, :sed_c2_hi] => :sed_sed_c2_hi
  port [:sed, :sed_c4_lo] => :sed_sed_c4_lo
  port [:sed, :sed_c4_hi] => :sed_sed_c4_hi
  port [:sed, :sed_c8_lo] => :sed_sed_c8_lo
  port [:sed, :sed_c8_hi] => :sed_sed_c8_hi
  port [:sed, :sed_c16_lo] => :sed_sed_c16_lo
  port [:sed, :sed_c16_hi] => :sed_sed_c16_hi
  port [:sed, :sed_cf_lo] => :sed_sed_cf_lo
  port [:sed, :sed_cf_hi] => :sed_sed_cf_hi
  port [:sed, :sed_c32_hi] => :sed_c32_hi
  port [:sed, :sed_c32_lo] => :sed_c32_lo
  port [:sed, :stb_ldxa_asi_data_w] => :sed_stb_ldxa_asi_data_w
  port [:sed, :sed_bist_cmp_0] => :sed_bist_cmp_0
  port [:sed, :sed_bist_cmp_1] => :sed_bist_cmp_1
  port [:sed, :sed_bist_cmp_2] => :sed_bist_cmp_2
  port [:sed, :sed_bist_cmp_3] => :sed_bist_cmp_3
  port :l2clk => [:sed, :l2clk]
  port :sed_scanin => [:sed, :scan_in]
  port :tcu_pce_ov => [:sed, :tcu_pce_ov]
  port :tcu_se_scancollar_out => [:sed, :tcu_se_scancollar_out]
  port :spc_aclk => [:sed, :spc_aclk]
  port :spc_bclk => [:sed, :spc_bclk]
  port [:sed, :scan_out] => :sed_scanout

  instance :sbd, LsuSbdDp
  port :const_cpuid => [:sbd, :const_cpuid]
  port :sbd_lsu_va_m => [:sbd, :lsu_va_m]
  port :exu_lsu_store_data_e_rep0 => [:sbd, :exu_lsu_store_data_e]
  port :fgu_lsu_fst_data_fx1 => [:sbd, :fgu_lsu_fst_data_fx1]
  port :tlb_pgnum_crit => [:sbd, :tlb_pgnum_crit]
  port :tlb_tte_ie_b => [:sbd, :tlb_tte_ie_b]
  port :sbc_st_int_sel_m => [:sbd, :sbc_st_int_sel_m]
  port :sbc_bst_offset => [:sbd, :sbc_bst_offset]
  port :sbc_bst_in_prog_m => [:sbd, :sbc_bst_in_prog_m]
  port :sbc_load_bst_addr => [:sbd, :sbc_load_bst_addr]
  port :sec_st_sz_dw_std_le_b => [:sbd, :sec_st_sz_dw_std_le_b]
  port :sec_st_sz_dw_le_not_ie_b => [:sbd, :sec_st_sz_dw_le_not_ie_b]
  port :sec_st_sz_dw_be_not_ie_b => [:sbd, :sec_st_sz_dw_be_not_ie_b]
  port :sec_st_sz_word_le_not_ie_b => [:sbd, :sec_st_sz_word_le_not_ie_b]
  port :sec_st_sz_word_be_not_ie_b => [:sbd, :sec_st_sz_word_be_not_ie_b]
  port :sec_st_sz_hw_le_not_ie_b => [:sbd, :sec_st_sz_hw_le_not_ie_b]
  port :sec_st_sz_hw_be_not_ie_b => [:sbd, :sec_st_sz_hw_be_not_ie_b]
  port :sec_st_sz_dw_le_if_ie_b => [:sbd, :sec_st_sz_dw_le_if_ie_b]
  port :sec_st_sz_dw_be_if_ie_b => [:sbd, :sec_st_sz_dw_be_if_ie_b]
  port :sec_st_sz_word_le_if_ie_b => [:sbd, :sec_st_sz_word_le_if_ie_b]
  port :sec_st_sz_word_be_if_ie_b => [:sbd, :sec_st_sz_word_be_if_ie_b]
  port :sec_st_sz_hw_le_if_ie_b => [:sbd, :sec_st_sz_hw_le_if_ie_b]
  port :sec_st_sz_hw_be_if_ie_b => [:sbd, :sec_st_sz_hw_be_if_ie_b]
  port :sec_st_sz_byte_b => [:sbd, :sec_st_sz_byte_b]
  port :dcc_tid_m => [:sbd, :dcc_tid_m]
  port :dcc_asi_m => [:sbd, :dcc_asi_m]
  port :dcc_sbd_e_clken => [:sbd, :dcc_sbd_e_clken]
  port :dcc_sbd_m_clken => [:sbd, :dcc_sbd_m_clken]
  port :dcc_std_inst_m => [:sbd, :dcc_std_inst_m]
  port :dcc_fp32b_sel_m => [:sbd, :dcc_fp32b_sel_m]
  port :dcc_asi_iomap_m => [:sbd, :dcc_asi_iomap_m]
  port :dcc_cache_diag_wr_m => [:sbd, :dcc_cache_diag_wr_m]
  port :dcc_demap_asi_m => [:sbd, :dcc_demap_asi_m]
  port :dcc_ldstub_inst_m => [:sbd, :dcc_ldstub_inst_m]
  port :sbd_stb_cam_data => [:sbd, :stb_cam_data]
  port :dcs_memref_m => [:sbd, :dcs_memref_m]
  port :sbc_mbi_run => [:sbd, :mbi_run]
  port :mbi_cambist_run => [:sbd, :mbi_cambist_run]
  port :mbi_wdata => [:sbd, :mbi_wdata]
  port :mbi_ptag_data => [:sbd, :mbi_ptag_data]
  port :mbi_init_to_zero => [:sbd, :mbi_init_to_zero]
  port :mbi_cambist_shift => [:sbd, :mbi_cambist_shift]
  port [:sbd, :sbd_st_data_b] => :sbd_sbd_st_data_b
  port [:sbd, :sbd_st_data2_b] => :sbd_sbd_st_data2_b
  port [:sbd, :sbd_st_datab_b] => :sbd_sbd_st_datab_b
  port [:sbd, :sbd_st_predata_b] => :sbd_sbd_st_predata_b
  port [:sbd, :sbd_st_addr_b] => :sbd_sbd_st_addr_b
  port [:sbd, :stb_st_addr_m] => :sbd_stb_st_addr_m
  port [:sbd, :stb_st_addr_b] => :sbd_stb_st_addr_b
  port :l2clk => [:sbd, :l2clk]
  port :sbd_scanin => [:sbd, :scan_in]
  port :tcu_pce_ov => [:sbd, :tcu_pce_ov]
  port :tcu_scan_en => [:sbd, :tcu_scan_en]
  port :spc_aclk => [:sbd, :spc_aclk]
  port :spc_bclk => [:sbd, :spc_bclk]
  port [:sbd, :scan_out] => :sbd_scanout

  instance :stb_cam, N2StbCm64x45Cust
  port :stb_cam_stb_cam_rw_ptr => [:stb_cam, :stb_cam_rw_ptr]
  port :stb_cam_stb_cam_rw_tid => [:stb_cam, :stb_cam_rw_tid]
  port :sbc_cam_wptr_vld_m => [:stb_cam, :stb_cam_wptr_vld]
  port :sbc_cam_rptr_vld => [:stb_cam, :stb_cam_rptr_vld]
  port :stb_cam_stb_camwr_data => [:stb_cam, :stb_camwr_data]
  port :dcc_stb_cam_vld_m => [:stb_cam, :stb_cam_vld]
  port :sbc_cam_tid => [:stb_cam, :stb_cam_cm_tid]
  port :stb_cam_line_en_b => [:stb_cam, :stb_cam_line_en]
  port :dcc_stb_quad_ld_cam => [:stb_cam, :stb_quad_ld_cam]
  port [:stb_cam, :stb_rdata_ramc] => :stb_cam_stb_rdata_ramc
  port [:stb_cam, :stb_ld_partial_raw] => :stb_ld_part_raw
  port [:stb_cam, :stb_cam_hit_ptr] => :stb_cam_stb_cam_hit_ptr
  port [:stb_cam, :stb_cam_hit] => :stb_cam_hit
  port [:stb_cam, :stb_cam_mhit] => :stb_cam_mhit
  port :l2clk => [:stb_cam, :l2clk]
  port :stb_cam_scanin => [:stb_cam, :scan_in]
  port :tcu_pce_ov => [:stb_cam, :tcu_pce_ov]
  port :tcu_aclk => [:stb_cam, :tcu_aclk]
  port :tcu_bclk => [:stb_cam, :tcu_bclk]
  port :tcu_scan_en => [:stb_cam, :tcu_scan_en]
  port :tcu_se_scancollar_in => [:stb_cam, :tcu_se_scancollar_in]
  port :tcu_se_scancollar_out => [:stb_cam, :tcu_se_scancollar_out]
  port :tcu_array_wr_inhibit => [:stb_cam, :tcu_array_wr_inhibit]
  port :pce => [:stb_cam, :pce]
  port [:stb_cam, :scan_out] => :stb_cam_scanout

  instance :stb_ram, N2ComDp64x84Cust
  port :sbc_ram_wptr => [:stb_ram, :wr_adr]
  port :sbc_ram_wptr_vld_b => [:stb_ram, :wr_en]
  port :sbc_ram_rptr => [:stb_ram, :rd_adr]
  port :sbc_ram_rptr_vld => [:stb_ram, :rd_en]
  port :stb_ram_din => [:stb_ram, :din]
  port [:stb_ram, :dout] => :stb_ram_dout_2
  port :l2clk => [:stb_ram, :rdclk]
  port :l2clk => [:stb_ram, :wrclk]
  port :stb_ram_scanin => [:stb_ram, :scan_in]
  port :tcu_pce_ov => [:stb_ram, :tcu_pce_ov]
  port :tcu_aclk => [:stb_ram, :tcu_aclk]
  port :tcu_bclk => [:stb_ram, :tcu_bclk]
  port :tcu_array_wr_inhibit => [:stb_ram, :tcu_array_wr_inhibit]
  port :tcu_se_scancollar_in => [:stb_ram, :tcu_se_scancollar_in]
  port :bist_clk_mux_sel => [:stb_ram, :bist_clk_mux_sel]
  port :rd_pce => [:stb_ram, :rd_pce]
  port :wr_pce => [:stb_ram, :wr_pce]
  port [:stb_ram, :scan_out] => :stb_ram_scanout

  instance :dta, N2DtaSp1920bCust
  port :exu_lsu_address_e_rep0 => [:dta, :index0_x]
  port :dcc_dta_fill_addr_e => [:dta, :index1_x]
  port :dcc_dta_index1_sel_e => [:dta, :index_sel_x]
  port :dcc_dta_fill_way_e => [:dta, :wrway_x]
  port :dcc_dta_rvld_e => [:dta, :rdreq_x]
  port :dcc_dta_wvld_e => [:dta, :wrreq_x]
  port :dta_wrtag_x => [:dta, :wrtag_x]
  port :dta_clken => [:dta, :dta_clken]
  port [:dta, :rdtag_w0_y] => :dta_rdtag_w0_y
  port [:dta, :rdtag_w1_y] => :dta_rdtag_w1_y
  port [:dta, :rdtag_w2_y] => :dta_rdtag_w2_y
  port [:dta, :rdtag_w3_y] => :dta_rdtag_w3_y
  port :l2clk => [:dta, :l2clk]
  port :dta_scanin => [:dta, :scan_in]
  port :tcu_pce_ov => [:dta, :tcu_pce_ov]
  port :tcu_aclk => [:dta, :tcu_aclk]
  port :tcu_bclk => [:dta, :tcu_bclk]
  port :tcu_se_scancollar_in => [:dta, :tcu_se_scancollar_in]
  port :tcu_scan_en => [:dta, :tcu_scan_en]
  port :tcu_array_wr_inhibit => [:dta, :tcu_array_wr_inhibit]
  port [:dta, :scan_out] => :dta_scanout

  instance :dva, N2DvaDp32x32Cust
  port :l2clk => [:dva, :l2clk]
  port :tcu_pce_ov => [:dva, :tcu_pce_ov]
  port :tcu_se_scancollar_in => [:dva, :tcu_se_scancollar_in]
  port :tcu_scan_en => [:dva, :tcu_scan_en]
  port :tcu_array_wr_inhibit => [:dva, :tcu_array_wr_inhibit]
  port :tcu_aclk => [:dva, :tcu_aclk]
  port :tcu_bclk => [:dva, :tcu_bclk]
  port :pce => [:dva, :pce]
  port :dva_scanin => [:dva, :scan_in]
  port :tgc_dva_rd_addr_e => [:dva, :rd_addr]
  port :dcc_dva_wr_addr_e => [:dva, :wr_addr]
  port :tgc_dva_din => [:dva, :din]
  port :dva_bit_wen => [:dva, :bit_wen]
  port :dcc_dva_rvld_e => [:dva, :rd_en]
  port :dcc_dva_wvld_e => [:dva, :wr_en]
  port [:dva, :dout] => :dva_dout
  port [:dva, :scan_out] => :dva_scanout

  instance :tgc, LsuTgcCtl
  port :dva_valid_m => [:tgc, :dva_valid_m]
  port :dva_valid2_m => [:tgc, :dva_valid2_m]
  port :tgc_lsu_va_m => [:tgc, :lsu_va_m]
  port :tgc_lsu_va_b12to11_m => [:tgc, :lsu_va_b12to11_m]
  port :tgc_exu_lsu_address_e => [:tgc, :exu_lsu_address_e]
  port :dcc_ld_inst_vld_m => [:tgc, :dcc_ld_inst_vld_m]
  port :dcc_dva_din_e => [:tgc, :dcc_dva_din_e]
  port :dcc_dva_din2_e => [:tgc, :dcc_dva_din2_e]
  port :tgd_bist_compare => [:tgc, :tgd_bist_compare]
  port [:tgc, :tgc_cache_way_vld_m] => :tgc_tgc_cache_way_vld_m
  port [:tgc, :tgc_cache_way_vld2_m] => :tgc_tgc_cache_way_vld2_m
  port [:tgc, :tgc_verr_b] => :tgc_tgc_verr_b
  port [:tgc, :tgc_way_sel_m] => :tgc_tgc_way_sel_m
  port [:tgc, :tgc_dva_rd_addr_e] => :tgc_tgc_dva_rd_addr_e
  port [:tgc, :tgc_dva_din] => :tgc_tgc_dva_din
  port [:tgc, :lsu_mbi_dva_fail] => :lsu_mbi_dva_fail
  port [:tgc, :lsu_mbi_dta_fail] => :lsu_mbi_dta_fail
  port [:tgc, :lsu_mbi_dtb_fail] => :lsu_mbi_dtb_fail
  port :mbi_run => [:tgc, :mbi_run]
  port :mbi_cambist_run => [:tgc, :mbi_cambist_run]
  port :mbi_wdata => [:tgc, :mbi_wdata]
  port :mbi_cmpsel => [:tgc, :mbi_cmpsel]
  port :mbi_addr => [:tgc, :mbi_addr]
  port :mbi_dta_read_en => [:tgc, :mbi_dta_read_en]
  port :mbi_dva_read_en => [:tgc, :mbi_dva_read_en]
  port :mbi_dtb_read_en => [:tgc, :mbi_dtb_read_en]
  port [:tgc, :bist_wdata_1] => :tgc_bist_wdata_1
  port [:tgc, :bist_cmp_data] => :tgc_bist_cmp_data
  port [:tgc, :bist_cmpsel_1] => :tgc_bist_cmpsel_1
  port [:tgc, :bist_cmpsel_2] => :bist_cmpsel_2
  port [:tgc, :bist_addr_1] => :tgc_bist_addr_1
  port [:tgc, :bist_dta_cmp_en] => :bist_dta_cmp_en
  port :l2clk => [:tgc, :l2clk]
  port :tgc_scanin => [:tgc, :scan_in]
  port :tcu_pce_ov => [:tgc, :tcu_pce_ov]
  port :tcu_scan_en => [:tgc, :tcu_scan_en]
  port :spc_aclk => [:tgc, :spc_aclk]
  port :spc_bclk => [:tgc, :spc_bclk]
  port [:tgc, :scan_out] => :tgc_scanout
  port :lsu_lsu_pmen => [:tgc, :lsu_lsu_pmen]

  instance :tgd, LsuTgdDp
  port :dta_rdata_w0_m => [:tgd, :dta_rdata_w0_m]
  port :dta_rdata_w1_m => [:tgd, :dta_rdata_w1_m]
  port :dta_rdata_w2_m => [:tgd, :dta_rdata_w2_m]
  port :dta_rdata_w3_m => [:tgd, :dta_rdata_w3_m]
  port :tgc_cache_way_vld_m => [:tgd, :tgc_cache_way_vld_m]
  port :tgc_cache_way_vld2_m => [:tgd, :tgc_cache_way_vld2_m]
  port :tgc_way_sel_m => [:tgd, :tgc_way_sel_m]
  port :dcs_watchpoint_m => [:tgd, :dcs_watchpoint_m]
  port :dcs_context0_e => [:tgd, :dcs_context0_e]
  port :dcs_context1_e => [:tgd, :dcs_context1_e]
  port :dcc_rd_dt_diag_m => [:tgd, :dcc_rd_dt_diag_m]
  port :dcc_rd_dt_diag_b => [:tgd, :dcc_rd_dt_diag_b]
  port :dcc_tlb_tag0_read_b => [:tgd, :dcc_tlb_tag0_read_b]
  port :dcc_tlb_tag1_read_b => [:tgd, :dcc_tlb_tag1_read_b]
  port :dcc_tlb_data_read_b => [:tgd, :dcc_tlb_data_read_b]
  port :dcc_ld_inst_vld_m => [:tgd, :dcc_ld_inst_vld_m]
  port :dcc_ldst_m_clken => [:tgd, :dcc_ldst_m_clken]
  port :tlb_pgnum => [:tgd, :tlb_pgnum]
  port :tlb_tte_data => [:tgd, :tlb_tte_data]
  port :tlb_tte_tag => [:tgd, :tlb_tte_tag]
  port :tlb_tte_u_bit => [:tgd, :tlb_tte_u_bit]
  port :tlb_cam_hit => [:tgd, :tlb_cam_hit]
  port :tlb_context0_hit => [:tgd, :tlb_context0_hit]
  port :tlb_cam_mhit => [:tgd, :tlb_cam_mhit]
  port :tld_prty_256m => [:tgd, :tld_prty_256m]
  port :tld_prty_4m => [:tgd, :tld_prty_4m]
  port :tld_prty_64k => [:tgd, :tld_prty_64k]
  port :tld_prty_8k => [:tgd, :tld_prty_8k]
  port :tld_prty_ctxt0 => [:tgd, :tld_prty_ctxt0]
  port :tld_prty_ctxt1 => [:tgd, :tld_prty_ctxt1]
  port :tld_tag_c0 => [:tgd, :tld_tag_c0]
  port :tld_tag_c1 => [:tgd, :tld_tag_c1]
  port :tlc_sel_tte_tag => [:tgd, :tlc_sel_tte_tag]
  port :tlc_sel_demap_tag_c0 => [:tgd, :tlc_sel_demap_tag_c0]
  port :tlc_sel_demap_tag_c1 => [:tgd, :tlc_sel_demap_tag_c1]
  port :bist_cmp_data => [:tgd, :bist_cmp_data]
  port :bist_dta_cmp_en => [:tgd, :bist_dta_cmp_en]
  port :bist_cmpsel_2 => [:tgd, :bist_cmpsel_2]
  port :tgd_lsu_va_m => [:tgd, :lsu_va_m]
  port [:tgd, :tgd_w0_parity_b] => :tgd_w0_parity_b
  port [:tgd, :tgd_w1_parity_b] => :tgd_w1_parity_b
  port [:tgd, :tgd_w2_parity_b] => :tgd_w2_parity_b
  port [:tgd, :tgd_w3_parity_b] => :tgd_w3_parity_b
  port [:tgd, :dta_rdata_w0_rep] => :tgd_dta_rdata_w0_rep
  port [:tgd, :dta_rdata_w1_rep] => :tgd_dta_rdata_w1_rep
  port [:tgd, :dta_rdata_w2_rep] => :tgd_dta_rdata_w2_rep
  port [:tgd, :dta_rdata_w3_rep] => :tgd_dta_rdata_w3_rep
  port [:tgd, :tgd_prty_256m_b] => :tgd_prty_256m_b
  port [:tgd, :tgd_prty_4m_b] => :tgd_prty_4m_b
  port [:tgd, :tgd_prty_64k_b] => :tgd_prty_64k_b
  port [:tgd, :tgd_prty_8k_b] => :tgd_prty_8k_b
  port [:tgd, :tgd_prty_ctxt0_b] => :tgd_prty_ctxt0_b
  port [:tgd, :tgd_prty_ctxt1_b] => :tgd_prty_ctxt1_b
  port [:tgd, :tgd_va_wp_47_16] => :tgd_va_wp_47_16
  port [:tgd, :tgd_va_wp_15_3] => :tgd_va_wp_15_3
  port [:tgd, :tgd_pa_wp_39_16] => :tgd_pa_wp_39_16
  port [:tgd, :tgd_pa_wp_15_3] => :tgd_pa_wp_15_3
  port [:tgd, :tgd_tag_c0] => :tgd_tgd_tag_c0
  port [:tgd, :tgd_tag_c1] => :tgd_tgd_tag_c1
  port [:tgd, :tlb_tag_parity] => :tlb_tag_parity
  port [:tgd, :tlb_pgsize] => :tgd_tlb_pgsize
  port [:tgd, :tlb_tte_nfo_b] => :tlb_tte_nfo_b
  port [:tgd, :tlb_tte_ie_b] => :tlb_tte_ie_b
  port [:tgd, :tlb_tte_cp_b] => :tlb_tte_cp_b
  port [:tgd, :tlb_tte_ebit_b] => :tlb_tte_ebit_b
  port [:tgd, :tlb_tte_pbit_b] => :tlb_tte_pbit_b
  port [:tgd, :tlb_tte_wbit_b] => :tlb_tte_wbit_b
  port [:tgd, :tgd_ldxa_asi_data_b] => :tgd_tgd_ldxa_asi_data_b
  port [:tgd, :tgd_bist_compare] => :tgd_bist_compare
  port [:tgd, :lsu_mbi_tlb_data_cmp] => :lsu_mbi_tlb_data_cmp
  port [:tgd, :lsu_mbi_tlb_cam_hit] => :lsu_mbi_tlb_cam_hit
  port [:tgd, :lsu_mbi_tlb_cam_mhit] => :lsu_mbi_tlb_cam_mhit
  port [:tgd, :lsu_mbi_tlb_ctxt0_hit] => :lsu_mbi_tlb_ctxt0_hit
  port [:tgd, :lsu_mbi_tlb_valid] => :lsu_mbi_tlb_valid
  port [:tgd, :lsu_mbi_tlb_used] => :lsu_mbi_tlb_used
  port :l2clk => [:tgd, :l2clk]
  port :tgd_scanin => [:tgd, :scan_in]
  port :tcu_pce_ov => [:tgd, :tcu_pce_ov]
  port :tcu_scan_en => [:tgd, :tcu_scan_en]
  port :tcu_se_scancollar_out => [:tgd, :tcu_se_scancollar_out]
  port :spc_aclk => [:tgd, :spc_aclk]
  port :spc_bclk => [:tgd, :spc_bclk]
  port [:tgd, :scan_out] => :tgd_scanout

  instance :tlb, N2TlbTl128x59Cust
  port :l2clk => [:tlb, :l2clk]
  port :tlb_scanin => [:tlb, :scan_in]
  port :tcu_pce_ov => [:tlb, :tcu_pce_ov]
  port :pce => [:tlb, :pce]
  port :tcu_aclk => [:tlb, :tcu_aclk]
  port :tcu_bclk => [:tlb, :tcu_bclk]
  port :tcu_se_scancollar_in => [:tlb, :tcu_se_scancollar_in]
  port :tcu_se_scancollar_out => [:tlb, :tcu_se_scancollar_out]
  port :tcu_array_wr_inhibit => [:tlb, :tcu_array_wr_inhibit]
  port :tcu_scan_en => [:tlb, :tcu_scan_en]
  port :tlc_dis_clr_ubit => [:tlb, :disable_clear_ubit]
  port [:tlb, :scan_out] => :tlb_scanout
  port :dcc_tlb_bypass => [:tlb, :tlb_bypass]
  port :tlc_wr_u_en => [:tlb, :tlb_wr_vld]
  port :dcc_tlb_rd_e => [:tlb, :tlb_rd_vld]
  port :dcc_tlb_lookup => [:tlb, :tlb_cam_vld]
  port :tld_rw_index => [:tlb, :tlb_rw_index]
  port :tlc_rw_index_vld => [:tlb, :tlb_rw_index_vld]
  port :tlc_demap => [:tlb, :tlb_demap]
  port :tlc_demap_context => [:tlb, :tlb_demap_context]
  port :tlc_demap_all => [:tlb, :tlb_demap_all]
  port :tlc_demap_real => [:tlb, :tlb_demap_real]
  port :tlb_tte_tag_2 => [:tlb, :tte_tag]
  port :tte_ubit => [:tlb, :tte_ubit]
  port :tld_tag_mask => [:tlb, :tte_page_size_mask]
  port :tld_data => [:tlb, :tte_data]
  port :tlb_tlb_va => [:tlb, :tlb_va]
  port :dta_rdata_w0_rep => [:tlb, :cache_ptag_w0]
  port :dta_rdata_w1_rep => [:tlb, :cache_ptag_w1]
  port :dta_rdata_w2_rep => [:tlb, :cache_ptag_w2]
  port :dta_rdata_w3_rep => [:tlb, :cache_ptag_w3]
  port :tgc_cache_way_vld_m => [:tlb, :cache_set_vld]
  port [:tlb, :cache_way_hit] => :tlb_cache_way_hit
  port [:tlb, :cache_hit] => :tlb_cache_hit_b
  port [:tlb, :tlb_cam_hit] => :tlb_cam_hit
  port [:tlb, :tlb_cam_mhit] => :tlb_cam_mhit
  port [:tlb, :tlb_context0_hit] => :tlb_context0_hit
  port [:tlb, :tlb_pgnum_crit] => :tlb_tlb_pgnum_crit
  port [:tlb, :tlb_pgnum] => :tlb_tlb_pgnum
  port [:tlb, :tlb_tte_data] => :tlb_tlb_tte_data
  port [:tlb, :tlb_tte_tag] => :tlb_tlb_tte_tag
  port [:tlb, :tlb_tte_u_bit] => :tlb_tte_u_bit
  port [:tlb, :tlb_tte_data_parity] => :tlb_tte_data_parity

  instance :tld, LsuTldDp
  port :l2clk => [:tld, :l2clk]
  port :tld_scanin => [:tld, :scan_in]
  port :tcu_pce_ov => [:tld, :tcu_pce_ov]
  port :tcu_scan_en => [:tld, :tcu_scan_en]
  port :tcu_se_scancollar_in => [:tld, :tcu_se_scancollar_in]
  port :spc_aclk => [:tld, :spc_aclk]
  port :spc_bclk => [:tld, :spc_bclk]
  port :exu_lsu_address_e => [:tld, :exu_lsu_address_e]
  port :tld_default_tag => [:tld, :default_tag]
  port :tlc_sel_write_tag => [:tld, :tlc_sel_write_tag]
  port :tlc_sel_dm_tag => [:tld, :tlc_sel_dm_tag]
  port :tlc_sel_wr_dm_bist => [:tld, :tlc_sel_wr_dm_bist]
  port :tlc_write_next => [:tld, :tlc_write_next]
  port :tlc_tte0_clken => [:tld, :tlc_tte0_clken]
  port :tlc_tte1_clken => [:tld, :tlc_tte1_clken]
  port :tlc_tag_error_inj => [:tld, :tlc_tag_error_inj]
  port :tlc_data_error_inj => [:tld, :tlc_data_error_inj]
  port :tlu_tte => [:tld, :tlu_tte]
  port :tlc_mbi_run => [:tld, :tlc_mbi_run]
  port :mbi_wdata => [:tld, :mbi_wdata]
  port :tld_mbi_addr => [:tld, :mbi_addr]
  port :mbi_cambist_run => [:tld, :mbi_cambist_run]
  port :mbi_cambist_shift => [:tld, :mbi_cambist_shift]
  port :mbi_init_to_zero => [:tld, :mbi_init_to_zero]
  port :mbi_dtb_write_en => [:tld, :mbi_dtb_write_en]
  port :mbi_repl_write => [:tld, :mbi_repl_write]
  port :mbi_dis_clr_ubit => [:tld, :mbi_dis_clr_ubit]
  port :mbi_dtb_demap_en => [:tld, :mbi_dtb_demap_en]
  port :mbi_demap_type => [:tld, :mbi_demap_type]
  port [:tld, :tld_mbi_dtb_write_en] => :tld_mbi_dtb_write_en
  port [:tld, :tld_mbi_repl_write] => :tld_mbi_repl_write
  port [:tld, :tld_mbi_dis_clr_ubit] => :tld_mbi_dis_clr_ubit
  port [:tld, :tld_mbi_dtb_demap_en] => :tld_mbi_dtb_demap_en
  port [:tld, :tld_mbi_demap_type] => :tld_tld_mbi_demap_type
  port :tgd_tag_c0 => [:tld, :tgd_tag_c0]
  port :tgd_tag_c1 => [:tld, :tgd_tag_c1]
  port [:tld, :scan_out] => :tld_scanout
  port [:tld, :tld_ubit] => :tld_ubit
  port [:tld, :tld_tag_pid] => :tld_tld_tag_pid
  port [:tld, :tld_tag_c0] => :tld_tld_tag_c0
  port [:tld, :tld_tag_c1] => :tld_tld_tag_c1
  port [:tld, :tld_tag_real] => :tld_tag_real
  port [:tld, :tld_tag_valid] => :tld_tag_valid
  port [:tld, :tld_tag_mask] => :tld_tld_tag_mask
  port [:tld, :tld_data] => :tld_tld_data
  port [:tld, :tld_demap_control0] => :tld_tld_demap_control0
  port [:tld, :tld_demap_control1] => :tld_tld_demap_control1
  port [:tld, :tld_use_secondary_context0] => :tld_use_secondary_context0
  port [:tld, :tld_tid] => :tld_tld_tid
  port [:tld, :tld_index_valid] => :tld_index_valid
  port [:tld, :tld_rw_index] => :tld_tld_rw_index
  port [:tld, :tld_prty_256m] => :tld_prty_256m
  port [:tld, :tld_prty_4m] => :tld_prty_4m
  port [:tld, :tld_prty_64k] => :tld_prty_64k
  port [:tld, :tld_prty_8k] => :tld_prty_8k
  port [:tld, :tld_prty_ctxt0] => :tld_prty_ctxt0
  port [:tld, :tld_prty_ctxt1] => :tld_prty_ctxt1
  port [:tld, :tld_va_m_eq_zero] => :tld_va_m_eq_zero
  port [:tld, :lsu_va_m] => :tld_lsu_va_m
  port [:tld, :lsu_mmu_va_m] => :tld_lsu_mmu_va_m
  port [:tld, :lsu_exu_address_e] => :tld_lsu_exu_address_e

  instance :tlc, LsuTlcCtl
  port :l2clk => [:tlc, :l2clk]
  port :tlc_scanin => [:tlc, :scan_in]
  port :tcu_pce_ov => [:tlc, :tcu_pce_ov]
  port :tcu_scan_en => [:tlc, :tcu_scan_en]
  port :spc_aclk => [:tlc, :spc_aclk]
  port :spc_bclk => [:tlc, :spc_bclk]
  port :mmu_dtlb_reload => [:tlc, :mmu_dtlb_reload]
  port :tld_demap_control0 => [:tlc, :tld_demap_control0]
  port :tld_demap_control1 => [:tlc, :tld_demap_control1]
  port :tld_use_secondary_context0 => [:tlc, :tld_use_secondary_context0]
  port :tld_index_valid => [:tlc, :tld_index_valid]
  port :lsu_lsu_pmen_ => [:tlc, :lsu_lsu_pmen_]
  port :tlc_lsu_asi_error_inject_b31 => [:tlc, :lsu_asi_error_inject_b31]
  port :tlc_lsu_asi_error_inject_b27 => [:tlc, :lsu_asi_error_inject_b27]
  port :tlc_lsu_asi_error_inject_b26 => [:tlc, :lsu_asi_error_inject_b26]
  port :dcc_tlb_rw_index_e => [:tlc, :dcc_tlb_rw_index_e]
  port :lbist_run => [:tlc, :lbist_run]
  port :mbi_run => [:tlc, :mbi_run]
  port :tld_mbi_dtb_write_en => [:tlc, :mbi_dtb_write_en]
  port :tld_mbi_repl_write => [:tlc, :mbi_repl_write]
  port :tld_mbi_dis_clr_ubit => [:tlc, :mbi_dis_clr_ubit]
  port :mbi_cambist_run => [:tlc, :mbi_cambist_run]
  port :tld_mbi_dtb_demap_en => [:tlc, :mbi_dtb_demap_en]
  port :tld_mbi_demap_type => [:tlc, :mbi_demap_type]
  port [:tlc, :scan_out] => :tlc_scanout
  port [:tlc, :tlc_wr_u_en] => :tlc_wr_u_en
  port [:tlc, :tlc_rw_index_vld] => :tlc_rw_index_vld
  port [:tlc, :tlc_demap] => :tlc_demap
  port [:tlc, :tlc_demap_context] => :tlc_demap_context
  port [:tlc, :tlc_demap_all] => :tlc_demap_all
  port [:tlc, :tlc_demap_real] => :tlc_demap_real
  port [:tlc, :tlc_sel_demap_tag_c0] => :tlc_sel_demap_tag_c0
  port [:tlc, :tlc_sel_demap_tag_c1] => :tlc_sel_demap_tag_c1
  port [:tlc, :tlc_sel_write_tag] => :tlc_sel_write_tag
  port [:tlc, :tlc_sel_dm_tag] => :tlc_sel_dm_tag
  port [:tlc, :tlc_sel_wr_dm_bist] => :tlc_sel_wr_dm_bist
  port [:tlc, :tlc_sel_tte_tag] => :tlc_sel_tte_tag
  port [:tlc, :tlc_use_primary_context_c0] => :tlc_use_primary_context_c0
  port [:tlc, :tlc_use_secondary_context_c0] => :tlc_use_secondary_context_c0
  port [:tlc, :tlc_wr_or_demap] => :tlc_wr_or_demap
  port [:tlc, :tlc_write_next] => :tlc_write_next
  port [:tlc, :tlc_tte0_clken] => :tlc_tte0_clken
  port [:tlc, :tlc_tte1_clken] => :tlc_tte1_clken
  port [:tlc, :tlc_tag_error_inj] => :tlc_tag_error_inj
  port [:tlc, :tlc_data_error_inj] => :tlc_data_error_inj
  port [:tlc, :tlc_mbi_run] => :tlc_mbi_run
  port [:tlc, :tlc_dis_clr_ubit] => :tlc_dis_clr_ubit
  port [:tlc, :lsu_sel_lsu_addr_e] => :lsu_sel_lsu_addr_e

  instance :rep, LsuRepDp
  port :lmd_fill_or_byp_data_m => [:rep, :lmd_fill_or_byp_data_m]
  port [:rep, :lmd_fill_or_byp_data_m_rep1] => :rep_lmd_fill_or_byp_data_m_rep1
  port :stb_ram_data => [:rep, :stb_ram_data]
  port [:rep, :stb_ram_data_rep0] => :rep_stb_ram_data_rep0
  port :stb_cam_data => [:rep, :stb_cam_data]
  port [:rep, :stb_cam_data_rep0] => :rep_stb_cam_data_rep0
  port :sbd_st_data2_b => [:rep, :sbd_st_data2_b]
  port [:rep, :sbd_st_data2_b_rep0] => :rep_sbd_st_data2_b_rep0
  port :sbd_st_predata_b => [:rep, :sbd_st_predata_b]
  port [:rep, :sbd_st_predata_b_rep0] => :rep_sbd_st_predata_b_rep0
  port :bist_cmp_data => [:rep, :bist_cmp_data]
  port [:rep, :bist_cmp_data_rep0] => :rep_bist_cmp_data_rep0
  port :tlb_tte_ie_b => [:rep, :tlb_tte_ie_b]
  port [:rep, :tlb_tte_ie_b_rep00] => :tlb_tte_ie_b_rep00
  port [:rep, :tlb_tte_ie_b_rep01] => :tlb_tte_ie_b_rep01
  port :stb_cam_hit => [:rep, :stb_cam_hit]
  port [:rep, :stb_cam_hit_rep0] => :stb_cam_hit_rep0
  port :tlb_cache_way_hit_b => [:rep, :tlb_cache_way_hit_b]
  port [:rep, :cache_way_hit_top_b] => :rep_cache_way_hit_top_b
  port [:rep, :cache_way_hit_bot_b] => :rep_cache_way_hit_bot_b
  port :exu_lsu_store_data_e => [:rep, :exu_lsu_store_data_e]
  port [:rep, :exu_lsu_store_data_e_rep0] => :rep_exu_lsu_store_data_e_rep0
  port :rep_exu_lsu_address_e => [:rep, :exu_lsu_address_e]
  port [:rep, :exu_lsu_address_e_rep0] => :rep_exu_lsu_address_e_rep0

  behavior do
    tcu_aclk <= spc_aclk
    tcu_bclk <= spc_bclk
    pce <= lit(1, width: 1)
    rd_pce <= lit(1, width: 1)
    wr_pce <= lit(1, width: 1)
    bist_clk_mux_sel <= lit(0, width: 1)
    lsu_l15_cpkt <= spc_pcx_data_pa[129..104]
    lsu_l15_addr <= spc_pcx_data_pa[103..64]
    lsu_l15_data <= spc_pcx_data_pa[63..0]
    lsu_dc_pmen <= lsu_asi_pwr_mgmt[15]
    lsu_ic_pmen <= lsu_asi_pwr_mgmt[14]
    lsu_ifu_cmu_pmen <= lsu_asi_pwr_mgmt[13]
    lsu_ifu_ftu_pmen <= lsu_asi_pwr_mgmt[12]
    lsu_ifu_ibu_pmen <= lsu_asi_pwr_mgmt[11]
    lsu_dec_pmen <= lsu_asi_pwr_mgmt[10]
    lsu_pku_pmen <= lsu_asi_pwr_mgmt[9]
    lsu_lsu_pmen <= lsu_asi_pwr_mgmt[8]
    lsu_exu_pmen <= lsu_asi_pwr_mgmt[7]
    lsu_fgu_pmen <= lsu_asi_pwr_mgmt[6]
    lsu_tlu_pmen <= lsu_asi_pwr_mgmt[5]
    lsu_gkt_pmen <= lsu_asi_pwr_mgmt[4]
    lsu_spu_pmen <= lsu_asi_pwr_mgmt[3]
    lsu_mmu_pmen <= lsu_asi_pwr_mgmt[2]
    lsu_pmu_pmen <= lsu_asi_pwr_mgmt[1]
    lsu_misc_pmen <= lsu_asi_pwr_mgmt[0]
    dcache_bypass_e_ <= dcc_dca_bypass_e_
    dcache_clk_en_e <= dcc_dca_clk_en_e
    dcache_rclk_en_m <= dcc_dca_rclk_en_m
    dcache_wclk_en_e <= dcc_dca_wclk_en_e
    lsu_dcerr_sfar_g <= cat(lmd_fill_way_m, lmd_fill_addr_m)
    cpq_din <= cat(
      cid_cpq_wdata[127], cid_cpq_wdata[63], cid_cpq_wdata[126], cid_cpq_wdata[62],
      cid_cpq_wdata[125], cid_cpq_wdata[61], cid_cpq_wdata[124], cid_cpq_wdata[60],
      cid_cpq_wdata[123], cid_cpq_wdata[59], cid_cpq_wdata[122], cid_cpq_wdata[58],
      cid_cpq_wdata[121], cid_cpq_wdata[57], cid_cpq_wdata[120], cid_cpq_wdata[56],
      cid_cpq_wdata[119], cid_cpq_wdata[55], cid_cpq_wdata[118], cid_cpq_wdata[54],
      cid_cpq_wdata[117], cid_cpq_wdata[53], cid_cpq_wdata[116], cid_cpq_wdata[52],
      cid_cpq_wdata[115], cid_cpq_wdata[51], cid_cpq_wdata[114], cid_cpq_wdata[50],
      cid_cpq_wdata[113], cid_cpq_wdata[49], cid_cpq_wdata[112], cid_cpq_wdata[48],
      cid_cpq_wdata[111], cid_cpq_wdata[47], cid_cpq_wdata[110], cid_cpq_wdata[46],
      cid_cpq_wdata[109], cid_cpq_wdata[45], cid_cpq_wdata[108], cid_cpq_wdata[44],
      cid_cpq_wdata[107], cid_cpq_wdata[43], cid_cpq_wdata[106], cid_cpq_wdata[42],
      cid_cpq_wdata[105], cid_cpq_wdata[41], cid_cpq_wdata[104], cid_cpq_wdata[40],
      cid_cpq_wdata[103], cid_cpq_wdata[39], cid_cpq_wdata[102], cid_cpq_wdata[38],
      cid_cpq_wdata[101], cid_cpq_wdata[37], cid_cpq_wdata[100], cid_cpq_wdata[36], cid_cpq_wdata[99],
      cid_cpq_wdata[35], cid_cpq_wdata[98], cid_cpq_wdata[34], cid_cpq_wdata[97], cid_cpq_wdata[33],
      cid_cpq_wdata[96], cid_cpq_wdata[32], cid_cpq_wdata[95], cid_cpq_wdata[31], cid_cpq_wdata[94],
      cid_cpq_wdata[30], cid_cpq_wdata[93], cid_cpq_wdata[29], cid_cpq_wdata[92], cid_cpq_wdata[28],
      cid_cpq_wdata[91], cid_cpq_wdata[27], cid_cpq_wdata[90], cid_cpq_wdata[26], cid_cpq_wdata[89],
      cid_cpq_wdata[25], cid_cpq_wdata[88], cid_cpq_wdata[24], cid_cpq_wdata[87], cid_cpq_wdata[23],
      cid_cpq_wdata[86], cid_cpq_wdata[22], cid_cpq_wdata[85], cid_cpq_wdata[21], cid_cpq_wdata[84],
      cid_cpq_wdata[20], cid_cpq_wdata[83], cid_cpq_wdata[19], cid_cpq_wdata[82], cid_cpq_wdata[18],
      cid_cpq_wdata[81], cid_cpq_wdata[17], cid_cpq_wdata[80], cid_cpq_wdata[16], cid_cpq_wdata[79],
      cid_cpq_wdata[15], cid_cpq_wdata[78], cid_cpq_wdata[14], cid_cpq_wdata[77], cid_cpq_wdata[13],
      cid_cpq_wdata[76], cid_cpq_wdata[12], cid_cpq_wdata[75], cid_cpq_wdata[11], cid_cpq_wdata[74],
      cid_cpq_wdata[10], cid_cpq_wdata[73], cid_cpq_wdata[9], cid_cpq_wdata[72], cid_cpq_wdata[8],
      cid_cpq_wdata[71], cid_cpq_wdata[7], cid_cpq_wdata[70], cid_cpq_wdata[6], cid_cpq_wdata[69],
      cid_cpq_wdata[5], cid_cpq_wdata[68], cid_cpq_wdata[4], cid_cpq_wdata[67], cid_cpq_wdata[3],
      cid_cpq_wdata[66], cid_cpq_wdata[2], cid_cpq_wdata[65], cid_cpq_wdata[1], cid_cpq_wdata[64],
      cid_cpq_wdata[0], lit(0, width: 2), cid_cpq_wdata[128], cid_cpq_wdata[129], cid_cpq_wdata[130],
      cid_cpq_wdata[131], cid_cpq_wdata[132], cid_cpq_wdata[133], cid_cpq_wdata[134],
      cid_cpq_wdata[135], cid_cpq_wdata[136], cid_cpq_wdata[137], cid_cpq_wdata[138],
      cid_cpq_wdata[139], cid_cpq_wdata[140], cid_cpq_wdata[141], cid_cpq_wdata[142],
      cid_cpq_wdata[143], cid_cpq_wdata[144], cid_cpq_wdata[145], lit(0, width: 4)
    )
    stb_ram_din <= cat(
      sbd_st_datab_b[0], sbd_st_datab_b[32], sbd_st_datab_b[1], sbd_st_datab_b[33], sbd_st_datab_b[2],
      sbd_st_datab_b[34], sbd_st_datab_b[3], sbd_st_datab_b[35], sbd_st_datab_b[4],
      sbd_st_datab_b[36], sbd_st_datab_b[5], sbd_st_datab_b[37], sbd_st_datab_b[6],
      sbd_st_datab_b[38], sbd_st_datab_b[7], sbd_st_datab_b[39], sbd_st_datab_b[8],
      sbd_st_datab_b[40], sbd_st_datab_b[9], sbd_st_datab_b[41], sbd_st_datab_b[10],
      sbd_st_datab_b[42], sbd_st_datab_b[11], sbd_st_datab_b[43], sbd_st_datab_b[12],
      sbd_st_datab_b[44], sbd_st_datab_b[13], sbd_st_datab_b[45], sbd_st_datab_b[14],
      sbd_st_datab_b[46], sbd_st_datab_b[15], sbd_st_datab_b[47], lit(0, width: 2), sed_ecc_b[0],
      sed_ecc_b[7], sed_ecc_b[1], sed_ecc_b[8], sed_ecc_b[2], sed_ecc_b[9], sed_ecc_b[3],
      sed_ecc_b[10], sed_ecc_b[4], sed_ecc_b[11], sed_ecc_b[5], sed_ecc_b[12], sed_ecc_b[6],
      sed_ecc_b[13], sbd_st_datab_b[16], sbd_st_datab_b[48], sbd_st_datab_b[17], sbd_st_datab_b[49],
      sbd_st_datab_b[18], sbd_st_datab_b[50], sbd_st_datab_b[19], sbd_st_datab_b[51],
      sbd_st_datab_b[20], sbd_st_datab_b[52], sbd_st_datab_b[21], sbd_st_datab_b[53],
      sbd_st_datab_b[22], sbd_st_datab_b[54], sbd_st_datab_b[23], sbd_st_datab_b[55],
      sbd_st_datab_b[24], sbd_st_datab_b[56], sbd_st_datab_b[25], sbd_st_datab_b[57],
      sbd_st_datab_b[26], sbd_st_datab_b[58], sbd_st_datab_b[27], sbd_st_datab_b[59],
      sbd_st_datab_b[28], sbd_st_datab_b[60], sbd_st_datab_b[29], sbd_st_datab_b[61],
      sbd_st_datab_b[30], sbd_st_datab_b[62], sbd_st_datab_b[31], sbd_st_datab_b[63],
      sbc_stb_ctl_data[0], sbc_stb_ctl_data[2], sbc_stb_ctl_data[1], stb_cparity
    )
    stb_ram_rd_cparity <= stb_ram_dout[0]
    stb_ram_unused <= stb_ram_dout[51..50]
    dta_clken <= dcc_dta_clken
    tte_ubit <= tld_ubit
    arc_scanin <= scan_in
    ard_scanin <= arc_scanout
    dcd_scanin <= ard_scanout
    dac_scanin <= dcd_scanout
    dca_scanin <= dac_scanout
    lru_scanin <= dca_scanout
    dcc_scanin <= lru_scanout
    dcs_scanin <= dcc_scanout
    lmd_scanin <= dcs_scanout
    lmc_scanin <= lmd_scanout
    pic_scanin <= lmc_scanout
    cpq_scanin <= pic_scanout
    cid_scanin <= cpq_scanout
    red_scanin <= cid_scanout
    cic_scanin <= red_scanout
    asc_scanin <= cic_scanout
    asd_scanin <= asc_scanout
    pid_scanin <= asd_scanout
    sbs0_scanin <= pid_scanout
    sbs1_scanin <= sbs0_scanout
    sbs2_scanin <= sbs1_scanout
    sbs3_scanin <= sbs2_scanout
    sbs4_scanin <= sbs3_scanout
    sbs5_scanin <= sbs4_scanout
    sbs6_scanin <= sbs5_scanout
    sbs7_scanin <= sbs6_scanout
    sbc_scanin <= sbs7_scanout
    spd_scanin <= sbc_scanout
    sec_scanin <= spd_scanout
    sed_scanin <= sec_scanout
    sbd_scanin <= sed_scanout
    stb_cam_scanin <= sbd_scanout
    stb_ram_scanin <= stb_cam_scanout
    dta_scanin <= stb_ram_scanout
    dva_scanin <= dta_scanout
    tgc_scanin <= dva_scanout
    tgd_scanin <= tgc_scanout
    tlb_scanin <= tgd_scanout
    tld_scanin <= tlb_scanout
    tlc_scanin <= tld_scanout
    scan_out <= tlc_scanout
    dcs_wmr_scanin <= wmr_scan_in
    wmr_scan_out <= dcs_wmr_scanout
    arc_pid_ctl_2f <= arc_arc_pid_ctl_2f
    lsu_tid_g <= arc_lsu_tid_g
    ard_retl_tid_1f <= ard_ard_retl_tid_1f
    ard_retl_exc_1f <= ard_ard_retl_exc_1f
    ard_retf_tid_1f <= ard_ard_retf_tid_1f
    ard_retf_exc_1f <= ard_ard_retf_exc_1f
    ard_pid_data <= ard_ard_pid_data
    lsu_exu_ld_data_b <= dcd_lsu_exu_ld_data_b
    lsu_fgu_fld_data_b <= dcd_lsu_fgu_fld_data_b
    dcd_dca_data_compare <= dcd_dcd_dca_data_compare
    lsu_mmu_va_b <= dcd_lsu_mmu_va_b
    dac_byte_one_extend <= dac_dac_byte_one_extend
    dac_byte_sel_data <= dac_dac_byte_sel_data
    dac_bist_cmp_data <= dac_dac_bist_cmp_data
    dca_dcache_rd_addr_e <= cat(exu_lsu_address_e_rep0, exu_lsu_address_e[3])
    dca_dcache_wdata_e <= cat(
      dcp_parity[15], dcp_fill_data_e[127..120], dcp_parity[14], dcp_fill_data_e[119..112],
      dcp_parity[13], dcp_fill_data_e[111..104], dcp_parity[12], dcp_fill_data_e[103..96],
      dcp_parity[11], dcp_fill_data_e[95..88], dcp_parity[10], dcp_fill_data_e[87..80], dcp_parity[9],
      dcp_fill_data_e[79..72], dcp_parity[8], dcp_fill_data_e[71..64], dcp_parity[7],
      dcp_fill_data_e[63..56], dcp_parity[6], dcp_fill_data_e[55..48], dcp_parity[5],
      dcp_fill_data_e[47..40], dcp_parity[4], dcp_fill_data_e[39..32], dcp_parity[3],
      dcp_fill_data_e[31..24], dcp_parity[2], dcp_fill_data_e[23..16], dcp_parity[1],
      dcp_fill_data_e[15..8], dcp_parity[0], dcp_fill_data_e[7..0]
    )
    dca_ld_data_b <= dca_dcache_rdata_b
    dca_rparity_b <= dca_dcache_rparity_b
    dca_msb_w0_b <= dca_dcache_rdata_msb_w0_b
    dca_msb_w1_b <= dca_dcache_rdata_msb_w1_b
    dca_msb_w2_b <= dca_dcache_rdata_msb_w2_b
    dca_msb_w3_b <= dca_dcache_rdata_msb_w3_b
    dca_fuse_dca_repair_value <= hdr_sram_rvalue[6..1]
    dca_fuse_dca_repair_en <= hdr_sram_rvalue[0].replicate(2)
    dca_fuse_repair_value <= dca_dca_fuse_repair_value
    dca_fuse_repair_en <= dca_dca_fuse_repair_en[0]
    dca_fuse_repair_en_unused <= dca_dca_fuse_repair_en[1]
    dcp_fill_data_e <= dcp_dcp_fill_data_e
    dcp_parity <= dcp_dcp_parity
    lru_din <= cat(lit(0, width: 2), dcc_lru_wdata_w).replicate(4)
    lru_bit_wen <= cat(
      dcc_lru_wen_w[3].replicate(8), dcc_lru_wen_w[2].replicate(8), dcc_lru_wen_w[1].replicate(8),
      dcc_lru_wen_w[0].replicate(8)
    )
    dcc_lmd_fill_addr_e <= lmd_fill_addr_e[7..0]
    dcc_tlb_pgnum_b39 <= tlb_pgnum[26]
    dcc_lsu_va_m <= lsu_va_m[15..0]
    dcc_lsu_va_b <= lsu_va_b[20..3]
    dcc_sbd_st_data_b <= sbd_st_predata_b_rep0[1..0]
    dcc_mbi_cmpsel <= mbi_cmpsel[0]
    dcc_dca_fill_way_e <= dcc_dcc_dca_fill_way_e
    dcc_dca_fill_addr_e <= dcc_dcc_dca_fill_addr_e
    dcc_dca_byte_wr_en_e <= dcc_dcc_dca_byte_wr_en_e
    dcc_parity_invert <= dcc_dcc_parity_invert
    dcc_alt_rsel_way_m <= dcc_dcc_alt_rsel_way_m
    dcc_dta_fill_addr_e <= dcc_dcc_dta_fill_addr_e
    dcc_dta_fill_way_e <= dcc_dcc_dta_fill_way_e
    dcc_dva_wr_addr_e <= dcc_dcc_dva_wr_addr_e
    dcc_dva_bit_wen_e <= dcc_dcc_dva_bit_wen_e
    dcc_lru_wdata_w <= dcc_dcc_lru_wdata_w
    dcc_lru_wen_w <= dcc_dcc_lru_wen_w
    dcc_lru_wr_addr_w <= dcc_dcc_lru_wr_addr_w
    dcc_ldst_bmask <= dcc_dcc_ldst_bmask
    dcc_ctxt_tid0_d <= dcc_dcc_ctxt_tid0_d
    dcc_ctxt_tid1_d <= dcc_dcc_ctxt_tid1_d
    dcc_tid_e <= dcc_dcc_tid_e
    dcc_tid_m <= dcc_dcc_tid_m
    dcc_tid_b <= dcc_dcc_tid_b
    dcc_asi_m <= dcc_dcc_asi_m
    dcc_baddr_m <= dcc_dcc_baddr_m
    dcc_ldst_sz_m <= dcc_dcc_ldst_sz_m
    dcc_ld_sz_m <= dcc_dcc_ld_sz_m
    dcc_st_rq_type_w <= dcc_dcc_st_rq_type_w
    dcc_ld_miss_ctl <= dcc_dcc_ld_miss_ctl
    dcc_sync_inst_w <= dcc_dcc_sync_inst_w
    dcc_asi_reload_sel <= dcc_dcc_asi_reload_sel
    dcc_wr_wtchpt <= dcc_dcc_wr_wtchpt
    dcc_wr_lsu_ctl_reg <= dcc_dcc_wr_lsu_ctl_reg
    dcc_perr_enc_b <= dcc_dcc_perr_enc_b
    dcc_dmo_parity <= dcc_dcc_dmo_parity
    lsu_va_w <= dcc_lsu_va_w
    dcc_asi_rtn_vld <= dcc_dcc_asi_rtn_vld
    lsu_exu_tid_m <= dcc_lsu_exu_tid_m
    lsu_exu_rd_m <= dcc_lsu_exu_rd_m
    lsu_fgu_fld_tid_b <= dcc_lsu_fgu_fld_tid_b
    lsu_fgu_fld_addr_b <= dcc_lsu_fgu_fld_addr_b
    lsu_sync <= dcc_lsu_sync
    lsu_complete <= dcc_lsu_complete
    lsu_tlu_dsfsr_ct_b <= dcc_lsu_tlu_dsfsr_ct_b
    lsu_pmu_mem_type_b <= dcc_lsu_pmu_mem_type_b
    dcs_asd_asi_data <= lsu_rngf_cdbus[12..0]
    dcs_lsu_va_m <= lsu_va_m[20..0]
    lsu_va_b <= dcs_lsu_va_b
    dcs_asi_d <= dcs_dcs_asi_d
    dcs_context0_e <= dcs_dcs_context0_e
    dcs_context1_e <= dcs_dcs_context1_e
    dcs_pid_e <= dcs_dcs_pid_e
    dcs_ldxa_asi_data_w <= dcs_dcs_ldxa_asi_data_w
    dcs_watchpoint_m <= dcs_dcs_watchpoint_m
    dcs_dc_enable <= dcs_dcs_dc_enable
    dcs_wpt_mask_m <= dcs_dcs_wpt_mask_m
    dcs_wpt_enable_m <= dcs_dcs_wpt_enable_m
    dcs_wpt_mode_m <= dcs_dcs_wpt_mode_m
    lsu_immu_enable <= dcs_lsu_immu_enable
    lsu_ic_enable <= dcs_lsu_ic_enable
    lsu_context_b <= dcs_lsu_context_b
    lsu_asi_error_inject <= dcs_lsu_asi_error_inject
    lsu_asi_pwr_mgmt <= dcs_lsu_asi_pwr_mgmt
    lmd_sbd_st_addr_b <= sbd_st_addr_b[9..8]
    lmd_lsu_va_b <= lsu_va_b[12..0]
    lmd_lsu_cpx_cpkt <= lsu_cpx_cpkt[8..6]
    lmd_asi_ld <= lmd_lmd_asi_ld
    lmd_asi_indet <= lmd_lmd_asi_indet
    lmd_sec_cmp_b <= lmd_lmd_sec_cmp_b
    lmd_ld_addr_m <= lmd_lmd_ld_addr_m
    lmd_fill_way_e <= lmd_lmd_fill_way_e
    lmd_fill_way_m <= lmd_lmd_fill_way_m
    lmd_sz_m <= lmd_lmd_sz_m
    lmd_rd_e <= lmd_lmd_rd_e
    lmd_rd_m <= lmd_lmd_rd_m
    lmd_bypass_data_m <= lmd_lmd_bypass_data_m
    lmd_fill_data_e <= lmd_lmd_fill_data_e
    lmd_fill_or_byp_data_m <= lmd_lmd_fill_or_byp_data_m
    lmd_misc_msb_m <= lmd_lmd_misc_msb_m
    lmd_fill_addr_e <= lmd_lmd_fill_addr_e
    lmd_fill_addr_m <= lmd_lmd_fill_addr_m
    lmd_pcx_rqtyp <= lmd_lmd_pcx_rqtyp
    lmd_pcx_rway <= lmd_lmd_pcx_rway
    lmd_pcx_addr <= lmd_lmd_pcx_addr
    lmd_asi_type <= lmd_lmd_asi_type
    lmd_asi_asi <= lmd_lmd_asi_asi
    lmd_dc_err_e <= lmd_lmd_dc_err_e
    lsu_ifu_ld_index <= lmd_lsu_ifu_ld_index
    lsu_ext_int_type <= lmd_lsu_ext_int_type
    lsu_ext_int_vec <= lmd_lsu_ext_int_vec
    lsu_ext_int_tid <= lmd_lsu_ext_int_tid
    lmc_dcc_ld_miss_ctl_b43 <= dcc_ld_miss_ctl[3]
    lmc_lmd_fill_addr_b3_e <= lmd_fill_addr_e[0]
    lmc_tlb_pgnum_b39 <= tlb_pgnum[26]
    lmc_sbd_st_data_b_62 <= sbd_st_data2_b_rep0[62]
    lmc_lmq_enable_b <= lmc_lmc_lmq_enable_b
    lmc_pcx_sel_p4 <= lmc_lmc_pcx_sel_p4
    lmc_ld_tid <= lmc_lmc_ld_tid
    lmc_byp_sel_e <= lmc_lmc_byp_sel_e
    lmc_cpq_tid_m <= lmc_lmc_cpq_tid_m
    lmc_lmq_bypass_en <= lmc_lmc_lmq_bypass_en
    lmc_bld_addr54 <= lmc_lmc_bld_addr54
    lmc_rd_update <= lmc_lmc_rd_update
    lmc_pref_issued <= lmc_lmc_pref_issued
    lmc_ldd_vld <= lmc_lmc_ldd_vld
    lmc_ld_unfilled <= lmc_lmc_ld_unfilled
    lmc_ld_sz <= lmc_lmc_ld_sz
    lmc_thrd_byp_sel_e <= lmc_lmc_thrd_byp_sel_e
    lmc_thrd_byp_sel_m <= lmc_lmc_thrd_byp_sel_m
    lmc_byp_tid_m <= lmc_lmc_byp_tid_m
    lmc_lmq0_byp_sel <= lmc_lmc_lmq0_byp_sel
    lmc_lmq1_byp_sel <= lmc_lmc_lmq1_byp_sel
    lmc_lmq2_byp_sel <= lmc_lmc_lmq2_byp_sel
    lmc_lmq3_byp_sel <= lmc_lmc_lmq3_byp_sel
    lmc_lmq4_byp_sel <= lmc_lmc_lmq4_byp_sel
    lmc_lmq5_byp_sel <= lmc_lmc_lmq5_byp_sel
    lmc_lmq6_byp_sel <= lmc_lmc_lmq6_byp_sel
    lmc_lmq7_byp_sel <= lmc_lmc_lmq7_byp_sel
    lsu_ifu_no_miss <= lmc_lsu_ifu_no_miss
    lsu_dcerr_tid_g <= lmc_lsu_dcerr_tid_g
    lsu_stberr_tid_g <= lmc_lsu_stberr_tid_g
    cpq_dout <= cpq_dout_2
    cid_fill_data_e <= cid_cid_fill_data_e
    cid_pkt_type <= cid_cid_pkt_type
    cid_tid <= cid_cid_tid
    cid_tid_unbuf <= cid_cid_tid_unbuf
    cid_cpuid <= cid_cid_cpuid
    cid_err <= cid_cid_err
    cid_xway <= cid_cid_xway
    cid_st_addr <= cid_cid_st_addr
    cid_st_vector <= cid_cid_st_vector
    cid_st_bmask <= cid_cid_st_bmask
    cid_st_way <= cid_cid_st_way
    cid_inv_vec <= cid_cid_inv_vec
    cid_inv_index <= cid_cid_inv_index
    cid_cpq_wdata <= cid_cid_cpq_wdata
    cid_d1_rtntyp <= cid_cid_d1_rtntyp
    cid_d1_tid <= cid_cid_d1_tid
    cid_d1_cpuid <= cid_cid_d1_cpuid
    cid_d1_inval <= cid_cid_d1_inval
    lsu_cpx_data <= cid_lsu_cpx_data
    lsu_cpx_cpkt <= cid_lsu_cpx_cpkt
    hdr_sram_rvalue <= red_hdr_sram_rvalue
    hdr_sram_rid <= red_hdr_sram_rid
    red_sram_hdr_read_data <= cat(dca_fuse_repair_value, dca_fuse_repair_en)
    cic_cpx_pkt_vld <= cpx_spc_data_cx[145]
    cic_cid_st_addr <= cid_st_addr[2..1]
    cic_mbi_addr <= mbi_addr[4..0]
    cic_cpq_wptr <= cic_cic_cpq_wptr
    cic_cpq_rptr <= cic_cic_cpq_rptr
    cic_xinval <= cic_cic_xinval
    cic_st_dequeue <= cic_cic_st_dequeue
    cic_rmo_dequeue <= cic_cic_rmo_dequeue
    cic_st_ack <= cic_cic_st_ack
    cic_inv_wen_e <= cic_cic_inv_wen_e
    asc_wr_p0ctxt <= asc_asc_wr_p0ctxt
    asc_wr_p1ctxt <= asc_asc_wr_p1ctxt
    asc_wr_s0ctxt <= asc_asc_wr_s0ctxt
    asc_wr_s1ctxt <= asc_asc_wr_s1ctxt
    asc_wr_pid <= asc_asc_wr_pid
    asc_wrasi <= asc_asc_wrasi
    lsu_ifu_tid_w <= asc_lsu_ifu_tid_w
    lsu_rngf_cdbus <= asd_lsu_rngf_cdbus
    lsu_rngl_cdbus <= asd_lsu_rngl_cdbus
    lsu_ifu_ctxt_data <= asd_lsu_ifu_ctxt_data
    asd_ring_ctl <= asd_asd_ring_ctl
    asd_ring_asi <= asd_asd_ring_asi
    asd_ring_addr <= asd_asd_ring_addr
    spc_pcx_data_pa <= pid_spc_pcx_data_pa
    pid_asi_pkt <= pid_pid_asi_pkt
    sbs0_sbc_cam_wvld_m <= sbc_cam_wvld_m[0]
    sbs0_sbc_st_sel_p3 <= sbc_st_sel_p3[0]
    sbs0_sbc_bst_sel <= sbc_bst_sel[0]
    sbs0_sbc_st_addr_new <= sbc_st_addr_new[0]
    sbs0_sbc_bst_b <= lsu_block_store_b[0]
    sbs0_dcc_sync_inst_w <= dcc_sync_inst_w[0]
    sbs0_cic_st_ack <= cic_st_ack[0]
    sbs0_cic_st_dequeue <= cic_st_dequeue[0]
    sbs0_cic_rmo_dequeue <= cic_rmo_dequeue[0]
    sbs0_dcc_asi_rtn_vld <= dcc_asi_rtn_vld[0]
    sbs0_stb_wptr_m <= sbs0_sbs_stb_wptr_m
    sbs0_stb_rptr <= sbs0_sbs_stb_rptr
    sbs0_state_vld <= sbs0_sbs_state_vld
    sbs0_state_ced <= sbs0_sbs_state_ced
    sbs0_st_type <= sbs0_sbs_st_type
    sbs1_sbc_cam_wvld_m <= sbc_cam_wvld_m[1]
    sbs1_sbc_st_sel_p3 <= sbc_st_sel_p3[1]
    sbs1_sbc_bst_sel <= sbc_bst_sel[1]
    sbs1_sbc_st_addr_new <= sbc_st_addr_new[1]
    sbs1_sbc_bst_b <= lsu_block_store_b[1]
    sbs1_dcc_sync_inst_w <= dcc_sync_inst_w[1]
    sbs1_cic_st_ack <= cic_st_ack[1]
    sbs1_cic_st_dequeue <= cic_st_dequeue[1]
    sbs1_cic_rmo_dequeue <= cic_rmo_dequeue[1]
    sbs1_dcc_asi_rtn_vld <= dcc_asi_rtn_vld[1]
    sbs1_stb_wptr_m <= sbs1_sbs_stb_wptr_m
    sbs1_stb_rptr <= sbs1_sbs_stb_rptr
    sbs1_state_vld <= sbs1_sbs_state_vld
    sbs1_state_ced <= sbs1_sbs_state_ced
    sbs1_st_type <= sbs1_sbs_st_type
    sbs2_sbc_cam_wvld_m <= sbc_cam_wvld_m[2]
    sbs2_sbc_st_sel_p3 <= sbc_st_sel_p3[2]
    sbs2_sbc_bst_sel <= sbc_bst_sel[2]
    sbs2_sbc_st_addr_new <= sbc_st_addr_new[2]
    sbs2_sbc_bst_b <= lsu_block_store_b[2]
    sbs2_dcc_sync_inst_w <= dcc_sync_inst_w[2]
    sbs2_cic_st_ack <= cic_st_ack[2]
    sbs2_cic_st_dequeue <= cic_st_dequeue[2]
    sbs2_cic_rmo_dequeue <= cic_rmo_dequeue[2]
    sbs2_dcc_asi_rtn_vld <= dcc_asi_rtn_vld[2]
    sbs2_stb_wptr_m <= sbs2_sbs_stb_wptr_m
    sbs2_stb_rptr <= sbs2_sbs_stb_rptr
    sbs2_state_vld <= sbs2_sbs_state_vld
    sbs2_state_ced <= sbs2_sbs_state_ced
    sbs2_st_type <= sbs2_sbs_st_type
    sbs3_sbc_cam_wvld_m <= sbc_cam_wvld_m[3]
    sbs3_sbc_st_sel_p3 <= sbc_st_sel_p3[3]
    sbs3_sbc_bst_sel <= sbc_bst_sel[3]
    sbs3_sbc_st_addr_new <= sbc_st_addr_new[3]
    sbs3_sbc_bst_b <= lsu_block_store_b[3]
    sbs3_dcc_sync_inst_w <= dcc_sync_inst_w[3]
    sbs3_cic_st_ack <= cic_st_ack[3]
    sbs3_cic_st_dequeue <= cic_st_dequeue[3]
    sbs3_cic_rmo_dequeue <= cic_rmo_dequeue[3]
    sbs3_dcc_asi_rtn_vld <= dcc_asi_rtn_vld[3]
    sbs3_stb_wptr_m <= sbs3_sbs_stb_wptr_m
    sbs3_stb_rptr <= sbs3_sbs_stb_rptr
    sbs3_state_vld <= sbs3_sbs_state_vld
    sbs3_state_ced <= sbs3_sbs_state_ced
    sbs3_st_type <= sbs3_sbs_st_type
    sbs4_sbc_cam_wvld_m <= sbc_cam_wvld_m[4]
    sbs4_sbc_st_sel_p3 <= sbc_st_sel_p3[4]
    sbs4_sbc_bst_sel <= sbc_bst_sel[4]
    sbs4_sbc_st_addr_new <= sbc_st_addr_new[4]
    sbs4_sbc_bst_b <= lsu_block_store_b[4]
    sbs4_dcc_sync_inst_w <= dcc_sync_inst_w[4]
    sbs4_cic_st_ack <= cic_st_ack[4]
    sbs4_cic_st_dequeue <= cic_st_dequeue[4]
    sbs4_cic_rmo_dequeue <= cic_rmo_dequeue[4]
    sbs4_dcc_asi_rtn_vld <= dcc_asi_rtn_vld[4]
    sbs4_stb_wptr_m <= sbs4_sbs_stb_wptr_m
    sbs4_stb_rptr <= sbs4_sbs_stb_rptr
    sbs4_state_vld <= sbs4_sbs_state_vld
    sbs4_state_ced <= sbs4_sbs_state_ced
    sbs4_st_type <= sbs4_sbs_st_type
    sbs5_sbc_cam_wvld_m <= sbc_cam_wvld_m[5]
    sbs5_sbc_st_sel_p3 <= sbc_st_sel_p3[5]
    sbs5_sbc_bst_sel <= sbc_bst_sel[5]
    sbs5_sbc_st_addr_new <= sbc_st_addr_new[5]
    sbs5_sbc_bst_b <= lsu_block_store_b[5]
    sbs5_dcc_sync_inst_w <= dcc_sync_inst_w[5]
    sbs5_cic_st_ack <= cic_st_ack[5]
    sbs5_cic_st_dequeue <= cic_st_dequeue[5]
    sbs5_cic_rmo_dequeue <= cic_rmo_dequeue[5]
    sbs5_dcc_asi_rtn_vld <= dcc_asi_rtn_vld[5]
    sbs5_stb_wptr_m <= sbs5_sbs_stb_wptr_m
    sbs5_stb_rptr <= sbs5_sbs_stb_rptr
    sbs5_state_vld <= sbs5_sbs_state_vld
    sbs5_state_ced <= sbs5_sbs_state_ced
    sbs5_st_type <= sbs5_sbs_st_type
    sbs6_sbc_cam_wvld_m <= sbc_cam_wvld_m[6]
    sbs6_sbc_st_sel_p3 <= sbc_st_sel_p3[6]
    sbs6_sbc_bst_sel <= sbc_bst_sel[6]
    sbs6_sbc_st_addr_new <= sbc_st_addr_new[6]
    sbs6_sbc_bst_b <= lsu_block_store_b[6]
    sbs6_dcc_sync_inst_w <= dcc_sync_inst_w[6]
    sbs6_cic_st_ack <= cic_st_ack[6]
    sbs6_cic_st_dequeue <= cic_st_dequeue[6]
    sbs6_cic_rmo_dequeue <= cic_rmo_dequeue[6]
    sbs6_dcc_asi_rtn_vld <= dcc_asi_rtn_vld[6]
    sbs6_stb_wptr_m <= sbs6_sbs_stb_wptr_m
    sbs6_stb_rptr <= sbs6_sbs_stb_rptr
    sbs6_state_vld <= sbs6_sbs_state_vld
    sbs6_state_ced <= sbs6_sbs_state_ced
    sbs6_st_type <= sbs6_sbs_st_type
    sbs7_sbc_cam_wvld_m <= sbc_cam_wvld_m[7]
    sbs7_sbc_st_sel_p3 <= sbc_st_sel_p3[7]
    sbs7_sbc_bst_sel <= sbc_bst_sel[7]
    sbs7_sbc_st_addr_new <= sbc_st_addr_new[7]
    sbs7_sbc_bst_b <= lsu_block_store_b[7]
    sbs7_dcc_sync_inst_w <= dcc_sync_inst_w[7]
    sbs7_cic_st_ack <= cic_st_ack[7]
    sbs7_cic_st_dequeue <= cic_st_dequeue[7]
    sbs7_cic_rmo_dequeue <= cic_rmo_dequeue[7]
    sbs7_dcc_asi_rtn_vld <= dcc_asi_rtn_vld[7]
    sbs7_stb_wptr_m <= sbs7_sbs_stb_wptr_m
    sbs7_stb_rptr <= sbs7_sbs_stb_rptr
    sbs7_state_vld <= sbs7_sbs_state_vld
    sbs7_state_ced <= sbs7_sbs_state_ced
    sbs7_st_type <= sbs7_sbs_st_type
    sbc_lsu_va_b <= lsu_va_b[5..3]
    sbc_lsu_asi_error_inject_b31 <= lsu_asi_error_inject[31]
    sbc_lsu_asi_error_inject_b17 <= lsu_asi_error_inject[17]
    sbc_lsu_asi_error_inject_b19 <= lsu_asi_error_inject[19]
    sbc_lsu_asi_error_inject <= lsu_asi_error_inject[6..0]
    sbc_stb_cam_data <= stb_cam_data_rep0[7..0]
    sbc_stb_cam_addr_b39 <= stb_cam_data_rep0[44]
    sbc_tlb_pgnum_b39 <= tlb_pgnum[26]
    sbc_mbi_addr <= mbi_addr[5..0]
    sbc_mbi_wdata <= mbi_wdata[2..0]
    sbc_thread_b <= sbc_sbc_thread_b
    sbc_st_sz_m <= sbc_sbc_st_sz_m
    sbc_inv_ecc <= sbc_sbc_inv_ecc
    sbc_stb_ctl_data <= sbc_sbc_stb_ctl_data
    sbc_cam_wvld_m <= sbc_sbc_cam_wvld_m
    sbc_cam_rwptr <= sbc_sbc_cam_rwptr
    sbc_cam_line_en_m <= sbc_sbc_cam_line_en_m
    sbc_ram_wptr <= sbc_sbc_ram_wptr
    sbc_ram_rptr <= sbc_sbc_ram_rptr
    sbc_cam_tid <= sbc_sbc_cam_tid
    sbc_diag_wptr_w3 <= sbc_sbc_diag_wptr_w3
    sbc_st_sel_p3 <= sbc_sbc_st_sel_p3
    sbc_bst_sel <= sbc_sbc_bst_sel
    sbc_st_sel_tid_p4 <= sbc_sbc_st_sel_tid_p4
    sbc_pcx_bmask <= sbc_sbc_pcx_bmask
    sbc_pcx_addr <= sbc_sbc_pcx_addr
    sbc_st_addr_new <= sbc_sbc_st_addr_new
    sbc_tid_m <= sbc_sbc_tid_m
    sbc_st_atom_p3 <= sbc_sbc_st_atom_p3
    sbc_bst_offset <= sbc_sbc_bst_offset
    sbc_rawp_rst <= sbc_sbc_rawp_rst
    sbc_st_type_p4 <= sbc_sbc_st_type_p4
    lsu_block_store_rd <= sbc_lsu_block_store_rd
    lsu_block_store_tid <= sbc_lsu_block_store_tid
    lsu_block_store_alloc <= sbc_lsu_block_store_alloc
    lsu_block_store_b <= sbc_lsu_block_store_b
    lsu_stberr_index_g <= sbc_lsu_stberr_index_g
    lsu_stberr_priv_g <= sbc_lsu_stberr_priv_g
    lsu_mbi_scm_hit_ptr <= sbc_lsu_mbi_scm_hit_ptr
    stb_cam_line_en_b <= spd_stb_cam_line_en_b
    sec_mbi_wdata_b3 <= mbi_wdata[3]
    sec_corr_bit <= sec_corr_bit_2
    stb_ram_data <= sed_stb_ram_data
    stb_ram_data_corr <= sed_stb_ram_data_corr
    stb_ram_ctl <= sed_stb_ram_ctl
    sed_ecc_b <= sed_sed_ecc_b
    sed_c1_lo <= sed_sed_c1_lo
    sed_c1_hi <= sed_sed_c1_hi
    sed_c2_lo <= sed_sed_c2_lo
    sed_c2_hi <= sed_sed_c2_hi
    sed_c4_lo <= sed_sed_c4_lo
    sed_c4_hi <= sed_sed_c4_hi
    sed_c8_lo <= sed_sed_c8_lo
    sed_c8_hi <= sed_sed_c8_hi
    sed_c16_lo <= sed_sed_c16_lo
    sed_c16_hi <= sed_sed_c16_hi
    sed_cf_lo <= sed_sed_cf_lo
    sed_cf_hi <= sed_sed_cf_hi
    stb_ldxa_asi_data_w <= sed_stb_ldxa_asi_data_w
    sbd_lsu_va_m <= lsu_va_m[47..3]
    sbd_stb_cam_data <= stb_cam_data[44..11]
    sbd_st_data_b <= sbd_sbd_st_data_b
    sbd_st_data2_b <= sbd_sbd_st_data2_b
    sbd_st_datab_b <= sbd_sbd_st_datab_b
    sbd_st_predata_b <= sbd_sbd_st_predata_b
    sbd_st_addr_b <= sbd_sbd_st_addr_b
    stb_st_addr_m <= sbd_stb_st_addr_m
    stb_st_addr_b <= sbd_stb_st_addr_b
    stb_cam_stb_cam_rw_ptr <= sbc_cam_rwptr[2..0]
    stb_cam_stb_cam_rw_tid <= sbc_cam_rwptr[5..3]
    stb_cam_stb_camwr_data <= cat(stb_st_addr_m, dcc_ldst_bmask)
    stb_cam_data <= stb_cam_stb_rdata_ramc
    stb_cam_hit_ptr <= stb_cam_stb_cam_hit_ptr
    stb_ram_dout <= stb_ram_dout_2
    dta_wrtag_x <= cat(dcc_dta_parity, lmd_fill_addr_e[36..8])
    dta_rdata_w0_m <= dta_rdtag_w0_y
    dta_rdata_w1_m <= dta_rdtag_w1_y
    dta_rdata_w2_m <= dta_rdtag_w2_y
    dta_rdata_w3_m <= dta_rdtag_w3_y
    dva_bit_wen <= dcc_dva_bit_wen_e.replicate(2)
    dva_valid_m <= dva_dout[15..0]
    dva_valid2_m <= dva_dout[31..16]
    tgc_lsu_va_m <= lsu_va_m[5..4]
    tgc_lsu_va_b12to11_m <= lsu_va_m[12..11]
    tgc_exu_lsu_address_e <= exu_lsu_address_e_rep0[6..2]
    tgc_cache_way_vld_m <= tgc_tgc_cache_way_vld_m
    tgc_cache_way_vld2_m <= tgc_tgc_cache_way_vld2_m
    tgc_verr_b <= tgc_tgc_verr_b
    tgc_way_sel_m <= tgc_tgc_way_sel_m
    tgc_dva_rd_addr_e <= tgc_tgc_dva_rd_addr_e
    tgc_dva_din <= tgc_tgc_dva_din
    bist_wdata_1 <= tgc_bist_wdata_1
    bist_cmp_data <= tgc_bist_cmp_data
    bist_cmpsel_1 <= tgc_bist_cmpsel_1
    bist_addr_1 <= tgc_bist_addr_1
    tgd_lsu_va_m <= lsu_va_m[47..3]
    dta_rdata_w0_rep <= tgd_dta_rdata_w0_rep
    dta_rdata_w1_rep <= tgd_dta_rdata_w1_rep
    dta_rdata_w2_rep <= tgd_dta_rdata_w2_rep
    dta_rdata_w3_rep <= tgd_dta_rdata_w3_rep
    tgd_tag_c0 <= tgd_tgd_tag_c0
    tgd_tag_c1 <= tgd_tgd_tag_c1
    tlb_pgsize <= tgd_tlb_pgsize
    tgd_ldxa_asi_data_b <= tgd_tgd_ldxa_asi_data_b
    tlb_tte_tag_2 <= cat(
      tgd_tag_c1, tld_tag_pid, tld_tag_real, exu_lsu_address_e[47..22], tld_tag_valid,
      exu_lsu_address_e[21..13], tgd_tag_c0
    )
    tlb_tlb_va <= exu_lsu_address_e[12..11]
    tlb_cache_way_hit_b <= tlb_cache_way_hit
    tlb_pgnum_crit <= tlb_tlb_pgnum_crit
    tlb_pgnum <= tlb_tlb_pgnum
    tlb_tte_data <= tlb_tlb_tte_data
    tlb_tte_tag <= tlb_tlb_tte_tag
    tld_default_tag <= cat(
      dcs_pid_e, dcc_tlb_real, exu_lsu_address_e[47..22], lit(1, width: 1), lit(1, width: 1),
      exu_lsu_address_e[21..16], lit(1, width: 1), exu_lsu_address_e[15..13], lit(1, width: 1)
    )
    tld_mbi_addr <= mbi_addr[6..0]
    tld_mbi_demap_type <= tld_tld_mbi_demap_type
    tld_tag_pid <= tld_tld_tag_pid
    tld_tag_c0 <= tld_tld_tag_c0
    tld_tag_c1 <= tld_tld_tag_c1
    tld_tag_mask <= tld_tld_tag_mask
    tld_data <= tld_tld_data
    tld_demap_control0 <= tld_tld_demap_control0
    tld_demap_control1 <= tld_tld_demap_control1
    tld_tid <= tld_tld_tid
    tld_rw_index <= tld_tld_rw_index
    lsu_va_m <= tld_lsu_va_m
    lsu_mmu_va_m <= tld_lsu_mmu_va_m
    lsu_exu_address_e <= tld_lsu_exu_address_e
    tlc_lsu_asi_error_inject_b31 <= lsu_asi_error_inject[31]
    tlc_lsu_asi_error_inject_b27 <= lsu_asi_error_inject[27]
    tlc_lsu_asi_error_inject_b26 <= lsu_asi_error_inject[26]
    lmd_fill_or_byp_data_m_rep1 <= rep_lmd_fill_or_byp_data_m_rep1
    stb_ram_data_rep0 <= rep_stb_ram_data_rep0
    stb_cam_data_rep0 <= rep_stb_cam_data_rep0
    sbd_st_data2_b_rep0 <= rep_sbd_st_data2_b_rep0
    sbd_st_predata_b_rep0 <= rep_sbd_st_predata_b_rep0
    bist_cmp_data_rep0 <= rep_bist_cmp_data_rep0
    cache_way_hit_top_b <= rep_cache_way_hit_top_b
    cache_way_hit_bot_b <= rep_cache_way_hit_bot_b
    exu_lsu_store_data_e_rep0 <= rep_exu_lsu_store_data_e_rep0
    rep_exu_lsu_address_e <= exu_lsu_address_e[10..4]
    exu_lsu_address_e_rep0 <= rep_exu_lsu_address_e_rep0
    cpq_unused_1_0 <= cpq_dout[23..22]
    cpq_unused_5_2 <= cpq_dout[3..0]
    cpq_unused <= cat(cpq_unused_5_2, cpq_unused_1_0)
    cpq_rdata_0_0 <= cpq_dout[24]
    cpq_rdata_1_1 <= cpq_dout[26]
    cpq_rdata_2_2 <= cpq_dout[28]
    cpq_rdata_3_3 <= cpq_dout[30]
    cpq_rdata_4_4 <= cpq_dout[32]
    cpq_rdata_5_5 <= cpq_dout[34]
    cpq_rdata_6_6 <= cpq_dout[36]
    cpq_rdata_7_7 <= cpq_dout[38]
    cpq_rdata_8_8 <= cpq_dout[40]
    cpq_rdata_9_9 <= cpq_dout[42]
    cpq_rdata_10_10 <= cpq_dout[44]
    cpq_rdata_11_11 <= cpq_dout[46]
    cpq_rdata_12_12 <= cpq_dout[48]
    cpq_rdata_13_13 <= cpq_dout[50]
    cpq_rdata_14_14 <= cpq_dout[52]
    cpq_rdata_15_15 <= cpq_dout[54]
    cpq_rdata_16_16 <= cpq_dout[56]
    cpq_rdata_17_17 <= cpq_dout[58]
    cpq_rdata_18_18 <= cpq_dout[60]
    cpq_rdata_19_19 <= cpq_dout[62]
    cpq_rdata_20_20 <= cpq_dout[64]
    cpq_rdata_21_21 <= cpq_dout[66]
    cpq_rdata_22_22 <= cpq_dout[68]
    cpq_rdata_23_23 <= cpq_dout[70]
    cpq_rdata_24_24 <= cpq_dout[72]
    cpq_rdata_25_25 <= cpq_dout[74]
    cpq_rdata_26_26 <= cpq_dout[76]
    cpq_rdata_27_27 <= cpq_dout[78]
    cpq_rdata_28_28 <= cpq_dout[80]
    cpq_rdata_29_29 <= cpq_dout[82]
    cpq_rdata_30_30 <= cpq_dout[84]
    cpq_rdata_31_31 <= cpq_dout[86]
    cpq_rdata_32_32 <= cpq_dout[88]
    cpq_rdata_33_33 <= cpq_dout[90]
    cpq_rdata_34_34 <= cpq_dout[92]
    cpq_rdata_35_35 <= cpq_dout[94]
    cpq_rdata_36_36 <= cpq_dout[96]
    cpq_rdata_37_37 <= cpq_dout[98]
    cpq_rdata_38_38 <= cpq_dout[100]
    cpq_rdata_39_39 <= cpq_dout[102]
    cpq_rdata_40_40 <= cpq_dout[104]
    cpq_rdata_41_41 <= cpq_dout[106]
    cpq_rdata_42_42 <= cpq_dout[108]
    cpq_rdata_43_43 <= cpq_dout[110]
    cpq_rdata_44_44 <= cpq_dout[112]
    cpq_rdata_45_45 <= cpq_dout[114]
    cpq_rdata_46_46 <= cpq_dout[116]
    cpq_rdata_47_47 <= cpq_dout[118]
    cpq_rdata_48_48 <= cpq_dout[120]
    cpq_rdata_49_49 <= cpq_dout[122]
    cpq_rdata_50_50 <= cpq_dout[124]
    cpq_rdata_51_51 <= cpq_dout[126]
    cpq_rdata_52_52 <= cpq_dout[128]
    cpq_rdata_53_53 <= cpq_dout[130]
    cpq_rdata_54_54 <= cpq_dout[132]
    cpq_rdata_55_55 <= cpq_dout[134]
    cpq_rdata_56_56 <= cpq_dout[136]
    cpq_rdata_57_57 <= cpq_dout[138]
    cpq_rdata_58_58 <= cpq_dout[140]
    cpq_rdata_59_59 <= cpq_dout[142]
    cpq_rdata_60_60 <= cpq_dout[144]
    cpq_rdata_61_61 <= cpq_dout[146]
    cpq_rdata_62_62 <= cpq_dout[148]
    cpq_rdata_63_63 <= cpq_dout[150]
    cpq_rdata_64_64 <= cpq_dout[25]
    cpq_rdata_65_65 <= cpq_dout[27]
    cpq_rdata_66_66 <= cpq_dout[29]
    cpq_rdata_67_67 <= cpq_dout[31]
    cpq_rdata_68_68 <= cpq_dout[33]
    cpq_rdata_69_69 <= cpq_dout[35]
    cpq_rdata_70_70 <= cpq_dout[37]
    cpq_rdata_71_71 <= cpq_dout[39]
    cpq_rdata_72_72 <= cpq_dout[41]
    cpq_rdata_73_73 <= cpq_dout[43]
    cpq_rdata_74_74 <= cpq_dout[45]
    cpq_rdata_75_75 <= cpq_dout[47]
    cpq_rdata_76_76 <= cpq_dout[49]
    cpq_rdata_77_77 <= cpq_dout[51]
    cpq_rdata_78_78 <= cpq_dout[53]
    cpq_rdata_79_79 <= cpq_dout[55]
    cpq_rdata_80_80 <= cpq_dout[57]
    cpq_rdata_81_81 <= cpq_dout[59]
    cpq_rdata_82_82 <= cpq_dout[61]
    cpq_rdata_83_83 <= cpq_dout[63]
    cpq_rdata_84_84 <= cpq_dout[65]
    cpq_rdata_85_85 <= cpq_dout[67]
    cpq_rdata_86_86 <= cpq_dout[69]
    cpq_rdata_87_87 <= cpq_dout[71]
    cpq_rdata_88_88 <= cpq_dout[73]
    cpq_rdata_89_89 <= cpq_dout[75]
    cpq_rdata_90_90 <= cpq_dout[77]
    cpq_rdata_91_91 <= cpq_dout[79]
    cpq_rdata_92_92 <= cpq_dout[81]
    cpq_rdata_93_93 <= cpq_dout[83]
    cpq_rdata_94_94 <= cpq_dout[85]
    cpq_rdata_95_95 <= cpq_dout[87]
    cpq_rdata_96_96 <= cpq_dout[89]
    cpq_rdata_97_97 <= cpq_dout[91]
    cpq_rdata_98_98 <= cpq_dout[93]
    cpq_rdata_99_99 <= cpq_dout[95]
    cpq_rdata_100_100 <= cpq_dout[97]
    cpq_rdata_101_101 <= cpq_dout[99]
    cpq_rdata_102_102 <= cpq_dout[101]
    cpq_rdata_103_103 <= cpq_dout[103]
    cpq_rdata_104_104 <= cpq_dout[105]
    cpq_rdata_105_105 <= cpq_dout[107]
    cpq_rdata_106_106 <= cpq_dout[109]
    cpq_rdata_107_107 <= cpq_dout[111]
    cpq_rdata_108_108 <= cpq_dout[113]
    cpq_rdata_109_109 <= cpq_dout[115]
    cpq_rdata_110_110 <= cpq_dout[117]
    cpq_rdata_111_111 <= cpq_dout[119]
    cpq_rdata_112_112 <= cpq_dout[121]
    cpq_rdata_113_113 <= cpq_dout[123]
    cpq_rdata_114_114 <= cpq_dout[125]
    cpq_rdata_115_115 <= cpq_dout[127]
    cpq_rdata_116_116 <= cpq_dout[129]
    cpq_rdata_117_117 <= cpq_dout[131]
    cpq_rdata_118_118 <= cpq_dout[133]
    cpq_rdata_119_119 <= cpq_dout[135]
    cpq_rdata_120_120 <= cpq_dout[137]
    cpq_rdata_121_121 <= cpq_dout[139]
    cpq_rdata_122_122 <= cpq_dout[141]
    cpq_rdata_123_123 <= cpq_dout[143]
    cpq_rdata_124_124 <= cpq_dout[145]
    cpq_rdata_125_125 <= cpq_dout[147]
    cpq_rdata_126_126 <= cpq_dout[149]
    cpq_rdata_127_127 <= cpq_dout[151]
    cpq_rdata_128_128 <= cpq_dout[21]
    cpq_rdata_129_129 <= cpq_dout[20]
    cpq_rdata_130_130 <= cpq_dout[19]
    cpq_rdata_131_131 <= cpq_dout[18]
    cpq_rdata_132_132 <= cpq_dout[17]
    cpq_rdata_133_133 <= cpq_dout[16]
    cpq_rdata_134_134 <= cpq_dout[15]
    cpq_rdata_135_135 <= cpq_dout[14]
    cpq_rdata_136_136 <= cpq_dout[13]
    cpq_rdata_137_137 <= cpq_dout[12]
    cpq_rdata_138_138 <= cpq_dout[11]
    cpq_rdata_139_139 <= cpq_dout[10]
    cpq_rdata_140_140 <= cpq_dout[9]
    cpq_rdata_141_141 <= cpq_dout[8]
    cpq_rdata_142_142 <= cpq_dout[7]
    cpq_rdata_143_143 <= cpq_dout[6]
    cpq_rdata_144_144 <= cpq_dout[5]
    cpq_rdata_145_145 <= cpq_dout[4]
    cpq_rdata <= cat(
      cpq_rdata_145_145, cpq_rdata_144_144, cpq_rdata_143_143, cpq_rdata_142_142, cpq_rdata_141_141,
      cpq_rdata_140_140, cpq_rdata_139_139, cpq_rdata_138_138, cpq_rdata_137_137, cpq_rdata_136_136,
      cpq_rdata_135_135, cpq_rdata_134_134, cpq_rdata_133_133, cpq_rdata_132_132, cpq_rdata_131_131,
      cpq_rdata_130_130, cpq_rdata_129_129, cpq_rdata_128_128, cpq_rdata_127_127, cpq_rdata_126_126,
      cpq_rdata_125_125, cpq_rdata_124_124, cpq_rdata_123_123, cpq_rdata_122_122, cpq_rdata_121_121,
      cpq_rdata_120_120, cpq_rdata_119_119, cpq_rdata_118_118, cpq_rdata_117_117, cpq_rdata_116_116,
      cpq_rdata_115_115, cpq_rdata_114_114, cpq_rdata_113_113, cpq_rdata_112_112, cpq_rdata_111_111,
      cpq_rdata_110_110, cpq_rdata_109_109, cpq_rdata_108_108, cpq_rdata_107_107, cpq_rdata_106_106,
      cpq_rdata_105_105, cpq_rdata_104_104, cpq_rdata_103_103, cpq_rdata_102_102, cpq_rdata_101_101,
      cpq_rdata_100_100, cpq_rdata_99_99, cpq_rdata_98_98, cpq_rdata_97_97, cpq_rdata_96_96,
      cpq_rdata_95_95, cpq_rdata_94_94, cpq_rdata_93_93, cpq_rdata_92_92, cpq_rdata_91_91,
      cpq_rdata_90_90, cpq_rdata_89_89, cpq_rdata_88_88, cpq_rdata_87_87, cpq_rdata_86_86,
      cpq_rdata_85_85, cpq_rdata_84_84, cpq_rdata_83_83, cpq_rdata_82_82, cpq_rdata_81_81,
      cpq_rdata_80_80, cpq_rdata_79_79, cpq_rdata_78_78, cpq_rdata_77_77, cpq_rdata_76_76,
      cpq_rdata_75_75, cpq_rdata_74_74, cpq_rdata_73_73, cpq_rdata_72_72, cpq_rdata_71_71,
      cpq_rdata_70_70, cpq_rdata_69_69, cpq_rdata_68_68, cpq_rdata_67_67, cpq_rdata_66_66,
      cpq_rdata_65_65, cpq_rdata_64_64, cpq_rdata_63_63, cpq_rdata_62_62, cpq_rdata_61_61,
      cpq_rdata_60_60, cpq_rdata_59_59, cpq_rdata_58_58, cpq_rdata_57_57, cpq_rdata_56_56,
      cpq_rdata_55_55, cpq_rdata_54_54, cpq_rdata_53_53, cpq_rdata_52_52, cpq_rdata_51_51,
      cpq_rdata_50_50, cpq_rdata_49_49, cpq_rdata_48_48, cpq_rdata_47_47, cpq_rdata_46_46,
      cpq_rdata_45_45, cpq_rdata_44_44, cpq_rdata_43_43, cpq_rdata_42_42, cpq_rdata_41_41,
      cpq_rdata_40_40, cpq_rdata_39_39, cpq_rdata_38_38, cpq_rdata_37_37, cpq_rdata_36_36,
      cpq_rdata_35_35, cpq_rdata_34_34, cpq_rdata_33_33, cpq_rdata_32_32, cpq_rdata_31_31,
      cpq_rdata_30_30, cpq_rdata_29_29, cpq_rdata_28_28, cpq_rdata_27_27, cpq_rdata_26_26,
      cpq_rdata_25_25, cpq_rdata_24_24, cpq_rdata_23_23, cpq_rdata_22_22, cpq_rdata_21_21,
      cpq_rdata_20_20, cpq_rdata_19_19, cpq_rdata_18_18, cpq_rdata_17_17, cpq_rdata_16_16,
      cpq_rdata_15_15, cpq_rdata_14_14, cpq_rdata_13_13, cpq_rdata_12_12, cpq_rdata_11_11,
      cpq_rdata_10_10, cpq_rdata_9_9, cpq_rdata_8_8, cpq_rdata_7_7, cpq_rdata_6_6, cpq_rdata_5_5,
      cpq_rdata_4_4, cpq_rdata_3_3, cpq_rdata_2_2, cpq_rdata_1_1, cpq_rdata_0_0
    )
    stb_ram_rd_ctl_0_0 <= stb_ram_dout[3]
    stb_ram_rd_ctl_1_1 <= stb_ram_dout[1]
    stb_ram_rd_ctl_2_2 <= stb_ram_dout[2]
    stb_ram_rd_ctl <= cat(stb_ram_rd_ctl_2_2, stb_ram_rd_ctl_1_1, stb_ram_rd_ctl_0_0)
    stb_ram_rd_data_0_0 <= stb_ram_dout[83]
    stb_ram_rd_data_1_1 <= stb_ram_dout[81]
    stb_ram_rd_data_2_2 <= stb_ram_dout[79]
    stb_ram_rd_data_3_3 <= stb_ram_dout[77]
    stb_ram_rd_data_4_4 <= stb_ram_dout[75]
    stb_ram_rd_data_5_5 <= stb_ram_dout[73]
    stb_ram_rd_data_6_6 <= stb_ram_dout[71]
    stb_ram_rd_data_7_7 <= stb_ram_dout[69]
    stb_ram_rd_data_8_8 <= stb_ram_dout[67]
    stb_ram_rd_data_9_9 <= stb_ram_dout[65]
    stb_ram_rd_data_10_10 <= stb_ram_dout[63]
    stb_ram_rd_data_11_11 <= stb_ram_dout[61]
    stb_ram_rd_data_12_12 <= stb_ram_dout[59]
    stb_ram_rd_data_13_13 <= stb_ram_dout[57]
    stb_ram_rd_data_14_14 <= stb_ram_dout[55]
    stb_ram_rd_data_15_15 <= stb_ram_dout[53]
    stb_ram_rd_data_16_16 <= stb_ram_dout[35]
    stb_ram_rd_data_17_17 <= stb_ram_dout[33]
    stb_ram_rd_data_18_18 <= stb_ram_dout[31]
    stb_ram_rd_data_19_19 <= stb_ram_dout[29]
    stb_ram_rd_data_20_20 <= stb_ram_dout[27]
    stb_ram_rd_data_21_21 <= stb_ram_dout[25]
    stb_ram_rd_data_22_22 <= stb_ram_dout[23]
    stb_ram_rd_data_23_23 <= stb_ram_dout[21]
    stb_ram_rd_data_24_24 <= stb_ram_dout[19]
    stb_ram_rd_data_25_25 <= stb_ram_dout[17]
    stb_ram_rd_data_26_26 <= stb_ram_dout[15]
    stb_ram_rd_data_27_27 <= stb_ram_dout[13]
    stb_ram_rd_data_28_28 <= stb_ram_dout[11]
    stb_ram_rd_data_29_29 <= stb_ram_dout[9]
    stb_ram_rd_data_30_30 <= stb_ram_dout[7]
    stb_ram_rd_data_31_31 <= stb_ram_dout[5]
    stb_ram_rd_data_32_32 <= stb_ram_dout[82]
    stb_ram_rd_data_33_33 <= stb_ram_dout[80]
    stb_ram_rd_data_34_34 <= stb_ram_dout[78]
    stb_ram_rd_data_35_35 <= stb_ram_dout[76]
    stb_ram_rd_data_36_36 <= stb_ram_dout[74]
    stb_ram_rd_data_37_37 <= stb_ram_dout[72]
    stb_ram_rd_data_38_38 <= stb_ram_dout[70]
    stb_ram_rd_data_39_39 <= stb_ram_dout[68]
    stb_ram_rd_data_40_40 <= stb_ram_dout[66]
    stb_ram_rd_data_41_41 <= stb_ram_dout[64]
    stb_ram_rd_data_42_42 <= stb_ram_dout[62]
    stb_ram_rd_data_43_43 <= stb_ram_dout[60]
    stb_ram_rd_data_44_44 <= stb_ram_dout[58]
    stb_ram_rd_data_45_45 <= stb_ram_dout[56]
    stb_ram_rd_data_46_46 <= stb_ram_dout[54]
    stb_ram_rd_data_47_47 <= stb_ram_dout[52]
    stb_ram_rd_data_48_48 <= stb_ram_dout[34]
    stb_ram_rd_data_49_49 <= stb_ram_dout[32]
    stb_ram_rd_data_50_50 <= stb_ram_dout[30]
    stb_ram_rd_data_51_51 <= stb_ram_dout[28]
    stb_ram_rd_data_52_52 <= stb_ram_dout[26]
    stb_ram_rd_data_53_53 <= stb_ram_dout[24]
    stb_ram_rd_data_54_54 <= stb_ram_dout[22]
    stb_ram_rd_data_55_55 <= stb_ram_dout[20]
    stb_ram_rd_data_56_56 <= stb_ram_dout[18]
    stb_ram_rd_data_57_57 <= stb_ram_dout[16]
    stb_ram_rd_data_58_58 <= stb_ram_dout[14]
    stb_ram_rd_data_59_59 <= stb_ram_dout[12]
    stb_ram_rd_data_60_60 <= stb_ram_dout[10]
    stb_ram_rd_data_61_61 <= stb_ram_dout[8]
    stb_ram_rd_data_62_62 <= stb_ram_dout[6]
    stb_ram_rd_data_63_63 <= stb_ram_dout[4]
    stb_ram_rd_data <= cat(
      stb_ram_rd_data_63_63, stb_ram_rd_data_62_62, stb_ram_rd_data_61_61, stb_ram_rd_data_60_60,
      stb_ram_rd_data_59_59, stb_ram_rd_data_58_58, stb_ram_rd_data_57_57, stb_ram_rd_data_56_56,
      stb_ram_rd_data_55_55, stb_ram_rd_data_54_54, stb_ram_rd_data_53_53, stb_ram_rd_data_52_52,
      stb_ram_rd_data_51_51, stb_ram_rd_data_50_50, stb_ram_rd_data_49_49, stb_ram_rd_data_48_48,
      stb_ram_rd_data_47_47, stb_ram_rd_data_46_46, stb_ram_rd_data_45_45, stb_ram_rd_data_44_44,
      stb_ram_rd_data_43_43, stb_ram_rd_data_42_42, stb_ram_rd_data_41_41, stb_ram_rd_data_40_40,
      stb_ram_rd_data_39_39, stb_ram_rd_data_38_38, stb_ram_rd_data_37_37, stb_ram_rd_data_36_36,
      stb_ram_rd_data_35_35, stb_ram_rd_data_34_34, stb_ram_rd_data_33_33, stb_ram_rd_data_32_32,
      stb_ram_rd_data_31_31, stb_ram_rd_data_30_30, stb_ram_rd_data_29_29, stb_ram_rd_data_28_28,
      stb_ram_rd_data_27_27, stb_ram_rd_data_26_26, stb_ram_rd_data_25_25, stb_ram_rd_data_24_24,
      stb_ram_rd_data_23_23, stb_ram_rd_data_22_22, stb_ram_rd_data_21_21, stb_ram_rd_data_20_20,
      stb_ram_rd_data_19_19, stb_ram_rd_data_18_18, stb_ram_rd_data_17_17, stb_ram_rd_data_16_16,
      stb_ram_rd_data_15_15, stb_ram_rd_data_14_14, stb_ram_rd_data_13_13, stb_ram_rd_data_12_12,
      stb_ram_rd_data_11_11, stb_ram_rd_data_10_10, stb_ram_rd_data_9_9, stb_ram_rd_data_8_8,
      stb_ram_rd_data_7_7, stb_ram_rd_data_6_6, stb_ram_rd_data_5_5, stb_ram_rd_data_4_4,
      stb_ram_rd_data_3_3, stb_ram_rd_data_2_2, stb_ram_rd_data_1_1, stb_ram_rd_data_0_0
    )
    stb_ram_rd_ecc_0_0 <= stb_ram_dout[49]
    stb_ram_rd_ecc_1_1 <= stb_ram_dout[47]
    stb_ram_rd_ecc_2_2 <= stb_ram_dout[45]
    stb_ram_rd_ecc_3_3 <= stb_ram_dout[43]
    stb_ram_rd_ecc_4_4 <= stb_ram_dout[41]
    stb_ram_rd_ecc_5_5 <= stb_ram_dout[39]
    stb_ram_rd_ecc_6_6 <= stb_ram_dout[37]
    stb_ram_rd_ecc_7_7 <= stb_ram_dout[48]
    stb_ram_rd_ecc_8_8 <= stb_ram_dout[46]
    stb_ram_rd_ecc_9_9 <= stb_ram_dout[44]
    stb_ram_rd_ecc_10_10 <= stb_ram_dout[42]
    stb_ram_rd_ecc_11_11 <= stb_ram_dout[40]
    stb_ram_rd_ecc_12_12 <= stb_ram_dout[38]
    stb_ram_rd_ecc_13_13 <= stb_ram_dout[36]
    stb_ram_rd_ecc <= cat(
      stb_ram_rd_ecc_13_13, stb_ram_rd_ecc_12_12, stb_ram_rd_ecc_11_11, stb_ram_rd_ecc_10_10,
      stb_ram_rd_ecc_9_9, stb_ram_rd_ecc_8_8, stb_ram_rd_ecc_7_7, stb_ram_rd_ecc_6_6,
      stb_ram_rd_ecc_5_5, stb_ram_rd_ecc_4_4, stb_ram_rd_ecc_3_3, stb_ram_rd_ecc_2_2,
      stb_ram_rd_ecc_1_1, stb_ram_rd_ecc_0_0
    )
    lru_rdata_m_5_0 <= lru_dout[5..0]
    lru_rdata_m_11_6 <= lru_dout[13..8]
    lru_rdata_m_17_12 <= lru_dout[21..16]
    lru_rdata_m_23_18 <= lru_dout[29..24]
    lru_rdata_m <= cat(lru_rdata_m_23_18, lru_rdata_m_17_12, lru_rdata_m_11_6, lru_rdata_m_5_0)
    lru_parity_unused_0_0 <= lru_dout[6]
    lru_parity_unused_1_1 <= lru_dout[14]
    lru_parity_unused_2_2 <= lru_dout[22]
    lru_parity_unused_3_3 <= lru_dout[30]
    lru_parity_unused <= cat(lru_parity_unused_3_3, lru_parity_unused_2_2, lru_parity_unused_1_1, lru_parity_unused_0_0)
    lru_unused_0_0 <= lru_dout[7]
    lru_unused_1_1 <= lru_dout[15]
    lru_unused_2_2 <= lru_dout[23]
    lru_unused_3_3 <= lru_dout[31]
    lru_unused <= cat(lru_unused_3_3, lru_unused_2_2, lru_unused_1_1, lru_unused_0_0)
    sbs_pcx_rq_vld <= cat(
      sbs7_sbs_pcx_rq_vld, sbs6_sbs_pcx_rq_vld, sbs5_sbs_pcx_rq_vld, sbs4_sbs_pcx_rq_vld,
      sbs3_sbs_pcx_rq_vld, sbs2_sbs_pcx_rq_vld, sbs1_sbs_pcx_rq_vld, sbs0_sbs_pcx_rq_vld
    )
    sbs_atm_rq_vld <= cat(
      sbs7_sbs_atm_rq_vld, sbs6_sbs_atm_rq_vld, sbs5_sbs_atm_rq_vld, sbs4_sbs_atm_rq_vld,
      sbs3_sbs_atm_rq_vld, sbs2_sbs_atm_rq_vld, sbs1_sbs_atm_rq_vld, sbs0_sbs_atm_rq_vld
    )
    sbs_asi_rq_vld <= cat(
      sbs7_sbs_asi_rq_vld, sbs6_sbs_asi_rq_vld, sbs5_sbs_asi_rq_vld, sbs4_sbs_asi_rq_vld,
      sbs3_sbs_asi_rq_vld, sbs2_sbs_asi_rq_vld, sbs1_sbs_asi_rq_vld, sbs0_sbs_asi_rq_vld
    )
    sbs_state_asi_rngf <= cat(
      sbs7_sbs_state_asi_rngf, sbs6_sbs_state_asi_rngf, sbs5_sbs_state_asi_rngf,
      sbs4_sbs_state_asi_rngf, sbs3_sbs_state_asi_rngf, sbs2_sbs_state_asi_rngf,
      sbs1_sbs_state_asi_rngf, sbs0_sbs_state_asi_rngf
    )
    sbs_pcx_pst_ie_p4 <= cat(
      sbs7_sbs_pcx_pst_ie_p4, sbs6_sbs_pcx_pst_ie_p4, sbs5_sbs_pcx_pst_ie_p4, sbs4_sbs_pcx_pst_ie_p4,
      sbs3_sbs_pcx_pst_ie_p4, sbs2_sbs_pcx_pst_ie_p4, sbs1_sbs_pcx_pst_ie_p4, sbs0_sbs_pcx_pst_ie_p4
    )
    sbs_all_commited <= cat(
      sbs7_sbs_all_commited, sbs6_sbs_all_commited, sbs5_sbs_all_commited, sbs4_sbs_all_commited,
      sbs3_sbs_all_commited, sbs2_sbs_all_commited, sbs1_sbs_all_commited, sbs0_sbs_all_commited
    )
    sbs_stb_empty <= cat(
      sbs7_sbs_stb_empty, sbs6_sbs_stb_empty, sbs5_sbs_stb_empty, sbs4_sbs_stb_empty,
      sbs3_sbs_stb_empty, sbs2_sbs_stb_empty, sbs1_sbs_stb_empty, sbs0_sbs_stb_empty
    )
    sbs_stb_full <= cat(
      sbs7_sbs_stb_full, sbs6_sbs_stb_full, sbs5_sbs_stb_full, sbs4_sbs_stb_full, sbs3_sbs_stb_full,
      sbs2_sbs_stb_full, sbs1_sbs_stb_full, sbs0_sbs_stb_full
    )
    sbs_bst_req <= cat(
      sbs7_sbs_bst_req, sbs6_sbs_bst_req, sbs5_sbs_bst_req, sbs4_sbs_bst_req, sbs3_sbs_bst_req,
      sbs2_sbs_bst_req, sbs1_sbs_bst_req, sbs0_sbs_bst_req
    )
    lsu_trap_flush <= cat(
      sbs7_sbs_sync, sbs6_sbs_sync, sbs5_sbs_sync, sbs4_sbs_sync, sbs3_sbs_sync, sbs2_sbs_sync,
      sbs1_sbs_sync, sbs0_sbs_sync
    )
    sbs_asi_indet_req <= cat(
      sbs7_sbs_asi_indet_req, sbs6_sbs_asi_indet_req, sbs5_sbs_asi_indet_req, sbs4_sbs_asi_indet_req,
      sbs3_sbs_asi_indet_req, sbs2_sbs_asi_indet_req, sbs1_sbs_asi_indet_req, sbs0_sbs_asi_indet_req
    )
    sbs_asi_indet_retire <= cat(
      sbs7_sbs_asi_indet_retire, sbs6_sbs_asi_indet_retire, sbs5_sbs_asi_indet_retire,
      sbs4_sbs_asi_indet_retire, sbs3_sbs_asi_indet_retire, sbs2_sbs_asi_indet_retire,
      sbs1_sbs_asi_indet_retire, sbs0_sbs_asi_indet_retire
    )
    sbs_rmo_st_p4 <= cat(
      sbs7_sbs_rmo_st_p4, sbs6_sbs_rmo_st_p4, sbs5_sbs_rmo_st_p4, sbs4_sbs_rmo_st_p4,
      sbs3_sbs_rmo_st_p4, sbs2_sbs_rmo_st_p4, sbs1_sbs_rmo_st_p4, sbs0_sbs_rmo_st_p4
    )
    sbs_blk_st_p4 <= cat(
      sbs7_sbs_blk_st_p4, sbs6_sbs_blk_st_p4, sbs5_sbs_blk_st_p4, sbs4_sbs_blk_st_p4,
      sbs3_sbs_blk_st_p4, sbs2_sbs_blk_st_p4, sbs1_sbs_blk_st_p4, sbs0_sbs_blk_st_p4
    )
    lsu_stb_alloc <= cat(
      sbs7_lsu_stb_alloc, sbs6_lsu_stb_alloc, sbs5_lsu_stb_alloc, sbs4_lsu_stb_alloc,
      sbs3_lsu_stb_alloc, sbs2_lsu_stb_alloc, sbs1_lsu_stb_alloc, sbs0_lsu_stb_alloc
    )
    lsu_stb_dealloc <= cat(
      sbs7_lsu_stb_dealloc, sbs6_lsu_stb_dealloc, sbs5_lsu_stb_dealloc, sbs4_lsu_stb_dealloc,
      sbs3_lsu_stb_dealloc, sbs2_lsu_stb_dealloc, sbs1_lsu_stb_dealloc, sbs0_lsu_stb_dealloc
    )
    lsu_block_store_kill <= cat(
      sbs7_lsu_block_store_kill, sbs6_lsu_block_store_kill, sbs5_lsu_block_store_kill,
      sbs4_lsu_block_store_kill, sbs3_lsu_block_store_kill, sbs2_lsu_block_store_kill,
      sbs1_lsu_block_store_kill, sbs0_lsu_block_store_kill
    )
    lsu_stb_empty <= cat(
      sbs7_lsu_stb_empty, sbs6_lsu_stb_empty, sbs5_lsu_stb_empty, sbs4_lsu_stb_empty,
      sbs3_lsu_stb_empty, sbs2_lsu_stb_empty, sbs1_lsu_stb_empty, sbs0_lsu_stb_empty
    )
  end
end
