# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: spc.v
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

# design/sys/iop/spc/rtl/spc.v:35 (fixed configuration)
class Spc < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "spc"
  end

  output :monitor, width: 8
  input :gclk
  input :scan_in, width: 2
  input :tcu_pce_ov
  input :tcu_clk_stop
  input :tcu_aclk
  input :tcu_bclk
  input :tcu_dectest
  input :tcu_muxtest
  input :tcu_scan_en
  input :tcu_array_wr_inhibit
  input :tcu_se_scancollar_in
  input :tcu_se_scancollar_out
  input :tcu_atpg_mode
  input :rst_wmr_protect
  output :scan_out, width: 2
  input :tcu_shscan_pce_ov
  input :tcu_shscan_clk_stop
  input :tcu_shscan_aclk
  input :tcu_shscan_bclk
  input :tcu_shscan_scan_in
  input :tcu_shscan_scan_en
  input :tcu_shscanid, width: 3
  output :spc_shscan_scan_out
  input :cluster_arst_l
  input :tcu_spc_mbist_scan_in
  input :tcu_mbist_bisi_en
  input :tcu_spc_mbist_start
  input :tcu_mbist_user_mode
  output :spc_mbist_fail
  output :spc_mbist_done
  output :spc_tcu_mbist_scan_out
  input :const_cpuid, width: 3
  input :tcu_ss_mode
  input :tcu_do_mode
  input :tcu_ss_request
  input :ncu_cmp_tick_enable
  output :spc_ss_complete
  input :ncu_wmr_vec_mask
  output :spc_hardstop_request
  output :spc_softstop_request
  output :spc_trigger_pulse
  input :ncu_spc_pm
  input :ncu_spc_ba01
  input :ncu_spc_ba23
  input :ncu_spc_ba45
  input :ncu_spc_ba67
  input :efu_spc_fuse_data
  input :efu_spc_fuse_ixfer_en
  input :efu_spc_fuse_dxfer_en
  input :efu_spc_fuse_iclr
  input :efu_spc_fuse_dclr
  output :spc_efu_fuse_ddata
  output :spc_efu_fuse_idata
  output :spc_efu_fuse_ixfer_en
  output :spc_efu_fuse_dxfer_en
  input :vnw_ary0
  input :vnw_ary1
  input :tcu_spc_lbist_start
  input :tcu_spc_lbist_scan_in
  input :tcu_spc_lbist_pgm
  input :tcu_spc_test_mode
  output :spc_tcu_lbist_done
  output :spc_tcu_lbist_scan_out
  input :dmo_din, width: 36
  input :dmo_coresel
  input :dmo_icmuxctl
  input :dmo_dcmuxctl
  output :dmo_dout, width: 36
  input :ncu_spc_l2_idx_hash_en
  input :cpx_spc_data_cx, width: 146
  input :pcx_spc_grant_px, width: 9
  output :spc_pcx_req_pq, width: 9
  output :spc_pcx_atm_pq, width: 9
  output :spc_pcx_data_pa, width: 130
  input :tcu_core_running, width: 8
  output :spc_core_running_status, width: 8
  input :power_throttle, width: 3
  output :spc_dbg_instr_cmt_grp0, width: 2
  output :spc_dbg_instr_cmt_grp1, width: 2
  input :hver_mask_minor_rev, width: 4
  input :ccu_slow_cmp_sync_en
  input :ccu_cmp_slow_sync_en

  wire :lsu_scanin
  wire :msf0_scanout
  wire :l2clk
  wire :lb_se_sc_out
  wire :pce_ov_br
  wire :lb_scan_en_br
  wire :spc_aclk_br
  wire :spc_bclk_br
  wire :gkt_scanin
  wire :msf1_scanout
  wire :tcu_spc_lbist_scan_in_buf
  wire :spc_tcu_lbist_scan_out_buf
  wire :pce_ov_tr
  wire :tcu_aclk_buf
  wire :tcu_bclk_buf
  wire :tcu_scan_en_buf
  wire :tcu_se_scancollar_in_buf
  wire :tcu_se_scancollar_out_buf
  wire :tcu_array_wr_inhibit_buf
  wire :tcu_spc_test_mode_buf
  wire :scan_in_buf, width: 2
  wire :scan_out_buf, width: 2
  wire :tcu_spc_lbist_start_buf
  wire :tcu_spc_lbist_pgm_buf
  wire :lb_lbist_done
  wire :lb_lbist_running
  wire :wmr_protect_scanin
  wire :dmo_scanin
  wire :clk_spc_scanin
  wire :mmu_scanin
  wire :ifu_ibu_scanin
  wire :ifu_ftu_scanin
  wire :ifu_cmu_scanin
  wire :dec_scanin
  wire :pku_scanin
  wire :exu0_scanin
  wire :exu1_scanin
  wire :tlu_scanin
  wire :spu_scanin
  wire :fgu_scanin
  wire :mmu_wmr_scanout
  wire :dmo_scanout
  wire :clk_spc_scanout
  wire :pmu_scanout
  wire :ifu_ibu_scanout
  wire :ifu_ftu_scanout
  wire :ifu_cmu_scanout
  wire :dec_scanout
  wire :pku_scanout
  wire :exu0_scanout
  wire :exu1_scanout
  wire :tlu_scanout
  wire :lsu_scanout
  wire :spu_scanout
  wire :fgu_scanout
  wire :gkt_scanout
  wire :lb_mb_channel_si
  wire :mb2_scanout
  wire :tcu_spc_mbist_scan_in_buf
  wire :spc_tcu_mbist_scan_out_buf
  wire :lb_aclk
  wire :lb_bclk
  wire :lb_scan_en
  wire :lb_se_sc_in
  wire :lb_clk_stop
  wire :lb_array_wr_inhibit
  wire :lb_scan_en_wmr
  wire :spc_aclk
  wire :spc_aclk_wmr
  wire :clk_array_wr_inhibit
  wire :spc_bclk
  wire :cluster_arst_l_buf
  wire :cmp_slow_sync_en
  wire :pce_ov
  wire :por_unused
  wire :rst_wmr_protect_buf
  wire :slow_cmp_sync_en
  wire :tcu_pce_ov_buf
  wire :msf0_atpg_mode_buf
  wire :wmr_unused
  wire :dcc_dmo_parity, width: 4
  wire :lsu_exu_ld_data_b, width: 64
  wire :mmu_l15_addr, width: 36
  wire :mmu_l15_cpkt, width: 5
  wire :spu_l15_addr, width: 36
  wire :spu_l15_cpkt, width: 13
  wire :spu_l15_data, width: 64
  wire :exu1_wmr_scanout
  wire :fgu_wmr_scanout
  wire :spc_aclk_tr
  wire :spc_aclk_wmr_tr
  wire :spc_bclk_tr
  wire :lb_scan_en_tr
  wire :tcu_dectest_buf
  wire :tcu_muxtest_buf
  wire :exu_fgu_fmov_vld_m
  wire :dec_spu_grant_fgu_d
  wire :tlu_core_running_status, width: 8
  wire :pmu_rngl_cdbus, width: 65
  wire :fgu_rngl_cdbus, width: 65
  wire :lsu_fgu_fld_data_b, width: 64
  wire :exu_fgu_rs1_e, width: 64
  wire :exu_fgu_rs2_e, width: 64
  wire :spu_fgu_rs1_e, width: 64
  wire :spu_fgu_rs2_e, width: 64
  wire :mb2_addr, width: 10
  wire :mb2_run
  wire :mb2_write_data, width: 8
  wire :mb2_frf_read_en
  wire :mb2_frf_write_en
  wire :pce_ov_bl
  wire :lb_scan_en_bl
  wire :spc_aclk_bl
  wire :spc_bclk_bl
  wire :lsu_cpx_valid
  wire :lsu_wmr_scanout
  wire :ifu_ftu_wmr_scanout
  wire :spc_aclk_wmr_bl
  wire :mb0_run
  wire :mb0_ict_write_en
  wire :mb0_ict_read_en
  wire :mb0_icd_write_en
  wire :mb0_icd_read_en
  wire :mb0_icv_write_en
  wire :mb0_icv_read_en
  wire :mb0_itb_write_en
  wire :mb0_itb_read_en
  wire :mb0_addr, width: 12
  wire :mb0_write_data, width: 8
  wire :mb0_cmpsel, width: 3
  wire :exu_address0_e_rep01, width: 48
  wire :exu_address1_e_rep01, width: 48
  wire :tlu_trap_pc_0_valid
  wire :tlu_trap_pc_1_valid
  wire :tlu_trap_pc_0, width: 48
  wire :tlu_trap_pc_1, width: 48
  wire :tlu_npc_w, width: 46
  wire :lsu_rngl_cdbus, width: 65
  wire :ifu_rngl_cdbus, width: 65
  wire :cmu_inst3_v
  wire :cmu_inst2_v
  wire :cmu_inst1_v
  wire :cmu_inst0_v
  wire :efu_spc_fuse_data_buf
  wire :efu_spc_fuse_ixfer_en_buf
  wire :efu_spc_fuse_iclr_buf
  wire :spc_efu_fuse_ixfer_en_buf
  wire :spc_efu_fuse_idata_buf
  wire :lsu_cpx_cpkt, width: 18
  wire :lsu_cpx_data, width: 128
  wire :mmu_dtlb_reload_stall
  wire :power_throttle_buf, width: 3
  wire :lsu_frf_read_pending
  wire :msf0_do_mode
  wire :dec_br_taken_e1, width: 2
  wire :tlu_spec_enable, width: 8
  wire :exu0_wmr_scanout
  wire :del_pick_d, width: 8
  wire :dec_tid0_p, width: 2
  wire :dec_inst0_rs1_vld_p
  wire :dec_inst0_rs2_vld_p
  wire :dec_inst0_rs3_vld_p
  wire :dec_inst0_rs1_p, width: 5
  wire :dec_inst0_rs2_p, width: 5
  wire :dec_inst0_rs3_p, width: 5
  wire :dec_exu_clken, width: 2
  wire :dec_inst0_d, width: 33
  wire :dec_inst0_rd_d, width: 5
  wire :dec_decode0_d
  wire :dec_valid_e, width: 2
  wire :dec_flush_m, width: 2
  wire :dec_flush_b, width: 2
  wire :fgu_exu_result_fx5_rep1, width: 64
  wire :fgu_exu_w_vld_fx5, width: 2
  wire :tlu_pc_0_d, width: 46
  wire :tlu_itlb_bypass_e, width: 2
  wire :tlu_flush_exu_b, width: 2
  wire :tlu_ccr_0, width: 8
  wire :tlu_cwp_0, width: 3
  wire :tlu_ccr_cwp_0_valid
  wire :tlu_ccr_cwp_0_tid, width: 2
  wire :tlu_pstate_am, width: 8
  wire :tlu_gl0, width: 2
  wire :tlu_gl1, width: 2
  wire :tlu_gl2, width: 2
  wire :tlu_gl3, width: 2
  wire :tlu_cerer_irf
  wire :tlu_ceter_pscce, width: 8
  wire :mb2_write_data_p1, width: 8
  wire :mb2_irf_write_en
  wire :mb2_irf_read_en
  wire :mb2_irf_save_en
  wire :mb2_irf_restore_en
  wire :lsu_asi_error_inject, width: 32
  wire :lsu_exu_ld_data_b_rep00, width: 64
  wire :exu0_rngl_cdbus, width: 65
  wire :exu_address0_e, width: 48
  wire :exu0_mdp_mux_sel_e, width: 6
  wire :exu_ms_icc0_e
  wire :exu_rs1_data0_e, width: 64
  wire :exu_rs2_data0_e, width: 64
  wire :exu_store_data0_e, width: 64
  wire :exu0_oddwin_b, width: 4
  wire :exu_cecc_m, width: 2
  wire :exu_uecc_m, width: 2
  wire :exu_misalign_m, width: 2
  wire :exu_oor_va_m, width: 2
  wire :exu_tcc_m, width: 2
  wire :exu_tof_m, width: 2
  wire :exu0_trap_number_b, width: 8
  wire :exu_spill_b, width: 2
  wire :exu_fill_m, width: 2
  wire :exu_normal_b, width: 2
  wire :exu_cleanwin_b, width: 2
  wire :exu0_wstate_b, width: 3
  wire :exu0_ccr0, width: 8
  wire :exu0_ccr1, width: 8
  wire :exu0_ccr2, width: 8
  wire :exu0_ccr3, width: 8
  wire :exu_ecc_m, width: 2
  wire :exu0_ecc_check_m, width: 8
  wire :exu0_ecc_addr_m, width: 5
  wire :exu_gsr_data0_m, width: 32
  wire :exu_gsr_vld0_m, width: 2
  wire :exu_cmov_true_m, width: 2
  wire :dec_br_taken_e, width: 2
  wire :exu_ibp_m, width: 2
  wire :exu_lsu_va_error_m, width: 2
  wire :exu_y_data0_e, width: 32
  wire :exu0_cwp0, width: 3
  wire :exu0_cwp1, width: 3
  wire :exu0_cwp2, width: 3
  wire :exu0_cwp3, width: 3
  wire :exu0_window_block
  wire :exu_tlu_window_block, width: 2
  wire :exu_ecc_winop_flush_m, width: 2
  wire :exu_test_valid0
  wire :exu_test_tid0, width: 2
  wire :exu_test_addr0, width: 5
  wire :exu0_mbi_irf_fail_, width: 2
  wire :dec_tid1_p, width: 2
  wire :dec_inst1_rs1_vld_p
  wire :dec_inst1_rs2_vld_p
  wire :dec_inst1_rs3_vld_p
  wire :dec_inst1_rs1_p, width: 5
  wire :dec_inst1_rs2_p, width: 5
  wire :dec_inst1_rs3_p, width: 5
  wire :dec_inst1_d, width: 33
  wire :dec_inst1_rd_d, width: 5
  wire :dec_decode1_d
  wire :fgu_exu_result_fx5_rep0, width: 64
  wire :tlu_pc_1_d, width: 46
  wire :tlu_ccr_1, width: 8
  wire :tlu_cwp_1, width: 3
  wire :tlu_ccr_cwp_1_valid
  wire :tlu_ccr_cwp_1_tid, width: 2
  wire :tlu_gl4, width: 2
  wire :tlu_gl5, width: 2
  wire :tlu_gl6, width: 2
  wire :tlu_gl7, width: 2
  wire :lsu_exu_ld_data_b_rep01, width: 64
  wire :exu1_rngl_cdbus, width: 65
  wire :exu_address1_e, width: 48
  wire :exu1_mdp_mux_sel_e, width: 6
  wire :exu_ms_icc1_e
  wire :exu_rs1_data1_e, width: 64
  wire :exu_rs2_data1_e, width: 64
  wire :exu_store_data1_e, width: 64
  wire :exu1_oddwin_b, width: 4
  wire :exu1_trap_number_b, width: 8
  wire :exu1_wstate_b, width: 3
  wire :exu1_ccr0, width: 8
  wire :exu1_ccr1, width: 8
  wire :exu1_ccr2, width: 8
  wire :exu1_ccr3, width: 8
  wire :exu1_ecc_check_m, width: 8
  wire :exu1_ecc_addr_m, width: 5
  wire :exu_gsr_data1_m, width: 32
  wire :exu_gsr_vld1_m, width: 2
  wire :exu_y_data1_e, width: 32
  wire :exu1_cwp0, width: 3
  wire :exu1_cwp1, width: 3
  wire :exu1_cwp2, width: 3
  wire :exu1_cwp3, width: 3
  wire :exu1_window_block
  wire :exu_test_valid1
  wire :exu_test_tid1, width: 2
  wire :exu_test_addr1, width: 5
  wire :exu1_mbi_irf_fail_, width: 2
  wire :tlu_wmr_scanout
  wire :pce_ov_tl
  wire :lb_scan_en_tl
  wire :spc_aclk_tl
  wire :spc_aclk_wmr_tl
  wire :spc_bclk_tl
  wire :hver_mask_minor_rev_buf, width: 4
  wire :msf0_cmp_tick_enable
  wire :msf0_ss_mode
  wire :msf0_ss_request
  wire :msf0_wmr_vec_mask
  wire :exu_address0_e_rep0, width: 48
  wire :exu_address1_e_rep0, width: 48
  wire :fgu_cecc_fx2_rep1
  wire :fgu_uecc_fx2_rep1
  wire :l15_mmu_valid
  wire :l15_spc_cpkt, width: 18
  wire :l15_spc_data1, width: 128
  wire :mb1_tsa0_write_en
  wire :mb1_tsa1_write_en
  wire :mb1_tca_write_en
  wire :mb1_addr, width: 8
  wire :mb1_run
  wire :mb1_write_data, width: 8
  wire :mb1_tsa0_read_en
  wire :mb1_tsa1_read_en
  wire :mb1_tca_read_en
  wire :mb1_cmpsel, width: 5
  wire :dec_block_store_b, width: 8
  wire :lsu_rngf_cdbus, width: 65
  wire :lsu_mmu_va_b, width: 48
  wire :spu_pmu_ma_busy, width: 4
  wire :spc_shscan_scan_out_buf
  wire :tcu_shscan_pce_ov_buf
  wire :msf0_shscan_clk_stop
  wire :tcu_shscan_aclk_buf
  wire :tcu_shscan_bclk_buf
  wire :tcu_shscan_scan_en_buf
  wire :tcu_shscan_scan_in_buf
  wire :msf0_shscanid, width: 3
  wire :msf0_core_running, width: 8
  wire :dmo_coresel_buff
  wire :dmo_dcmuxctl_buf
  wire :spc_aclk_wmr_br
  wire :fgu_lsu_fst_data_fx1, width: 64
  wire :cpx_spc_data_cx_rep0, width: 146
  wire :tlu_rngf_cdbus, width: 65
  wire :mb0_dca_read_en
  wire :mb0_dca_write_en
  wire :mb0_dta_read_en
  wire :mb0_dta_write_en
  wire :mb0_dva_read_en
  wire :mb0_dva_write_en
  wire :mb0_lru_read_en
  wire :mb0_lru_write_en
  wire :mb0_dtb_read_en
  wire :mb0_dtb_write_en
  wire :mb0_stb_cam_read_en
  wire :mb0_stb_cam_write_en
  wire :mb0_stb_ram_read_en
  wire :mb0_stb_ram_write_en
  wire :mb0_cpq_read_en
  wire :mb0_cpq_write_en
  wire :efu_spc_fuse_dxfer_en_buf
  wire :efu_spc_fuse_dclr_buf
  wire :spc_efu_fuse_ddata_buf
  wire :spc_efu_fuse_dxfer_en_buf
  wire :fgu_mul_result_fx5, width: 64
  wire :dec_spu_grant_d_rep0
  wire :spu_rngl_cdbus, width: 65
  wire :l15_spu_valid
  wire :mb2_write_data_p2, width: 8
  wire :mb2_arf_read_en
  wire :mb2_arf_write_en
  wire :mb2_mam_read_en
  wire :mb2_mam_write_en
  wire :mb2_rrf_read_en
  wire :mb2_rrf_write_en
  wire :mmu_scanout
  wire :mb1_mra0_write_en
  wire :mb1_mra1_write_en
  wire :mb1_scp0_write_en
  wire :mb1_scp1_write_en
  wire :mb1_mra0_read_en
  wire :mb1_mra1_read_en
  wire :mb1_scp0_read_en
  wire :mb1_scp1_read_en
  wire :dec_valid0_d
  wire :dec_tid0_d, width: 2
  wire :dec_instr0_type_d, width: 10
  wire :dec_valid1_d
  wire :dec_tid1_d, width: 2
  wire :dec_instr1_type_d, width: 10
  wire :dec_pmu_valid_e, width: 2
  wire :lsu_dcerr_tid_g, width: 3
  wire :lsu_pmu_mem_type_b, width: 3
  wire :mb0_scanin
  wire :mb0_scanout
  wire :tcu_spc_mbist_start_buf0
  wire :msf0_mbist_user_mode_ff
  wire :msf0_mbist_bisi_en_ff
  wire :mb2_mb0_fail
  wire :mb1_mb0_fail
  wire :mb2_mb0_done
  wire :mb1_mb0_done
  wire :spc_mbist_fail_buf
  wire :spc_mbist_done_buf
  wire :mb0_addr_unused, width: 4
  wire :mb1_scanin
  wire :mb1_scanout
  wire :mb1_addr_unused, width: 8
  wire :mb2_scanin
  wire :mb2_addr_unused, width: 6
  wire :fgu_exu_result_fx5, width: 64
  wire :fgu_cecc_fx2
  wire :fgu_uecc_fx2
  wire :tcu_spc_mbist_start_ff
  wire :spc_mbist_fail_ff
  wire :spc_mbist_done_ff
  wire :ftu_instr_0_c, width: 33
  wire :ftu_instr_1_c, width: 33
  wire :ftu_instr_2_c, width: 33
  wire :ftu_instr_3_c, width: 33
  wire :ftu_instr_exceptions_c, width: 5
  wire :ftu_instr_0_c_rep0, width: 33
  wire :ftu_instr_0_c_rep1, width: 33
  wire :ftu_instr_0_c_rep2, width: 33
  wire :ftu_instr_0_c_rep3, width: 33
  wire :ftu_instr_1_c_rep0, width: 33
  wire :ftu_instr_1_c_rep1, width: 33
  wire :ftu_instr_1_c_rep2, width: 33
  wire :ftu_instr_1_c_rep3, width: 33
  wire :ftu_instr_2_c_rep0, width: 33
  wire :ftu_instr_2_c_rep1, width: 33
  wire :ftu_instr_2_c_rep2, width: 33
  wire :ftu_instr_2_c_rep3, width: 33
  wire :ftu_instr_3_c_rep0, width: 33
  wire :ftu_instr_3_c_rep1, width: 33
  wire :ftu_instr_3_c_rep2, width: 33
  wire :ftu_instr_3_c_rep3, width: 33
  wire :ftu_instr_0_exceptions_c_rep0, width: 5
  wire :ftu_instr_0_exceptions_c_rep1, width: 5
  wire :ftu_instr_0_exceptions_c_rep2, width: 5
  wire :ftu_instr_0_exceptions_c_rep3, width: 5
  wire :ftu_instr_1_exceptions_c_rep0, width: 5
  wire :ftu_instr_1_exceptions_c_rep1, width: 5
  wire :ftu_instr_1_exceptions_c_rep2, width: 5
  wire :ftu_instr_1_exceptions_c_rep3, width: 5
  wire :ftu_instr_2_exceptions_c_rep0, width: 5
  wire :ftu_instr_2_exceptions_c_rep1, width: 5
  wire :ftu_instr_2_exceptions_c_rep2, width: 5
  wire :ftu_instr_2_exceptions_c_rep3, width: 5
  wire :ftu_instr_3_exceptions_c_rep0, width: 5
  wire :ftu_instr_3_exceptions_c_rep1, width: 5
  wire :ftu_instr_3_exceptions_c_rep2, width: 5
  wire :ftu_instr_3_exceptions_c_rep3, width: 5
  wire :dec_spu_grant_d
  wire :tlu_ss_complete
  wire :tlu_hardstop_request
  wire :tlu_softstop_request
  wire :tlu_trigger_pulse
  wire :tlu_dbg_instr_cmt_grp0, width: 2
  wire :tlu_dbg_instr_cmt_grp1, width: 2
  wire :wmr_protect
  wire :core_isolate
  wire :ic_dmo_rd_data, width: 33
  wire :lsu_gkt_pmen
  wire :ifu_l15_valid
  wire :mmu_l15_valid
  wire :lsu_l15_valid
  wire :spu_l15_valid
  wire :lsu_l15_lock
  wire :ifu_l15_addr, width: 40
  wire :lsu_l15_addr, width: 40
  wire :ifu_l15_cpkt, width: 8
  wire :lsu_l15_cpkt, width: 26
  wire :lsu_l15_data, width: 64
  wire :l15_ifu_grant
  wire :l15_mmu_grant
  wire :l15_lsu_grant
  wire :l15_spu_grant
  wire :gkt_ifu_legal, width: 4
  wire :gkt_ifu_flip_parity, width: 4
  wire :l15_pmu_xbar_optype, width: 7
  wire :dec_frf_r1_addr_d, width: 5
  wire :dec_frf_r2_addr_d, width: 5
  wire :dec_frf_r1_vld_d
  wire :dec_frf_r2_vld_d
  wire :dec_frf_r1_32b_d
  wire :dec_frf_r2_32b_d
  wire :dec_frf_r1_odd32b_d
  wire :dec_frf_r2_odd32b_d
  wire :dec_frf_w_vld_d
  wire :dec_frf_w_addr_d, width: 5
  wire :dec_frf_w_32b_d
  wire :dec_frf_w_odd32b_d
  wire :dec_exu_src_vld_d
  wire :dec_irf_w_addr_d, width: 5
  wire :dec_frf_store_d
  wire :dec_fsr_store_d
  wire :dec_fgu_op3_d, width: 6
  wire :dec_fgu_opf_d, width: 8
  wire :dec_fgu_decode_d
  wire :dec_fgu_valid_e
  wire :dec_fgu_tid_d, width: 3
  wire :dec_flush_f1
  wire :dec_flush_f2
  wire :fgu_cmp_fcc_fx3, width: 2
  wire :fgu_cmp_fcc_vld_fx3, width: 4
  wire :fgu_cmp_fcc_tid_fx2, width: 3
  wire :fgu_fld_fcc_fx3, width: 8
  wire :fgu_fld_fcc_vld_fx3, width: 2
  wire :fgu_fprs_fef, width: 8
  wire :fgu_fdiv_stall
  wire :fgu_idiv_stall, width: 2
  wire :fgu_divide_completion, width: 8
  wire :tlu_flush_fgu_b
  wire :tlu_cerer_frf
  wire :fgu_predict_fx2
  wire :fgu_pdist_beat2_fx1
  wire :fgu_ecc_addr_fx2, width: 6
  wire :fgu_ecc_check_fx2, width: 14
  wire :fgu_fpx_ieee_trap_fw
  wire :fgu_fpd_ieee_trap_fw
  wire :fgu_fpx_unfin_fw
  wire :fgu_fpd_unfin_fw
  wire :fgu_fpd_idiv0_trap_fw
  wire :fgu_fpx_trap_tid_fw, width: 3
  wire :fgu_fpd_trap_tid_fw, width: 3
  wire :lsu_fgu_fld_addr_b, width: 5
  wire :lsu_fgu_fld_vld_w
  wire :lsu_fgu_fld_b
  wire :lsu_fgu_fld_tid_b, width: 3
  wire :lsu_fgu_fld_32b_b
  wire :lsu_fgu_fld_odd32b_b
  wire :lsu_fgu_fsr_load_b
  wire :lsu_fgu_exception_w
  wire :lsu_block_store_m
  wire :lsu_fgu_pmen
  wire :lsu_asi_clken
  wire :fgu_fst_ecc_error_fx2
  wire :exu_fgu_gsr_m, width: 32
  wire :exu_fgu_gsr_vld_m, width: 2
  wire :exu_fgu_flush_m
  wire :fgu_exu_icc_fx5, width: 4
  wire :fgu_exu_xcc_fx5, width: 2
  wire :fgu_exu_cc_vld_fx5
  wire :fgu_result_tid_fx5, width: 2
  wire :fgu_irf_w_addr_fx5, width: 5
  wire :spu_fgu_fpy_ctl_d, width: 7
  wire :fgu_accum_b0_fx5
  wire :fgu_mbi_frf_fail
  wire :pku_flush_buffer0, width: 8
  wire :pku_flush_upper_buffer, width: 8
  wire :ftu_fetch_thr_c, width: 8
  wire :pku_pick_p, width: 8
  wire :ftu_exception_valid_c
  wire :ftu_instr_sf_valid_c
  wire :ftu_ibu_redirect_bf, width: 8
  wire :ftu_ic_no_err_c
  wire :ftu_bus_0_is_first
  wire :ftu_bus_1_is_first
  wire :ftu_bus_2_is_first
  wire :ftu_bus_3_is_first
  wire :ftu_instr_valid_c, width: 4
  wire :lsu_ifu_ibu_pmen
  wire :ftu_buffer_wr_en_f, width: 8
  wire :ifu_buf0_valid_p, width: 8
  wire :ifu_upper_buffer_valid_p, width: 8
  wire :ibu_empty, width: 8
  wire :ibu_room_4ormore, width: 8
  wire :ifu_buf0_inst0, width: 33
  wire :ifu_buf0_inst1, width: 33
  wire :ifu_buf0_inst2, width: 33
  wire :ifu_buf0_inst3, width: 33
  wire :ifu_buf0_inst4, width: 33
  wire :ifu_buf0_inst5, width: 33
  wire :ifu_buf0_inst6, width: 33
  wire :ifu_buf0_inst7, width: 33
  wire :ifu_buf0_excp0, width: 5
  wire :ifu_buf0_excp1, width: 5
  wire :ifu_buf0_excp2, width: 5
  wire :ifu_buf0_excp3, width: 5
  wire :ifu_buf0_excp4, width: 5
  wire :ifu_buf0_excp5, width: 5
  wire :ifu_buf0_excp6, width: 5
  wire :ifu_buf0_excp7, width: 5
  wire :mbi_cambist_run
  wire :mbi_cambist_shift
  wire :mbi_dis_clr_ubit
  wire :mbi_init_to_zero
  wire :mbi_itb_cam_en_pre
  wire :mbi_repl_write
  wire :mbi_itb_demap_en
  wire :mbi_demap_type, width: 2
  wire :ftu_mbi_tlb_data_cmp
  wire :ftu_mbi_tlb_cam_hit
  wire :ftu_mbi_tlb_cam_mhit
  wire :ftu_mbi_tlb_ctxt0_hit
  wire :ftu_mbi_tlb_valid
  wire :ftu_mbi_tlb_used
  wire :lsu_ifu_direct_map
  wire :ftu_mbi_ict_fail
  wire :ftu_mbi_icd_fail
  wire :ftu_mbi_itb_fail
  wire :ftu_mbi_icv_fail
  wire :tlu_retry, width: 2
  wire :tlu_ifu_hpstate_hpriv, width: 8
  wire :tlu_ifu_pstate_priv, width: 8
  wire :tlu_ifu_invalidate, width: 2
  wire :cmu_fill_paddr, width: 40
  wire :cmu_inval_ack, width: 8
  wire :cmu_l2_err, width: 2
  wire :cmu_l2miss
  wire :tlu_cerer_ittp
  wire :tlu_cerer_itdp
  wire :tlu_cerer_ittm
  wire :tlu_cerer_icl2c
  wire :tlu_cerer_icl2u
  wire :tlu_cerer_icl2nd
  wire :tlu_cerer_icvp
  wire :tlu_cerer_ictp
  wire :tlu_cerer_ictm
  wire :cmu_icache_invalidate
  wire :cmu_evic_invalidate
  wire :cmu_icache_invalidate_way, width: 3
  wire :cmu_icache_inv_way1, width: 3
  wire :cmu_icache_invalidate_index, width: 6
  wire :dec_load_flush_w, width: 2
  wire :tlu_trap_0_tid, width: 2
  wire :tlu_trap_1_tid, width: 2
  wire :tlu_flush_ifu, width: 8
  wire :tlu_itlb_reload, width: 2
  wire :tlu_itlb_bypass, width: 8
  wire :tlu_tl_gt_0, width: 8
  wire :cmu_null_st, width: 8
  wire :cmu_dupmiss_st, width: 8
  wire :cmu_rst_dupmiss, width: 8
  wire :cmu_any_un_cacheable
  wire :cmu_any_data_ready
  wire :cmu_thr0_data_ready
  wire :cmu_thr1_data_ready
  wire :cmu_thr2_data_ready
  wire :cmu_thr3_data_ready
  wire :cmu_thr4_data_ready
  wire :cmu_thr5_data_ready
  wire :cmu_thr6_data_ready
  wire :cmu_thr7_data_ready
  wire :cmu_fill_inst0, width: 33
  wire :cmu_fill_inst1, width: 33
  wire :cmu_fill_inst2, width: 33
  wire :cmu_fill_inst3, width: 33
  wire :lsu_ic_enable, width: 8
  wire :lsu_ifu_no_miss, width: 8
  wire :lsu_ifu_ctxt_data, width: 13
  wire :lsu_ifu_tid_w, width: 3
  wire :lsu_ifu_wr_p0ctxt
  wire :lsu_ifu_wr_p1ctxt
  wire :lsu_ifu_wr_pid
  wire :lsu_immu_enable, width: 8
  wire :lsu_ifu_ftu_pmen
  wire :lsu_ic_pmen
  wire :cmu_fill_wrway, width: 3
  wire :cmu_ic_data, width: 264
  wire :mmu_index, width: 7
  wire :ftu_rep_way, width: 3
  wire :ftu_paddr, width: 40
  wire :ftu_curr_fetch_thr_f, width: 8
  wire :ftu_ifu_quiesce, width: 8
  wire :ifu_ibuffer_write_c, width: 8
  wire :ftu_excp_way_d, width: 3
  wire :ftu_excp_tid_d, width: 3
  wire :ftu_excp_way_valid_d
  wire :ftu_thrx_un_cacheable
  wire :ftu_agc_thr0_cmiss_c
  wire :ftu_agc_thr1_cmiss_c
  wire :ftu_agc_thr2_cmiss_c
  wire :ftu_agc_thr3_cmiss_c
  wire :ftu_agc_thr4_cmiss_c
  wire :ftu_agc_thr5_cmiss_c
  wire :ftu_agc_thr6_cmiss_c
  wire :ftu_agc_thr7_cmiss_c
  wire :ftu_thr0_inv_req_c
  wire :ftu_thr1_inv_req_c
  wire :ftu_thr2_inv_req_c
  wire :ftu_thr3_inv_req_c
  wire :ftu_thr4_inv_req_c
  wire :ftu_thr5_inv_req_c
  wire :ftu_thr6_inv_req_c
  wire :ftu_thr7_inv_req_c
  wire :ftu_thr0_redirect_bf
  wire :ftu_thr1_redirect_bf
  wire :ftu_thr2_redirect_bf
  wire :ftu_thr3_redirect_bf
  wire :ftu_thr4_redirect_bf
  wire :ftu_thr5_redirect_bf
  wire :ftu_thr6_redirect_bf
  wire :ftu_thr7_redirect_bf
  wire :lsu_ifu_cmu_pmen
  wire :lsu_ifu_ld_index, width: 6
  wire :ifu_lsu_if_vld
  wire :ifu_lsu_if_tid, width: 3
  wire :ifu_lsu_if_addr, width: 6
  wire :lsu_dec_pmen
  wire :lsu_exu_pmen
  wire :tlu_cerer_icdp
  wire :tlu_dec_pstate_pef, width: 8
  wire :tlu_dec_hpstate_hpriv, width: 8
  wire :tlu_dec_pstate_priv, width: 8
  wire :tlu_window_block, width: 2
  wire :lsu_cpq_stall
  wire :pku_load_flush_w, width: 8
  wire :pku_inst_cnt_brtaken00, width: 2
  wire :pku_inst_cnt_brtaken01, width: 2
  wire :pku_inst_cnt_brtaken02, width: 2
  wire :pku_inst_cnt_brtaken03, width: 2
  wire :pku_inst_cnt_brtaken04, width: 2
  wire :pku_inst_cnt_brtaken05, width: 2
  wire :pku_inst_cnt_brtaken06, width: 2
  wire :pku_inst_cnt_brtaken07, width: 2
  wire :pku_inst_cnt_brtaken10, width: 2
  wire :pku_inst_cnt_brtaken11, width: 2
  wire :pku_inst_cnt_brtaken12, width: 2
  wire :pku_inst_cnt_brtaken13, width: 2
  wire :pku_inst_cnt_brtaken14, width: 2
  wire :pku_inst_cnt_brtaken15, width: 2
  wire :pku_inst_cnt_brtaken16, width: 2
  wire :pku_inst_cnt_brtaken17, width: 2
  wire :pku_base_pick_p, width: 8
  wire :pku_raw_pick0_p, width: 4
  wire :pku_raw_pick1_p, width: 4
  wire :pku_annul_ds_dcti_brtaken0_e, width: 8
  wire :pku_annul_ds_dcti_brtaken1_e, width: 8
  wire :pku_valid_e, width: 8
  wire :pku_ds_e, width: 8
  wire :pku_lsu_p, width: 8
  wire :pku_fgu_p, width: 8
  wire :pku_pdist_p, width: 8
  wire :pku_twocycle_p, width: 8
  wire :pku_idest_p, width: 8
  wire :pku_fdest_p, width: 8
  wire :pku_fsrc_rd_p, width: 8
  wire :pku_isrc_rs1_p, width: 8
  wire :pku_isrc_rs2_p, width: 8
  wire :pku_isrc_rd_p, width: 8
  wire :pku_flush_f1, width: 8
  wire :pku_flush_f2, width: 8
  wire :pku_flush_lm, width: 8
  wire :pku_flush_lb, width: 8
  wire :pku_flush_m, width: 8
  wire :pku_flush_b, width: 8
  wire :spu_mult_request
  wire :lsu_block_store_stall
  wire :lsu_block_store_rd, width: 2
  wire :lsu_block_store_tid, width: 3
  wire :dec_rs1_addr0_e
  wire :dec_rs1_addr1_e
  wire :dec_true_valid_e, width: 2
  wire :dec_raw_pick_p, width: 8
  wire :dec_flush_lm
  wire :dec_flush_lb
  wire :dec_exc0_m, width: 5
  wire :dec_exc1_m, width: 5
  wire :dec_inst0_cnt, width: 2
  wire :dec_inst1_cnt, width: 2
  wire :dec_tid0_m, width: 2
  wire :dec_tid1_m, width: 2
  wire :dec_inst_valid_m, width: 2
  wire :dec_lsu_inst_m, width: 2
  wire :dec_fgu_inst_m, width: 2
  wire :dec_cti_inst_m, width: 2
  wire :dec_illegal_inst_m, width: 2
  wire :dec_icache_perr_m, width: 2
  wire :dec_priv_exc_m, width: 2
  wire :dec_hpriv_exc_m, width: 2
  wire :dec_fpdisable_exc_m, width: 2
  wire :dec_br_taken_m, width: 2
  wire :dec_done_inst_m, width: 2
  wire :dec_retry_inst_m, width: 2
  wire :dec_sir_inst_m, width: 2
  wire :dec_annul_ds_m, width: 2
  wire :dec_ds_m, width: 2
  wire :dec_fgu_sel_e, width: 2
  wire :dec_fgu_sel_m, width: 2
  wire :dec_lsu_sel0_e
  wire :dec_lsu_sel1_e
  wire :dec_lsu_sel0_lower_e
  wire :dec_lsu_sel1_lower_e
  wire :dec_lsu_sel0_upper_e
  wire :dec_lsu_sel1_upper_e
  wire :dec_rs1_addr0_upper_e
  wire :dec_rs1_addr1_upper_e
  wire :dec_ld_inst_e
  wire :dec_st_inst_e
  wire :dec_fsr_ldst_e
  wire :dec_fpldst_inst_e
  wire :dec_ldst_dbl_e
  wire :dec_pref_inst_e
  wire :dec_flush_inst_e
  wire :dec_memstbar_inst_e
  wire :dec_ldst_sz_e, width: 2
  wire :dec_frf_r2_addr_e, width: 2
  wire :dec_sr_inst_e
  wire :dec_pr_inst_e
  wire :dec_hpr_inst_e
  wire :dec_casa_inst_e
  wire :dec_ldstub_inst_e
  wire :dec_swap_inst_e
  wire :dec_altspace_d
  wire :dec_sign_ext_e
  wire :dec_sraddr_e, width: 5
  wire :dec_imm_asi_vld_d
  wire :dec_imm_asi_d, width: 8
  wire :dec_lsu_tid0_d, width: 2
  wire :dec_lsu_tid1_d, width: 2
  wire :dec_lsu_tg_d
  wire :dec_lsu_rd_e, width: 5
  wire :dec_ld_inst_d
  wire :dec_lsu_sel0_d
  wire :dec_ierr_d, width: 2
  wire :dec_block_store_stall, width: 8
  wire :tlu_halted, width: 8
  wire :lsu_pku_pmen
  wire :tlu_retry_state, width: 8
  wire :lsu_sync, width: 8
  wire :lsu_complete, width: 8
  wire :lsu_stb_alloc, width: 8
  wire :lsu_stb_dealloc, width: 8
  wire :lsu_block_store_kill, width: 8
  wire :pku_quiesce, width: 8
  wire :lsu_exu_ld_b
  wire :lsu_exu_rd_m, width: 5
  wire :lsu_exu_tid_m, width: 3
  wire :lsu_exu_ld_vld_w
  wire :lsu_exu_address_e, width: 35
  wire :lsu_sel_lsu_addr_e
  wire :exu_lsu_address_e, width: 48
  wire :exu_lsu_store_data_e, width: 64
  wire :exu_lsu_rs2_e, width: 8
  wire :lsu_tlu_pmen
  wire :lsu_lddf_align_b
  wire :lsu_stdf_align_b
  wire :lsu_illegal_inst_b
  wire :lsu_daccess_prot_b
  wire :lsu_priv_action_b
  wire :lsu_va_watchpoint_b
  wire :lsu_pa_watchpoint_b
  wire :lsu_align_b
  wire :lsu_tlb_miss_b_
  wire :lsu_dae_invalid_asi_b
  wire :lsu_dae_nc_page_b
  wire :lsu_dae_nfo_page_b
  wire :lsu_dae_priv_viol_b
  wire :lsu_dae_so_page
  wire :lsu_priv_action_g
  wire :lsu_tid_g, width: 3
  wire :lsu_trap_flush, width: 8
  wire :lsu_tlb_bypass_b
  wire :lsu_tlb_real_b
  wire :lsu_sync_inst_b
  wire :lsu_stb_empty, width: 8
  wire :lsu_tlu_twocycle_m
  wire :lsu_dcmh_err_g
  wire :lsu_dcvp_err_g
  wire :lsu_dctp_err_g
  wire :lsu_dcdp_err_g
  wire :lsu_dcl2c_err_g
  wire :lsu_dcl2u_err_g
  wire :lsu_dcl2nd_err_g
  wire :lsu_dcsoc_err_g
  wire :lsu_dcerr_sfar_g, width: 9
  wire :lsu_sbdlc_err_g
  wire :lsu_sbdlu_err_g
  wire :lsu_sbdpc_err_g
  wire :lsu_sbdpu_err_g
  wire :lsu_sbapp_err_g
  wire :lsu_sbdiou_err_g
  wire :lsu_stberr_tid_g, width: 3
  wire :lsu_stberr_index_g, width: 3
  wire :lsu_stberr_priv_g, width: 2
  wire :lsu_stb_flush_g
  wire :lsu_dttp_err_b
  wire :lsu_dtdp_err_b
  wire :lsu_dtmh_err_b
  wire :lsu_perfmon_trap_b
  wire :lsu_perfmon_trap_g
  wire :lsu_ext_interrupt
  wire :lsu_ext_int_type, width: 2
  wire :lsu_ext_int_vec, width: 6
  wire :lsu_ext_int_tid, width: 3
  wire :mmu_hw_tw_enable, width: 8
  wire :mmu_write_itlb, width: 8
  wire :mmu_reload_done, width: 8
  wire :mmu_i_unauth_access, width: 8
  wire :mmu_i_tsb_miss, width: 8
  wire :mmu_d_tsb_miss, width: 8
  wire :mmu_i_tte_outofrange, width: 8
  wire :mmu_d_tte_outofrange, width: 8
  wire :mmu_itte_tag_data, width: 48
  wire :mmu_asi_data, width: 65
  wire :mmu_asi_read
  wire :mmu_dae_req
  wire :mmu_dae_tid, width: 3
  wire :mmu_asi_cecc
  wire :mmu_asi_uecc
  wire :mmu_asi_tid, width: 3
  wire :mmu_asi_index, width: 11
  wire :mmu_asi_mra_not_sca
  wire :mmu_i_l2cerr, width: 8
  wire :mmu_d_l2cerr, width: 8
  wire :mmu_i_eccerr, width: 8
  wire :mmu_d_eccerr, width: 8
  wire :mmu_thr0_err_type, width: 3
  wire :mmu_thr1_err_type, width: 3
  wire :mmu_thr2_err_type, width: 3
  wire :mmu_thr3_err_type, width: 3
  wire :mmu_thr4_err_type, width: 3
  wire :mmu_thr5_err_type, width: 3
  wire :mmu_thr6_err_type, width: 3
  wire :mmu_thr7_err_type, width: 3
  wire :mmu_thr0_err_index, width: 3
  wire :mmu_thr1_err_index, width: 3
  wire :mmu_thr2_err_index, width: 3
  wire :mmu_thr3_err_index, width: 3
  wire :mmu_thr4_err_index, width: 3
  wire :mmu_thr5_err_index, width: 3
  wire :mmu_thr6_err_index, width: 3
  wire :mmu_thr7_err_index, width: 3
  wire :spu_tlu_cwq_busy
  wire :spu_tlu_mamu_err_req, width: 11
  wire :spu_tlu_ma_int_req, width: 5
  wire :spu_tlu_cwq_int_req, width: 4
  wire :spu_tlu_l2_error, width: 6
  wire :pmu_tlu_trap_m, width: 8
  wire :pmu_tlu_debug_event, width: 8
  wire :tlu_flush_lsu_b
  wire :tlu_release_tte, width: 8
  wire :tlu_rngf_cdbus_error
  wire :tlu_asi_0, width: 8
  wire :tlu_asi_1, width: 8
  wire :tlu_asi_0_valid
  wire :tlu_asi_1_valid
  wire :tlu_asi_0_tid, width: 2
  wire :tlu_asi_1_tid, width: 2
  wire :tlu_lsu_clear_ctl_reg_, width: 8
  wire :tlu_load_i_tag_access_p, width: 8
  wire :tlu_load_i_tag_access_n, width: 8
  wire :tlu_load_d_tag_access, width: 8
  wire :tlu_load_d_tag_access_r, width: 8
  wire :tlu_pc_0_w, width: 35
  wire :tlu_pc_1_w, width: 35
  wire :tlu_iht_request, width: 8
  wire :tlu_dht_request, width: 8
  wire :tlu_mmu_tl_gt_0, width: 8
  wire :tlu_flush_pmu_b, width: 2
  wire :tlu_flush_pmu_w, width: 2
  wire :tlu_pmu_trap_taken, width: 8
  wire :tlu_pmu_trap_mask_e, width: 2
  wire :tlu_lsu_hpstate_hpriv, width: 8
  wire :tlu_lsu_pstate_priv, width: 8
  wire :tlu_pmu_hpstate_hpriv, width: 8
  wire :tlu_pmu_pstate_priv, width: 8
  wire :tlu_pstate_cle, width: 8
  wire :tlu_cerer_hwtwmu
  wire :tlu_cerer_hwtwl2
  wire :tlu_cerer_dttp
  wire :tlu_cerer_dttm
  wire :tlu_cerer_dtdp
  wire :tlu_cerer_dcl2c
  wire :tlu_cerer_dcl2u
  wire :tlu_cerer_dcl2nd
  wire :tlu_cerer_sbdlc
  wire :tlu_cerer_sbdlu
  wire :tlu_cerer_mrau
  wire :tlu_cerer_scac
  wire :tlu_cerer_scau
  wire :tlu_cerer_sbapp
  wire :tlu_cerer_l2c_socc
  wire :tlu_cerer_l2u_socu
  wire :tlu_cerer_dcvp
  wire :tlu_cerer_dctp
  wire :tlu_cerer_dctm
  wire :tlu_cerer_dcdp
  wire :tlu_cerer_sbdpc
  wire :tlu_cerer_sbdpu
  wire :tlu_cerer_mamu
  wire :tlu_cerer_mal2c
  wire :tlu_cerer_mal2u
  wire :tlu_cerer_mal2nd
  wire :tlu_cerer_cwql2c
  wire :tlu_cerer_cwql2u
  wire :tlu_cerer_cwql2nd
  wire :tlu_cerer_sbdiou
  wire :tlu_tag_access_tid_0_b, width: 2
  wire :tlu_i_tag_access_0_b
  wire :tlu_d_tag_access_0_b
  wire :tlu_tag_access_tid_1_b, width: 2
  wire :tlu_i_tag_access_1_b
  wire :tlu_d_tag_access_1_b
  wire :tlu_mbi_tsa0_fail
  wire :tlu_mbi_tsa1_fail
  wire :tlu_mbi_tca_fail
  wire :lsu_tlu_dsfsr_ct_b, width: 2
  wire :mmu_dtlb_reload
  wire :lsu_context_b, width: 13
  wire :pmu_lsu_dcmiss_trap_m
  wire :pmu_lsu_dtmiss_trap_m
  wire :pmu_lsu_l2dmiss_trap_m, width: 8
  wire :mbi_ptag_data
  wire :lsu_mbi_dca_fail
  wire :lsu_mbi_dta_fail
  wire :lsu_mbi_dva_fail
  wire :lsu_mbi_lru_fail
  wire :lsu_mbi_dtb_fail
  wire :lsu_mbi_stb_cam_fail
  wire :lsu_mbi_stb_ram_fail
  wire :lsu_mbi_cpq_fail
  wire :mbi_dtb_cam_en_pre
  wire :mbi_dtb_demap_en
  wire :lsu_mbi_tlb_data_cmp
  wire :lsu_mbi_tlb_cam_hit
  wire :lsu_mbi_tlb_cam_mhit
  wire :lsu_mbi_tlb_ctxt0_hit
  wire :lsu_mbi_tlb_valid
  wire :lsu_mbi_tlb_used
  wire :mbi_scm_cam_en_pre
  wire :lsu_mbi_scm_hit
  wire :lsu_mbi_scm_mhit
  wire :lsu_mbi_scm_hit_ptr, width: 3
  wire :lsu_mbi_scm_praw
  wire :lsu_spu_pmen
  wire :lsu_mmu_pmen
  wire :lsu_pmu_pmen
  wire :lsu_misc_pmen
  wire :spu_mbi_mam_fail_
  wire :spu_mbi_mam_fail2_
  wire :spu_mbi_arf_fail_
  wire :spu_mbi_rrf_fail_
  wire :spu_pmu_cwq_busy, width: 5
  wire :spu_pmu_cwq_tid, width: 3
  wire :mmu_mbi_mra0_fail
  wire :mmu_mbi_mra1_fail
  wire :mmu_mbi_scp0_fail
  wire :mmu_mbi_scp1_fail
  wire :mmu_pmu_l2ret
  wire :mmu_pmu_l2miss
  wire :mmu_pmu_dtlb
  wire :mmu_pmu_tid, width: 3
  wire :mb2_misc_pmen
  wire :vss
  wire :vdd
  wire :rep1_exu_address0_e_rep0, width: 48
  wire :rep1_exu_address1_e_rep0, width: 48
  wire :rep1_exu_address0_e_rep01, width: 48
  wire :rep1_exu_address1_e_rep01, width: 48
  wire :rep1_fgu_exu_result_fx5_rep0, width: 64
  wire :rep1_fgu_exu_result_fx5_rep1, width: 64
  wire :rep1_lsu_exu_ld_data_b_rep00, width: 64
  wire :rep1_lsu_exu_ld_data_b_rep01, width: 64
  wire :rep1_scan_out, width: 2
  wire :rep1_scan_in_buf, width: 2
  wire :rep1_hver_mask_minor_rev_buf, width: 4
  wire :rep1_ftu_instr_0_c_rep0, width: 33
  wire :rep1_ftu_instr_0_c_rep1, width: 33
  wire :rep1_ftu_instr_0_c_rep2, width: 33
  wire :rep1_ftu_instr_0_c_rep3, width: 33
  wire :rep1_ftu_instr_1_c_rep0, width: 33
  wire :rep1_ftu_instr_1_c_rep1, width: 33
  wire :rep1_ftu_instr_1_c_rep2, width: 33
  wire :rep1_ftu_instr_1_c_rep3, width: 33
  wire :rep1_ftu_instr_2_c_rep0, width: 33
  wire :rep1_ftu_instr_2_c_rep1, width: 33
  wire :rep1_ftu_instr_2_c_rep2, width: 33
  wire :rep1_ftu_instr_2_c_rep3, width: 33
  wire :rep1_ftu_instr_3_c_rep0, width: 33
  wire :rep1_ftu_instr_3_c_rep1, width: 33
  wire :rep1_ftu_instr_3_c_rep2, width: 33
  wire :rep1_ftu_instr_3_c_rep3, width: 33
  wire :rep1_ftu_instr_0_exceptions_c_rep0, width: 5
  wire :rep1_ftu_instr_0_exceptions_c_rep1, width: 5
  wire :rep1_ftu_instr_0_exceptions_c_rep2, width: 5
  wire :rep1_ftu_instr_0_exceptions_c_rep3, width: 5
  wire :rep1_ftu_instr_1_exceptions_c_rep0, width: 5
  wire :rep1_ftu_instr_1_exceptions_c_rep1, width: 5
  wire :rep1_ftu_instr_1_exceptions_c_rep2, width: 5
  wire :rep1_ftu_instr_1_exceptions_c_rep3, width: 5
  wire :rep1_ftu_instr_2_exceptions_c_rep0, width: 5
  wire :rep1_ftu_instr_2_exceptions_c_rep1, width: 5
  wire :rep1_ftu_instr_2_exceptions_c_rep2, width: 5
  wire :rep1_ftu_instr_2_exceptions_c_rep3, width: 5
  wire :rep1_ftu_instr_3_exceptions_c_rep0, width: 5
  wire :rep1_ftu_instr_3_exceptions_c_rep1, width: 5
  wire :rep1_ftu_instr_3_exceptions_c_rep2, width: 5
  wire :rep1_ftu_instr_3_exceptions_c_rep3, width: 5
  wire :msf0_msf0_core_running, width: 8
  wire :msf0_msf0_shscanid, width: 3
  wire :msf0_spc_core_running_status, width: 8
  wire :msf0_spc_dbg_instr_cmt_grp0, width: 2
  wire :msf0_spc_dbg_instr_cmt_grp1, width: 2
  wire :msf0_power_throttle_buf, width: 3
  wire :lb_io_so, width: 2
  wire :lb_channel_so, width: 16
  wire :lb_channel_si, width: 16
  wire :clk_spc_rst_wmr_
  wire :clk_spc_rst_por_
  wire :clk_spc_tcu_div_bypass
  wire :clk_spc_ccu_div_ph
  wire :clk_spc_cluster_div_en
  wire :clk_spc_clk_ext
  wire :clk_spc_ccu_serdes_dtm
  wire :dmo_lsu_dc_data, width: 36
  wire :dmo_dmo_dout, width: 36
  wire :gkt_l15_spc_cpkt, width: 18
  wire :gkt_l15_spc_data1, width: 128
  wire :gkt_cpx_spc_data_cx_rep0, width: 146
  wire :gkt_gkt_ifu_legal, width: 4
  wire :gkt_gkt_ifu_flip_parity, width: 4
  wire :gkt_l15_pmu_xbar_optype, width: 7
  wire :gkt_spc_pcx_req_pq, width: 9
  wire :gkt_spc_pcx_atm_pq, width: 9
  wire :gkt_spc_pcx_data_pa, width: 130
  wire :fgu_fgu_cmp_fcc_fx3, width: 2
  wire :fgu_fgu_cmp_fcc_vld_fx3, width: 4
  wire :fgu_fgu_cmp_fcc_tid_fx2, width: 3
  wire :fgu_fgu_fld_fcc_fx3, width: 8
  wire :fgu_fgu_fld_fcc_vld_fx3, width: 2
  wire :fgu_fgu_fprs_fef, width: 8
  wire :fgu_fgu_idiv_stall, width: 2
  wire :fgu_fgu_divide_completion, width: 8
  wire :fgu_fgu_ecc_addr_fx2, width: 6
  wire :fgu_fgu_ecc_check_fx2, width: 14
  wire :fgu_fgu_fpx_trap_tid_fw, width: 3
  wire :fgu_fgu_fpd_trap_tid_fw, width: 3
  wire :fgu_fgu_lsu_fst_data_fx1, width: 64
  wire :fgu_fgu_exu_icc_fx5, width: 4
  wire :fgu_fgu_exu_xcc_fx5, width: 2
  wire :fgu_fgu_exu_w_vld_fx5, width: 2
  wire :fgu_fgu_result_tid_fx5, width: 2
  wire :fgu_fgu_irf_w_addr_fx5, width: 5
  wire :fgu_fgu_exu_result_fx5, width: 64
  wire :fgu_fgu_mul_result_fx5, width: 64
  wire :fgu_mbi_addr, width: 8
  wire :fgu_fgu_rngl_cdbus, width: 65
  wire :ifu_ibu_ifu_buf0_valid_p, width: 8
  wire :ifu_ibu_ifu_upper_buffer_valid_p, width: 8
  wire :ifu_ibu_ibu_empty, width: 8
  wire :ifu_ibu_ibu_room_4ormore, width: 8
  wire :ifu_ibu_ifu_buf0_inst0, width: 33
  wire :ifu_ibu_ifu_buf0_inst1, width: 33
  wire :ifu_ibu_ifu_buf0_inst2, width: 33
  wire :ifu_ibu_ifu_buf0_inst3, width: 33
  wire :ifu_ibu_ifu_buf0_inst4, width: 33
  wire :ifu_ibu_ifu_buf0_inst5, width: 33
  wire :ifu_ibu_ifu_buf0_inst6, width: 33
  wire :ifu_ibu_ifu_buf0_inst7, width: 33
  wire :ifu_ibu_ifu_buf0_excp0, width: 5
  wire :ifu_ibu_ifu_buf0_excp1, width: 5
  wire :ifu_ibu_ifu_buf0_excp2, width: 5
  wire :ifu_ibu_ifu_buf0_excp3, width: 5
  wire :ifu_ibu_ifu_buf0_excp4, width: 5
  wire :ifu_ibu_ifu_buf0_excp5, width: 5
  wire :ifu_ibu_ifu_buf0_excp6, width: 5
  wire :ifu_ibu_ifu_buf0_excp7, width: 5
  wire :ifu_ftu_lsu_asi_error_inject, width: 4
  wire :ifu_ftu_mbi_addr, width: 9
  wire :ifu_ftu_cmu_fill_paddr, width: 35
  wire :ifu_ftu_cmu_instr_v, width: 4
  wire :ifu_ftu_ftu_buffer_wr_en_f, width: 8
  wire :ifu_ftu_ifu_rngl_cdbus, width: 65
  wire :ifu_ftu_ftu_rep_way, width: 3
  wire :ifu_ftu_ftu_paddr, width: 40
  wire :ifu_ftu_ftu_instr_0_c, width: 33
  wire :ifu_ftu_ftu_instr_1_c, width: 33
  wire :ifu_ftu_ftu_instr_2_c, width: 33
  wire :ifu_ftu_ftu_instr_3_c, width: 33
  wire :ifu_ftu_ftu_instr_exceptions_c, width: 5
  wire :ifu_ftu_ftu_instr_valid_c, width: 4
  wire :ifu_ftu_ftu_fetch_thr_c, width: 8
  wire :ifu_ftu_ftu_curr_fetch_thr_f, width: 8
  wire :ifu_ftu_ftu_ifu_quiesce, width: 8
  wire :ifu_ftu_ifu_ibuffer_write_c, width: 8
  wire :ifu_ftu_ftu_excp_way_d, width: 3
  wire :ifu_ftu_ftu_excp_tid_d, width: 3
  wire :ifu_ftu_ftu_ibu_redirect_bf, width: 8
  wire :ifu_ftu_ic_dmo_rd_data, width: 33
  wire :ifu_cmu_cmu_null_st, width: 8
  wire :ifu_cmu_cmu_dupmiss_st, width: 8
  wire :ifu_cmu_cmu_rst_dupmiss, width: 8
  wire :ifu_cmu_cmu_fill_wrway, width: 3
  wire :ifu_cmu_cmu_fill_paddr, width: 40
  wire :ifu_cmu_cmu_fill_inst0, width: 33
  wire :ifu_cmu_cmu_fill_inst1, width: 33
  wire :ifu_cmu_cmu_fill_inst2, width: 33
  wire :ifu_cmu_cmu_fill_inst3, width: 33
  wire :ifu_cmu_cmu_ic_data, width: 264
  wire :ifu_cmu_cmu_icache_invalidate_way, width: 3
  wire :ifu_cmu_cmu_icache_invalidate_index, width: 6
  wire :ifu_cmu_cmu_icache_inv_way1, width: 3
  wire :ifu_cmu_cmu_inval_ack, width: 8
  wire :ifu_cmu_cmu_l2_err, width: 2
  wire :ifu_cmu_ifu_l15_cpkt, width: 8
  wire :ifu_cmu_ifu_l15_addr, width: 40
  wire :ifu_cmu_ifu_lsu_if_tid, width: 3
  wire :ifu_cmu_ifu_lsu_if_addr, width: 6
  wire :dec_del_pick_d, width: 8
  wire :dec_dec_inst0_rd_d, width: 5
  wire :dec_dec_inst1_rd_d, width: 5
  wire :dec_dec_inst0_d, width: 33
  wire :dec_dec_inst1_d, width: 33
  wire :dec_dec_true_valid_e, width: 2
  wire :dec_dec_tid0_d, width: 2
  wire :dec_dec_tid1_d, width: 2
  wire :dec_dec_tid0_p, width: 2
  wire :dec_dec_tid1_p, width: 2
  wire :dec_dec_raw_pick_p, width: 8
  wire :dec_dec_inst0_rs1_p, width: 5
  wire :dec_dec_inst0_rs2_p, width: 5
  wire :dec_dec_inst0_rs3_p, width: 5
  wire :dec_dec_inst1_rs1_p, width: 5
  wire :dec_dec_inst1_rs2_p, width: 5
  wire :dec_dec_inst1_rs3_p, width: 5
  wire :dec_dec_frf_r1_addr_d, width: 5
  wire :dec_dec_frf_r2_addr_d, width: 5
  wire :dec_dec_frf_w_addr_d, width: 5
  wire :dec_dec_irf_w_addr_d, width: 5
  wire :dec_dec_fgu_op3_d, width: 6
  wire :dec_dec_fgu_opf_d, width: 8
  wire :dec_dec_fgu_tid_d, width: 3
  wire :dec_dec_flush_m, width: 2
  wire :dec_dec_flush_b, width: 2
  wire :dec_dec_block_store_b, width: 8
  wire :dec_dec_load_flush_w, width: 2
  wire :dec_dec_exc0_m, width: 5
  wire :dec_dec_exc1_m, width: 5
  wire :dec_dec_inst0_cnt, width: 2
  wire :dec_dec_inst1_cnt, width: 2
  wire :dec_dec_tid0_m, width: 2
  wire :dec_dec_tid1_m, width: 2
  wire :dec_dec_inst_valid_m, width: 2
  wire :dec_dec_lsu_inst_m, width: 2
  wire :dec_dec_fgu_inst_m, width: 2
  wire :dec_dec_cti_inst_m, width: 2
  wire :dec_dec_illegal_inst_m, width: 2
  wire :dec_dec_icache_perr_m, width: 2
  wire :dec_dec_priv_exc_m, width: 2
  wire :dec_dec_hpriv_exc_m, width: 2
  wire :dec_dec_fpdisable_exc_m, width: 2
  wire :dec_dec_br_taken_m, width: 2
  wire :dec_dec_done_inst_m, width: 2
  wire :dec_dec_retry_inst_m, width: 2
  wire :dec_dec_sir_inst_m, width: 2
  wire :dec_dec_annul_ds_m, width: 2
  wire :dec_dec_ds_m, width: 2
  wire :dec_dec_fgu_sel_e, width: 2
  wire :dec_dec_fgu_sel_m, width: 2
  wire :dec_dec_ldst_sz_e, width: 2
  wire :dec_dec_frf_r2_addr_e, width: 2
  wire :dec_dec_sraddr_e, width: 5
  wire :dec_dec_imm_asi_d, width: 8
  wire :dec_dec_lsu_tid0_d, width: 2
  wire :dec_dec_lsu_tid1_d, width: 2
  wire :dec_dec_lsu_rd_e, width: 5
  wire :dec_dec_instr0_type_d, width: 10
  wire :dec_dec_instr1_type_d, width: 10
  wire :dec_dec_valid_e, width: 2
  wire :dec_dec_pmu_valid_e, width: 2
  wire :dec_dec_exu_clken, width: 2
  wire :dec_dec_ierr_d, width: 2
  wire :dec_dec_block_store_stall, width: 8
  wire :pku_ifu_buf0_inst0, width: 32
  wire :pku_ifu_buf0_inst1, width: 32
  wire :pku_ifu_buf0_inst2, width: 32
  wire :pku_ifu_buf0_inst3, width: 32
  wire :pku_ifu_buf0_inst4, width: 32
  wire :pku_ifu_buf0_inst5, width: 32
  wire :pku_ifu_buf0_inst6, width: 32
  wire :pku_ifu_buf0_inst7, width: 32
  wire :pku_pku_raw_pick0_p, width: 4
  wire :pku_pku_raw_pick1_p, width: 4
  wire :pku_pku_base_pick_p, width: 8
  wire :pku_pku_pick_p, width: 8
  wire :pku_pku_lsu_p, width: 8
  wire :pku_pku_fgu_p, width: 8
  wire :pku_pku_pdist_p, width: 8
  wire :pku_pku_twocycle_p, width: 8
  wire :pku_pku_idest_p, width: 8
  wire :pku_pku_fdest_p, width: 8
  wire :pku_pku_fsrc_rd_p, width: 8
  wire :pku_pku_isrc_rs1_p, width: 8
  wire :pku_pku_isrc_rs2_p, width: 8
  wire :pku_pku_isrc_rd_p, width: 8
  wire :pku_pku_valid_e, width: 8
  wire :pku_pku_annul_ds_dcti_brtaken0_e, width: 8
  wire :pku_pku_annul_ds_dcti_brtaken1_e, width: 8
  wire :pku_pku_flush_f1, width: 8
  wire :pku_pku_flush_f2, width: 8
  wire :pku_pku_flush_lb, width: 8
  wire :pku_pku_flush_lm, width: 8
  wire :pku_pku_flush_m, width: 8
  wire :pku_pku_flush_b, width: 8
  wire :pku_pku_load_flush_w, width: 8
  wire :pku_pku_ds_e, width: 8
  wire :pku_pku_flush_upper_buffer, width: 8
  wire :pku_pku_flush_buffer0, width: 8
  wire :pku_pku_quiesce, width: 8
  wire :pku_pku_inst_cnt_brtaken00, width: 2
  wire :pku_pku_inst_cnt_brtaken01, width: 2
  wire :pku_pku_inst_cnt_brtaken02, width: 2
  wire :pku_pku_inst_cnt_brtaken03, width: 2
  wire :pku_pku_inst_cnt_brtaken04, width: 2
  wire :pku_pku_inst_cnt_brtaken05, width: 2
  wire :pku_pku_inst_cnt_brtaken06, width: 2
  wire :pku_pku_inst_cnt_brtaken07, width: 2
  wire :pku_pku_inst_cnt_brtaken10, width: 2
  wire :pku_pku_inst_cnt_brtaken11, width: 2
  wire :pku_pku_inst_cnt_brtaken12, width: 2
  wire :pku_pku_inst_cnt_brtaken13, width: 2
  wire :pku_pku_inst_cnt_brtaken14, width: 2
  wire :pku_pku_inst_cnt_brtaken15, width: 2
  wire :pku_pku_inst_cnt_brtaken16, width: 2
  wire :pku_pku_inst_cnt_brtaken17, width: 2
  wire :exu0_dec_exu_clken
  wire :exu0_dec_inst_d, width: 32
  wire :exu0_dec_thread_group
  wire :exu0_dec_valid_e
  wire :exu0_tlu_itlb_bypass_e
  wire :exu0_dec_flush_m
  wire :exu0_dec_flush_b
  wire :exu0_fgu_exu_w_vld_fx5
  wire :exu0_tlu_flush_exu_b
  wire :exu0_tlu_pstate_am, width: 4
  wire :exu0_tlu_ceter_pscce, width: 4
  wire :exu0_lsu_asi_error_inject_b31
  wire :exu0_lsu_asi_error_inject_b25
  wire :exu0_lsu_asi_error_inject, width: 8
  wire :exu0_spc_core_running_status, width: 4
  wire :exu0_dec_pick_d, width: 4
  wire :exu0_exu_rngl_cdbus, width: 65
  wire :exu0_exu_oddwin_b, width: 4
  wire :exu0_exu_address_e, width: 48
  wire :exu0_exu_mdp_mux_sel_e, width: 6
  wire :exu0_exu_rs1_data_e, width: 64
  wire :exu0_exu_rs2_data_e, width: 64
  wire :exu0_exu_store_data_e, width: 64
  wire :exu0_exu_y_data_e, width: 32
  wire :exu0_exu_ecc_m
  wire :exu0_exu_ecc_winop_flush_m
  wire :exu0_exu_gsr_data_m, width: 32
  wire :exu0_exu_gsr_vld_m, width: 2
  wire :exu0_exu_lsu_va_error_m
  wire :exu0_exu_ibp_m
  wire :exu0_exu_ecc_addr_m, width: 5
  wire :exu0_exu_ecc_check_m, width: 8
  wire :exu0_exu_cecc_m
  wire :exu0_exu_uecc_m
  wire :exu0_exu_misalign_m
  wire :exu0_exu_oor_va_m
  wire :exu0_exu_tcc_m
  wire :exu0_exu_tof_m
  wire :exu0_exu_trap_number_b, width: 8
  wire :exu0_exu_spill_b
  wire :exu0_exu_fill_m
  wire :exu0_exu_normal_b
  wire :exu0_exu_cleanwin_b
  wire :exu0_exu_wstate_b, width: 3
  wire :exu0_exu_ccr0, width: 8
  wire :exu0_exu_ccr1, width: 8
  wire :exu0_exu_ccr2, width: 8
  wire :exu0_exu_ccr3, width: 8
  wire :exu0_exu_cwp_thr0, width: 3
  wire :exu0_exu_cwp_thr1, width: 3
  wire :exu0_exu_cwp_thr2, width: 3
  wire :exu0_exu_cwp_thr3, width: 3
  wire :exu0_exu_tlu_window_block
  wire :exu0_exu_test_tid, width: 2
  wire :exu0_exu_test_addr, width: 5
  wire :exu0_exu_mbi_irf_fail_, width: 2
  wire :exu0_exu_br_taken_e
  wire :exu0_exu_br_taken_e1
  wire :exu0_exu_cmov_true_m
  wire :exu1_dec_exu_clken
  wire :exu1_dec_inst_d, width: 32
  wire :exu1_dec_thread_group
  wire :exu1_dec_valid_e
  wire :exu1_tlu_itlb_bypass_e
  wire :exu1_dec_flush_m
  wire :exu1_dec_flush_b
  wire :exu1_fgu_exu_w_vld_fx5
  wire :exu1_tlu_flush_exu_b
  wire :exu1_tlu_pstate_am, width: 4
  wire :exu1_tlu_ceter_pscce, width: 4
  wire :exu1_lsu_asi_error_inject_b31
  wire :exu1_lsu_asi_error_inject_b25
  wire :exu1_lsu_asi_error_inject, width: 8
  wire :exu1_spc_core_running_status, width: 4
  wire :exu1_dec_pick_d, width: 4
  wire :exu1_exu_rngl_cdbus, width: 65
  wire :exu1_exu_oddwin_b, width: 4
  wire :exu1_exu_address_e, width: 48
  wire :exu1_exu_mdp_mux_sel_e, width: 6
  wire :exu1_exu_rs1_data_e, width: 64
  wire :exu1_exu_rs2_data_e, width: 64
  wire :exu1_exu_store_data_e, width: 64
  wire :exu1_exu_y_data_e, width: 32
  wire :exu1_exu_ecc_m
  wire :exu1_exu_ecc_winop_flush_m
  wire :exu1_exu_gsr_data_m, width: 32
  wire :exu1_exu_gsr_vld_m, width: 2
  wire :exu1_exu_lsu_va_error_m
  wire :exu1_exu_ibp_m
  wire :exu1_exu_ecc_addr_m, width: 5
  wire :exu1_exu_ecc_check_m, width: 8
  wire :exu1_exu_cecc_m
  wire :exu1_exu_uecc_m
  wire :exu1_exu_misalign_m
  wire :exu1_exu_oor_va_m
  wire :exu1_exu_tcc_m
  wire :exu1_exu_tof_m
  wire :exu1_exu_trap_number_b, width: 8
  wire :exu1_exu_spill_b
  wire :exu1_exu_fill_m
  wire :exu1_exu_normal_b
  wire :exu1_exu_cleanwin_b
  wire :exu1_exu_wstate_b, width: 3
  wire :exu1_exu_ccr0, width: 8
  wire :exu1_exu_ccr1, width: 8
  wire :exu1_exu_ccr2, width: 8
  wire :exu1_exu_ccr3, width: 8
  wire :exu1_exu_cwp_thr0, width: 3
  wire :exu1_exu_cwp_thr1, width: 3
  wire :exu1_exu_cwp_thr2, width: 3
  wire :exu1_exu_cwp_thr3, width: 3
  wire :exu1_exu_tlu_window_block
  wire :exu1_exu_test_tid, width: 2
  wire :exu1_exu_test_addr, width: 5
  wire :exu1_exu_mbi_irf_fail_, width: 2
  wire :exu1_exu_br_taken_e
  wire :exu1_exu_br_taken_e1
  wire :exu1_exu_cmov_true_m
  wire :mdp_exu_fgu_rs1_e, width: 64
  wire :mdp_exu_fgu_rs2_e, width: 64
  wire :mdp_exu_fgu_gsr_m, width: 32
  wire :mdp_exu_fgu_gsr_vld_m, width: 2
  wire :mdp_exu_lsu_address_e, width: 48
  wire :mdp_exu_lsu_store_data_e, width: 64
  wire :mdp_exu_lsu_rs2_e, width: 8
  wire :tlu_mbi_addr, width: 5
  wire :tlu_mbi_tlu_cmpsel, width: 4
  wire :tlu_l15_spc_data1, width: 16
  wire :tlu_spu_pmu_ma_busy
  wire :tlu_tlu_core_running_status, width: 8
  wire :tlu_tlu_dbg_instr_cmt_grp0, width: 2
  wire :tlu_tlu_dbg_instr_cmt_grp1, width: 2
  wire :tlu_tlu_flush_ifu, width: 8
  wire :tlu_tlu_window_block, width: 2
  wire :tlu_tlu_retry_state, width: 8
  wire :tlu_tlu_halted, width: 8
  wire :tlu_tlu_pc_0_d, width: 46
  wire :tlu_tlu_pc_1_d, width: 46
  wire :tlu_tlu_flush_exu_b, width: 2
  wire :tlu_tlu_ccr_0, width: 8
  wire :tlu_tlu_ccr_1, width: 8
  wire :tlu_tlu_cwp_0, width: 3
  wire :tlu_tlu_cwp_1, width: 3
  wire :tlu_tlu_ccr_cwp_0_tid, width: 2
  wire :tlu_tlu_ccr_cwp_1_tid, width: 2
  wire :tlu_tlu_gl0, width: 2
  wire :tlu_tlu_gl1, width: 2
  wire :tlu_tlu_gl2, width: 2
  wire :tlu_tlu_gl3, width: 2
  wire :tlu_tlu_gl4, width: 2
  wire :tlu_tlu_gl5, width: 2
  wire :tlu_tlu_gl6, width: 2
  wire :tlu_tlu_gl7, width: 2
  wire :tlu_tlu_itlb_bypass_e, width: 2
  wire :tlu_tlu_trap_pc_0, width: 48
  wire :tlu_tlu_trap_0_tid, width: 2
  wire :tlu_tlu_trap_pc_1, width: 48
  wire :tlu_tlu_trap_1_tid, width: 2
  wire :tlu_tlu_retry, width: 2
  wire :tlu_tlu_ifu_invalidate, width: 2
  wire :tlu_tlu_itlb_reload, width: 2
  wire :tlu_tlu_itlb_bypass, width: 8
  wire :tlu_tlu_release_tte, width: 8
  wire :tlu_tlu_rngf_cdbus, width: 65
  wire :tlu_tlu_asi_0, width: 8
  wire :tlu_tlu_asi_1, width: 8
  wire :tlu_tlu_asi_0_tid, width: 2
  wire :tlu_tlu_asi_1_tid, width: 2
  wire :tlu_tlu_tl_gt_0, width: 8
  wire :tlu_tlu_lsu_clear_ctl_reg_, width: 8
  wire :tlu_tlu_load_i_tag_access_p, width: 8
  wire :tlu_tlu_load_i_tag_access_n, width: 8
  wire :tlu_tlu_load_d_tag_access, width: 8
  wire :tlu_tlu_load_d_tag_access_r, width: 8
  wire :tlu_tlu_npc_w, width: 46
  wire :tlu_tlu_pc_0_w, width: 35
  wire :tlu_tlu_pc_1_w, width: 35
  wire :tlu_tlu_iht_request, width: 8
  wire :tlu_tlu_dht_request, width: 8
  wire :tlu_tlu_mmu_tl_gt_0, width: 8
  wire :tlu_tlu_flush_pmu_b, width: 2
  wire :tlu_tlu_flush_pmu_w, width: 2
  wire :tlu_tlu_pmu_trap_taken, width: 8
  wire :tlu_tlu_pmu_trap_mask_e, width: 2
  wire :tlu_tlu_lsu_hpstate_hpriv, width: 8
  wire :tlu_tlu_lsu_pstate_priv, width: 8
  wire :tlu_tlu_ifu_hpstate_hpriv, width: 8
  wire :tlu_tlu_ifu_pstate_priv, width: 8
  wire :tlu_tlu_pmu_hpstate_hpriv, width: 8
  wire :tlu_tlu_pmu_pstate_priv, width: 8
  wire :tlu_tlu_dec_hpstate_hpriv, width: 8
  wire :tlu_tlu_dec_pstate_priv, width: 8
  wire :tlu_tlu_dec_pstate_pef, width: 8
  wire :tlu_tlu_pstate_cle, width: 8
  wire :tlu_tlu_pstate_am, width: 8
  wire :tlu_tlu_ceter_pscce, width: 8
  wire :tlu_tlu_tag_access_tid_0_b, width: 2
  wire :tlu_tlu_tag_access_tid_1_b, width: 2
  wire :tlu_tlu_spec_enable, width: 8
  wire :lsu_lsu_ifu_ctxt_data, width: 13
  wire :lsu_lsu_ifu_tid_w, width: 3
  wire :lsu_lsu_immu_enable, width: 8
  wire :lsu_lsu_ic_enable, width: 8
  wire :lsu_lsu_ifu_ld_index, width: 6
  wire :lsu_lsu_ifu_no_miss, width: 8
  wire :lsu_lsu_cpx_data, width: 128
  wire :lsu_lsu_cpx_cpkt, width: 18
  wire :lsu_lsu_block_store_rd, width: 2
  wire :lsu_lsu_block_store_tid, width: 3
  wire :lsu_lsu_sync, width: 8
  wire :lsu_lsu_complete, width: 8
  wire :lsu_lsu_stb_alloc, width: 8
  wire :lsu_lsu_stb_dealloc, width: 8
  wire :lsu_lsu_block_store_kill, width: 8
  wire :lsu_tlu_tte, width: 55
  wire :lsu_lsu_stb_empty, width: 8
  wire :lsu_lsu_trap_flush, width: 8
  wire :lsu_lsu_tid_g, width: 3
  wire :lsu_lsu_tlu_dsfsr_ct_b, width: 2
  wire :lsu_lsu_asi_error_inject, width: 32
  wire :lsu_lsu_dcerr_tid_g, width: 3
  wire :lsu_lsu_dcerr_sfar_g, width: 9
  wire :lsu_lsu_stberr_tid_g, width: 3
  wire :lsu_lsu_stberr_index_g, width: 3
  wire :lsu_lsu_stberr_priv_g, width: 2
  wire :lsu_lsu_ext_int_type, width: 2
  wire :lsu_lsu_ext_int_vec, width: 6
  wire :lsu_lsu_ext_int_tid, width: 3
  wire :lsu_lsu_mmu_va_b, width: 48
  wire :lsu_lsu_context_b, width: 13
  wire :lsu_lsu_exu_ld_data_b, width: 64
  wire :lsu_lsu_exu_rd_m, width: 5
  wire :lsu_lsu_exu_tid_m, width: 3
  wire :lsu_lsu_exu_address_e, width: 35
  wire :lsu_lsu_fgu_fld_data_b, width: 64
  wire :lsu_lsu_fgu_fld_addr_b, width: 5
  wire :lsu_lsu_fgu_fld_tid_b, width: 3
  wire :lsu_lsu_pmu_mem_type_b, width: 3
  wire :lsu_lsu_l15_addr, width: 40
  wire :lsu_lsu_l15_cpkt, width: 26
  wire :lsu_lsu_l15_data, width: 64
  wire :lsu_lsu_rngf_cdbus, width: 65
  wire :lsu_lsu_rngl_cdbus, width: 65
  wire :lsu_mbi_addr, width: 9
  wire :lsu_mbi_cmpsel, width: 2
  wire :lsu_lsu_mbi_scm_hit_ptr, width: 3
  wire :lsu_dcc_dmo_parity, width: 4
  wire :spu_spu_rngl_cdbus, width: 65
  wire :spu_spu_l15_addr, width: 36
  wire :spu_spu_l15_cpkt, width: 13
  wire :spu_spu_l15_data, width: 64
  wire :spu_spu_fgu_rs1_e, width: 64
  wire :spu_spu_fgu_rs2_e, width: 64
  wire :spu_spu_fgu_fpy_ctl_d, width: 7
  wire :spu_spu_pmu_cwq_busy, width: 5
  wire :spu_spu_pmu_cwq_tid, width: 3
  wire :spu_spu_pmu_ma_busy, width: 4
  wire :spu_spu_tlu_cwq_int_req, width: 4
  wire :spu_spu_tlu_ma_int_req, width: 5
  wire :spu_spu_tlu_mamu_err_req, width: 11
  wire :spu_spu_tlu_l2_error, width: 6
  wire :mmu_mbi_addr, width: 5
  wire :mmu_mbi_mmu_cmpsel, width: 2
  wire :mmu_mmu_l15_cpkt, width: 5
  wire :mmu_mmu_l15_addr, width: 36
  wire :mmu_mmu_write_itlb, width: 8
  wire :mmu_mmu_itte_tag_data, width: 48
  wire :mmu_mmu_asi_data, width: 65
  wire :mmu_mmu_dae_tid, width: 3
  wire :mmu_mmu_hw_tw_enable, width: 8
  wire :mmu_mmu_reload_done, width: 8
  wire :mmu_mmu_i_unauth_access, width: 8
  wire :mmu_mmu_i_tsb_miss, width: 8
  wire :mmu_mmu_d_tsb_miss, width: 8
  wire :mmu_mmu_i_tte_outofrange, width: 8
  wire :mmu_mmu_d_tte_outofrange, width: 8
  wire :mmu_mmu_index, width: 7
  wire :mmu_mmu_asi_tid, width: 3
  wire :mmu_mmu_asi_index, width: 11
  wire :mmu_mmu_i_l2cerr, width: 8
  wire :mmu_mmu_d_l2cerr, width: 8
  wire :mmu_mmu_i_eccerr, width: 8
  wire :mmu_mmu_d_eccerr, width: 8
  wire :mmu_mmu_thr0_err_type, width: 3
  wire :mmu_mmu_thr1_err_type, width: 3
  wire :mmu_mmu_thr2_err_type, width: 3
  wire :mmu_mmu_thr3_err_type, width: 3
  wire :mmu_mmu_thr4_err_type, width: 3
  wire :mmu_mmu_thr5_err_type, width: 3
  wire :mmu_mmu_thr6_err_type, width: 3
  wire :mmu_mmu_thr7_err_type, width: 3
  wire :mmu_mmu_thr0_err_index, width: 3
  wire :mmu_mmu_thr1_err_index, width: 3
  wire :mmu_mmu_thr2_err_index, width: 3
  wire :mmu_mmu_thr3_err_index, width: 3
  wire :mmu_mmu_thr4_err_index, width: 3
  wire :mmu_mmu_thr5_err_index, width: 3
  wire :mmu_mmu_thr6_err_index, width: 3
  wire :mmu_mmu_thr7_err_index, width: 3
  wire :mmu_mmu_pmu_tid, width: 3
  wire :pmu_pmu_rngl_cdbus, width: 65
  wire :pmu_dec_pmu_instr0_type_d, width: 13
  wire :pmu_dec_pmu_instr1_type_d, width: 13
  wire :pmu_lsu_pmu_mem_type_b, width: 6
  wire :pmu_pmu_tlu_trap_m, width: 8
  wire :pmu_pmu_tlu_debug_event, width: 8
  wire :pmu_pmu_lsu_l2dmiss_trap_m, width: 8
  wire :mb0_mb0_addr, width: 16
  wire :mb0_mb0_cmpsel, width: 3
  wire :mb0_mb0_write_data, width: 8
  wire :mb0_mbi_demap_type, width: 2
  wire :mb0_tcu_clk_stop
  wire :mb1_mb1_addr, width: 16
  wire :mb1_mb1_cmpsel, width: 5
  wire :mb1_mb1_write_data, width: 8
  wire :mb1_tcu_clk_stop
  wire :mb2_mb2_addr, width: 16
  wire :mb2_mb2_write_data, width: 8
  wire :mb2_mb2_write_data_p1, width: 8
  wire :mb2_mb2_write_data_p2, width: 8
  wire :mb2_tcu_clk_stop

  instance :rep1, SpcRep1Dp
  port :exu_address0_e => [:rep1, :exu_address0_e]
  port :exu_address1_e => [:rep1, :exu_address1_e]
  port [:rep1, :exu_address0_e_rep0] => :rep1_exu_address0_e_rep0
  port [:rep1, :exu_address1_e_rep0] => :rep1_exu_address1_e_rep0
  port [:rep1, :exu_address0_e_rep01] => :rep1_exu_address0_e_rep01
  port [:rep1, :exu_address1_e_rep01] => :rep1_exu_address1_e_rep01
  port :fgu_exu_result_fx5 => [:rep1, :fgu_exu_result_fx5]
  port [:rep1, :fgu_exu_result_fx5_rep0] => :rep1_fgu_exu_result_fx5_rep0
  port [:rep1, :fgu_exu_result_fx5_rep1] => :rep1_fgu_exu_result_fx5_rep1
  port :lsu_exu_ld_data_b => [:rep1, :lsu_exu_ld_data_b]
  port [:rep1, :lsu_exu_ld_data_b_rep00] => :rep1_lsu_exu_ld_data_b_rep00
  port [:rep1, :lsu_exu_ld_data_b_rep01] => :rep1_lsu_exu_ld_data_b_rep01
  port :fgu_cecc_fx2 => [:rep1, :fgu_cecc_fx2]
  port :fgu_uecc_fx2 => [:rep1, :fgu_uecc_fx2]
  port [:rep1, :fgu_cecc_fx2_rep1] => :fgu_cecc_fx2_rep1
  port [:rep1, :fgu_uecc_fx2_rep1] => :fgu_uecc_fx2_rep1
  port :pce_ov => [:rep1, :pce_ov]
  port :spc_aclk => [:rep1, :spc_aclk]
  port :spc_bclk => [:rep1, :spc_bclk]
  port :spc_aclk_wmr => [:rep1, :spc_aclk_wmr]
  port :lb_scan_en => [:rep1, :lb_scan_en]
  port :scan_in => [:rep1, :scan_in]
  port :tcu_pce_ov => [:rep1, :tcu_pce_ov]
  port :tcu_aclk => [:rep1, :tcu_aclk]
  port :tcu_bclk => [:rep1, :tcu_bclk]
  port :tcu_dectest => [:rep1, :tcu_dectest]
  port :tcu_muxtest => [:rep1, :tcu_muxtest]
  port :tcu_scan_en => [:rep1, :tcu_scan_en]
  port :tcu_array_wr_inhibit => [:rep1, :tcu_array_wr_inhibit]
  port :tcu_se_scancollar_in => [:rep1, :tcu_se_scancollar_in]
  port :tcu_se_scancollar_out => [:rep1, :tcu_se_scancollar_out]
  port :rst_wmr_protect => [:rep1, :rst_wmr_protect]
  port :dmo_dcmuxctl => [:rep1, :dmo_dcmuxctl]
  port :hver_mask_minor_rev => [:rep1, :hver_mask_minor_rev]
  port [:rep1, :scan_out] => :rep1_scan_out
  port :tcu_shscan_pce_ov => [:rep1, :tcu_shscan_pce_ov]
  port :tcu_shscan_aclk => [:rep1, :tcu_shscan_aclk]
  port :tcu_shscan_bclk => [:rep1, :tcu_shscan_bclk]
  port :tcu_shscan_scan_in => [:rep1, :tcu_shscan_scan_in]
  port :tcu_shscan_scan_en => [:rep1, :tcu_shscan_scan_en]
  port [:rep1, :spc_shscan_scan_out] => :spc_shscan_scan_out
  port :cluster_arst_l => [:rep1, :cluster_arst_l]
  port :tcu_spc_mbist_scan_in => [:rep1, :tcu_spc_mbist_scan_in]
  port :tcu_spc_mbist_start_ff => [:rep1, :tcu_spc_mbist_start_ff]
  port [:rep1, :spc_mbist_fail] => :spc_mbist_fail
  port [:rep1, :spc_mbist_done] => :spc_mbist_done
  port [:rep1, :spc_tcu_mbist_scan_out] => :spc_tcu_mbist_scan_out
  port :tcu_spc_lbist_start => [:rep1, :tcu_spc_lbist_start]
  port :tcu_spc_lbist_scan_in => [:rep1, :tcu_spc_lbist_scan_in]
  port :tcu_spc_lbist_pgm => [:rep1, :tcu_spc_lbist_pgm]
  port :tcu_spc_test_mode => [:rep1, :tcu_spc_test_mode]
  port [:rep1, :spc_tcu_lbist_done] => :spc_tcu_lbist_done
  port [:rep1, :spc_tcu_lbist_scan_out] => :spc_tcu_lbist_scan_out
  port [:rep1, :scan_in_buf] => :rep1_scan_in_buf
  port [:rep1, :tcu_pce_ov_buf] => :tcu_pce_ov_buf
  port [:rep1, :tcu_aclk_buf] => :tcu_aclk_buf
  port [:rep1, :tcu_bclk_buf] => :tcu_bclk_buf
  port [:rep1, :tcu_dectest_buf] => :tcu_dectest_buf
  port [:rep1, :tcu_muxtest_buf] => :tcu_muxtest_buf
  port [:rep1, :tcu_scan_en_buf] => :tcu_scan_en_buf
  port [:rep1, :tcu_array_wr_inhibit_buf] => :tcu_array_wr_inhibit_buf
  port [:rep1, :tcu_se_scancollar_in_buf] => :tcu_se_scancollar_in_buf
  port [:rep1, :tcu_se_scancollar_out_buf] => :tcu_se_scancollar_out_buf
  port [:rep1, :rst_wmr_protect_buf] => :rst_wmr_protect_buf
  port [:rep1, :dmo_dcmuxctl_buf] => :dmo_dcmuxctl_buf
  port [:rep1, :hver_mask_minor_rev_buf] => :rep1_hver_mask_minor_rev_buf
  port :scan_out_buf => [:rep1, :scan_out_buf]
  port [:rep1, :tcu_shscan_pce_ov_buf] => :tcu_shscan_pce_ov_buf
  port [:rep1, :tcu_shscan_aclk_buf] => :tcu_shscan_aclk_buf
  port [:rep1, :tcu_shscan_bclk_buf] => :tcu_shscan_bclk_buf
  port [:rep1, :tcu_shscan_scan_in_buf] => :tcu_shscan_scan_in_buf
  port [:rep1, :tcu_shscan_scan_en_buf] => :tcu_shscan_scan_en_buf
  port :spc_shscan_scan_out_buf => [:rep1, :spc_shscan_scan_out_buf]
  port [:rep1, :cluster_arst_l_buf] => :cluster_arst_l_buf
  port [:rep1, :tcu_spc_mbist_scan_in_buf] => :tcu_spc_mbist_scan_in_buf
  port [:rep1, :tcu_spc_mbist_start_buf0] => :tcu_spc_mbist_start_buf0
  port :spc_mbist_fail_ff => [:rep1, :spc_mbist_fail_ff]
  port :spc_mbist_done_ff => [:rep1, :spc_mbist_done_ff]
  port :spc_tcu_mbist_scan_out_buf => [:rep1, :spc_tcu_mbist_scan_out_buf]
  port [:rep1, :tcu_spc_lbist_start_buf] => :tcu_spc_lbist_start_buf
  port [:rep1, :tcu_spc_lbist_scan_in_buf] => :tcu_spc_lbist_scan_in_buf
  port [:rep1, :tcu_spc_lbist_pgm_buf] => :tcu_spc_lbist_pgm_buf
  port [:rep1, :tcu_spc_test_mode_buf] => :tcu_spc_test_mode_buf
  port :lb_lbist_done => [:rep1, :lb_lbist_done]
  port :spc_tcu_lbist_scan_out_buf => [:rep1, :spc_tcu_lbist_scan_out_buf]
  port :ftu_instr_0_c => [:rep1, :ftu_instr_0_c]
  port :ftu_instr_1_c => [:rep1, :ftu_instr_1_c]
  port :ftu_instr_2_c => [:rep1, :ftu_instr_2_c]
  port :ftu_instr_3_c => [:rep1, :ftu_instr_3_c]
  port :ftu_instr_exceptions_c => [:rep1, :ftu_instr_exceptions_c]
  port [:rep1, :ftu_instr_0_c_rep0] => :rep1_ftu_instr_0_c_rep0
  port [:rep1, :ftu_instr_0_c_rep1] => :rep1_ftu_instr_0_c_rep1
  port [:rep1, :ftu_instr_0_c_rep2] => :rep1_ftu_instr_0_c_rep2
  port [:rep1, :ftu_instr_0_c_rep3] => :rep1_ftu_instr_0_c_rep3
  port [:rep1, :ftu_instr_1_c_rep0] => :rep1_ftu_instr_1_c_rep0
  port [:rep1, :ftu_instr_1_c_rep1] => :rep1_ftu_instr_1_c_rep1
  port [:rep1, :ftu_instr_1_c_rep2] => :rep1_ftu_instr_1_c_rep2
  port [:rep1, :ftu_instr_1_c_rep3] => :rep1_ftu_instr_1_c_rep3
  port [:rep1, :ftu_instr_2_c_rep0] => :rep1_ftu_instr_2_c_rep0
  port [:rep1, :ftu_instr_2_c_rep1] => :rep1_ftu_instr_2_c_rep1
  port [:rep1, :ftu_instr_2_c_rep2] => :rep1_ftu_instr_2_c_rep2
  port [:rep1, :ftu_instr_2_c_rep3] => :rep1_ftu_instr_2_c_rep3
  port [:rep1, :ftu_instr_3_c_rep0] => :rep1_ftu_instr_3_c_rep0
  port [:rep1, :ftu_instr_3_c_rep1] => :rep1_ftu_instr_3_c_rep1
  port [:rep1, :ftu_instr_3_c_rep2] => :rep1_ftu_instr_3_c_rep2
  port [:rep1, :ftu_instr_3_c_rep3] => :rep1_ftu_instr_3_c_rep3
  port [:rep1, :ftu_instr_0_exceptions_c_rep0] => :rep1_ftu_instr_0_exceptions_c_rep0
  port [:rep1, :ftu_instr_0_exceptions_c_rep1] => :rep1_ftu_instr_0_exceptions_c_rep1
  port [:rep1, :ftu_instr_0_exceptions_c_rep2] => :rep1_ftu_instr_0_exceptions_c_rep2
  port [:rep1, :ftu_instr_0_exceptions_c_rep3] => :rep1_ftu_instr_0_exceptions_c_rep3
  port [:rep1, :ftu_instr_1_exceptions_c_rep0] => :rep1_ftu_instr_1_exceptions_c_rep0
  port [:rep1, :ftu_instr_1_exceptions_c_rep1] => :rep1_ftu_instr_1_exceptions_c_rep1
  port [:rep1, :ftu_instr_1_exceptions_c_rep2] => :rep1_ftu_instr_1_exceptions_c_rep2
  port [:rep1, :ftu_instr_1_exceptions_c_rep3] => :rep1_ftu_instr_1_exceptions_c_rep3
  port [:rep1, :ftu_instr_2_exceptions_c_rep0] => :rep1_ftu_instr_2_exceptions_c_rep0
  port [:rep1, :ftu_instr_2_exceptions_c_rep1] => :rep1_ftu_instr_2_exceptions_c_rep1
  port [:rep1, :ftu_instr_2_exceptions_c_rep2] => :rep1_ftu_instr_2_exceptions_c_rep2
  port [:rep1, :ftu_instr_2_exceptions_c_rep3] => :rep1_ftu_instr_2_exceptions_c_rep3
  port [:rep1, :ftu_instr_3_exceptions_c_rep0] => :rep1_ftu_instr_3_exceptions_c_rep0
  port [:rep1, :ftu_instr_3_exceptions_c_rep1] => :rep1_ftu_instr_3_exceptions_c_rep1
  port [:rep1, :ftu_instr_3_exceptions_c_rep2] => :rep1_ftu_instr_3_exceptions_c_rep2
  port [:rep1, :ftu_instr_3_exceptions_c_rep3] => :rep1_ftu_instr_3_exceptions_c_rep3
  port [:rep1, :pce_ov_tl] => :pce_ov_tl
  port [:rep1, :spc_aclk_tl] => :spc_aclk_tl
  port [:rep1, :spc_bclk_tl] => :spc_bclk_tl
  port [:rep1, :spc_aclk_wmr_tl] => :spc_aclk_wmr_tl
  port [:rep1, :lb_scan_en_tl] => :lb_scan_en_tl
  port [:rep1, :pce_ov_tr] => :pce_ov_tr
  port [:rep1, :spc_aclk_tr] => :spc_aclk_tr
  port [:rep1, :spc_bclk_tr] => :spc_bclk_tr
  port [:rep1, :spc_aclk_wmr_tr] => :spc_aclk_wmr_tr
  port [:rep1, :lb_scan_en_tr] => :lb_scan_en_tr
  port [:rep1, :pce_ov_bl] => :pce_ov_bl
  port [:rep1, :spc_aclk_bl] => :spc_aclk_bl
  port [:rep1, :spc_bclk_bl] => :spc_bclk_bl
  port [:rep1, :spc_aclk_wmr_bl] => :spc_aclk_wmr_bl
  port [:rep1, :lb_scan_en_bl] => :lb_scan_en_bl
  port [:rep1, :pce_ov_br] => :pce_ov_br
  port [:rep1, :spc_aclk_br] => :spc_aclk_br
  port [:rep1, :spc_bclk_br] => :spc_bclk_br
  port [:rep1, :spc_aclk_wmr_br] => :spc_aclk_wmr_br
  port [:rep1, :lb_scan_en_br] => :lb_scan_en_br
  port :dec_spu_grant_d => [:rep1, :dec_spu_grant_d]
  port [:rep1, :dec_spu_grant_d_rep0] => :dec_spu_grant_d_rep0

  instance :msf0, SpcMsf0Dp
  port :l2clk => [:msf0, :l2clk]
  port :pce_ov_br => [:msf0, :tcu_pce_ov]
  port :spc_aclk_br => [:msf0, :spc_aclk]
  port :spc_bclk_br => [:msf0, :spc_bclk]
  port :lb_scan_en_br => [:msf0, :tcu_scan_en]
  port :lb_se_sc_out => [:msf0, :tcu_se_scancollar_out]
  port :tcu_atpg_mode => [:msf0, :tcu_atpg_mode]
  port :lsu_scanin => [:msf0, :scan_in]
  port :lb_lbist_running => [:msf0, :lb_lbist_running]
  port :slow_cmp_sync_en => [:msf0, :slow_cmp_sync_en]
  port :cmp_slow_sync_en => [:msf0, :cmp_slow_sync_en]
  port :ncu_cmp_tick_enable => [:msf0, :ncu_cmp_tick_enable]
  port :ncu_wmr_vec_mask => [:msf0, :ncu_wmr_vec_mask]
  port :tcu_ss_mode => [:msf0, :tcu_ss_mode]
  port :tcu_do_mode => [:msf0, :tcu_do_mode]
  port :tcu_mbist_user_mode => [:msf0, :tcu_mbist_user_mode]
  port :tcu_mbist_bisi_en => [:msf0, :tcu_mbist_bisi_en]
  port :tcu_ss_request => [:msf0, :tcu_ss_request]
  port :tcu_core_running => [:msf0, :tcu_core_running]
  port :tcu_shscan_clk_stop => [:msf0, :tcu_shscan_clk_stop]
  port :tcu_shscanid => [:msf0, :tcu_shscanid]
  port :efu_spc_fuse_data => [:msf0, :efu_spc_fuse_data]
  port :efu_spc_fuse_ixfer_en => [:msf0, :efu_spc_fuse_ixfer_en]
  port :efu_spc_fuse_dxfer_en => [:msf0, :efu_spc_fuse_dxfer_en]
  port :efu_spc_fuse_iclr => [:msf0, :efu_spc_fuse_iclr]
  port :efu_spc_fuse_dclr => [:msf0, :efu_spc_fuse_dclr]
  port [:msf0, :spc_efu_fuse_ddata] => :spc_efu_fuse_ddata
  port [:msf0, :spc_efu_fuse_idata] => :spc_efu_fuse_idata
  port [:msf0, :spc_efu_fuse_ixfer_en] => :spc_efu_fuse_ixfer_en
  port [:msf0, :spc_efu_fuse_dxfer_en] => :spc_efu_fuse_dxfer_en
  port [:msf0, :efu_spc_fuse_data_buf] => :efu_spc_fuse_data_buf
  port [:msf0, :efu_spc_fuse_ixfer_en_buf] => :efu_spc_fuse_ixfer_en_buf
  port [:msf0, :efu_spc_fuse_dxfer_en_buf] => :efu_spc_fuse_dxfer_en_buf
  port [:msf0, :efu_spc_fuse_iclr_buf] => :efu_spc_fuse_iclr_buf
  port [:msf0, :efu_spc_fuse_dclr_buf] => :efu_spc_fuse_dclr_buf
  port :spc_efu_fuse_ddata_buf => [:msf0, :spc_efu_fuse_ddata_buf]
  port :spc_efu_fuse_idata_buf => [:msf0, :spc_efu_fuse_idata_buf]
  port :spc_efu_fuse_ixfer_en_buf => [:msf0, :spc_efu_fuse_ixfer_en_buf]
  port :spc_efu_fuse_dxfer_en_buf => [:msf0, :spc_efu_fuse_dxfer_en_buf]
  port :tlu_core_running_status => [:msf0, :tlu_core_running_status]
  port :tlu_ss_complete => [:msf0, :tlu_ss_complete]
  port :tlu_hardstop_request => [:msf0, :tlu_hardstop_request]
  port :tlu_softstop_request => [:msf0, :tlu_softstop_request]
  port :tlu_trigger_pulse => [:msf0, :tlu_trigger_pulse]
  port :tlu_dbg_instr_cmt_grp0 => [:msf0, :tlu_dbg_instr_cmt_grp0]
  port :tlu_dbg_instr_cmt_grp1 => [:msf0, :tlu_dbg_instr_cmt_grp1]
  port [:msf0, :scan_out] => :msf0_scanout
  port [:msf0, :msf0_cmp_tick_enable] => :msf0_cmp_tick_enable
  port [:msf0, :msf0_wmr_vec_mask] => :msf0_wmr_vec_mask
  port [:msf0, :msf0_ss_mode] => :msf0_ss_mode
  port [:msf0, :msf0_do_mode] => :msf0_do_mode
  port [:msf0, :msf0_ss_request] => :msf0_ss_request
  port [:msf0, :msf0_core_running] => :msf0_msf0_core_running
  port [:msf0, :msf0_shscan_clk_stop] => :msf0_shscan_clk_stop
  port [:msf0, :msf0_shscanid] => :msf0_msf0_shscanid
  port [:msf0, :msf0_mbist_user_mode_ff] => :msf0_mbist_user_mode_ff
  port [:msf0, :msf0_mbist_bisi_en_ff] => :msf0_mbist_bisi_en_ff
  port [:msf0, :msf0_atpg_mode_buf] => :msf0_atpg_mode_buf
  port [:msf0, :spc_core_running_status] => :msf0_spc_core_running_status
  port [:msf0, :spc_ss_complete] => :spc_ss_complete
  port [:msf0, :spc_hardstop_request] => :spc_hardstop_request
  port [:msf0, :spc_softstop_request] => :spc_softstop_request
  port [:msf0, :spc_trigger_pulse] => :spc_trigger_pulse
  port [:msf0, :spc_dbg_instr_cmt_grp0] => :msf0_spc_dbg_instr_cmt_grp0
  port [:msf0, :spc_dbg_instr_cmt_grp1] => :msf0_spc_dbg_instr_cmt_grp1
  port :power_throttle => [:msf0, :power_throttle]
  port [:msf0, :power_throttle_buf] => :msf0_power_throttle_buf

  instance :msf1, SpcMsf1Dp
  port :l2clk => [:msf1, :l2clk]
  port :pce_ov_br => [:msf1, :tcu_pce_ov]
  port :spc_aclk_br => [:msf1, :spc_aclk]
  port :spc_bclk_br => [:msf1, :spc_bclk]
  port :lb_se_sc_out => [:msf1, :tcu_se_scancollar_out]
  port :gkt_scanin => [:msf1, :scan_in]
  port [:msf1, :scan_out] => :msf1_scanout
  port :tcu_spc_mbist_start => [:msf1, :tcu_spc_mbist_start]
  port :spc_mbist_fail_buf => [:msf1, :spc_mbist_fail_buf]
  port :spc_mbist_done_buf => [:msf1, :spc_mbist_done_buf]
  port [:msf1, :tcu_spc_mbist_start_ff] => :tcu_spc_mbist_start_ff
  port [:msf1, :spc_mbist_fail_ff] => :spc_mbist_fail_ff
  port [:msf1, :spc_mbist_done_ff] => :spc_mbist_done_ff

  instance :lb, SpcLbCtl
  port :gclk => [:lb, :l2clk]
  port :pce_ov_tr => [:lb, :tcu_pce_ov]
  port :tcu_spc_lbist_scan_in_buf => [:lb, :scan_in]
  port [:lb, :scan_out] => :spc_tcu_lbist_scan_out_buf
  port :tcu_aclk_buf => [:lb, :aclk]
  port :tcu_bclk_buf => [:lb, :bclk]
  port :tcu_scan_en_buf => [:lb, :scan_en]
  port :tcu_se_scancollar_in_buf => [:lb, :se_scancollar_in]
  port :tcu_se_scancollar_out_buf => [:lb, :se_scancollar_out]
  port :tcu_clk_stop => [:lb, :clk_stop]
  port :tcu_spc_test_mode_buf => [:lb, :test_mode]
  port :wmr_protect => [:lb, :wmr_protect]
  port :tcu_array_wr_inhibit_buf => [:lb, :array_wr_inhibit]
  port :scan_in_buf => [:lb, :io_si]
  port :tcu_spc_mbist_scan_in_buf => [:lb, :mbist_si]
  port [:lb, :io_so] => :lb_io_so
  port [:lb, :mbist_so] => :spc_tcu_mbist_scan_out_buf
  port :tcu_spc_lbist_start_buf => [:lb, :lbist_start]
  port :tcu_spc_lbist_pgm_buf => [:lb, :lbist_pgm]
  port [:lb, :lbist_done] => :lb_lbist_done
  port [:lb, :lbist_run] => :lb_lbist_running
  port :lb_channel_so => [:lb, :channel_so]
  port :mb2_scanout => [:lb, :mb_channel_so]
  port [:lb, :channel_si] => :lb_channel_si
  port [:lb, :mb_channel_si] => :lb_mb_channel_si
  port [:lb, :core_aclk] => :lb_aclk
  port [:lb, :core_bclk] => :lb_bclk
  port [:lb, :core_scan_en] => :lb_scan_en
  port [:lb, :core_scan_en_wmr] => :lb_scan_en_wmr
  port [:lb, :core_se_sc_in] => :lb_se_sc_in
  port [:lb, :core_se_sc_out] => :lb_se_sc_out
  port [:lb, :core_clk_stop] => :lb_clk_stop
  port [:lb, :core_awi] => :lb_array_wr_inhibit
  port :slow_cmp_sync_en => [:lb, :slow_cmp_sync_en]
  port [:lb, :core_isolate] => :core_isolate

  instance :clk_spc, ClkgenSpcCmp
  port [:clk_spc, :array_wr_inhibit] => :clk_array_wr_inhibit
  port :msf0_atpg_mode_buf => [:clk_spc, :tcu_atpg_mode]
  port :lb_array_wr_inhibit => [:clk_spc, :tcu_wr_inhibit]
  port [:clk_spc, :l2clk] => :l2clk
  port [:clk_spc, :aclk] => :spc_aclk
  port [:clk_spc, :bclk] => :spc_bclk
  port [:clk_spc, :scan_out] => :clk_spc_scanout
  port [:clk_spc, :pce_ov] => :pce_ov
  port [:clk_spc, :aclk_wmr] => :spc_aclk_wmr
  port [:clk_spc, :wmr_protect] => :wmr_protect
  port [:clk_spc, :wmr_] => :wmr_unused
  port [:clk_spc, :por_] => :por_unused
  port [:clk_spc, :cmp_slow_sync_en] => :cmp_slow_sync_en
  port [:clk_spc, :slow_cmp_sync_en] => :slow_cmp_sync_en
  port :lb_clk_stop => [:clk_spc, :tcu_clk_stop]
  port :tcu_pce_ov_buf => [:clk_spc, :tcu_pce_ov]
  port :rst_wmr_protect_buf => [:clk_spc, :rst_wmr_protect]
  port :clk_spc_rst_wmr_ => [:clk_spc, :rst_wmr_]
  port :clk_spc_rst_por_ => [:clk_spc, :rst_por_]
  port :ccu_cmp_slow_sync_en => [:clk_spc, :ccu_cmp_slow_sync_en]
  port :ccu_slow_cmp_sync_en => [:clk_spc, :ccu_slow_cmp_sync_en]
  port :clk_spc_tcu_div_bypass => [:clk_spc, :tcu_div_bypass]
  port :clk_spc_ccu_div_ph => [:clk_spc, :ccu_div_ph]
  port :clk_spc_cluster_div_en => [:clk_spc, :cluster_div_en]
  port :gclk => [:clk_spc, :gclk]
  port :cluster_arst_l_buf => [:clk_spc, :cluster_arst_l]
  port :clk_spc_clk_ext => [:clk_spc, :clk_ext]
  port :clk_spc_ccu_serdes_dtm => [:clk_spc, :ccu_serdes_dtm]
  port :lb_aclk => [:clk_spc, :tcu_aclk]
  port :lb_bclk => [:clk_spc, :tcu_bclk]
  port :lb_scan_en => [:clk_spc, :scan_en]
  port :clk_spc_scanin => [:clk_spc, :scan_in]

  instance :dmo, DmoDp
  port :l2clk => [:dmo, :l2clk]
  port :dmo_scanin => [:dmo, :scan_in]
  port :pce_ov => [:dmo, :tcu_pce_ov]
  port :spc_aclk => [:dmo, :spc_aclk]
  port :spc_bclk => [:dmo, :spc_bclk]
  port :ic_dmo_rd_data => [:dmo, :ic_dmo_rd_data]
  port :dmo_lsu_dc_data => [:dmo, :lsu_dc_data]
  port :dmo_din => [:dmo, :dmo_din]
  port :dmo_coresel => [:dmo, :dmo_coresel]
  port :dmo_icmuxctl => [:dmo, :dmo_icmuxctl]
  port :lb_se_sc_out => [:dmo, :tcu_se_scancollar_out]
  port [:dmo, :dmo_dout] => :dmo_dmo_dout
  port [:dmo, :scan_out] => :dmo_scanout
  port [:dmo, :dmo_coresel_buff] => :dmo_coresel_buff

  instance :gkt, Gkt
  port :lb_scan_en_br => [:gkt, :tcu_scan_en]
  port :lb_se_sc_out => [:gkt, :tcu_se_scancollar_out]
  port :lb_lbist_running => [:gkt, :lbist_run]
  port :l2clk => [:gkt, :l2clk]
  port :msf1_scanout => [:gkt, :scan_in]
  port :pce_ov_br => [:gkt, :tcu_pce_ov]
  port :core_isolate => [:gkt, :core_isolate]
  port :spc_aclk_br => [:gkt, :spc_aclk]
  port :spc_bclk_br => [:gkt, :spc_bclk]
  port [:gkt, :scan_out] => :gkt_scanout
  port :slow_cmp_sync_en => [:gkt, :slow_cmp_sync_en]
  port :const_cpuid => [:gkt, :const_cpuid]
  port :lsu_gkt_pmen => [:gkt, :lsu_gkt_pmen]
  port :ifu_l15_valid => [:gkt, :ifu_l15_valid]
  port :mmu_l15_valid => [:gkt, :mmu_l15_valid]
  port :lsu_l15_valid => [:gkt, :lsu_l15_valid]
  port :spu_l15_valid => [:gkt, :spu_l15_valid]
  port :lsu_l15_lock => [:gkt, :lsu_l15_lock]
  port :ifu_l15_addr => [:gkt, :ifu_l15_addr]
  port :mmu_l15_addr => [:gkt, :mmu_l15_addr]
  port :lsu_l15_addr => [:gkt, :lsu_l15_addr]
  port :spu_l15_addr => [:gkt, :spu_l15_addr]
  port :ifu_l15_cpkt => [:gkt, :ifu_l15_cpkt]
  port :mmu_l15_cpkt => [:gkt, :mmu_l15_cpkt]
  port :lsu_l15_cpkt => [:gkt, :lsu_l15_cpkt]
  port :spu_l15_cpkt => [:gkt, :spu_l15_cpkt]
  port :lsu_l15_data => [:gkt, :lsu_l15_data]
  port :spu_l15_data => [:gkt, :spu_l15_data]
  port :ncu_spc_pm => [:gkt, :ncu_spc_pm]
  port :ncu_spc_ba01 => [:gkt, :ncu_spc_ba01]
  port :ncu_spc_ba23 => [:gkt, :ncu_spc_ba23]
  port :ncu_spc_ba45 => [:gkt, :ncu_spc_ba45]
  port :ncu_spc_ba67 => [:gkt, :ncu_spc_ba67]
  port :ncu_spc_l2_idx_hash_en => [:gkt, :ncu_spc_l2_idx_hash_en]
  port :cpx_spc_data_cx => [:gkt, :cpx_spc_data_cx]
  port :pcx_spc_grant_px => [:gkt, :pcx_spc_grant_px]
  port [:gkt, :l15_spc_cpkt] => :gkt_l15_spc_cpkt
  port [:gkt, :l15_spc_data1] => :gkt_l15_spc_data1
  port [:gkt, :cpx_spc_data_cx_rep0] => :gkt_cpx_spc_data_cx_rep0
  port [:gkt, :l15_mmu_valid] => :l15_mmu_valid
  port [:gkt, :l15_spu_valid] => :l15_spu_valid
  port [:gkt, :l15_ifu_grant] => :l15_ifu_grant
  port [:gkt, :l15_mmu_grant] => :l15_mmu_grant
  port [:gkt, :l15_lsu_grant] => :l15_lsu_grant
  port [:gkt, :l15_spu_grant] => :l15_spu_grant
  port [:gkt, :gkt_ifu_legal] => :gkt_gkt_ifu_legal
  port [:gkt, :gkt_ifu_flip_parity] => :gkt_gkt_ifu_flip_parity
  port [:gkt, :l15_pmu_xbar_optype] => :gkt_l15_pmu_xbar_optype
  port [:gkt, :spc_pcx_req_pq] => :gkt_spc_pcx_req_pq
  port [:gkt, :spc_pcx_atm_pq] => :gkt_spc_pcx_atm_pq
  port [:gkt, :spc_pcx_data_pa] => :gkt_spc_pcx_data_pa

  instance :fgu, Fgu
  port :dec_frf_r1_addr_d => [:fgu, :dec_frf_r1_addr_d]
  port :dec_frf_r2_addr_d => [:fgu, :dec_frf_r2_addr_d]
  port :dec_frf_r1_vld_d => [:fgu, :dec_frf_r1_vld_d]
  port :dec_frf_r2_vld_d => [:fgu, :dec_frf_r2_vld_d]
  port :dec_frf_r1_32b_d => [:fgu, :dec_frf_r1_32b_d]
  port :dec_frf_r2_32b_d => [:fgu, :dec_frf_r2_32b_d]
  port :dec_frf_r1_odd32b_d => [:fgu, :dec_frf_r1_odd32b_d]
  port :dec_frf_r2_odd32b_d => [:fgu, :dec_frf_r2_odd32b_d]
  port :dec_frf_w_vld_d => [:fgu, :dec_frf_w_vld_d]
  port :dec_frf_w_addr_d => [:fgu, :dec_frf_w_addr_d]
  port :dec_frf_w_32b_d => [:fgu, :dec_frf_w_32b_d]
  port :dec_frf_w_odd32b_d => [:fgu, :dec_frf_w_odd32b_d]
  port :dec_spu_grant_fgu_d => [:fgu, :dec_spu_grant_d]
  port :dec_exu_src_vld_d => [:fgu, :dec_exu_src_vld_d]
  port :dec_irf_w_addr_d => [:fgu, :dec_irf_w_addr_d]
  port :dec_frf_store_d => [:fgu, :dec_frf_store_d]
  port :dec_fsr_store_d => [:fgu, :dec_fsr_store_d]
  port :dec_valid_e => [:fgu, :dec_valid_e]
  port :dec_fgu_op3_d => [:fgu, :dec_fgu_op3_d]
  port :dec_fgu_opf_d => [:fgu, :dec_fgu_opf_d]
  port :exu_fgu_fmov_vld_m => [:fgu, :dec_fgu_fmov_vld_m]
  port :dec_fgu_decode_d => [:fgu, :dec_fgu_decode_d]
  port :dec_fgu_valid_e => [:fgu, :dec_fgu_valid_e]
  port :dec_fgu_tid_d => [:fgu, :dec_fgu_tid_d]
  port :dec_flush_f1 => [:fgu, :dec_flush_f1]
  port :dec_flush_f2 => [:fgu, :dec_flush_f2]
  port [:fgu, :fgu_cmp_fcc_fx3] => :fgu_fgu_cmp_fcc_fx3
  port [:fgu, :fgu_cmp_fcc_vld_fx3] => :fgu_fgu_cmp_fcc_vld_fx3
  port [:fgu, :fgu_cmp_fcc_tid_fx2] => :fgu_fgu_cmp_fcc_tid_fx2
  port [:fgu, :fgu_fld_fcc_fx3] => :fgu_fgu_fld_fcc_fx3
  port [:fgu, :fgu_fld_fcc_vld_fx3] => :fgu_fgu_fld_fcc_vld_fx3
  port [:fgu, :fgu_fprs_fef] => :fgu_fgu_fprs_fef
  port [:fgu, :fgu_fdiv_stall] => :fgu_fdiv_stall
  port [:fgu, :fgu_idiv_stall] => :fgu_fgu_idiv_stall
  port [:fgu, :fgu_divide_completion] => :fgu_fgu_divide_completion
  port :tlu_flush_fgu_b => [:fgu, :tlu_flush_fgu_b]
  port :tlu_ceter_pscce => [:fgu, :tlu_ceter_pscce]
  port :tlu_cerer_frf => [:fgu, :tlu_cerer_frf]
  port :tlu_core_running_status => [:fgu, :spc_core_running_status]
  port [:fgu, :fgu_predict_fx2] => :fgu_predict_fx2
  port [:fgu, :fgu_pdist_beat2_fx1] => :fgu_pdist_beat2_fx1
  port [:fgu, :fgu_cecc_fx2] => :fgu_cecc_fx2
  port [:fgu, :fgu_uecc_fx2] => :fgu_uecc_fx2
  port [:fgu, :fgu_ecc_addr_fx2] => :fgu_fgu_ecc_addr_fx2
  port [:fgu, :fgu_ecc_check_fx2] => :fgu_fgu_ecc_check_fx2
  port [:fgu, :fgu_fpx_ieee_trap_fw] => :fgu_fpx_ieee_trap_fw
  port [:fgu, :fgu_fpd_ieee_trap_fw] => :fgu_fpd_ieee_trap_fw
  port [:fgu, :fgu_fpx_unfin_fw] => :fgu_fpx_unfin_fw
  port [:fgu, :fgu_fpd_unfin_fw] => :fgu_fpd_unfin_fw
  port [:fgu, :fgu_fpd_idiv0_trap_fw] => :fgu_fpd_idiv0_trap_fw
  port [:fgu, :fgu_fpx_trap_tid_fw] => :fgu_fgu_fpx_trap_tid_fw
  port [:fgu, :fgu_fpd_trap_tid_fw] => :fgu_fgu_fpd_trap_tid_fw
  port :lsu_fgu_fld_data_b => [:fgu, :lsu_fgu_fld_data_b]
  port :lsu_fgu_fld_addr_b => [:fgu, :lsu_fgu_fld_addr_b]
  port :lsu_fgu_fld_vld_w => [:fgu, :lsu_fgu_fld_vld_w]
  port :lsu_fgu_fld_b => [:fgu, :lsu_fgu_fld_b]
  port :lsu_fgu_fld_tid_b => [:fgu, :lsu_fgu_fld_tid_b]
  port :lsu_fgu_fld_32b_b => [:fgu, :lsu_fgu_fld_32b_b]
  port :lsu_fgu_fld_odd32b_b => [:fgu, :lsu_fgu_fld_odd32b_b]
  port :lsu_fgu_fsr_load_b => [:fgu, :lsu_fgu_fsr_load_b]
  port :lsu_fgu_exception_w => [:fgu, :lsu_fgu_exception_w]
  port :lsu_block_store_m => [:fgu, :lsu_block_store_m]
  port :lsu_asi_error_inject => [:fgu, :lsu_asi_error_inject]
  port :lsu_fgu_pmen => [:fgu, :lsu_fgu_pmen]
  port :lsu_asi_clken => [:fgu, :lsu_asi_clken]
  port [:fgu, :fgu_lsu_fst_data_fx1] => :fgu_fgu_lsu_fst_data_fx1
  port [:fgu, :fgu_fst_ecc_error_fx2] => :fgu_fst_ecc_error_fx2
  port :exu_fgu_rs1_e => [:fgu, :exu_fgu_rs1_e]
  port :exu_fgu_rs2_e => [:fgu, :exu_fgu_rs2_e]
  port :exu_fgu_gsr_m => [:fgu, :exu_fgu_gsr_m]
  port :exu_fgu_gsr_vld_m => [:fgu, :exu_fgu_gsr_vld_m]
  port :exu_fgu_flush_m => [:fgu, :exu_fgu_flush_m]
  port [:fgu, :fgu_exu_icc_fx5] => :fgu_fgu_exu_icc_fx5
  port [:fgu, :fgu_exu_xcc_fx5] => :fgu_fgu_exu_xcc_fx5
  port [:fgu, :fgu_exu_cc_vld_fx5] => :fgu_exu_cc_vld_fx5
  port [:fgu, :fgu_exu_w_vld_fx5] => :fgu_fgu_exu_w_vld_fx5
  port [:fgu, :fgu_result_tid_fx5] => :fgu_fgu_result_tid_fx5
  port [:fgu, :fgu_irf_w_addr_fx5] => :fgu_fgu_irf_w_addr_fx5
  port [:fgu, :fgu_exu_result_fx5] => :fgu_fgu_exu_result_fx5
  port :spu_fgu_fpy_ctl_d => [:fgu, :spu_fgu_fpy_ctl_d]
  port :spu_fgu_rs1_e => [:fgu, :spu_fgu_rs1_e]
  port :spu_fgu_rs2_e => [:fgu, :spu_fgu_rs2_e]
  port [:fgu, :fgu_accum_b0_fx5] => :fgu_accum_b0_fx5
  port [:fgu, :fgu_mul_result_fx5] => :fgu_fgu_mul_result_fx5
  port :l2clk => [:fgu, :l2clk]
  port :fgu_scanin => [:fgu, :scan_in]
  port :spc_aclk_wmr_tr => [:fgu, :spc_aclk_wmr]
  port :exu1_wmr_scanout => [:fgu, :wmr_scan_in]
  port :lb_scan_en_wmr => [:fgu, :lb_scan_en_wmr]
  port :pce_ov_tr => [:fgu, :tcu_pce_ov]
  port :spc_aclk_tr => [:fgu, :spc_aclk]
  port :spc_bclk_tr => [:fgu, :spc_bclk]
  port :tcu_muxtest_buf => [:fgu, :tcu_muxtest]
  port :tcu_dectest_buf => [:fgu, :tcu_dectest]
  port :lb_scan_en_tr => [:fgu, :tcu_scan_en]
  port :clk_array_wr_inhibit => [:fgu, :tcu_array_wr_inhibit]
  port :lb_se_sc_in => [:fgu, :tcu_se_scancollar_in]
  port :lb_se_sc_out => [:fgu, :tcu_se_scancollar_out]
  port :mb2_frf_read_en => [:fgu, :mbi_frf_read_en]
  port :mb2_frf_write_en => [:fgu, :mbi_frf_write_en]
  port :fgu_mbi_addr => [:fgu, :mbi_addr]
  port :mb2_write_data => [:fgu, :mbi_wdata]
  port :mb2_run => [:fgu, :mbi_run]
  port :pmu_rngl_cdbus => [:fgu, :in_rngl_cdbus]
  port [:fgu, :fgu_mbi_frf_fail] => :fgu_mbi_frf_fail
  port [:fgu, :fgu_rngl_cdbus] => :fgu_fgu_rngl_cdbus
  port [:fgu, :scan_out] => :fgu_scanout
  port [:fgu, :wmr_scan_out] => :fgu_wmr_scanout

  instance :ifu_ibu, IfuIbu
  port :l2clk => [:ifu_ibu, :l2clk]
  port :ifu_ibu_scanin => [:ifu_ibu, :scan_in]
  port :pce_ov_bl => [:ifu_ibu, :tcu_pce_ov]
  port :lb_scan_en_bl => [:ifu_ibu, :tcu_scan_en]
  port :spc_aclk_bl => [:ifu_ibu, :spc_aclk]
  port :spc_bclk_bl => [:ifu_ibu, :spc_bclk]
  port :pku_flush_buffer0 => [:ifu_ibu, :pku_flush_buffer0]
  port :pku_flush_upper_buffer => [:ifu_ibu, :pku_flush_upper_buffer]
  port :ftu_fetch_thr_c => [:ifu_ibu, :ftu_fetch_thr_c]
  port :pku_pick_p => [:ifu_ibu, :pku_pick_p]
  port :ftu_exception_valid_c => [:ifu_ibu, :ftu_exception_valid_c]
  port :ftu_instr_sf_valid_c => [:ifu_ibu, :ftu_instr_sf_valid_c]
  port :ftu_ibu_redirect_bf => [:ifu_ibu, :ftu_ibu_redirect_bf]
  port :ftu_ic_no_err_c => [:ifu_ibu, :ftu_ic_no_err_c]
  port :ftu_bus_0_is_first => [:ifu_ibu, :ftu_bus_0_is_first]
  port :ftu_bus_1_is_first => [:ifu_ibu, :ftu_bus_1_is_first]
  port :ftu_bus_2_is_first => [:ifu_ibu, :ftu_bus_2_is_first]
  port :ftu_bus_3_is_first => [:ifu_ibu, :ftu_bus_3_is_first]
  port :ftu_instr_valid_c => [:ifu_ibu, :ftu_instr_valid_c]
  port :ftu_instr_0_c_rep0 => [:ifu_ibu, :ftu_instr_0_c_rep0]
  port :ftu_instr_0_c_rep1 => [:ifu_ibu, :ftu_instr_0_c_rep1]
  port :ftu_instr_0_c_rep2 => [:ifu_ibu, :ftu_instr_0_c_rep2]
  port :ftu_instr_0_c_rep3 => [:ifu_ibu, :ftu_instr_0_c_rep3]
  port :ftu_instr_1_c_rep0 => [:ifu_ibu, :ftu_instr_1_c_rep0]
  port :ftu_instr_1_c_rep1 => [:ifu_ibu, :ftu_instr_1_c_rep1]
  port :ftu_instr_1_c_rep2 => [:ifu_ibu, :ftu_instr_1_c_rep2]
  port :ftu_instr_1_c_rep3 => [:ifu_ibu, :ftu_instr_1_c_rep3]
  port :ftu_instr_2_c_rep0 => [:ifu_ibu, :ftu_instr_2_c_rep0]
  port :ftu_instr_2_c_rep1 => [:ifu_ibu, :ftu_instr_2_c_rep1]
  port :ftu_instr_2_c_rep2 => [:ifu_ibu, :ftu_instr_2_c_rep2]
  port :ftu_instr_2_c_rep3 => [:ifu_ibu, :ftu_instr_2_c_rep3]
  port :ftu_instr_3_c_rep0 => [:ifu_ibu, :ftu_instr_3_c_rep0]
  port :ftu_instr_3_c_rep1 => [:ifu_ibu, :ftu_instr_3_c_rep1]
  port :ftu_instr_3_c_rep2 => [:ifu_ibu, :ftu_instr_3_c_rep2]
  port :ftu_instr_3_c_rep3 => [:ifu_ibu, :ftu_instr_3_c_rep3]
  port :ftu_instr_0_exceptions_c_rep0 => [:ifu_ibu, :ftu_instr_0_exceptions_c_rep0]
  port :ftu_instr_0_exceptions_c_rep1 => [:ifu_ibu, :ftu_instr_0_exceptions_c_rep1]
  port :ftu_instr_0_exceptions_c_rep2 => [:ifu_ibu, :ftu_instr_0_exceptions_c_rep2]
  port :ftu_instr_0_exceptions_c_rep3 => [:ifu_ibu, :ftu_instr_0_exceptions_c_rep3]
  port :ftu_instr_1_exceptions_c_rep0 => [:ifu_ibu, :ftu_instr_1_exceptions_c_rep0]
  port :ftu_instr_1_exceptions_c_rep1 => [:ifu_ibu, :ftu_instr_1_exceptions_c_rep1]
  port :ftu_instr_1_exceptions_c_rep2 => [:ifu_ibu, :ftu_instr_1_exceptions_c_rep2]
  port :ftu_instr_1_exceptions_c_rep3 => [:ifu_ibu, :ftu_instr_1_exceptions_c_rep3]
  port :ftu_instr_2_exceptions_c_rep0 => [:ifu_ibu, :ftu_instr_2_exceptions_c_rep0]
  port :ftu_instr_2_exceptions_c_rep1 => [:ifu_ibu, :ftu_instr_2_exceptions_c_rep1]
  port :ftu_instr_2_exceptions_c_rep2 => [:ifu_ibu, :ftu_instr_2_exceptions_c_rep2]
  port :ftu_instr_2_exceptions_c_rep3 => [:ifu_ibu, :ftu_instr_2_exceptions_c_rep3]
  port :ftu_instr_3_exceptions_c_rep0 => [:ifu_ibu, :ftu_instr_3_exceptions_c_rep0]
  port :ftu_instr_3_exceptions_c_rep1 => [:ifu_ibu, :ftu_instr_3_exceptions_c_rep1]
  port :ftu_instr_3_exceptions_c_rep2 => [:ifu_ibu, :ftu_instr_3_exceptions_c_rep2]
  port :ftu_instr_3_exceptions_c_rep3 => [:ifu_ibu, :ftu_instr_3_exceptions_c_rep3]
  port :lsu_ifu_ibu_pmen => [:ifu_ibu, :lsu_ifu_ibu_pmen]
  port :ftu_buffer_wr_en_f => [:ifu_ibu, :ftu_buffer_wr_en_f]
  port :lsu_cpx_valid => [:ifu_ibu, :l15_ifu_valid]
  port [:ifu_ibu, :ifu_buf0_valid_p] => :ifu_ibu_ifu_buf0_valid_p
  port [:ifu_ibu, :ifu_upper_buffer_valid_p] => :ifu_ibu_ifu_upper_buffer_valid_p
  port [:ifu_ibu, :ibu_empty] => :ifu_ibu_ibu_empty
  port [:ifu_ibu, :ibu_room_4ormore] => :ifu_ibu_ibu_room_4ormore
  port [:ifu_ibu, :ifu_buf0_inst0] => :ifu_ibu_ifu_buf0_inst0
  port [:ifu_ibu, :ifu_buf0_inst1] => :ifu_ibu_ifu_buf0_inst1
  port [:ifu_ibu, :ifu_buf0_inst2] => :ifu_ibu_ifu_buf0_inst2
  port [:ifu_ibu, :ifu_buf0_inst3] => :ifu_ibu_ifu_buf0_inst3
  port [:ifu_ibu, :ifu_buf0_inst4] => :ifu_ibu_ifu_buf0_inst4
  port [:ifu_ibu, :ifu_buf0_inst5] => :ifu_ibu_ifu_buf0_inst5
  port [:ifu_ibu, :ifu_buf0_inst6] => :ifu_ibu_ifu_buf0_inst6
  port [:ifu_ibu, :ifu_buf0_inst7] => :ifu_ibu_ifu_buf0_inst7
  port [:ifu_ibu, :ifu_buf0_excp0] => :ifu_ibu_ifu_buf0_excp0
  port [:ifu_ibu, :ifu_buf0_excp1] => :ifu_ibu_ifu_buf0_excp1
  port [:ifu_ibu, :ifu_buf0_excp2] => :ifu_ibu_ifu_buf0_excp2
  port [:ifu_ibu, :ifu_buf0_excp3] => :ifu_ibu_ifu_buf0_excp3
  port [:ifu_ibu, :ifu_buf0_excp4] => :ifu_ibu_ifu_buf0_excp4
  port [:ifu_ibu, :ifu_buf0_excp5] => :ifu_ibu_ifu_buf0_excp5
  port [:ifu_ibu, :ifu_buf0_excp6] => :ifu_ibu_ifu_buf0_excp6
  port [:ifu_ibu, :ifu_buf0_excp7] => :ifu_ibu_ifu_buf0_excp7
  port [:ifu_ibu, :scan_out] => :ifu_ibu_scanout

  instance :ifu_ftu, IfuFtu
  port :lb_scan_en_bl => [:ifu_ftu, :tcu_scan_en]
  port :l2clk => [:ifu_ftu, :l2clk]
  port :ifu_ftu_scanin => [:ifu_ftu, :scan_in]
  port :spc_aclk_wmr_bl => [:ifu_ftu, :spc_aclk_wmr]
  port :lsu_wmr_scanout => [:ifu_ftu, :wmr_scan_in]
  port [:ifu_ftu, :wmr_scan_out] => :ifu_ftu_wmr_scanout
  port :pce_ov_bl => [:ifu_ftu, :tcu_pce_ov]
  port :spc_aclk_bl => [:ifu_ftu, :spc_aclk]
  port :spc_bclk_bl => [:ifu_ftu, :spc_bclk]
  port :tcu_muxtest_buf => [:ifu_ftu, :tcu_muxtest]
  port :tcu_dectest_buf => [:ifu_ftu, :tcu_dectest]
  port :clk_array_wr_inhibit => [:ifu_ftu, :tcu_array_wr_inhibit]
  port :lb_se_sc_in => [:ifu_ftu, :tcu_se_scancollar_in]
  port :lb_se_sc_out => [:ifu_ftu, :tcu_se_scancollar_out]
  port :lb_lbist_running => [:ifu_ftu, :lbist_run]
  port :mb0_run => [:ifu_ftu, :mbi_run]
  port :mb0_ict_write_en => [:ifu_ftu, :mbi_ict_write_en]
  port :mb0_ict_read_en => [:ifu_ftu, :mbi_ict_read_en]
  port :mb0_icd_write_en => [:ifu_ftu, :mbi_icd_write_en]
  port :mb0_icd_read_en => [:ifu_ftu, :mbi_icd_read_en]
  port :mb0_itb_write_en => [:ifu_ftu, :mbi_itb_write_en]
  port :mb0_itb_read_en => [:ifu_ftu, :mbi_itb_read_en]
  port :mb0_icv_write_en => [:ifu_ftu, :mbi_icv_write_en]
  port :mb0_icv_read_en => [:ifu_ftu, :mbi_icv_read_en]
  port :mbi_cambist_run => [:ifu_ftu, :mbi_cambist_run]
  port :mbi_cambist_shift => [:ifu_ftu, :mbi_cambist_shift]
  port :mbi_dis_clr_ubit => [:ifu_ftu, :mbi_dis_clr_ubit]
  port :mbi_init_to_zero => [:ifu_ftu, :mbi_init_to_zero]
  port :mbi_itb_cam_en_pre => [:ifu_ftu, :mbi_itb_cam_en_pre]
  port :mbi_repl_write => [:ifu_ftu, :mbi_repl_write]
  port :mbi_itb_demap_en => [:ifu_ftu, :mbi_itb_demap_en]
  port :mbi_demap_type => [:ifu_ftu, :mbi_demap_type]
  port [:ifu_ftu, :ftu_mbi_tlb_data_cmp] => :ftu_mbi_tlb_data_cmp
  port [:ifu_ftu, :ftu_mbi_tlb_cam_hit] => :ftu_mbi_tlb_cam_hit
  port [:ifu_ftu, :ftu_mbi_tlb_cam_mhit] => :ftu_mbi_tlb_cam_mhit
  port [:ifu_ftu, :ftu_mbi_tlb_ctxt0_hit] => :ftu_mbi_tlb_ctxt0_hit
  port [:ifu_ftu, :ftu_mbi_tlb_valid] => :ftu_mbi_tlb_valid
  port [:ifu_ftu, :ftu_mbi_tlb_used] => :ftu_mbi_tlb_used
  port :ifu_ftu_lsu_asi_error_inject => [:ifu_ftu, :lsu_asi_error_inject]
  port :lsu_ifu_direct_map => [:ifu_ftu, :lsu_ifu_direct_map]
  port :ifu_ftu_mbi_addr => [:ifu_ftu, :mbi_addr]
  port :mb0_write_data => [:ifu_ftu, :mbi_wdata]
  port :mb0_cmpsel => [:ifu_ftu, :mbi_cmpsel]
  port [:ifu_ftu, :ftu_mbi_ict_fail] => :ftu_mbi_ict_fail
  port [:ifu_ftu, :ftu_mbi_icd_fail] => :ftu_mbi_icd_fail
  port [:ifu_ftu, :ftu_mbi_itb_fail] => :ftu_mbi_itb_fail
  port [:ifu_ftu, :ftu_mbi_icv_fail] => :ftu_mbi_icv_fail
  port :tlu_core_running_status => [:ifu_ftu, :spc_core_running_status]
  port :lsu_rngl_cdbus => [:ifu_ftu, :in_rngl_cdbus]
  port :exu_address0_e_rep01 => [:ifu_ftu, :exu_address0_e]
  port :exu_address1_e_rep01 => [:ifu_ftu, :exu_address1_e]
  port :tlu_retry => [:ifu_ftu, :tlu_retry]
  port :tlu_ceter_pscce => [:ifu_ftu, :tlu_ceter_pscce]
  port :tlu_trap_pc_0 => [:ifu_ftu, :tlu_trap_pc_0]
  port :tlu_trap_pc_1 => [:ifu_ftu, :tlu_trap_pc_1]
  port :tlu_npc_w => [:ifu_ftu, :tlu_npc_w]
  port :tlu_ifu_hpstate_hpriv => [:ifu_ftu, :tlu_ifu_hpstate_hpriv]
  port :tlu_ifu_pstate_priv => [:ifu_ftu, :tlu_ifu_pstate_priv]
  port :tlu_pstate_am => [:ifu_ftu, :tlu_pstate_am]
  port :tlu_ifu_invalidate => [:ifu_ftu, :tlu_ifu_invalidate]
  port :ifu_ftu_cmu_fill_paddr => [:ifu_ftu, :cmu_fill_paddr]
  port :cmu_inval_ack => [:ifu_ftu, :cmu_inval_ack]
  port :cmu_l2_err => [:ifu_ftu, :cmu_l2_err]
  port :cmu_l2miss => [:ifu_ftu, :cmu_l2miss]
  port :tlu_cerer_ittp => [:ifu_ftu, :tlu_cerer_ittp]
  port :tlu_cerer_itdp => [:ifu_ftu, :tlu_cerer_itdp]
  port :tlu_cerer_ittm => [:ifu_ftu, :tlu_cerer_ittm]
  port :tlu_cerer_icl2c => [:ifu_ftu, :tlu_cerer_icl2c]
  port :tlu_cerer_icl2u => [:ifu_ftu, :tlu_cerer_icl2u]
  port :tlu_cerer_icl2nd => [:ifu_ftu, :tlu_cerer_icl2nd]
  port :tlu_cerer_icvp => [:ifu_ftu, :tlu_cerer_icvp]
  port :tlu_cerer_ictp => [:ifu_ftu, :tlu_cerer_ictp]
  port :tlu_cerer_ictm => [:ifu_ftu, :tlu_cerer_ictm]
  port :cmu_icache_invalidate => [:ifu_ftu, :cmu_icache_invalidate]
  port :cmu_evic_invalidate => [:ifu_ftu, :cmu_evic_invalidate]
  port :cmu_icache_invalidate_way => [:ifu_ftu, :cmu_icache_invalidate_way]
  port :cmu_icache_inv_way1 => [:ifu_ftu, :cmu_icache_inv_way1]
  port :cmu_icache_invalidate_index => [:ifu_ftu, :cmu_icache_invalidate_index]
  port :dec_load_flush_w => [:ifu_ftu, :dec_load_flush_w]
  port :dec_tid0_d => [:ifu_ftu, :dec_tid0_d]
  port :dec_tid1_d => [:ifu_ftu, :dec_tid1_d]
  port :dec_br_taken_e => [:ifu_ftu, :dec_br_taken_e]
  port :dec_valid_e => [:ifu_ftu, :dec_valid_e]
  port :tlu_trap_pc_0_valid => [:ifu_ftu, :tlu_trap_pc_0_valid]
  port :tlu_trap_pc_1_valid => [:ifu_ftu, :tlu_trap_pc_1_valid]
  port :tlu_trap_0_tid => [:ifu_ftu, :tlu_trap_0_tid]
  port :tlu_trap_1_tid => [:ifu_ftu, :tlu_trap_1_tid]
  port :tlu_flush_ifu => [:ifu_ftu, :tlu_flush_ifu]
  port :tlu_itlb_reload => [:ifu_ftu, :tlu_itlb_reload]
  port :tlu_itlb_bypass => [:ifu_ftu, :tlu_itlb_bypass]
  port :tlu_tl_gt_0 => [:ifu_ftu, :tlu_tl_gt_0]
  port :ibu_empty => [:ifu_ftu, :ibu_empty]
  port :ibu_room_4ormore => [:ifu_ftu, :ibu_room_4ormore]
  port :cmu_null_st => [:ifu_ftu, :cmu_null_st]
  port :cmu_dupmiss_st => [:ifu_ftu, :cmu_dupmiss_st]
  port :cmu_rst_dupmiss => [:ifu_ftu, :cmu_rst_dupmiss]
  port :cmu_any_un_cacheable => [:ifu_ftu, :cmu_any_un_cacheable]
  port :cmu_any_data_ready => [:ifu_ftu, :cmu_any_data_ready]
  port :cmu_thr0_data_ready => [:ifu_ftu, :cmu_thr0_data_ready]
  port :cmu_thr1_data_ready => [:ifu_ftu, :cmu_thr1_data_ready]
  port :cmu_thr2_data_ready => [:ifu_ftu, :cmu_thr2_data_ready]
  port :cmu_thr3_data_ready => [:ifu_ftu, :cmu_thr3_data_ready]
  port :cmu_thr4_data_ready => [:ifu_ftu, :cmu_thr4_data_ready]
  port :cmu_thr5_data_ready => [:ifu_ftu, :cmu_thr5_data_ready]
  port :cmu_thr6_data_ready => [:ifu_ftu, :cmu_thr6_data_ready]
  port :cmu_thr7_data_ready => [:ifu_ftu, :cmu_thr7_data_ready]
  port :cmu_fill_inst0 => [:ifu_ftu, :cmu_fill_inst0]
  port :cmu_fill_inst1 => [:ifu_ftu, :cmu_fill_inst1]
  port :cmu_fill_inst2 => [:ifu_ftu, :cmu_fill_inst2]
  port :cmu_fill_inst3 => [:ifu_ftu, :cmu_fill_inst3]
  port :lsu_ic_enable => [:ifu_ftu, :lsu_ic_enable]
  port :lsu_ifu_no_miss => [:ifu_ftu, :lsu_ifu_no_miss]
  port :lsu_ifu_ctxt_data => [:ifu_ftu, :lsu_ifu_ctxt_data]
  port :lsu_ifu_tid_w => [:ifu_ftu, :lsu_ifu_tid_w]
  port :lsu_ifu_wr_p0ctxt => [:ifu_ftu, :lsu_ifu_wr_p0ctxt]
  port :lsu_ifu_wr_p1ctxt => [:ifu_ftu, :lsu_ifu_wr_p1ctxt]
  port :lsu_ifu_wr_pid => [:ifu_ftu, :lsu_ifu_wr_pid]
  port :lsu_immu_enable => [:ifu_ftu, :lsu_immu_enable]
  port :lsu_ifu_ftu_pmen => [:ifu_ftu, :lsu_ifu_ftu_pmen]
  port :lsu_ic_pmen => [:ifu_ftu, :lsu_ic_pmen]
  port :cmu_fill_wrway => [:ifu_ftu, :cmu_fill_wrway]
  port :ifu_ftu_cmu_instr_v => [:ifu_ftu, :cmu_instr_v]
  port :cmu_ic_data => [:ifu_ftu, :cmu_ic_data]
  port :mmu_index => [:ifu_ftu, :mmu_index]
  port [:ifu_ftu, :ftu_buffer_wr_en_f] => :ifu_ftu_ftu_buffer_wr_en_f
  port [:ifu_ftu, :ifu_rngl_cdbus] => :ifu_ftu_ifu_rngl_cdbus
  port [:ifu_ftu, :ftu_rep_way] => :ifu_ftu_ftu_rep_way
  port [:ifu_ftu, :ftu_paddr] => :ifu_ftu_ftu_paddr
  port [:ifu_ftu, :ftu_instr_0_c] => :ifu_ftu_ftu_instr_0_c
  port [:ifu_ftu, :ftu_instr_1_c] => :ifu_ftu_ftu_instr_1_c
  port [:ifu_ftu, :ftu_instr_2_c] => :ifu_ftu_ftu_instr_2_c
  port [:ifu_ftu, :ftu_instr_3_c] => :ifu_ftu_ftu_instr_3_c
  port [:ifu_ftu, :ftu_exception_valid_c] => :ftu_exception_valid_c
  port [:ifu_ftu, :ftu_instr_exceptions_c] => :ifu_ftu_ftu_instr_exceptions_c
  port [:ifu_ftu, :ftu_instr_valid_c] => :ifu_ftu_ftu_instr_valid_c
  port [:ifu_ftu, :ftu_fetch_thr_c] => :ifu_ftu_ftu_fetch_thr_c
  port [:ifu_ftu, :ftu_curr_fetch_thr_f] => :ifu_ftu_ftu_curr_fetch_thr_f
  port [:ifu_ftu, :ftu_ifu_quiesce] => :ifu_ftu_ftu_ifu_quiesce
  port [:ifu_ftu, :ifu_ibuffer_write_c] => :ifu_ftu_ifu_ibuffer_write_c
  port [:ifu_ftu, :ftu_ic_no_err_c] => :ftu_ic_no_err_c
  port [:ifu_ftu, :ftu_bus_0_is_first] => :ftu_bus_0_is_first
  port [:ifu_ftu, :ftu_bus_1_is_first] => :ftu_bus_1_is_first
  port [:ifu_ftu, :ftu_bus_2_is_first] => :ftu_bus_2_is_first
  port [:ifu_ftu, :ftu_bus_3_is_first] => :ftu_bus_3_is_first
  port [:ifu_ftu, :ftu_instr_sf_valid_c] => :ftu_instr_sf_valid_c
  port [:ifu_ftu, :ftu_excp_way_d] => :ifu_ftu_ftu_excp_way_d
  port [:ifu_ftu, :ftu_excp_tid_d] => :ifu_ftu_ftu_excp_tid_d
  port [:ifu_ftu, :ftu_excp_way_valid_d] => :ftu_excp_way_valid_d
  port [:ifu_ftu, :ftu_thrx_un_cacheable] => :ftu_thrx_un_cacheable
  port [:ifu_ftu, :ftu_agc_thr0_cmiss_c] => :ftu_agc_thr0_cmiss_c
  port [:ifu_ftu, :ftu_agc_thr1_cmiss_c] => :ftu_agc_thr1_cmiss_c
  port [:ifu_ftu, :ftu_agc_thr2_cmiss_c] => :ftu_agc_thr2_cmiss_c
  port [:ifu_ftu, :ftu_agc_thr3_cmiss_c] => :ftu_agc_thr3_cmiss_c
  port [:ifu_ftu, :ftu_agc_thr4_cmiss_c] => :ftu_agc_thr4_cmiss_c
  port [:ifu_ftu, :ftu_agc_thr5_cmiss_c] => :ftu_agc_thr5_cmiss_c
  port [:ifu_ftu, :ftu_agc_thr6_cmiss_c] => :ftu_agc_thr6_cmiss_c
  port [:ifu_ftu, :ftu_agc_thr7_cmiss_c] => :ftu_agc_thr7_cmiss_c
  port [:ifu_ftu, :ftu_thr0_inv_req_c] => :ftu_thr0_inv_req_c
  port [:ifu_ftu, :ftu_thr1_inv_req_c] => :ftu_thr1_inv_req_c
  port [:ifu_ftu, :ftu_thr2_inv_req_c] => :ftu_thr2_inv_req_c
  port [:ifu_ftu, :ftu_thr3_inv_req_c] => :ftu_thr3_inv_req_c
  port [:ifu_ftu, :ftu_thr4_inv_req_c] => :ftu_thr4_inv_req_c
  port [:ifu_ftu, :ftu_thr5_inv_req_c] => :ftu_thr5_inv_req_c
  port [:ifu_ftu, :ftu_thr6_inv_req_c] => :ftu_thr6_inv_req_c
  port [:ifu_ftu, :ftu_thr7_inv_req_c] => :ftu_thr7_inv_req_c
  port [:ifu_ftu, :ftu_ibu_redirect_bf] => :ifu_ftu_ftu_ibu_redirect_bf
  port [:ifu_ftu, :ftu_thr0_redirect_bf] => :ftu_thr0_redirect_bf
  port [:ifu_ftu, :ftu_thr1_redirect_bf] => :ftu_thr1_redirect_bf
  port [:ifu_ftu, :ftu_thr2_redirect_bf] => :ftu_thr2_redirect_bf
  port [:ifu_ftu, :ftu_thr3_redirect_bf] => :ftu_thr3_redirect_bf
  port [:ifu_ftu, :ftu_thr4_redirect_bf] => :ftu_thr4_redirect_bf
  port [:ifu_ftu, :ftu_thr5_redirect_bf] => :ftu_thr5_redirect_bf
  port [:ifu_ftu, :ftu_thr6_redirect_bf] => :ftu_thr6_redirect_bf
  port [:ifu_ftu, :ftu_thr7_redirect_bf] => :ftu_thr7_redirect_bf
  port [:ifu_ftu, :ic_dmo_rd_data] => :ifu_ftu_ic_dmo_rd_data
  port [:ifu_ftu, :scan_out] => :ifu_ftu_scanout
  port :efu_spc_fuse_data_buf => [:ifu_ftu, :efu_spc_fuse_data]
  port :efu_spc_fuse_ixfer_en_buf => [:ifu_ftu, :efu_spc_fuse_ixfer_en]
  port :slow_cmp_sync_en => [:ifu_ftu, :slow_cmp_sync_en]
  port :cmp_slow_sync_en => [:ifu_ftu, :cmp_slow_sync_en]
  port :efu_spc_fuse_iclr_buf => [:ifu_ftu, :efu_spc_fuse_iclr]
  port [:ifu_ftu, :spc_efu_fuse_idata] => :spc_efu_fuse_idata_buf
  port [:ifu_ftu, :spc_efu_fuse_ixfer_en] => :spc_efu_fuse_ixfer_en_buf
  port :vnw_ary0 => [:ifu_ftu, :vnw_ary]

  instance :ifu_cmu, IfuCmu
  port :lb_scan_en_bl => [:ifu_cmu, :tcu_scan_en]
  port :l2clk => [:ifu_cmu, :l2clk]
  port :spc_aclk_bl => [:ifu_cmu, :spc_aclk]
  port :spc_bclk_bl => [:ifu_cmu, :spc_bclk]
  port :pce_ov_bl => [:ifu_cmu, :tcu_pce_ov]
  port :ifu_cmu_scanin => [:ifu_cmu, :scan_in]
  port :const_cpuid => [:ifu_cmu, :const_cpuid]
  port :lsu_ifu_cmu_pmen => [:ifu_cmu, :lsu_ifu_cmu_pmen]
  port :ftu_paddr => [:ifu_cmu, :ftu_paddr]
  port :ftu_rep_way => [:ifu_cmu, :ftu_rep_way]
  port :ftu_thrx_un_cacheable => [:ifu_cmu, :ftu_thrx_un_cacheable]
  port :ftu_curr_fetch_thr_f => [:ifu_cmu, :ftu_curr_fetch_thr_f]
  port :ftu_agc_thr0_cmiss_c => [:ifu_cmu, :ftu_agc_thr0_cmiss_c]
  port :ftu_agc_thr1_cmiss_c => [:ifu_cmu, :ftu_agc_thr1_cmiss_c]
  port :ftu_agc_thr2_cmiss_c => [:ifu_cmu, :ftu_agc_thr2_cmiss_c]
  port :ftu_agc_thr3_cmiss_c => [:ifu_cmu, :ftu_agc_thr3_cmiss_c]
  port :ftu_agc_thr4_cmiss_c => [:ifu_cmu, :ftu_agc_thr4_cmiss_c]
  port :ftu_agc_thr5_cmiss_c => [:ifu_cmu, :ftu_agc_thr5_cmiss_c]
  port :ftu_agc_thr6_cmiss_c => [:ifu_cmu, :ftu_agc_thr6_cmiss_c]
  port :ftu_agc_thr7_cmiss_c => [:ifu_cmu, :ftu_agc_thr7_cmiss_c]
  port :ftu_thr0_inv_req_c => [:ifu_cmu, :ftu_thr0_inv_req_c]
  port :ftu_thr1_inv_req_c => [:ifu_cmu, :ftu_thr1_inv_req_c]
  port :ftu_thr2_inv_req_c => [:ifu_cmu, :ftu_thr2_inv_req_c]
  port :ftu_thr3_inv_req_c => [:ifu_cmu, :ftu_thr3_inv_req_c]
  port :ftu_thr4_inv_req_c => [:ifu_cmu, :ftu_thr4_inv_req_c]
  port :ftu_thr5_inv_req_c => [:ifu_cmu, :ftu_thr5_inv_req_c]
  port :ftu_thr6_inv_req_c => [:ifu_cmu, :ftu_thr6_inv_req_c]
  port :ftu_thr7_inv_req_c => [:ifu_cmu, :ftu_thr7_inv_req_c]
  port :ftu_thr0_redirect_bf => [:ifu_cmu, :ftu_thr0_redirect_bf]
  port :ftu_thr1_redirect_bf => [:ifu_cmu, :ftu_thr1_redirect_bf]
  port :ftu_thr2_redirect_bf => [:ifu_cmu, :ftu_thr2_redirect_bf]
  port :ftu_thr3_redirect_bf => [:ifu_cmu, :ftu_thr3_redirect_bf]
  port :ftu_thr4_redirect_bf => [:ifu_cmu, :ftu_thr4_redirect_bf]
  port :ftu_thr5_redirect_bf => [:ifu_cmu, :ftu_thr5_redirect_bf]
  port :ftu_thr6_redirect_bf => [:ifu_cmu, :ftu_thr6_redirect_bf]
  port :ftu_thr7_redirect_bf => [:ifu_cmu, :ftu_thr7_redirect_bf]
  port :lsu_ifu_ld_index => [:ifu_cmu, :lsu_ifu_ld_index]
  port :lsu_cpx_cpkt => [:ifu_cmu, :l15_spc_cpkt]
  port :lsu_cpx_data => [:ifu_cmu, :l15_spc_data1]
  port :lsu_cpx_valid => [:ifu_cmu, :l15_ifu_valid]
  port :l15_ifu_grant => [:ifu_cmu, :l15_ifu_grant]
  port :gkt_ifu_legal => [:ifu_cmu, :gkt_ifu_legal]
  port :gkt_ifu_flip_parity => [:ifu_cmu, :gkt_ifu_flip_parity]
  port [:ifu_cmu, :cmu_l2miss] => :cmu_l2miss
  port [:ifu_cmu, :cmu_any_data_ready] => :cmu_any_data_ready
  port [:ifu_cmu, :cmu_thr0_data_ready] => :cmu_thr0_data_ready
  port [:ifu_cmu, :cmu_thr1_data_ready] => :cmu_thr1_data_ready
  port [:ifu_cmu, :cmu_thr2_data_ready] => :cmu_thr2_data_ready
  port [:ifu_cmu, :cmu_thr3_data_ready] => :cmu_thr3_data_ready
  port [:ifu_cmu, :cmu_thr4_data_ready] => :cmu_thr4_data_ready
  port [:ifu_cmu, :cmu_thr5_data_ready] => :cmu_thr5_data_ready
  port [:ifu_cmu, :cmu_thr6_data_ready] => :cmu_thr6_data_ready
  port [:ifu_cmu, :cmu_thr7_data_ready] => :cmu_thr7_data_ready
  port [:ifu_cmu, :cmu_any_un_cacheable] => :cmu_any_un_cacheable
  port [:ifu_cmu, :cmu_null_st] => :ifu_cmu_cmu_null_st
  port [:ifu_cmu, :cmu_dupmiss_st] => :ifu_cmu_cmu_dupmiss_st
  port [:ifu_cmu, :cmu_rst_dupmiss] => :ifu_cmu_cmu_rst_dupmiss
  port [:ifu_cmu, :cmu_inst0_v] => :cmu_inst0_v
  port [:ifu_cmu, :cmu_inst1_v] => :cmu_inst1_v
  port [:ifu_cmu, :cmu_inst2_v] => :cmu_inst2_v
  port [:ifu_cmu, :cmu_inst3_v] => :cmu_inst3_v
  port [:ifu_cmu, :cmu_fill_wrway] => :ifu_cmu_cmu_fill_wrway
  port [:ifu_cmu, :cmu_fill_paddr] => :ifu_cmu_cmu_fill_paddr
  port [:ifu_cmu, :cmu_fill_inst0] => :ifu_cmu_cmu_fill_inst0
  port [:ifu_cmu, :cmu_fill_inst1] => :ifu_cmu_cmu_fill_inst1
  port [:ifu_cmu, :cmu_fill_inst2] => :ifu_cmu_cmu_fill_inst2
  port [:ifu_cmu, :cmu_fill_inst3] => :ifu_cmu_cmu_fill_inst3
  port [:ifu_cmu, :cmu_ic_data] => :ifu_cmu_cmu_ic_data
  port [:ifu_cmu, :cmu_icache_invalidate] => :cmu_icache_invalidate
  port [:ifu_cmu, :cmu_icache_invalidate_way] => :ifu_cmu_cmu_icache_invalidate_way
  port [:ifu_cmu, :cmu_icache_invalidate_index] => :ifu_cmu_cmu_icache_invalidate_index
  port [:ifu_cmu, :cmu_icache_inv_way1] => :ifu_cmu_cmu_icache_inv_way1
  port [:ifu_cmu, :cmu_evic_invalidate] => :cmu_evic_invalidate
  port [:ifu_cmu, :cmu_inval_ack] => :ifu_cmu_cmu_inval_ack
  port [:ifu_cmu, :cmu_l2_err] => :ifu_cmu_cmu_l2_err
  port [:ifu_cmu, :ifu_l15_valid] => :ifu_l15_valid
  port [:ifu_cmu, :ifu_l15_cpkt] => :ifu_cmu_ifu_l15_cpkt
  port [:ifu_cmu, :ifu_l15_addr] => :ifu_cmu_ifu_l15_addr
  port [:ifu_cmu, :ifu_lsu_if_vld] => :ifu_lsu_if_vld
  port [:ifu_cmu, :ifu_lsu_if_tid] => :ifu_cmu_ifu_lsu_if_tid
  port [:ifu_cmu, :ifu_lsu_if_addr] => :ifu_cmu_ifu_lsu_if_addr
  port [:ifu_cmu, :scan_out] => :ifu_cmu_scanout

  instance :dec, Dec
  port :l2clk => [:dec, :l2clk]
  port :dec_scanin => [:dec, :scan_in]
  port :pce_ov_bl => [:dec, :tcu_pce_ov]
  port :spc_aclk_bl => [:dec, :spc_aclk]
  port :spc_bclk_bl => [:dec, :spc_bclk]
  port :lb_scan_en_bl => [:dec, :tcu_scan_en]
  port :power_throttle_buf => [:dec, :power_throttle]
  port :lb_lbist_running => [:dec, :lb_lbist_running]
  port :lsu_dec_pmen => [:dec, :lsu_dec_pmen]
  port :lsu_exu_pmen => [:dec, :lsu_exu_pmen]
  port :tlu_core_running_status => [:dec, :spc_core_running_status]
  port :exu_test_tid0 => [:dec, :exu_test_tid0]
  port :exu_test_addr0 => [:dec, :exu_test_addr0]
  port :exu_test_valid0 => [:dec, :exu_test_valid0]
  port :exu_test_tid1 => [:dec, :exu_test_tid1]
  port :exu_test_addr1 => [:dec, :exu_test_addr1]
  port :exu_test_valid1 => [:dec, :exu_test_valid1]
  port :tlu_cerer_icdp => [:dec, :tlu_cerer_icdp]
  port :tlu_dec_pstate_pef => [:dec, :tlu_dec_pstate_pef]
  port :fgu_fprs_fef => [:dec, :fgu_fprs_fef]
  port :tlu_dec_hpstate_hpriv => [:dec, :tlu_dec_hpstate_hpriv]
  port :tlu_dec_pstate_priv => [:dec, :tlu_dec_pstate_priv]
  port :tlu_pstate_am => [:dec, :tlu_pstate_am]
  port :tlu_window_block => [:dec, :tlu_window_block]
  port :exu0_window_block => [:dec, :exu0_window_block]
  port :exu1_window_block => [:dec, :exu1_window_block]
  port :lsu_cpq_stall => [:dec, :lsu_cpq_stall]
  port :ifu_buf0_inst0 => [:dec, :ifu_buf0_inst0]
  port :ifu_buf0_inst1 => [:dec, :ifu_buf0_inst1]
  port :ifu_buf0_inst2 => [:dec, :ifu_buf0_inst2]
  port :ifu_buf0_inst3 => [:dec, :ifu_buf0_inst3]
  port :ifu_buf0_inst4 => [:dec, :ifu_buf0_inst4]
  port :ifu_buf0_inst5 => [:dec, :ifu_buf0_inst5]
  port :ifu_buf0_inst6 => [:dec, :ifu_buf0_inst6]
  port :ifu_buf0_inst7 => [:dec, :ifu_buf0_inst7]
  port :ifu_buf0_excp0 => [:dec, :ifu_buf0_excp0]
  port :ifu_buf0_excp1 => [:dec, :ifu_buf0_excp1]
  port :ifu_buf0_excp2 => [:dec, :ifu_buf0_excp2]
  port :ifu_buf0_excp3 => [:dec, :ifu_buf0_excp3]
  port :ifu_buf0_excp4 => [:dec, :ifu_buf0_excp4]
  port :ifu_buf0_excp5 => [:dec, :ifu_buf0_excp5]
  port :ifu_buf0_excp6 => [:dec, :ifu_buf0_excp6]
  port :ifu_buf0_excp7 => [:dec, :ifu_buf0_excp7]
  port :tlu_flush_ifu => [:dec, :tlu_flush_ifu]
  port :pku_load_flush_w => [:dec, :pku_load_flush_w]
  port :pku_inst_cnt_brtaken00 => [:dec, :pku_inst_cnt_brtaken00]
  port :pku_inst_cnt_brtaken01 => [:dec, :pku_inst_cnt_brtaken01]
  port :pku_inst_cnt_brtaken02 => [:dec, :pku_inst_cnt_brtaken02]
  port :pku_inst_cnt_brtaken03 => [:dec, :pku_inst_cnt_brtaken03]
  port :pku_inst_cnt_brtaken04 => [:dec, :pku_inst_cnt_brtaken04]
  port :pku_inst_cnt_brtaken05 => [:dec, :pku_inst_cnt_brtaken05]
  port :pku_inst_cnt_brtaken06 => [:dec, :pku_inst_cnt_brtaken06]
  port :pku_inst_cnt_brtaken07 => [:dec, :pku_inst_cnt_brtaken07]
  port :pku_inst_cnt_brtaken10 => [:dec, :pku_inst_cnt_brtaken10]
  port :pku_inst_cnt_brtaken11 => [:dec, :pku_inst_cnt_brtaken11]
  port :pku_inst_cnt_brtaken12 => [:dec, :pku_inst_cnt_brtaken12]
  port :pku_inst_cnt_brtaken13 => [:dec, :pku_inst_cnt_brtaken13]
  port :pku_inst_cnt_brtaken14 => [:dec, :pku_inst_cnt_brtaken14]
  port :pku_inst_cnt_brtaken15 => [:dec, :pku_inst_cnt_brtaken15]
  port :pku_inst_cnt_brtaken16 => [:dec, :pku_inst_cnt_brtaken16]
  port :pku_inst_cnt_brtaken17 => [:dec, :pku_inst_cnt_brtaken17]
  port :pku_base_pick_p => [:dec, :pku_base_pick_p]
  port :pku_raw_pick0_p => [:dec, :pku_raw_pick0_p]
  port :pku_raw_pick1_p => [:dec, :pku_raw_pick1_p]
  port :pku_annul_ds_dcti_brtaken0_e => [:dec, :pku_annul_ds_dcti_brtaken0_e]
  port :pku_annul_ds_dcti_brtaken1_e => [:dec, :pku_annul_ds_dcti_brtaken1_e]
  port :pku_valid_e => [:dec, :pku_valid_e]
  port :pku_ds_e => [:dec, :pku_ds_e]
  port :pku_lsu_p => [:dec, :pku_lsu_p]
  port :pku_fgu_p => [:dec, :pku_fgu_p]
  port :pku_pdist_p => [:dec, :pku_pdist_p]
  port :pku_twocycle_p => [:dec, :pku_twocycle_p]
  port :pku_idest_p => [:dec, :pku_idest_p]
  port :pku_fdest_p => [:dec, :pku_fdest_p]
  port :pku_fsrc_rd_p => [:dec, :pku_fsrc_rd_p]
  port :pku_isrc_rs1_p => [:dec, :pku_isrc_rs1_p]
  port :pku_isrc_rs2_p => [:dec, :pku_isrc_rs2_p]
  port :pku_isrc_rd_p => [:dec, :pku_isrc_rd_p]
  port :pku_flush_f1 => [:dec, :pku_flush_f1]
  port :pku_flush_f2 => [:dec, :pku_flush_f2]
  port :pku_flush_lm => [:dec, :pku_flush_lm]
  port :pku_flush_lb => [:dec, :pku_flush_lb]
  port :pku_flush_m => [:dec, :pku_flush_m]
  port :pku_flush_b => [:dec, :pku_flush_b]
  port :spu_mult_request => [:dec, :spu_mult_request]
  port :lsu_block_store_stall => [:dec, :lsu_block_store_stall]
  port :lsu_block_store_rd => [:dec, :lsu_block_store_rd]
  port :lsu_block_store_tid => [:dec, :lsu_block_store_tid]
  port :mmu_dtlb_reload_stall => [:dec, :tlu_dtlb_reload_stall]
  port :lsu_frf_read_pending => [:dec, :fgu_ecc_asi_stall]
  port :exu0_oddwin_b => [:dec, :exu0_oddwin_b]
  port :exu1_oddwin_b => [:dec, :exu1_oddwin_b]
  port :fgu_idiv_stall => [:dec, :fgu_idiv_stall]
  port :fgu_fdiv_stall => [:dec, :fgu_fdiv_stall]
  port :dec_br_taken_e1 => [:dec, :dec_br_taken_e1]
  port [:dec, :del_pick_d] => :dec_del_pick_d
  port [:dec, :dec_inst0_rd_d] => :dec_dec_inst0_rd_d
  port [:dec, :dec_inst1_rd_d] => :dec_dec_inst1_rd_d
  port [:dec, :dec_rs1_addr0_e] => :dec_rs1_addr0_e
  port [:dec, :dec_rs1_addr1_e] => :dec_rs1_addr1_e
  port [:dec, :dec_inst0_d] => :dec_dec_inst0_d
  port [:dec, :dec_inst1_d] => :dec_dec_inst1_d
  port [:dec, :dec_decode0_d] => :dec_decode0_d
  port [:dec, :dec_decode1_d] => :dec_decode1_d
  port [:dec, :dec_valid0_d] => :dec_valid0_d
  port [:dec, :dec_valid1_d] => :dec_valid1_d
  port [:dec, :dec_true_valid_e] => :dec_dec_true_valid_e
  port [:dec, :dec_tid0_d] => :dec_dec_tid0_d
  port [:dec, :dec_tid1_d] => :dec_dec_tid1_d
  port [:dec, :dec_tid0_p] => :dec_dec_tid0_p
  port [:dec, :dec_tid1_p] => :dec_dec_tid1_p
  port [:dec, :dec_raw_pick_p] => :dec_dec_raw_pick_p
  port [:dec, :dec_inst0_rs1_p] => :dec_dec_inst0_rs1_p
  port [:dec, :dec_inst0_rs2_p] => :dec_dec_inst0_rs2_p
  port [:dec, :dec_inst0_rs3_p] => :dec_dec_inst0_rs3_p
  port [:dec, :dec_inst0_rs1_vld_p] => :dec_inst0_rs1_vld_p
  port [:dec, :dec_inst0_rs2_vld_p] => :dec_inst0_rs2_vld_p
  port [:dec, :dec_inst0_rs3_vld_p] => :dec_inst0_rs3_vld_p
  port [:dec, :dec_inst1_rs1_p] => :dec_dec_inst1_rs1_p
  port [:dec, :dec_inst1_rs2_p] => :dec_dec_inst1_rs2_p
  port [:dec, :dec_inst1_rs3_p] => :dec_dec_inst1_rs3_p
  port [:dec, :dec_inst1_rs1_vld_p] => :dec_inst1_rs1_vld_p
  port [:dec, :dec_inst1_rs2_vld_p] => :dec_inst1_rs2_vld_p
  port [:dec, :dec_inst1_rs3_vld_p] => :dec_inst1_rs3_vld_p
  port [:dec, :dec_frf_r1_addr_d] => :dec_dec_frf_r1_addr_d
  port [:dec, :dec_frf_r2_addr_d] => :dec_dec_frf_r2_addr_d
  port [:dec, :dec_frf_r1_vld_d] => :dec_frf_r1_vld_d
  port [:dec, :dec_frf_r2_vld_d] => :dec_frf_r2_vld_d
  port [:dec, :dec_frf_r1_32b_d] => :dec_frf_r1_32b_d
  port [:dec, :dec_frf_r2_32b_d] => :dec_frf_r2_32b_d
  port [:dec, :dec_frf_r1_odd32b_d] => :dec_frf_r1_odd32b_d
  port [:dec, :dec_frf_r2_odd32b_d] => :dec_frf_r2_odd32b_d
  port [:dec, :dec_frf_w_addr_d] => :dec_dec_frf_w_addr_d
  port [:dec, :dec_frf_w_vld_d] => :dec_frf_w_vld_d
  port [:dec, :dec_frf_w_32b_d] => :dec_frf_w_32b_d
  port [:dec, :dec_frf_w_odd32b_d] => :dec_frf_w_odd32b_d
  port [:dec, :dec_exu_src_vld_d] => :dec_exu_src_vld_d
  port [:dec, :dec_irf_w_addr_d] => :dec_dec_irf_w_addr_d
  port [:dec, :dec_frf_store_d] => :dec_frf_store_d
  port [:dec, :dec_fsr_store_d] => :dec_fsr_store_d
  port [:dec, :dec_fgu_op3_d] => :dec_dec_fgu_op3_d
  port [:dec, :dec_fgu_opf_d] => :dec_dec_fgu_opf_d
  port [:dec, :dec_fgu_decode_d] => :dec_fgu_decode_d
  port [:dec, :dec_fgu_tid_d] => :dec_dec_fgu_tid_d
  port [:dec, :dec_flush_f1] => :dec_flush_f1
  port [:dec, :dec_flush_f2] => :dec_flush_f2
  port [:dec, :dec_flush_lm] => :dec_flush_lm
  port [:dec, :dec_flush_lb] => :dec_flush_lb
  port [:dec, :dec_flush_m] => :dec_dec_flush_m
  port [:dec, :dec_flush_b] => :dec_dec_flush_b
  port [:dec, :dec_spu_grant_d] => :dec_spu_grant_d
  port [:dec, :dec_spu_grant_fgu_d] => :dec_spu_grant_fgu_d
  port [:dec, :dec_block_store_b] => :dec_dec_block_store_b
  port [:dec, :dec_load_flush_w] => :dec_dec_load_flush_w
  port [:dec, :dec_exc0_m] => :dec_dec_exc0_m
  port [:dec, :dec_exc1_m] => :dec_dec_exc1_m
  port [:dec, :dec_inst0_cnt] => :dec_dec_inst0_cnt
  port [:dec, :dec_inst1_cnt] => :dec_dec_inst1_cnt
  port [:dec, :dec_tid0_m] => :dec_dec_tid0_m
  port [:dec, :dec_tid1_m] => :dec_dec_tid1_m
  port [:dec, :dec_inst_valid_m] => :dec_dec_inst_valid_m
  port [:dec, :dec_lsu_inst_m] => :dec_dec_lsu_inst_m
  port [:dec, :dec_fgu_inst_m] => :dec_dec_fgu_inst_m
  port [:dec, :dec_cti_inst_m] => :dec_dec_cti_inst_m
  port [:dec, :dec_illegal_inst_m] => :dec_dec_illegal_inst_m
  port [:dec, :dec_icache_perr_m] => :dec_dec_icache_perr_m
  port [:dec, :dec_priv_exc_m] => :dec_dec_priv_exc_m
  port [:dec, :dec_hpriv_exc_m] => :dec_dec_hpriv_exc_m
  port [:dec, :dec_fpdisable_exc_m] => :dec_dec_fpdisable_exc_m
  port [:dec, :dec_br_taken_m] => :dec_dec_br_taken_m
  port [:dec, :dec_done_inst_m] => :dec_dec_done_inst_m
  port [:dec, :dec_retry_inst_m] => :dec_dec_retry_inst_m
  port [:dec, :dec_sir_inst_m] => :dec_dec_sir_inst_m
  port [:dec, :dec_annul_ds_m] => :dec_dec_annul_ds_m
  port [:dec, :dec_ds_m] => :dec_dec_ds_m
  port [:dec, :dec_fgu_sel_e] => :dec_dec_fgu_sel_e
  port [:dec, :dec_fgu_sel_m] => :dec_dec_fgu_sel_m
  port [:dec, :dec_lsu_sel0_e] => :dec_lsu_sel0_e
  port [:dec, :dec_lsu_sel1_e] => :dec_lsu_sel1_e
  port [:dec, :dec_lsu_sel0_lower_e] => :dec_lsu_sel0_lower_e
  port [:dec, :dec_lsu_sel1_lower_e] => :dec_lsu_sel1_lower_e
  port [:dec, :dec_lsu_sel0_upper_e] => :dec_lsu_sel0_upper_e
  port [:dec, :dec_lsu_sel1_upper_e] => :dec_lsu_sel1_upper_e
  port [:dec, :dec_rs1_addr0_upper_e] => :dec_rs1_addr0_upper_e
  port [:dec, :dec_rs1_addr1_upper_e] => :dec_rs1_addr1_upper_e
  port [:dec, :dec_ld_inst_e] => :dec_ld_inst_e
  port [:dec, :dec_st_inst_e] => :dec_st_inst_e
  port [:dec, :dec_fsr_ldst_e] => :dec_fsr_ldst_e
  port [:dec, :dec_fpldst_inst_e] => :dec_fpldst_inst_e
  port [:dec, :dec_ldst_dbl_e] => :dec_ldst_dbl_e
  port [:dec, :dec_pref_inst_e] => :dec_pref_inst_e
  port [:dec, :dec_flush_inst_e] => :dec_flush_inst_e
  port [:dec, :dec_memstbar_inst_e] => :dec_memstbar_inst_e
  port [:dec, :dec_ldst_sz_e] => :dec_dec_ldst_sz_e
  port [:dec, :dec_frf_r2_addr_e] => :dec_dec_frf_r2_addr_e
  port [:dec, :dec_sr_inst_e] => :dec_sr_inst_e
  port [:dec, :dec_pr_inst_e] => :dec_pr_inst_e
  port [:dec, :dec_hpr_inst_e] => :dec_hpr_inst_e
  port [:dec, :dec_casa_inst_e] => :dec_casa_inst_e
  port [:dec, :dec_ldstub_inst_e] => :dec_ldstub_inst_e
  port [:dec, :dec_swap_inst_e] => :dec_swap_inst_e
  port [:dec, :dec_altspace_d] => :dec_altspace_d
  port [:dec, :dec_sign_ext_e] => :dec_sign_ext_e
  port [:dec, :dec_sraddr_e] => :dec_dec_sraddr_e
  port [:dec, :dec_imm_asi_vld_d] => :dec_imm_asi_vld_d
  port [:dec, :dec_imm_asi_d] => :dec_dec_imm_asi_d
  port [:dec, :dec_lsu_tid0_d] => :dec_dec_lsu_tid0_d
  port [:dec, :dec_lsu_tid1_d] => :dec_dec_lsu_tid1_d
  port [:dec, :dec_lsu_tg_d] => :dec_lsu_tg_d
  port [:dec, :dec_lsu_rd_e] => :dec_dec_lsu_rd_e
  port [:dec, :dec_ld_inst_d] => :dec_ld_inst_d
  port [:dec, :dec_instr0_type_d] => :dec_dec_instr0_type_d
  port [:dec, :dec_instr1_type_d] => :dec_dec_instr1_type_d
  port [:dec, :dec_valid_e] => :dec_dec_valid_e
  port [:dec, :dec_pmu_valid_e] => :dec_dec_pmu_valid_e
  port [:dec, :dec_fgu_valid_e] => :dec_fgu_valid_e
  port [:dec, :dec_exu_clken] => :dec_dec_exu_clken
  port [:dec, :dec_lsu_sel0_d] => :dec_lsu_sel0_d
  port [:dec, :dec_ierr_d] => :dec_dec_ierr_d
  port [:dec, :dec_block_store_stall] => :dec_dec_block_store_stall
  port [:dec, :scan_out] => :dec_scanout

  instance :pku, Pku
  port :tlu_halted => [:pku, :tlu_halted]
  port :msf0_do_mode => [:pku, :tcu_do_mode]
  port :dec_block_store_stall => [:pku, :dec_block_store_stall]
  port :dec_ierr_d => [:pku, :dec_ierr_d]
  port :tlu_spec_enable => [:pku, :lsu_spec_enable]
  port :tlu_core_running_status => [:pku, :spc_core_running_status]
  port :lsu_pku_pmen => [:pku, :lsu_pku_pmen]
  port :tlu_retry_state => [:pku, :tlu_retry_state]
  port :tlu_flush_ifu => [:pku, :tlu_flush_ifu]
  port :dec_true_valid_e => [:pku, :dec_true_valid_e]
  port :dec_decode0_d => [:pku, :dec_decode0_d]
  port :dec_decode1_d => [:pku, :dec_decode1_d]
  port :dec_valid0_d => [:pku, :dec_valid0_d]
  port :dec_valid1_d => [:pku, :dec_valid1_d]
  port :lsu_sync => [:pku, :lsu_sync]
  port :lsu_complete => [:pku, :lsu_complete]
  port :dec_br_taken_e1 => [:pku, :dec_br_taken_e]
  port :fgu_divide_completion => [:pku, :fgu_divide_completion]
  port :ifu_ibuffer_write_c => [:pku, :ifu_ibuffer_write_c]
  port :lsu_stb_alloc => [:pku, :lsu_stb_alloc]
  port :lsu_stb_dealloc => [:pku, :lsu_stb_dealloc]
  port :lsu_block_store_kill => [:pku, :lsu_block_store_kill]
  port :pku_ifu_buf0_inst0 => [:pku, :ifu_buf0_inst0]
  port :pku_ifu_buf0_inst1 => [:pku, :ifu_buf0_inst1]
  port :pku_ifu_buf0_inst2 => [:pku, :ifu_buf0_inst2]
  port :pku_ifu_buf0_inst3 => [:pku, :ifu_buf0_inst3]
  port :pku_ifu_buf0_inst4 => [:pku, :ifu_buf0_inst4]
  port :pku_ifu_buf0_inst5 => [:pku, :ifu_buf0_inst5]
  port :pku_ifu_buf0_inst6 => [:pku, :ifu_buf0_inst6]
  port :pku_ifu_buf0_inst7 => [:pku, :ifu_buf0_inst7]
  port :ifu_buf0_valid_p => [:pku, :ifu_buf0_valid_p]
  port :ifu_upper_buffer_valid_p => [:pku, :ifu_upper_buffer_valid_p]
  port :l2clk => [:pku, :l2clk]
  port :pku_scanin => [:pku, :scan_in]
  port :pce_ov_bl => [:pku, :tcu_pce_ov]
  port :spc_aclk_bl => [:pku, :spc_aclk]
  port :spc_bclk_bl => [:pku, :spc_bclk]
  port :lb_scan_en_bl => [:pku, :tcu_scan_en]
  port [:pku, :pku_raw_pick0_p] => :pku_pku_raw_pick0_p
  port [:pku, :pku_raw_pick1_p] => :pku_pku_raw_pick1_p
  port [:pku, :pku_base_pick_p] => :pku_pku_base_pick_p
  port [:pku, :pku_pick_p] => :pku_pku_pick_p
  port [:pku, :pku_lsu_p] => :pku_pku_lsu_p
  port [:pku, :pku_fgu_p] => :pku_pku_fgu_p
  port [:pku, :pku_pdist_p] => :pku_pku_pdist_p
  port [:pku, :pku_twocycle_p] => :pku_pku_twocycle_p
  port [:pku, :pku_idest_p] => :pku_pku_idest_p
  port [:pku, :pku_fdest_p] => :pku_pku_fdest_p
  port [:pku, :pku_fsrc_rd_p] => :pku_pku_fsrc_rd_p
  port [:pku, :pku_isrc_rs1_p] => :pku_pku_isrc_rs1_p
  port [:pku, :pku_isrc_rs2_p] => :pku_pku_isrc_rs2_p
  port [:pku, :pku_isrc_rd_p] => :pku_pku_isrc_rd_p
  port [:pku, :pku_valid_e] => :pku_pku_valid_e
  port [:pku, :pku_annul_ds_dcti_brtaken0_e] => :pku_pku_annul_ds_dcti_brtaken0_e
  port [:pku, :pku_annul_ds_dcti_brtaken1_e] => :pku_pku_annul_ds_dcti_brtaken1_e
  port [:pku, :pku_flush_f1] => :pku_pku_flush_f1
  port [:pku, :pku_flush_f2] => :pku_pku_flush_f2
  port [:pku, :pku_flush_lb] => :pku_pku_flush_lb
  port [:pku, :pku_flush_lm] => :pku_pku_flush_lm
  port [:pku, :pku_flush_m] => :pku_pku_flush_m
  port [:pku, :pku_flush_b] => :pku_pku_flush_b
  port [:pku, :pku_load_flush_w] => :pku_pku_load_flush_w
  port [:pku, :pku_ds_e] => :pku_pku_ds_e
  port [:pku, :pku_flush_upper_buffer] => :pku_pku_flush_upper_buffer
  port [:pku, :pku_flush_buffer0] => :pku_pku_flush_buffer0
  port [:pku, :pku_quiesce] => :pku_pku_quiesce
  port [:pku, :pku_inst_cnt_brtaken00] => :pku_pku_inst_cnt_brtaken00
  port [:pku, :pku_inst_cnt_brtaken01] => :pku_pku_inst_cnt_brtaken01
  port [:pku, :pku_inst_cnt_brtaken02] => :pku_pku_inst_cnt_brtaken02
  port [:pku, :pku_inst_cnt_brtaken03] => :pku_pku_inst_cnt_brtaken03
  port [:pku, :pku_inst_cnt_brtaken04] => :pku_pku_inst_cnt_brtaken04
  port [:pku, :pku_inst_cnt_brtaken05] => :pku_pku_inst_cnt_brtaken05
  port [:pku, :pku_inst_cnt_brtaken06] => :pku_pku_inst_cnt_brtaken06
  port [:pku, :pku_inst_cnt_brtaken07] => :pku_pku_inst_cnt_brtaken07
  port [:pku, :pku_inst_cnt_brtaken10] => :pku_pku_inst_cnt_brtaken10
  port [:pku, :pku_inst_cnt_brtaken11] => :pku_pku_inst_cnt_brtaken11
  port [:pku, :pku_inst_cnt_brtaken12] => :pku_pku_inst_cnt_brtaken12
  port [:pku, :pku_inst_cnt_brtaken13] => :pku_pku_inst_cnt_brtaken13
  port [:pku, :pku_inst_cnt_brtaken14] => :pku_pku_inst_cnt_brtaken14
  port [:pku, :pku_inst_cnt_brtaken15] => :pku_pku_inst_cnt_brtaken15
  port [:pku, :pku_inst_cnt_brtaken16] => :pku_pku_inst_cnt_brtaken16
  port [:pku, :pku_inst_cnt_brtaken17] => :pku_pku_inst_cnt_brtaken17
  port [:pku, :scan_out] => :pku_scanout

  instance :exu0, Exu
  port :l2clk => [:exu0, :l2clk]
  port :exu0_scanin => [:exu0, :scan_in]
  port :wmr_protect_scanin => [:exu0, :wmr_scan_in]
  port :pce_ov_tr => [:exu0, :tcu_pce_ov]
  port :spc_aclk_tr => [:exu0, :spc_aclk]
  port :spc_bclk_tr => [:exu0, :spc_bclk]
  port :spc_aclk_wmr_tr => [:exu0, :spc_aclk_wmr]
  port :lb_scan_en_tr => [:exu0, :tcu_scan_en]
  port :clk_array_wr_inhibit => [:exu0, :tcu_array_wr_inhibit]
  port :lb_se_sc_in => [:exu0, :tcu_se_scancollar_in]
  port :tcu_dectest_buf => [:exu0, :tcu_dectest]
  port :tcu_muxtest_buf => [:exu0, :tcu_muxtest]
  port :ifu_rngl_cdbus => [:exu0, :in_rngl_cdbus]
  port :dec_tid0_p => [:exu0, :dec_tid_p]
  port :dec_inst0_rs1_vld_p => [:exu0, :dec_inst_rs1_vld_p]
  port :dec_inst0_rs2_vld_p => [:exu0, :dec_inst_rs2_vld_p]
  port :dec_inst0_rs3_vld_p => [:exu0, :dec_inst_rs3_vld_p]
  port :dec_inst0_rs1_p => [:exu0, :dec_inst_rs1_p]
  port :dec_inst0_rs2_p => [:exu0, :dec_inst_rs2_p]
  port :dec_inst0_rs3_p => [:exu0, :dec_inst_rs3_p]
  port :exu0_dec_exu_clken => [:exu0, :dec_exu_clken]
  port :dec_inst0_rd_d => [:exu0, :dec_inst_rd_d]
  port :exu0_dec_inst_d => [:exu0, :dec_inst_d]
  port :dec_decode0_d => [:exu0, :dec_decode_d]
  port :exu0_dec_thread_group => [:exu0, :dec_thread_group]
  port :tlu_pc_0_d => [:exu0, :tlu_pc_d]
  port :exu0_dec_valid_e => [:exu0, :dec_valid_e]
  port :exu0_tlu_itlb_bypass_e => [:exu0, :tlu_itlb_bypass_e]
  port :exu0_dec_flush_m => [:exu0, :dec_flush_m]
  port :exu0_dec_flush_b => [:exu0, :dec_flush_b]
  port :fgu_exu_icc_fx5 => [:exu0, :fgu_exu_icc_fx5]
  port :fgu_exu_xcc_fx5 => [:exu0, :fgu_exu_xcc_fx5]
  port :fgu_exu_cc_vld_fx5 => [:exu0, :fgu_exu_cc_vld_fx5]
  port :fgu_exu_result_fx5_rep1 => [:exu0, :fgu_exu_result_fx5]
  port :fgu_result_tid_fx5 => [:exu0, :fgu_result_tid_fx5]
  port :fgu_irf_w_addr_fx5 => [:exu0, :fgu_irf_w_addr_fx5]
  port :exu0_fgu_exu_w_vld_fx5 => [:exu0, :fgu_exu_w_vld_fx5]
  port :lsu_exu_ld_data_b_rep00 => [:exu0, :lsu_exu_ld_data_b]
  port :lsu_exu_ld_b => [:exu0, :lsu_exu_ld_b]
  port :lsu_exu_rd_m => [:exu0, :lsu_exu_rd_m]
  port :lsu_exu_tid_m => [:exu0, :lsu_exu_tid_m]
  port :lsu_exu_ld_vld_w => [:exu0, :lsu_exu_ld_vld_w]
  port :exu0_tlu_flush_exu_b => [:exu0, :tlu_flush_exu_b]
  port :tlu_ccr_0 => [:exu0, :tlu_ccr]
  port :tlu_cwp_0 => [:exu0, :tlu_cwp]
  port :tlu_ccr_cwp_0_valid => [:exu0, :tlu_ccr_cwp_valid]
  port :tlu_ccr_cwp_0_tid => [:exu0, :tlu_ccr_cwp_tid]
  port :exu0_tlu_pstate_am => [:exu0, :tlu_pstate_am]
  port :tlu_gl0 => [:exu0, :tlu_gl_thr0]
  port :tlu_gl1 => [:exu0, :tlu_gl_thr1]
  port :tlu_gl2 => [:exu0, :tlu_gl_thr2]
  port :tlu_gl3 => [:exu0, :tlu_gl_thr3]
  port :tlu_cerer_irf => [:exu0, :tlu_cerer_irf]
  port :exu0_tlu_ceter_pscce => [:exu0, :tlu_ceter_pscce]
  port :exu0_lsu_asi_error_inject_b31 => [:exu0, :lsu_asi_error_inject_b31]
  port :exu0_lsu_asi_error_inject_b25 => [:exu0, :lsu_asi_error_inject_b25]
  port :exu0_lsu_asi_error_inject => [:exu0, :lsu_asi_error_inject]
  port :lsu_exu_pmen => [:exu0, :lsu_exu_pmen]
  port :lsu_asi_clken => [:exu0, :lsu_asi_clken]
  port :exu0_spc_core_running_status => [:exu0, :spc_core_running_status]
  port :mb2_run => [:exu0, :mbi_run]
  port :mb2_addr => [:exu0, :mbi_addr]
  port :mb2_write_data_p1 => [:exu0, :mbi_write_data_p1]
  port :mb2_irf_read_en => [:exu0, :mbi_irf_read_en]
  port :mb2_irf_write_en => [:exu0, :mbi_irf_write_en]
  port :mb2_irf_save_en => [:exu0, :mbi_irf_save_en]
  port :mb2_irf_restore_en => [:exu0, :mbi_irf_restore_en]
  port :fgu_fld_fcc_fx3 => [:exu0, :fgu_fld_fcc_fx3]
  port :lsu_fgu_fld_tid_b => [:exu0, :lsu_fgu_fld_tid_b]
  port :fgu_fld_fcc_vld_fx3 => [:exu0, :fgu_fld_fcc_vld_fx3]
  port :lsu_fgu_fld_vld_w => [:exu0, :lsu_fgu_fld_vld_w]
  port :fgu_cmp_fcc_fx3 => [:exu0, :fgu_cmp_fcc_fx3]
  port :fgu_cmp_fcc_tid_fx2 => [:exu0, :fgu_cmp_fcc_tid_fx2]
  port :fgu_cmp_fcc_vld_fx3 => [:exu0, :fgu_cmp_fcc_vld_fx3]
  port :exu0_dec_pick_d => [:exu0, :dec_pick_d]
  port [:exu0, :exu_rngl_cdbus] => :exu0_exu_rngl_cdbus
  port [:exu0, :exu_oddwin_b] => :exu0_exu_oddwin_b
  port [:exu0, :exu_address_e] => :exu0_exu_address_e
  port [:exu0, :exu_mdp_mux_sel_e] => :exu0_exu_mdp_mux_sel_e
  port [:exu0, :exu_ms_icc_e] => :exu_ms_icc0_e
  port [:exu0, :exu_rs1_data_e] => :exu0_exu_rs1_data_e
  port [:exu0, :exu_rs2_data_e] => :exu0_exu_rs2_data_e
  port [:exu0, :exu_store_data_e] => :exu0_exu_store_data_e
  port [:exu0, :exu_y_data_e] => :exu0_exu_y_data_e
  port [:exu0, :exu_ecc_m] => :exu0_exu_ecc_m
  port [:exu0, :exu_ecc_winop_flush_m] => :exu0_exu_ecc_winop_flush_m
  port [:exu0, :exu_gsr_data_m] => :exu0_exu_gsr_data_m
  port [:exu0, :exu_gsr_vld_m] => :exu0_exu_gsr_vld_m
  port [:exu0, :exu_lsu_va_error_m] => :exu0_exu_lsu_va_error_m
  port [:exu0, :exu_ibp_m] => :exu0_exu_ibp_m
  port [:exu0, :exu_ecc_addr_m] => :exu0_exu_ecc_addr_m
  port [:exu0, :exu_ecc_check_m] => :exu0_exu_ecc_check_m
  port [:exu0, :exu_cecc_m] => :exu0_exu_cecc_m
  port [:exu0, :exu_uecc_m] => :exu0_exu_uecc_m
  port [:exu0, :exu_misalign_m] => :exu0_exu_misalign_m
  port [:exu0, :exu_oor_va_m] => :exu0_exu_oor_va_m
  port [:exu0, :exu_tcc_m] => :exu0_exu_tcc_m
  port [:exu0, :exu_tof_m] => :exu0_exu_tof_m
  port [:exu0, :exu_trap_number_b] => :exu0_exu_trap_number_b
  port [:exu0, :exu_spill_b] => :exu0_exu_spill_b
  port [:exu0, :exu_fill_m] => :exu0_exu_fill_m
  port [:exu0, :exu_normal_b] => :exu0_exu_normal_b
  port [:exu0, :exu_cleanwin_b] => :exu0_exu_cleanwin_b
  port [:exu0, :exu_wstate_b] => :exu0_exu_wstate_b
  port [:exu0, :exu_ccr0] => :exu0_exu_ccr0
  port [:exu0, :exu_ccr1] => :exu0_exu_ccr1
  port [:exu0, :exu_ccr2] => :exu0_exu_ccr2
  port [:exu0, :exu_ccr3] => :exu0_exu_ccr3
  port [:exu0, :exu_cwp_thr0] => :exu0_exu_cwp_thr0
  port [:exu0, :exu_cwp_thr1] => :exu0_exu_cwp_thr1
  port [:exu0, :exu_cwp_thr2] => :exu0_exu_cwp_thr2
  port [:exu0, :exu_cwp_thr3] => :exu0_exu_cwp_thr3
  port [:exu0, :exu_window_block_m] => :exu0_window_block
  port [:exu0, :exu_tlu_window_block] => :exu0_exu_tlu_window_block
  port [:exu0, :exu_test_valid] => :exu_test_valid0
  port [:exu0, :exu_test_tid] => :exu0_exu_test_tid
  port [:exu0, :exu_test_addr] => :exu0_exu_test_addr
  port [:exu0, :exu_mbi_irf_fail_] => :exu0_exu_mbi_irf_fail_
  port [:exu0, :exu_br_taken_e] => :exu0_exu_br_taken_e
  port [:exu0, :exu_br_taken_e1] => :exu0_exu_br_taken_e1
  port [:exu0, :exu_cmov_true_m] => :exu0_exu_cmov_true_m
  port [:exu0, :scan_out] => :exu0_scanout
  port [:exu0, :wmr_scan_out] => :exu0_wmr_scanout

  instance :exu1, Exu
  port :l2clk => [:exu1, :l2clk]
  port :exu1_scanin => [:exu1, :scan_in]
  port :exu0_wmr_scanout => [:exu1, :wmr_scan_in]
  port :pce_ov_tr => [:exu1, :tcu_pce_ov]
  port :spc_aclk_tr => [:exu1, :spc_aclk]
  port :spc_bclk_tr => [:exu1, :spc_bclk]
  port :spc_aclk_wmr_tr => [:exu1, :spc_aclk_wmr]
  port :lb_scan_en_tr => [:exu1, :tcu_scan_en]
  port :clk_array_wr_inhibit => [:exu1, :tcu_array_wr_inhibit]
  port :lb_se_sc_in => [:exu1, :tcu_se_scancollar_in]
  port :tcu_dectest_buf => [:exu1, :tcu_dectest]
  port :tcu_muxtest_buf => [:exu1, :tcu_muxtest]
  port :fgu_rngl_cdbus => [:exu1, :in_rngl_cdbus]
  port :dec_tid1_p => [:exu1, :dec_tid_p]
  port :dec_inst1_rs1_vld_p => [:exu1, :dec_inst_rs1_vld_p]
  port :dec_inst1_rs2_vld_p => [:exu1, :dec_inst_rs2_vld_p]
  port :dec_inst1_rs3_vld_p => [:exu1, :dec_inst_rs3_vld_p]
  port :dec_inst1_rs1_p => [:exu1, :dec_inst_rs1_p]
  port :dec_inst1_rs2_p => [:exu1, :dec_inst_rs2_p]
  port :dec_inst1_rs3_p => [:exu1, :dec_inst_rs3_p]
  port :exu1_dec_exu_clken => [:exu1, :dec_exu_clken]
  port :dec_inst1_rd_d => [:exu1, :dec_inst_rd_d]
  port :exu1_dec_inst_d => [:exu1, :dec_inst_d]
  port :dec_decode1_d => [:exu1, :dec_decode_d]
  port :exu1_dec_thread_group => [:exu1, :dec_thread_group]
  port :tlu_pc_1_d => [:exu1, :tlu_pc_d]
  port :exu1_dec_valid_e => [:exu1, :dec_valid_e]
  port :exu1_tlu_itlb_bypass_e => [:exu1, :tlu_itlb_bypass_e]
  port :exu1_dec_flush_m => [:exu1, :dec_flush_m]
  port :exu1_dec_flush_b => [:exu1, :dec_flush_b]
  port :fgu_exu_icc_fx5 => [:exu1, :fgu_exu_icc_fx5]
  port :fgu_exu_xcc_fx5 => [:exu1, :fgu_exu_xcc_fx5]
  port :fgu_exu_cc_vld_fx5 => [:exu1, :fgu_exu_cc_vld_fx5]
  port :fgu_exu_result_fx5_rep0 => [:exu1, :fgu_exu_result_fx5]
  port :fgu_result_tid_fx5 => [:exu1, :fgu_result_tid_fx5]
  port :fgu_irf_w_addr_fx5 => [:exu1, :fgu_irf_w_addr_fx5]
  port :exu1_fgu_exu_w_vld_fx5 => [:exu1, :fgu_exu_w_vld_fx5]
  port :lsu_exu_ld_data_b_rep01 => [:exu1, :lsu_exu_ld_data_b]
  port :lsu_exu_ld_b => [:exu1, :lsu_exu_ld_b]
  port :lsu_exu_rd_m => [:exu1, :lsu_exu_rd_m]
  port :lsu_exu_tid_m => [:exu1, :lsu_exu_tid_m]
  port :lsu_exu_ld_vld_w => [:exu1, :lsu_exu_ld_vld_w]
  port :exu1_tlu_flush_exu_b => [:exu1, :tlu_flush_exu_b]
  port :tlu_ccr_1 => [:exu1, :tlu_ccr]
  port :tlu_cwp_1 => [:exu1, :tlu_cwp]
  port :tlu_ccr_cwp_1_valid => [:exu1, :tlu_ccr_cwp_valid]
  port :tlu_ccr_cwp_1_tid => [:exu1, :tlu_ccr_cwp_tid]
  port :exu1_tlu_pstate_am => [:exu1, :tlu_pstate_am]
  port :tlu_gl4 => [:exu1, :tlu_gl_thr0]
  port :tlu_gl5 => [:exu1, :tlu_gl_thr1]
  port :tlu_gl6 => [:exu1, :tlu_gl_thr2]
  port :tlu_gl7 => [:exu1, :tlu_gl_thr3]
  port :tlu_cerer_irf => [:exu1, :tlu_cerer_irf]
  port :exu1_tlu_ceter_pscce => [:exu1, :tlu_ceter_pscce]
  port :exu1_lsu_asi_error_inject_b31 => [:exu1, :lsu_asi_error_inject_b31]
  port :exu1_lsu_asi_error_inject_b25 => [:exu1, :lsu_asi_error_inject_b25]
  port :exu1_lsu_asi_error_inject => [:exu1, :lsu_asi_error_inject]
  port :lsu_exu_pmen => [:exu1, :lsu_exu_pmen]
  port :lsu_asi_clken => [:exu1, :lsu_asi_clken]
  port :exu1_spc_core_running_status => [:exu1, :spc_core_running_status]
  port :mb2_run => [:exu1, :mbi_run]
  port :mb2_addr => [:exu1, :mbi_addr]
  port :mb2_write_data_p1 => [:exu1, :mbi_write_data_p1]
  port :mb2_irf_read_en => [:exu1, :mbi_irf_read_en]
  port :mb2_irf_write_en => [:exu1, :mbi_irf_write_en]
  port :mb2_irf_save_en => [:exu1, :mbi_irf_save_en]
  port :mb2_irf_restore_en => [:exu1, :mbi_irf_restore_en]
  port :fgu_fld_fcc_fx3 => [:exu1, :fgu_fld_fcc_fx3]
  port :lsu_fgu_fld_tid_b => [:exu1, :lsu_fgu_fld_tid_b]
  port :fgu_fld_fcc_vld_fx3 => [:exu1, :fgu_fld_fcc_vld_fx3]
  port :lsu_fgu_fld_vld_w => [:exu1, :lsu_fgu_fld_vld_w]
  port :fgu_cmp_fcc_fx3 => [:exu1, :fgu_cmp_fcc_fx3]
  port :fgu_cmp_fcc_tid_fx2 => [:exu1, :fgu_cmp_fcc_tid_fx2]
  port :fgu_cmp_fcc_vld_fx3 => [:exu1, :fgu_cmp_fcc_vld_fx3]
  port :exu1_dec_pick_d => [:exu1, :dec_pick_d]
  port [:exu1, :exu_rngl_cdbus] => :exu1_exu_rngl_cdbus
  port [:exu1, :exu_oddwin_b] => :exu1_exu_oddwin_b
  port [:exu1, :exu_address_e] => :exu1_exu_address_e
  port [:exu1, :exu_mdp_mux_sel_e] => :exu1_exu_mdp_mux_sel_e
  port [:exu1, :exu_ms_icc_e] => :exu_ms_icc1_e
  port [:exu1, :exu_rs1_data_e] => :exu1_exu_rs1_data_e
  port [:exu1, :exu_rs2_data_e] => :exu1_exu_rs2_data_e
  port [:exu1, :exu_store_data_e] => :exu1_exu_store_data_e
  port [:exu1, :exu_y_data_e] => :exu1_exu_y_data_e
  port [:exu1, :exu_ecc_m] => :exu1_exu_ecc_m
  port [:exu1, :exu_ecc_winop_flush_m] => :exu1_exu_ecc_winop_flush_m
  port [:exu1, :exu_gsr_data_m] => :exu1_exu_gsr_data_m
  port [:exu1, :exu_gsr_vld_m] => :exu1_exu_gsr_vld_m
  port [:exu1, :exu_lsu_va_error_m] => :exu1_exu_lsu_va_error_m
  port [:exu1, :exu_ibp_m] => :exu1_exu_ibp_m
  port [:exu1, :exu_ecc_addr_m] => :exu1_exu_ecc_addr_m
  port [:exu1, :exu_ecc_check_m] => :exu1_exu_ecc_check_m
  port [:exu1, :exu_cecc_m] => :exu1_exu_cecc_m
  port [:exu1, :exu_uecc_m] => :exu1_exu_uecc_m
  port [:exu1, :exu_misalign_m] => :exu1_exu_misalign_m
  port [:exu1, :exu_oor_va_m] => :exu1_exu_oor_va_m
  port [:exu1, :exu_tcc_m] => :exu1_exu_tcc_m
  port [:exu1, :exu_tof_m] => :exu1_exu_tof_m
  port [:exu1, :exu_trap_number_b] => :exu1_exu_trap_number_b
  port [:exu1, :exu_spill_b] => :exu1_exu_spill_b
  port [:exu1, :exu_fill_m] => :exu1_exu_fill_m
  port [:exu1, :exu_normal_b] => :exu1_exu_normal_b
  port [:exu1, :exu_cleanwin_b] => :exu1_exu_cleanwin_b
  port [:exu1, :exu_wstate_b] => :exu1_exu_wstate_b
  port [:exu1, :exu_ccr0] => :exu1_exu_ccr0
  port [:exu1, :exu_ccr1] => :exu1_exu_ccr1
  port [:exu1, :exu_ccr2] => :exu1_exu_ccr2
  port [:exu1, :exu_ccr3] => :exu1_exu_ccr3
  port [:exu1, :exu_cwp_thr0] => :exu1_exu_cwp_thr0
  port [:exu1, :exu_cwp_thr1] => :exu1_exu_cwp_thr1
  port [:exu1, :exu_cwp_thr2] => :exu1_exu_cwp_thr2
  port [:exu1, :exu_cwp_thr3] => :exu1_exu_cwp_thr3
  port [:exu1, :exu_window_block_m] => :exu1_window_block
  port [:exu1, :exu_tlu_window_block] => :exu1_exu_tlu_window_block
  port [:exu1, :exu_test_valid] => :exu_test_valid1
  port [:exu1, :exu_test_tid] => :exu1_exu_test_tid
  port [:exu1, :exu_test_addr] => :exu1_exu_test_addr
  port [:exu1, :exu_mbi_irf_fail_] => :exu1_exu_mbi_irf_fail_
  port [:exu1, :exu_br_taken_e] => :exu1_exu_br_taken_e
  port [:exu1, :exu_br_taken_e1] => :exu1_exu_br_taken_e1
  port [:exu1, :exu_cmov_true_m] => :exu1_exu_cmov_true_m
  port [:exu1, :scan_out] => :exu1_scanout
  port [:exu1, :wmr_scan_out] => :exu1_wmr_scanout

  instance :mdp, ExuMdpDp
  port :tcu_dectest_buf => [:mdp, :tcu_dectest]
  port :tcu_muxtest_buf => [:mdp, :tcu_muxtest]
  port :dec_fgu_sel_e => [:mdp, :dec_fgu_sel_e]
  port :dec_fgu_sel_m => [:mdp, :dec_fgu_sel_m]
  port :dec_lsu_sel0_e => [:mdp, :dec_lsu_sel0_e]
  port :dec_lsu_sel1_e => [:mdp, :dec_lsu_sel1_e]
  port :dec_rs1_addr0_e => [:mdp, :dec_rs1_addr0_e]
  port :dec_rs1_addr1_e => [:mdp, :dec_rs1_addr1_e]
  port :dec_lsu_sel0_lower_e => [:mdp, :dec_lsu_sel0_lower_e]
  port :dec_lsu_sel1_lower_e => [:mdp, :dec_lsu_sel1_lower_e]
  port :dec_lsu_sel0_upper_e => [:mdp, :dec_lsu_sel0_upper_e]
  port :dec_lsu_sel1_upper_e => [:mdp, :dec_lsu_sel1_upper_e]
  port :dec_rs1_addr0_upper_e => [:mdp, :dec_rs1_addr0_upper_e]
  port :dec_rs1_addr1_upper_e => [:mdp, :dec_rs1_addr1_upper_e]
  port :exu0_mdp_mux_sel_e => [:mdp, :exu0_mdp_mux_sel_e]
  port :exu1_mdp_mux_sel_e => [:mdp, :exu1_mdp_mux_sel_e]
  port :exu_ms_icc0_e => [:mdp, :exu_ms_icc0_e]
  port :exu_ms_icc1_e => [:mdp, :exu_ms_icc1_e]
  port :exu_rs1_data0_e => [:mdp, :exu_rs1_data0_e]
  port :exu_rs1_data1_e => [:mdp, :exu_rs1_data1_e]
  port :exu_rs2_data0_e => [:mdp, :exu_rs2_data0_e]
  port :exu_rs2_data1_e => [:mdp, :exu_rs2_data1_e]
  port :exu_y_data0_e => [:mdp, :exu_y_data0_e]
  port :exu_y_data1_e => [:mdp, :exu_y_data1_e]
  port :exu_address0_e => [:mdp, :exu_address0_e]
  port :exu_address1_e => [:mdp, :exu_address1_e]
  port :exu_store_data0_e => [:mdp, :exu_store_data0_e]
  port :exu_store_data1_e => [:mdp, :exu_store_data1_e]
  port :exu_ecc_winop_flush_m => [:mdp, :exu_ecc_winop_flush_m]
  port :exu_gsr_data0_m => [:mdp, :exu_gsr_data0_m]
  port :exu_gsr_data1_m => [:mdp, :exu_gsr_data1_m]
  port :exu_gsr_vld0_m => [:mdp, :exu_gsr_vld0_m]
  port :exu_gsr_vld1_m => [:mdp, :exu_gsr_vld1_m]
  port :exu_cmov_true_m => [:mdp, :exu_cmov_true_m]
  port :lsu_exu_address_e => [:mdp, :lsu_exu_address_e]
  port :lsu_sel_lsu_addr_e => [:mdp, :lsu_sel_lsu_addr_e]
  port [:mdp, :exu_fgu_rs1_e] => :mdp_exu_fgu_rs1_e
  port [:mdp, :exu_fgu_rs2_e] => :mdp_exu_fgu_rs2_e
  port [:mdp, :exu_fgu_gsr_m] => :mdp_exu_fgu_gsr_m
  port [:mdp, :exu_fgu_gsr_vld_m] => :mdp_exu_fgu_gsr_vld_m
  port [:mdp, :exu_fgu_flush_m] => :exu_fgu_flush_m
  port [:mdp, :exu_fgu_fmov_vld_m] => :exu_fgu_fmov_vld_m
  port [:mdp, :exu_lsu_address_e] => :mdp_exu_lsu_address_e
  port [:mdp, :exu_lsu_store_data_e] => :mdp_exu_lsu_store_data_e
  port [:mdp, :exu_lsu_rs2_e] => :mdp_exu_lsu_rs2_e

  instance :tlu, Tlu
  port :l2clk => [:tlu, :l2clk]
  port :tlu_scanin => [:tlu, :scan_in]
  port :pce_ov_tl => [:tlu, :tcu_pce_ov]
  port :spc_aclk_tl => [:tlu, :spc_aclk]
  port :spc_bclk_tl => [:tlu, :spc_bclk]
  port :lb_scan_en_tl => [:tlu, :tcu_scan_en]
  port :tcu_dectest_buf => [:tlu, :tcu_dectest]
  port :tcu_muxtest_buf => [:tlu, :tcu_muxtest]
  port :clk_array_wr_inhibit => [:tlu, :tcu_array_wr_inhibit]
  port :lb_se_sc_in => [:tlu, :tcu_se_scancollar_in]
  port :hver_mask_minor_rev_buf => [:tlu, :hver_mask_minor_rev]
  port :spc_aclk_wmr_tl => [:tlu, :spc_aclk_wmr]
  port :lb_scan_en_wmr => [:tlu, :lb_scan_en_wmr]
  port :ifu_ftu_wmr_scanout => [:tlu, :wmr_scan_in]
  port :msf0_wmr_vec_mask => [:tlu, :tcu_wmr_vec_mask]
  port :msf0_cmp_tick_enable => [:tlu, :cmp_tick_enable]
  port :lsu_asi_clken => [:tlu, :lsu_asi_clken]
  port :lsu_tlu_pmen => [:tlu, :lsu_tlu_pmen]
  port :mb1_tsa0_write_en => [:tlu, :mbi_tsa0_write_en]
  port :mb1_tsa1_write_en => [:tlu, :mbi_tsa1_write_en]
  port :mb1_tca_write_en => [:tlu, :mbi_tca_write_en]
  port :tlu_mbi_addr => [:tlu, :mbi_addr]
  port :mb1_run => [:tlu, :mbi_run]
  port :mb1_write_data => [:tlu, :mbi_wdata]
  port :mb1_tsa0_read_en => [:tlu, :mbi_tsa0_read_en]
  port :mb1_tsa1_read_en => [:tlu, :mbi_tsa1_read_en]
  port :mb1_tca_read_en => [:tlu, :mbi_tca_read_en]
  port :tlu_mbi_tlu_cmpsel => [:tlu, :mbi_tlu_cmpsel]
  port :tcu_shscan_pce_ov_buf => [:tlu, :tcu_shscan_pce_ov]
  port :msf0_shscan_clk_stop => [:tlu, :tcu_shscan_clk_stop]
  port :tcu_shscan_aclk_buf => [:tlu, :tcu_shscan_aclk]
  port :tcu_shscan_bclk_buf => [:tlu, :tcu_shscan_bclk]
  port :tcu_shscan_scan_in_buf => [:tlu, :tcu_shscan_scan_in]
  port :tcu_shscan_scan_en_buf => [:tlu, :tcu_shscan_scan_en]
  port :msf0_shscanid => [:tlu, :tcu_shscanid]
  port :msf0_core_running => [:tlu, :tcu_core_running]
  port :msf0_ss_mode => [:tlu, :tcu_ss_mode]
  port :msf0_do_mode => [:tlu, :tcu_do_mode]
  port :msf0_ss_request => [:tlu, :tcu_ss_request]
  port :ftu_ifu_quiesce => [:tlu, :ftu_ifu_quiesce]
  port :pku_quiesce => [:tlu, :pku_quiesce]
  port :ftu_excp_way_d => [:tlu, :ftu_excp_way_d]
  port :ftu_excp_tid_d => [:tlu, :ftu_excp_tid_d]
  port :ftu_excp_way_valid_d => [:tlu, :ftu_excp_way_valid_d]
  port :dec_inst0_cnt => [:tlu, :dec_inst0_cnt]
  port :dec_inst1_cnt => [:tlu, :dec_inst1_cnt]
  port :dec_raw_pick_p => [:tlu, :dec_raw_pick_p]
  port :dec_tid0_m => [:tlu, :dec_tid0_m]
  port :dec_tid1_m => [:tlu, :dec_tid1_m]
  port :dec_inst_valid_m => [:tlu, :dec_inst_valid_m]
  port :dec_lsu_inst_m => [:tlu, :dec_lsu_inst_m]
  port :dec_fgu_inst_m => [:tlu, :dec_fgu_inst_m]
  port :dec_illegal_inst_m => [:tlu, :dec_illegal_inst_m]
  port :dec_exc0_m => [:tlu, :dec_exc0_m]
  port :dec_exc1_m => [:tlu, :dec_exc1_m]
  port :dec_done_inst_m => [:tlu, :dec_done_inst_m]
  port :dec_retry_inst_m => [:tlu, :dec_retry_inst_m]
  port :dec_sir_inst_m => [:tlu, :dec_sir_inst_m]
  port :dec_hpriv_exc_m => [:tlu, :dec_hpriv_exc_m]
  port :dec_priv_exc_m => [:tlu, :dec_priv_exc_m]
  port :dec_fpdisable_exc_m => [:tlu, :dec_fpdisable_exc_m]
  port :dec_br_taken_m => [:tlu, :dec_br_taken_m]
  port :dec_annul_ds_m => [:tlu, :dec_annul_ds_m]
  port :dec_ds_m => [:tlu, :dec_ds_m]
  port :dec_icache_perr_m => [:tlu, :dec_icache_perr_m]
  port :dec_cti_inst_m => [:tlu, :dec_cti_inst_m]
  port :dec_flush_b => [:tlu, :dec_flush_b]
  port :exu_ibp_m => [:tlu, :exu_ibp_m]
  port :exu_tcc_m => [:tlu, :exu_tcc_m]
  port :exu_tof_m => [:tlu, :exu_tof_m]
  port :exu_cecc_m => [:tlu, :exu_cecc_m]
  port :exu_uecc_m => [:tlu, :exu_uecc_m]
  port :exu0_ecc_addr_m => [:tlu, :exu0_ecc_addr_m]
  port :exu1_ecc_addr_m => [:tlu, :exu1_ecc_addr_m]
  port :exu0_ecc_check_m => [:tlu, :exu0_ecc_check_m]
  port :exu1_ecc_check_m => [:tlu, :exu1_ecc_check_m]
  port :exu_oor_va_m => [:tlu, :exu_oor_va_m]
  port :exu_misalign_m => [:tlu, :exu_misalign_m]
  port :exu_spill_b => [:tlu, :exu_spill_b]
  port :exu_fill_m => [:tlu, :exu_fill_m]
  port :exu_normal_b => [:tlu, :exu_normal_b]
  port :exu_cleanwin_b => [:tlu, :exu_cleanwin_b]
  port :exu0_wstate_b => [:tlu, :exu0_wstate_b]
  port :exu1_wstate_b => [:tlu, :exu1_wstate_b]
  port :exu0_ccr0 => [:tlu, :exu0_ccr0]
  port :exu0_ccr1 => [:tlu, :exu0_ccr1]
  port :exu0_ccr2 => [:tlu, :exu0_ccr2]
  port :exu0_ccr3 => [:tlu, :exu0_ccr3]
  port :exu1_ccr0 => [:tlu, :exu1_ccr0]
  port :exu1_ccr1 => [:tlu, :exu1_ccr1]
  port :exu1_ccr2 => [:tlu, :exu1_ccr2]
  port :exu1_ccr3 => [:tlu, :exu1_ccr3]
  port :exu0_cwp0 => [:tlu, :exu0_cwp0]
  port :exu0_cwp1 => [:tlu, :exu0_cwp1]
  port :exu0_cwp2 => [:tlu, :exu0_cwp2]
  port :exu0_cwp3 => [:tlu, :exu0_cwp3]
  port :exu1_cwp0 => [:tlu, :exu1_cwp0]
  port :exu1_cwp1 => [:tlu, :exu1_cwp1]
  port :exu1_cwp2 => [:tlu, :exu1_cwp2]
  port :exu1_cwp3 => [:tlu, :exu1_cwp3]
  port :exu0_trap_number_b => [:tlu, :exu0_trap_number_b]
  port :exu1_trap_number_b => [:tlu, :exu1_trap_number_b]
  port :exu_tlu_window_block => [:tlu, :exu_tlu_window_block]
  port :exu_address0_e_rep0 => [:tlu, :exu_address0_e]
  port :exu_address1_e_rep0 => [:tlu, :exu_address1_e]
  port :lsu_lddf_align_b => [:tlu, :lsu_lddf_align_b]
  port :lsu_stdf_align_b => [:tlu, :lsu_stdf_align_b]
  port :lsu_illegal_inst_b => [:tlu, :lsu_illegal_inst_b]
  port :lsu_daccess_prot_b => [:tlu, :lsu_daccess_prot_b]
  port :lsu_priv_action_b => [:tlu, :lsu_priv_action_b]
  port :lsu_va_watchpoint_b => [:tlu, :lsu_va_watchpoint_b]
  port :lsu_pa_watchpoint_b => [:tlu, :lsu_pa_watchpoint_b]
  port :lsu_align_b => [:tlu, :lsu_align_b]
  port :lsu_tlb_miss_b_ => [:tlu, :lsu_tlb_miss_b_]
  port :lsu_dae_invalid_asi_b => [:tlu, :lsu_dae_invalid_asi_b]
  port :lsu_dae_nc_page_b => [:tlu, :lsu_dae_nc_page_b]
  port :lsu_dae_nfo_page_b => [:tlu, :lsu_dae_nfo_page_b]
  port :lsu_dae_priv_viol_b => [:tlu, :lsu_dae_priv_viol_b]
  port :lsu_dae_so_page => [:tlu, :lsu_dae_so_page]
  port :lsu_priv_action_g => [:tlu, :lsu_priv_action_g]
  port :lsu_tid_g => [:tlu, :lsu_tid_g]
  port :lsu_trap_flush => [:tlu, :lsu_trap_flush]
  port :lsu_tlb_bypass_b => [:tlu, :lsu_tlb_bypass_b]
  port :lsu_tlb_real_b => [:tlu, :lsu_tlb_real_b]
  port :lsu_sync_inst_b => [:tlu, :lsu_sync_inst_b]
  port :lsu_stb_empty => [:tlu, :lsu_stb_empty]
  port :lsu_tlu_twocycle_m => [:tlu, :lsu_tlu_twocycle_m]
  port :dec_block_store_b => [:tlu, :lsu_block_store_b]
  port :lsu_dcmh_err_g => [:tlu, :lsu_dcmh_err_g]
  port :lsu_dcvp_err_g => [:tlu, :lsu_dcvp_err_g]
  port :lsu_dctp_err_g => [:tlu, :lsu_dctp_err_g]
  port :lsu_dcdp_err_g => [:tlu, :lsu_dcdp_err_g]
  port :lsu_dcl2c_err_g => [:tlu, :lsu_dcl2c_err_g]
  port :lsu_dcl2u_err_g => [:tlu, :lsu_dcl2u_err_g]
  port :lsu_dcl2nd_err_g => [:tlu, :lsu_dcl2nd_err_g]
  port :lsu_dcsoc_err_g => [:tlu, :lsu_dcsoc_err_g]
  port :lsu_dcerr_tid_g => [:tlu, :lsu_dcerr_tid_g]
  port :lsu_dcerr_sfar_g => [:tlu, :lsu_dcerr_sfar_g]
  port :lsu_sbdlc_err_g => [:tlu, :lsu_sbdlc_err_g]
  port :lsu_sbdlu_err_g => [:tlu, :lsu_sbdlu_err_g]
  port :lsu_sbdpc_err_g => [:tlu, :lsu_sbdpc_err_g]
  port :lsu_sbdpu_err_g => [:tlu, :lsu_sbdpu_err_g]
  port :lsu_sbapp_err_g => [:tlu, :lsu_sbapp_err_g]
  port :lsu_sbdiou_err_g => [:tlu, :lsu_sbdiou_err_g]
  port :lsu_stberr_tid_g => [:tlu, :lsu_stberr_tid_g]
  port :lsu_stberr_index_g => [:tlu, :lsu_stberr_index_g]
  port :lsu_stberr_priv_g => [:tlu, :lsu_stberr_priv_g]
  port :lsu_stb_flush_g => [:tlu, :lsu_stb_flush_g]
  port :lsu_dttp_err_b => [:tlu, :lsu_dttp_err_b]
  port :lsu_dtdp_err_b => [:tlu, :lsu_dtdp_err_b]
  port :lsu_dtmh_err_b => [:tlu, :lsu_dtmh_err_b]
  port :lsu_perfmon_trap_b => [:tlu, :lsu_perfmon_trap_b]
  port :lsu_perfmon_trap_g => [:tlu, :lsu_perfmon_trap_g]
  port :lsu_mmu_va_b => [:tlu, :lsu_va_b]
  port :lsu_ext_interrupt => [:tlu, :lsu_ext_interrupt]
  port :lsu_ext_int_type => [:tlu, :lsu_ext_int_type]
  port :lsu_ext_int_vec => [:tlu, :lsu_ext_int_vec]
  port :lsu_ext_int_tid => [:tlu, :lsu_ext_int_tid]
  port :tlu_l15_spc_data1 => [:tlu, :l15_spc_data1]
  port :l15_spc_cpkt => [:tlu, :l15_spc_cpkt]
  port :l15_mmu_valid => [:tlu, :l15_spc_valid]
  port :lsu_asi_error_inject => [:tlu, :lsu_asi_error_inject]
  port :lsu_rngf_cdbus => [:tlu, :lsu_rngf_cdbus]
  port :fgu_pdist_beat2_fx1 => [:tlu, :fgu_pdist_beat2_fx1]
  port :fgu_predict_fx2 => [:tlu, :fgu_predict_fx2]
  port :fgu_cecc_fx2_rep1 => [:tlu, :fgu_cecc_fx2]
  port :fgu_uecc_fx2_rep1 => [:tlu, :fgu_uecc_fx2]
  port :fgu_ecc_addr_fx2 => [:tlu, :fgu_ecc_addr_fx2]
  port :fgu_ecc_check_fx2 => [:tlu, :fgu_ecc_check_fx2]
  port :fgu_fpx_ieee_trap_fw => [:tlu, :fgu_fpx_ieee_trap_fw]
  port :fgu_fpd_ieee_trap_fw => [:tlu, :fgu_fpd_ieee_trap_fw]
  port :fgu_fpx_unfin_fw => [:tlu, :fgu_fpx_unfin_fw]
  port :fgu_fpx_trap_tid_fw => [:tlu, :fgu_fpx_trap_tid_fw]
  port :fgu_fpd_unfin_fw => [:tlu, :fgu_fpd_unfin_fw]
  port :fgu_fpd_idiv0_trap_fw => [:tlu, :fgu_fpd_idiv0_trap_fw]
  port :fgu_fpd_trap_tid_fw => [:tlu, :fgu_fpd_trap_tid_fw]
  port :mmu_hw_tw_enable => [:tlu, :mmu_hw_tw_enable]
  port :mmu_write_itlb => [:tlu, :mmu_write_itlb]
  port :mmu_reload_done => [:tlu, :mmu_reload_done]
  port :mmu_i_unauth_access => [:tlu, :mmu_i_unauth_access]
  port :mmu_i_tsb_miss => [:tlu, :mmu_i_tsb_miss]
  port :mmu_d_tsb_miss => [:tlu, :mmu_d_tsb_miss]
  port :mmu_i_tte_outofrange => [:tlu, :mmu_i_tte_outofrange]
  port :mmu_d_tte_outofrange => [:tlu, :mmu_d_tte_outofrange]
  port :mmu_itte_tag_data => [:tlu, :mmu_itte_tag_data]
  port :mmu_asi_data => [:tlu, :mmu_asi_data]
  port :mmu_asi_read => [:tlu, :mmu_asi_read]
  port :mmu_dae_req => [:tlu, :mmu_dae_req]
  port :mmu_dae_tid => [:tlu, :mmu_dae_tid]
  port :mmu_asi_cecc => [:tlu, :mmu_asi_cecc]
  port :mmu_asi_uecc => [:tlu, :mmu_asi_uecc]
  port :mmu_asi_tid => [:tlu, :mmu_asi_tid]
  port :mmu_asi_index => [:tlu, :mmu_asi_index]
  port :mmu_asi_mra_not_sca => [:tlu, :mmu_asi_mra_not_sca]
  port :mmu_i_l2cerr => [:tlu, :mmu_i_l2cerr]
  port :mmu_d_l2cerr => [:tlu, :mmu_d_l2cerr]
  port :mmu_i_eccerr => [:tlu, :mmu_i_eccerr]
  port :mmu_d_eccerr => [:tlu, :mmu_d_eccerr]
  port :mmu_thr0_err_type => [:tlu, :mmu_thr0_err_type]
  port :mmu_thr1_err_type => [:tlu, :mmu_thr1_err_type]
  port :mmu_thr2_err_type => [:tlu, :mmu_thr2_err_type]
  port :mmu_thr3_err_type => [:tlu, :mmu_thr3_err_type]
  port :mmu_thr4_err_type => [:tlu, :mmu_thr4_err_type]
  port :mmu_thr5_err_type => [:tlu, :mmu_thr5_err_type]
  port :mmu_thr6_err_type => [:tlu, :mmu_thr6_err_type]
  port :mmu_thr7_err_type => [:tlu, :mmu_thr7_err_type]
  port :mmu_thr0_err_index => [:tlu, :mmu_thr0_err_index]
  port :mmu_thr1_err_index => [:tlu, :mmu_thr1_err_index]
  port :mmu_thr2_err_index => [:tlu, :mmu_thr2_err_index]
  port :mmu_thr3_err_index => [:tlu, :mmu_thr3_err_index]
  port :mmu_thr4_err_index => [:tlu, :mmu_thr4_err_index]
  port :mmu_thr5_err_index => [:tlu, :mmu_thr5_err_index]
  port :mmu_thr6_err_index => [:tlu, :mmu_thr6_err_index]
  port :mmu_thr7_err_index => [:tlu, :mmu_thr7_err_index]
  port :tlu_spu_pmu_ma_busy => [:tlu, :spu_pmu_ma_busy]
  port :spu_tlu_cwq_busy => [:tlu, :spu_tlu_cwq_busy]
  port :spu_tlu_mamu_err_req => [:tlu, :spu_tlu_mamu_err_req]
  port :spu_tlu_ma_int_req => [:tlu, :spu_tlu_ma_int_req]
  port :spu_tlu_cwq_int_req => [:tlu, :spu_tlu_cwq_int_req]
  port :spu_tlu_l2_error => [:tlu, :spu_tlu_l2_error]
  port :pmu_tlu_trap_m => [:tlu, :pmu_tlu_trap_m]
  port :pmu_tlu_debug_event => [:tlu, :pmu_tlu_debug_event]
  port [:tlu, :scan_out] => :tlu_scanout
  port [:tlu, :wmr_scan_out] => :tlu_wmr_scanout
  port [:tlu, :spc_shscan_scan_out] => :spc_shscan_scan_out_buf
  port [:tlu, :tlu_core_running_status] => :tlu_tlu_core_running_status
  port [:tlu, :tlu_ss_complete] => :tlu_ss_complete
  port [:tlu, :tlu_hardstop_request] => :tlu_hardstop_request
  port [:tlu, :tlu_softstop_request] => :tlu_softstop_request
  port [:tlu, :tlu_trigger_pulse] => :tlu_trigger_pulse
  port [:tlu, :tlu_dbg_instr_cmt_grp0] => :tlu_tlu_dbg_instr_cmt_grp0
  port [:tlu, :tlu_dbg_instr_cmt_grp1] => :tlu_tlu_dbg_instr_cmt_grp1
  port [:tlu, :tlu_flush_ifu] => :tlu_tlu_flush_ifu
  port [:tlu, :tlu_window_block] => :tlu_tlu_window_block
  port [:tlu, :tlu_retry_state] => :tlu_tlu_retry_state
  port [:tlu, :tlu_halted] => :tlu_tlu_halted
  port [:tlu, :tlu_pc_0_d] => :tlu_tlu_pc_0_d
  port [:tlu, :tlu_pc_1_d] => :tlu_tlu_pc_1_d
  port [:tlu, :tlu_flush_exu_b] => :tlu_tlu_flush_exu_b
  port [:tlu, :tlu_ccr_0] => :tlu_tlu_ccr_0
  port [:tlu, :tlu_ccr_1] => :tlu_tlu_ccr_1
  port [:tlu, :tlu_cwp_0] => :tlu_tlu_cwp_0
  port [:tlu, :tlu_cwp_1] => :tlu_tlu_cwp_1
  port [:tlu, :tlu_ccr_cwp_0_valid] => :tlu_ccr_cwp_0_valid
  port [:tlu, :tlu_ccr_cwp_1_valid] => :tlu_ccr_cwp_1_valid
  port [:tlu, :tlu_ccr_cwp_0_tid] => :tlu_tlu_ccr_cwp_0_tid
  port [:tlu, :tlu_ccr_cwp_1_tid] => :tlu_tlu_ccr_cwp_1_tid
  port [:tlu, :tlu_gl0] => :tlu_tlu_gl0
  port [:tlu, :tlu_gl1] => :tlu_tlu_gl1
  port [:tlu, :tlu_gl2] => :tlu_tlu_gl2
  port [:tlu, :tlu_gl3] => :tlu_tlu_gl3
  port [:tlu, :tlu_gl4] => :tlu_tlu_gl4
  port [:tlu, :tlu_gl5] => :tlu_tlu_gl5
  port [:tlu, :tlu_gl6] => :tlu_tlu_gl6
  port [:tlu, :tlu_gl7] => :tlu_tlu_gl7
  port [:tlu, :tlu_itlb_bypass_e] => :tlu_tlu_itlb_bypass_e
  port [:tlu, :tlu_flush_lsu_b] => :tlu_flush_lsu_b
  port [:tlu, :tlu_flush_fgu_b] => :tlu_flush_fgu_b
  port [:tlu, :tlu_trap_pc_0] => :tlu_tlu_trap_pc_0
  port [:tlu, :tlu_trap_pc_0_valid] => :tlu_trap_pc_0_valid
  port [:tlu, :tlu_trap_0_tid] => :tlu_tlu_trap_0_tid
  port [:tlu, :tlu_trap_pc_1] => :tlu_tlu_trap_pc_1
  port [:tlu, :tlu_trap_pc_1_valid] => :tlu_trap_pc_1_valid
  port [:tlu, :tlu_trap_1_tid] => :tlu_tlu_trap_1_tid
  port [:tlu, :tlu_retry] => :tlu_tlu_retry
  port [:tlu, :tlu_ifu_invalidate] => :tlu_tlu_ifu_invalidate
  port [:tlu, :tlu_itlb_reload] => :tlu_tlu_itlb_reload
  port [:tlu, :tlu_itlb_bypass] => :tlu_tlu_itlb_bypass
  port [:tlu, :tlu_release_tte] => :tlu_tlu_release_tte
  port [:tlu, :tlu_rngf_cdbus] => :tlu_tlu_rngf_cdbus
  port [:tlu, :tlu_rngf_cdbus_error] => :tlu_rngf_cdbus_error
  port [:tlu, :tlu_asi_0] => :tlu_tlu_asi_0
  port [:tlu, :tlu_asi_1] => :tlu_tlu_asi_1
  port [:tlu, :tlu_asi_0_valid] => :tlu_asi_0_valid
  port [:tlu, :tlu_asi_1_valid] => :tlu_asi_1_valid
  port [:tlu, :tlu_asi_0_tid] => :tlu_tlu_asi_0_tid
  port [:tlu, :tlu_asi_1_tid] => :tlu_tlu_asi_1_tid
  port [:tlu, :tlu_tl_gt_0] => :tlu_tlu_tl_gt_0
  port [:tlu, :tlu_lsu_clear_ctl_reg_] => :tlu_tlu_lsu_clear_ctl_reg_
  port [:tlu, :tlu_load_i_tag_access_p] => :tlu_tlu_load_i_tag_access_p
  port [:tlu, :tlu_load_i_tag_access_n] => :tlu_tlu_load_i_tag_access_n
  port [:tlu, :tlu_load_d_tag_access] => :tlu_tlu_load_d_tag_access
  port [:tlu, :tlu_load_d_tag_access_r] => :tlu_tlu_load_d_tag_access_r
  port [:tlu, :tlu_npc_w] => :tlu_tlu_npc_w
  port [:tlu, :tlu_pc_0_w] => :tlu_tlu_pc_0_w
  port [:tlu, :tlu_pc_1_w] => :tlu_tlu_pc_1_w
  port [:tlu, :tlu_iht_request] => :tlu_tlu_iht_request
  port [:tlu, :tlu_dht_request] => :tlu_tlu_dht_request
  port [:tlu, :tlu_mmu_tl_gt_0] => :tlu_tlu_mmu_tl_gt_0
  port [:tlu, :tlu_flush_pmu_b] => :tlu_tlu_flush_pmu_b
  port [:tlu, :tlu_flush_pmu_w] => :tlu_tlu_flush_pmu_w
  port [:tlu, :tlu_pmu_trap_taken] => :tlu_tlu_pmu_trap_taken
  port [:tlu, :tlu_pmu_trap_mask_e] => :tlu_tlu_pmu_trap_mask_e
  port [:tlu, :tlu_lsu_hpstate_hpriv] => :tlu_tlu_lsu_hpstate_hpriv
  port [:tlu, :tlu_lsu_pstate_priv] => :tlu_tlu_lsu_pstate_priv
  port [:tlu, :tlu_ifu_hpstate_hpriv] => :tlu_tlu_ifu_hpstate_hpriv
  port [:tlu, :tlu_ifu_pstate_priv] => :tlu_tlu_ifu_pstate_priv
  port [:tlu, :tlu_pmu_hpstate_hpriv] => :tlu_tlu_pmu_hpstate_hpriv
  port [:tlu, :tlu_pmu_pstate_priv] => :tlu_tlu_pmu_pstate_priv
  port [:tlu, :tlu_dec_hpstate_hpriv] => :tlu_tlu_dec_hpstate_hpriv
  port [:tlu, :tlu_dec_pstate_priv] => :tlu_tlu_dec_pstate_priv
  port [:tlu, :tlu_dec_pstate_pef] => :tlu_tlu_dec_pstate_pef
  port [:tlu, :tlu_pstate_cle] => :tlu_tlu_pstate_cle
  port [:tlu, :tlu_pstate_am] => :tlu_tlu_pstate_am
  port [:tlu, :tlu_cerer_ittp] => :tlu_cerer_ittp
  port [:tlu, :tlu_cerer_itdp] => :tlu_cerer_itdp
  port [:tlu, :tlu_cerer_ittm] => :tlu_cerer_ittm
  port [:tlu, :tlu_cerer_hwtwmu] => :tlu_cerer_hwtwmu
  port [:tlu, :tlu_cerer_hwtwl2] => :tlu_cerer_hwtwl2
  port [:tlu, :tlu_cerer_icl2c] => :tlu_cerer_icl2c
  port [:tlu, :tlu_cerer_icl2u] => :tlu_cerer_icl2u
  port [:tlu, :tlu_cerer_icl2nd] => :tlu_cerer_icl2nd
  port [:tlu, :tlu_cerer_irf] => :tlu_cerer_irf
  port [:tlu, :tlu_cerer_frf] => :tlu_cerer_frf
  port [:tlu, :tlu_cerer_dttp] => :tlu_cerer_dttp
  port [:tlu, :tlu_cerer_dttm] => :tlu_cerer_dttm
  port [:tlu, :tlu_cerer_dtdp] => :tlu_cerer_dtdp
  port [:tlu, :tlu_cerer_dcl2c] => :tlu_cerer_dcl2c
  port [:tlu, :tlu_cerer_dcl2u] => :tlu_cerer_dcl2u
  port [:tlu, :tlu_cerer_dcl2nd] => :tlu_cerer_dcl2nd
  port [:tlu, :tlu_cerer_sbdlc] => :tlu_cerer_sbdlc
  port [:tlu, :tlu_cerer_sbdlu] => :tlu_cerer_sbdlu
  port [:tlu, :tlu_cerer_mrau] => :tlu_cerer_mrau
  port [:tlu, :tlu_cerer_scac] => :tlu_cerer_scac
  port [:tlu, :tlu_cerer_scau] => :tlu_cerer_scau
  port [:tlu, :tlu_cerer_sbapp] => :tlu_cerer_sbapp
  port [:tlu, :tlu_cerer_l2c_socc] => :tlu_cerer_l2c_socc
  port [:tlu, :tlu_cerer_l2u_socu] => :tlu_cerer_l2u_socu
  port [:tlu, :tlu_cerer_icvp] => :tlu_cerer_icvp
  port [:tlu, :tlu_cerer_ictp] => :tlu_cerer_ictp
  port [:tlu, :tlu_cerer_ictm] => :tlu_cerer_ictm
  port [:tlu, :tlu_cerer_icdp] => :tlu_cerer_icdp
  port [:tlu, :tlu_cerer_dcvp] => :tlu_cerer_dcvp
  port [:tlu, :tlu_cerer_dctp] => :tlu_cerer_dctp
  port [:tlu, :tlu_cerer_dctm] => :tlu_cerer_dctm
  port [:tlu, :tlu_cerer_dcdp] => :tlu_cerer_dcdp
  port [:tlu, :tlu_cerer_sbdpc] => :tlu_cerer_sbdpc
  port [:tlu, :tlu_cerer_sbdpu] => :tlu_cerer_sbdpu
  port [:tlu, :tlu_cerer_mamu] => :tlu_cerer_mamu
  port [:tlu, :tlu_cerer_mal2c] => :tlu_cerer_mal2c
  port [:tlu, :tlu_cerer_mal2u] => :tlu_cerer_mal2u
  port [:tlu, :tlu_cerer_mal2nd] => :tlu_cerer_mal2nd
  port [:tlu, :tlu_cerer_cwql2c] => :tlu_cerer_cwql2c
  port [:tlu, :tlu_cerer_cwql2u] => :tlu_cerer_cwql2u
  port [:tlu, :tlu_cerer_cwql2nd] => :tlu_cerer_cwql2nd
  port [:tlu, :tlu_cerer_sbdiou] => :tlu_cerer_sbdiou
  port [:tlu, :tlu_ceter_pscce] => :tlu_tlu_ceter_pscce
  port [:tlu, :tlu_tag_access_tid_0_b] => :tlu_tlu_tag_access_tid_0_b
  port [:tlu, :tlu_i_tag_access_0_b] => :tlu_i_tag_access_0_b
  port [:tlu, :tlu_d_tag_access_0_b] => :tlu_d_tag_access_0_b
  port [:tlu, :tlu_tag_access_tid_1_b] => :tlu_tlu_tag_access_tid_1_b
  port [:tlu, :tlu_i_tag_access_1_b] => :tlu_i_tag_access_1_b
  port [:tlu, :tlu_d_tag_access_1_b] => :tlu_d_tag_access_1_b
  port [:tlu, :tlu_mbi_tsa0_fail] => :tlu_mbi_tsa0_fail
  port [:tlu, :tlu_mbi_tsa1_fail] => :tlu_mbi_tsa1_fail
  port [:tlu, :tlu_mbi_tca_fail] => :tlu_mbi_tca_fail
  port [:tlu, :tlu_spec_enable] => :tlu_tlu_spec_enable

  instance :lsu, Lsu
  port :l2clk => [:lsu, :l2clk]
  port :msf0_scanout => [:lsu, :scan_in]
  port :fgu_wmr_scanout => [:lsu, :wmr_scan_in]
  port :pce_ov_br => [:lsu, :tcu_pce_ov]
  port :spc_aclk_wmr_br => [:lsu, :spc_aclk_wmr]
  port :spc_aclk_br => [:lsu, :spc_aclk]
  port :spc_bclk_br => [:lsu, :spc_bclk]
  port :lb_scan_en_br => [:lsu, :tcu_scan_en]
  port :clk_array_wr_inhibit => [:lsu, :tcu_array_wr_inhibit]
  port :lb_se_sc_in => [:lsu, :tcu_se_scancollar_in]
  port :lb_se_sc_out => [:lsu, :tcu_se_scancollar_out]
  port :lb_scan_en_wmr => [:lsu, :lb_scan_en_wmr]
  port [:lsu, :scan_out] => :lsu_scanout
  port [:lsu, :wmr_scan_out] => :lsu_wmr_scanout
  port :const_cpuid => [:lsu, :const_cpuid]
  port :ifu_lsu_if_vld => [:lsu, :ifu_lsu_if_vld]
  port :ifu_lsu_if_tid => [:lsu, :ifu_lsu_if_tid]
  port :ifu_lsu_if_addr => [:lsu, :ifu_lsu_if_addr]
  port [:lsu, :lsu_ifu_ctxt_data] => :lsu_lsu_ifu_ctxt_data
  port [:lsu, :lsu_ifu_tid_w] => :lsu_lsu_ifu_tid_w
  port [:lsu, :lsu_ifu_wr_p0ctxt] => :lsu_ifu_wr_p0ctxt
  port [:lsu, :lsu_ifu_wr_p1ctxt] => :lsu_ifu_wr_p1ctxt
  port [:lsu, :lsu_ifu_wr_pid] => :lsu_ifu_wr_pid
  port [:lsu, :lsu_immu_enable] => :lsu_lsu_immu_enable
  port [:lsu, :lsu_ic_enable] => :lsu_lsu_ic_enable
  port [:lsu, :lsu_ifu_ld_index] => :lsu_lsu_ifu_ld_index
  port [:lsu, :lsu_ifu_direct_map] => :lsu_ifu_direct_map
  port [:lsu, :lsu_ifu_no_miss] => :lsu_lsu_ifu_no_miss
  port [:lsu, :lsu_cpx_data] => :lsu_lsu_cpx_data
  port [:lsu, :lsu_cpx_cpkt] => :lsu_lsu_cpx_cpkt
  port [:lsu, :lsu_cpx_valid] => :lsu_cpx_valid
  port :dec_lsu_tg_d => [:lsu, :dec_lsu_tg_d]
  port :dec_ld_inst_d => [:lsu, :dec_ld_inst_d]
  port :dec_ld_inst_e => [:lsu, :dec_ld_inst_e]
  port :dec_st_inst_e => [:lsu, :dec_st_inst_e]
  port :dec_fpldst_inst_e => [:lsu, :dec_fpldst_inst_e]
  port :dec_fsr_ldst_e => [:lsu, :dec_fsr_ldst_e]
  port :dec_ldst_dbl_e => [:lsu, :dec_ldst_dbl_e]
  port :dec_pref_inst_e => [:lsu, :dec_pref_inst_e]
  port :dec_flush_inst_e => [:lsu, :dec_flush_inst_e]
  port :dec_memstbar_inst_e => [:lsu, :dec_memstbar_inst_e]
  port :dec_sr_inst_e => [:lsu, :dec_sr_inst_e]
  port :dec_pr_inst_e => [:lsu, :dec_pr_inst_e]
  port :dec_hpr_inst_e => [:lsu, :dec_hpr_inst_e]
  port :dec_casa_inst_e => [:lsu, :dec_casa_inst_e]
  port :dec_ldstub_inst_e => [:lsu, :dec_ldstub_inst_e]
  port :dec_swap_inst_e => [:lsu, :dec_swap_inst_e]
  port :dec_altspace_d => [:lsu, :dec_altspace_d]
  port :dec_sign_ext_e => [:lsu, :dec_sign_ext_e]
  port :dec_ldst_sz_e => [:lsu, :dec_ldst_sz_e]
  port :dec_lsu_rd_e => [:lsu, :dec_lsu_rd_e]
  port :dec_sraddr_e => [:lsu, :dec_sraddr_e]
  port :dec_imm_asi_vld_d => [:lsu, :dec_imm_asi_vld_d]
  port :dec_imm_asi_d => [:lsu, :dec_imm_asi_d]
  port :dec_frf_r2_addr_e => [:lsu, :dec_frf_r2_addr_e]
  port :dec_flush_lm => [:lsu, :dec_flush_lm]
  port :dec_flush_lb => [:lsu, :dec_flush_lb]
  port :dec_lsu_tid0_d => [:lsu, :dec_lsu_tid0_d]
  port :dec_lsu_tid1_d => [:lsu, :dec_lsu_tid1_d]
  port [:lsu, :lsu_block_store_stall] => :lsu_block_store_stall
  port [:lsu, :lsu_block_store_rd] => :lsu_lsu_block_store_rd
  port [:lsu, :lsu_block_store_tid] => :lsu_lsu_block_store_tid
  port [:lsu, :lsu_cpq_stall] => :lsu_cpq_stall
  port [:lsu, :lsu_sync] => :lsu_lsu_sync
  port [:lsu, :lsu_complete] => :lsu_lsu_complete
  port [:lsu, :lsu_stb_alloc] => :lsu_lsu_stb_alloc
  port [:lsu, :lsu_stb_dealloc] => :lsu_lsu_stb_dealloc
  port [:lsu, :lsu_block_store_kill] => :lsu_lsu_block_store_kill
  port :tlu_flush_lsu_b => [:lsu, :tlu_flush_lsu_b]
  port :tlu_pstate_cle => [:lsu, :tlu_pstate_cle]
  port :tlu_asi_0 => [:lsu, :tlu_asi_0]
  port :tlu_asi_1 => [:lsu, :tlu_asi_1]
  port :tlu_asi_0_tid => [:lsu, :tlu_asi_0_tid]
  port :tlu_asi_1_tid => [:lsu, :tlu_asi_1_tid]
  port :tlu_asi_0_valid => [:lsu, :tlu_asi_0_valid]
  port :tlu_asi_1_valid => [:lsu, :tlu_asi_1_valid]
  port :tlu_lsu_hpstate_hpriv => [:lsu, :tlu_lsu_hpstate_hpriv]
  port :tlu_lsu_pstate_priv => [:lsu, :tlu_lsu_pstate_priv]
  port :tlu_tl_gt_0 => [:lsu, :tlu_tl_gt_0]
  port :tlu_lsu_clear_ctl_reg_ => [:lsu, :tlu_lsu_clear_ctl_reg_]
  port :lsu_tlu_tte => [:lsu, :tlu_tte]
  port :tlu_cerer_dttp => [:lsu, :tlu_cerer_dttp]
  port :tlu_cerer_dttm => [:lsu, :tlu_cerer_dttm]
  port :tlu_cerer_dtdp => [:lsu, :tlu_cerer_dtdp]
  port :tlu_cerer_dcvp => [:lsu, :tlu_cerer_dcvp]
  port :tlu_cerer_dctp => [:lsu, :tlu_cerer_dctp]
  port :tlu_cerer_dctm => [:lsu, :tlu_cerer_dctm]
  port :tlu_cerer_dcdp => [:lsu, :tlu_cerer_dcdp]
  port :tlu_cerer_dcl2c => [:lsu, :tlu_cerer_dcl2c]
  port :tlu_cerer_dcl2u => [:lsu, :tlu_cerer_dcl2u]
  port :tlu_cerer_dcl2nd => [:lsu, :tlu_cerer_dcl2nd]
  port :tlu_cerer_sbdlc => [:lsu, :tlu_cerer_sbdlc]
  port :tlu_cerer_sbdlu => [:lsu, :tlu_cerer_sbdlu]
  port :tlu_cerer_sbapp => [:lsu, :tlu_cerer_sbapp]
  port :tlu_cerer_sbdiou => [:lsu, :tlu_cerer_sbdiou]
  port :tlu_cerer_sbdpc => [:lsu, :tlu_cerer_sbdpc]
  port :tlu_cerer_sbdpu => [:lsu, :tlu_cerer_sbdpu]
  port :tlu_cerer_l2c_socc => [:lsu, :tlu_cerer_l2c_socc]
  port :tlu_cerer_l2u_socu => [:lsu, :tlu_cerer_l2u_socu]
  port [:lsu, :lsu_stb_empty] => :lsu_lsu_stb_empty
  port [:lsu, :lsu_trap_flush] => :lsu_lsu_trap_flush
  port [:lsu, :lsu_tlb_bypass_b] => :lsu_tlb_bypass_b
  port [:lsu, :lsu_tlb_real_b] => :lsu_tlb_real_b
  port [:lsu, :lsu_align_b] => :lsu_align_b
  port [:lsu, :lsu_lddf_align_b] => :lsu_lddf_align_b
  port [:lsu, :lsu_stdf_align_b] => :lsu_stdf_align_b
  port [:lsu, :lsu_dae_invalid_asi_b] => :lsu_dae_invalid_asi_b
  port [:lsu, :lsu_dae_nc_page_b] => :lsu_dae_nc_page_b
  port [:lsu, :lsu_dae_nfo_page_b] => :lsu_dae_nfo_page_b
  port [:lsu, :lsu_dae_priv_viol_b] => :lsu_dae_priv_viol_b
  port [:lsu, :lsu_dae_so_page] => :lsu_dae_so_page
  port [:lsu, :lsu_priv_action_b] => :lsu_priv_action_b
  port [:lsu, :lsu_va_watchpoint_b] => :lsu_va_watchpoint_b
  port [:lsu, :lsu_pa_watchpoint_b] => :lsu_pa_watchpoint_b
  port [:lsu, :lsu_tlb_miss_b_] => :lsu_tlb_miss_b_
  port [:lsu, :lsu_illegal_inst_b] => :lsu_illegal_inst_b
  port [:lsu, :lsu_daccess_prot_b] => :lsu_daccess_prot_b
  port [:lsu, :lsu_perfmon_trap_b] => :lsu_perfmon_trap_b
  port [:lsu, :lsu_perfmon_trap_g] => :lsu_perfmon_trap_g
  port [:lsu, :lsu_priv_action_g] => :lsu_priv_action_g
  port [:lsu, :lsu_tid_g] => :lsu_lsu_tid_g
  port [:lsu, :lsu_tlu_dsfsr_ct_b] => :lsu_lsu_tlu_dsfsr_ct_b
  port [:lsu, :lsu_sync_inst_b] => :lsu_sync_inst_b
  port [:lsu, :lsu_tlu_twocycle_m] => :lsu_tlu_twocycle_m
  port [:lsu, :lsu_asi_error_inject] => :lsu_lsu_asi_error_inject
  port [:lsu, :lsu_dcmh_err_g] => :lsu_dcmh_err_g
  port [:lsu, :lsu_dcvp_err_g] => :lsu_dcvp_err_g
  port [:lsu, :lsu_dctp_err_g] => :lsu_dctp_err_g
  port [:lsu, :lsu_dcdp_err_g] => :lsu_dcdp_err_g
  port [:lsu, :lsu_dcl2c_err_g] => :lsu_dcl2c_err_g
  port [:lsu, :lsu_dcl2u_err_g] => :lsu_dcl2u_err_g
  port [:lsu, :lsu_dcl2nd_err_g] => :lsu_dcl2nd_err_g
  port [:lsu, :lsu_dcsoc_err_g] => :lsu_dcsoc_err_g
  port [:lsu, :lsu_dcerr_tid_g] => :lsu_lsu_dcerr_tid_g
  port [:lsu, :lsu_dcerr_sfar_g] => :lsu_lsu_dcerr_sfar_g
  port [:lsu, :lsu_sbdlc_err_g] => :lsu_sbdlc_err_g
  port [:lsu, :lsu_sbdlu_err_g] => :lsu_sbdlu_err_g
  port [:lsu, :lsu_sbdpc_err_g] => :lsu_sbdpc_err_g
  port [:lsu, :lsu_sbdpu_err_g] => :lsu_sbdpu_err_g
  port [:lsu, :lsu_sbapp_err_g] => :lsu_sbapp_err_g
  port [:lsu, :lsu_sbdiou_err_g] => :lsu_sbdiou_err_g
  port [:lsu, :lsu_stberr_tid_g] => :lsu_lsu_stberr_tid_g
  port [:lsu, :lsu_stberr_index_g] => :lsu_lsu_stberr_index_g
  port [:lsu, :lsu_stberr_priv_g] => :lsu_lsu_stberr_priv_g
  port [:lsu, :lsu_stb_flush_g] => :lsu_stb_flush_g
  port [:lsu, :lsu_dttp_err_b] => :lsu_dttp_err_b
  port [:lsu, :lsu_dtdp_err_b] => :lsu_dtdp_err_b
  port [:lsu, :lsu_dtmh_err_b] => :lsu_dtmh_err_b
  port [:lsu, :lsu_ext_interrupt] => :lsu_ext_interrupt
  port [:lsu, :lsu_ext_int_type] => :lsu_lsu_ext_int_type
  port [:lsu, :lsu_ext_int_vec] => :lsu_lsu_ext_int_vec
  port [:lsu, :lsu_ext_int_tid] => :lsu_lsu_ext_int_tid
  port :mmu_dtlb_reload => [:lsu, :mmu_dtlb_reload]
  port [:lsu, :lsu_mmu_va_b] => :lsu_lsu_mmu_va_b
  port [:lsu, :lsu_context_b] => :lsu_lsu_context_b
  port :exu_lsu_rs2_e => [:lsu, :exu_lsu_rs2_e]
  port :exu_lsu_address_e => [:lsu, :exu_lsu_address_e]
  port :exu_lsu_store_data_e => [:lsu, :exu_lsu_store_data_e]
  port :exu_lsu_va_error_m => [:lsu, :exu_lsu_va_error_m]
  port :exu_ecc_m => [:lsu, :exu_ecc_m]
  port [:lsu, :lsu_exu_ld_data_b] => :lsu_lsu_exu_ld_data_b
  port [:lsu, :lsu_exu_ld_vld_w] => :lsu_exu_ld_vld_w
  port [:lsu, :lsu_exu_ld_b] => :lsu_exu_ld_b
  port [:lsu, :lsu_exu_rd_m] => :lsu_lsu_exu_rd_m
  port [:lsu, :lsu_exu_tid_m] => :lsu_lsu_exu_tid_m
  port [:lsu, :lsu_exu_address_e] => :lsu_lsu_exu_address_e
  port [:lsu, :lsu_sel_lsu_addr_e] => :lsu_sel_lsu_addr_e
  port :fgu_lsu_fst_data_fx1 => [:lsu, :fgu_lsu_fst_data_fx1]
  port :fgu_fst_ecc_error_fx2 => [:lsu, :fgu_fst_ecc_error_fx2]
  port :fgu_fdiv_stall => [:lsu, :fgu_fdiv_stall]
  port [:lsu, :lsu_fgu_fld_data_b] => :lsu_lsu_fgu_fld_data_b
  port [:lsu, :lsu_fgu_fld_vld_w] => :lsu_fgu_fld_vld_w
  port [:lsu, :lsu_fgu_fld_b] => :lsu_fgu_fld_b
  port [:lsu, :lsu_fgu_fld_addr_b] => :lsu_lsu_fgu_fld_addr_b
  port [:lsu, :lsu_fgu_fld_tid_b] => :lsu_lsu_fgu_fld_tid_b
  port [:lsu, :lsu_fgu_fld_32b_b] => :lsu_fgu_fld_32b_b
  port [:lsu, :lsu_fgu_fld_odd32b_b] => :lsu_fgu_fld_odd32b_b
  port [:lsu, :lsu_fgu_fsr_load_b] => :lsu_fgu_fsr_load_b
  port [:lsu, :lsu_fgu_exception_w] => :lsu_fgu_exception_w
  port [:lsu, :lsu_block_store_m] => :lsu_block_store_m
  port [:lsu, :lsu_frf_read_pending] => :lsu_frf_read_pending
  port :pmu_lsu_dcmiss_trap_m => [:lsu, :pmu_lsu_dcmiss_trap_m]
  port :pmu_lsu_dtmiss_trap_m => [:lsu, :pmu_lsu_dtmiss_trap_m]
  port :pmu_lsu_l2dmiss_trap_m => [:lsu, :pmu_lsu_l2dmiss_trap_m]
  port [:lsu, :lsu_pmu_mem_type_b] => :lsu_lsu_pmu_mem_type_b
  port :l15_lsu_grant => [:lsu, :l15_lsu_grant]
  port [:lsu, :lsu_l15_lock] => :lsu_l15_lock
  port [:lsu, :lsu_l15_valid] => :lsu_l15_valid
  port [:lsu, :lsu_l15_addr] => :lsu_lsu_l15_addr
  port [:lsu, :lsu_l15_cpkt] => :lsu_lsu_l15_cpkt
  port [:lsu, :lsu_l15_data] => :lsu_lsu_l15_data
  port :cpx_spc_data_cx_rep0 => [:lsu, :cpx_spc_data_cx]
  port :tlu_rngf_cdbus => [:lsu, :tlu_rngf_cdbus]
  port :tlu_rngf_cdbus_error => [:lsu, :tlu_rngf_cdbus_error]
  port :exu1_rngl_cdbus => [:lsu, :rngl_lsu_cdbus]
  port [:lsu, :lsu_rngf_cdbus] => :lsu_lsu_rngf_cdbus
  port [:lsu, :lsu_rngl_cdbus] => :lsu_lsu_rngl_cdbus
  port :lb_lbist_running => [:lsu, :lbist_run]
  port :lsu_mbi_addr => [:lsu, :mbi_addr]
  port :mb0_run => [:lsu, :mbi_run]
  port :mb0_write_data => [:lsu, :mbi_wdata]
  port :mbi_ptag_data => [:lsu, :mbi_ptag_data]
  port :lsu_mbi_cmpsel => [:lsu, :mbi_cmpsel]
  port :mb0_dca_read_en => [:lsu, :mbi_dca_read_en]
  port :mb0_dca_write_en => [:lsu, :mbi_dca_write_en]
  port [:lsu, :lsu_mbi_dca_fail] => :lsu_mbi_dca_fail
  port :mb0_dta_read_en => [:lsu, :mbi_dta_read_en]
  port :mb0_dta_write_en => [:lsu, :mbi_dta_write_en]
  port [:lsu, :lsu_mbi_dta_fail] => :lsu_mbi_dta_fail
  port :mb0_dva_read_en => [:lsu, :mbi_dva_read_en]
  port :mb0_dva_write_en => [:lsu, :mbi_dva_write_en]
  port [:lsu, :lsu_mbi_dva_fail] => :lsu_mbi_dva_fail
  port :mb0_lru_read_en => [:lsu, :mbi_lru_read_en]
  port :mb0_lru_write_en => [:lsu, :mbi_lru_write_en]
  port [:lsu, :lsu_mbi_lru_fail] => :lsu_mbi_lru_fail
  port :mb0_dtb_read_en => [:lsu, :mbi_dtb_read_en]
  port :mb0_dtb_write_en => [:lsu, :mbi_dtb_write_en]
  port [:lsu, :lsu_mbi_dtb_fail] => :lsu_mbi_dtb_fail
  port :mb0_stb_cam_read_en => [:lsu, :mbi_stb_cam_read_en]
  port :mb0_stb_cam_write_en => [:lsu, :mbi_stb_cam_write_en]
  port [:lsu, :lsu_mbi_stb_cam_fail] => :lsu_mbi_stb_cam_fail
  port :mb0_stb_ram_read_en => [:lsu, :mbi_stb_ram_read_en]
  port :mb0_stb_ram_write_en => [:lsu, :mbi_stb_ram_write_en]
  port [:lsu, :lsu_mbi_stb_ram_fail] => :lsu_mbi_stb_ram_fail
  port :mb0_cpq_read_en => [:lsu, :mbi_cpq_read_en]
  port :mb0_cpq_write_en => [:lsu, :mbi_cpq_write_en]
  port [:lsu, :lsu_mbi_cpq_fail] => :lsu_mbi_cpq_fail
  port :mbi_cambist_run => [:lsu, :mbi_cambist_run]
  port :mbi_cambist_shift => [:lsu, :mbi_cambist_shift]
  port :mbi_dis_clr_ubit => [:lsu, :mbi_dis_clr_ubit]
  port :mbi_init_to_zero => [:lsu, :mbi_init_to_zero]
  port :mbi_dtb_cam_en_pre => [:lsu, :mbi_dtb_cam_en_pre]
  port :mbi_repl_write => [:lsu, :mbi_repl_write]
  port :mbi_dtb_demap_en => [:lsu, :mbi_dtb_demap_en]
  port :mbi_demap_type => [:lsu, :mbi_demap_type]
  port [:lsu, :lsu_mbi_tlb_data_cmp] => :lsu_mbi_tlb_data_cmp
  port [:lsu, :lsu_mbi_tlb_cam_hit] => :lsu_mbi_tlb_cam_hit
  port [:lsu, :lsu_mbi_tlb_cam_mhit] => :lsu_mbi_tlb_cam_mhit
  port [:lsu, :lsu_mbi_tlb_ctxt0_hit] => :lsu_mbi_tlb_ctxt0_hit
  port [:lsu, :lsu_mbi_tlb_valid] => :lsu_mbi_tlb_valid
  port [:lsu, :lsu_mbi_tlb_used] => :lsu_mbi_tlb_used
  port :mbi_scm_cam_en_pre => [:lsu, :mbi_scm_cam_en_pre]
  port [:lsu, :lsu_mbi_scm_hit] => :lsu_mbi_scm_hit
  port [:lsu, :lsu_mbi_scm_mhit] => :lsu_mbi_scm_mhit
  port [:lsu, :lsu_mbi_scm_hit_ptr] => :lsu_lsu_mbi_scm_hit_ptr
  port [:lsu, :lsu_mbi_scm_praw] => :lsu_mbi_scm_praw
  port :dmo_coresel_buff => [:lsu, :dmo_coresel]
  port :dmo_dcmuxctl_buf => [:lsu, :dmo_dcmuxctl]
  port [:lsu, :dcc_dmo_parity] => :lsu_dcc_dmo_parity
  port [:lsu, :lsu_ic_pmen] => :lsu_ic_pmen
  port [:lsu, :lsu_ifu_cmu_pmen] => :lsu_ifu_cmu_pmen
  port [:lsu, :lsu_ifu_ftu_pmen] => :lsu_ifu_ftu_pmen
  port [:lsu, :lsu_ifu_ibu_pmen] => :lsu_ifu_ibu_pmen
  port [:lsu, :lsu_dec_pmen] => :lsu_dec_pmen
  port [:lsu, :lsu_pku_pmen] => :lsu_pku_pmen
  port [:lsu, :lsu_exu_pmen] => :lsu_exu_pmen
  port [:lsu, :lsu_fgu_pmen] => :lsu_fgu_pmen
  port [:lsu, :lsu_tlu_pmen] => :lsu_tlu_pmen
  port [:lsu, :lsu_gkt_pmen] => :lsu_gkt_pmen
  port [:lsu, :lsu_spu_pmen] => :lsu_spu_pmen
  port [:lsu, :lsu_mmu_pmen] => :lsu_mmu_pmen
  port [:lsu, :lsu_pmu_pmen] => :lsu_pmu_pmen
  port [:lsu, :lsu_misc_pmen] => :lsu_misc_pmen
  port [:lsu, :lsu_asi_clken] => :lsu_asi_clken
  port :efu_spc_fuse_data_buf => [:lsu, :efu_spc_fuse_data]
  port :efu_spc_fuse_dxfer_en_buf => [:lsu, :efu_spc_fuse_dxfer_en]
  port :efu_spc_fuse_dclr_buf => [:lsu, :efu_spc_fuse_dclr]
  port :slow_cmp_sync_en => [:lsu, :slow_cmp_sync_en]
  port :cmp_slow_sync_en => [:lsu, :cmp_slow_sync_en]
  port [:lsu, :spc_efu_fuse_ddata] => :spc_efu_fuse_ddata_buf
  port [:lsu, :spc_efu_fuse_dxfer_en] => :spc_efu_fuse_dxfer_en_buf
  port :vnw_ary1 => [:lsu, :vnw_ary]

  instance :spu, Spu
  port :spu_scanin => [:spu, :scan_in]
  port [:spu, :scan_out] => :spu_scanout
  port :l2clk => [:spu, :l2clk]
  port :exu0_rngl_cdbus => [:spu, :in_rngl_cdbus]
  port [:spu, :spu_mbi_mam_fail_] => :spu_mbi_mam_fail_
  port [:spu, :spu_mbi_mam_fail2_] => :spu_mbi_mam_fail2_
  port [:spu, :spu_mbi_arf_fail_] => :spu_mbi_arf_fail_
  port [:spu, :spu_mbi_rrf_fail_] => :spu_mbi_rrf_fail_
  port [:spu, :spu_rngl_cdbus] => :spu_spu_rngl_cdbus
  port [:spu, :spu_l15_valid] => :spu_l15_valid
  port [:spu, :spu_l15_addr] => :spu_spu_l15_addr
  port [:spu, :spu_l15_cpkt] => :spu_spu_l15_cpkt
  port [:spu, :spu_l15_data] => :spu_spu_l15_data
  port [:spu, :spu_mult_request] => :spu_mult_request
  port [:spu, :spu_fgu_rs1_e] => :spu_spu_fgu_rs1_e
  port [:spu, :spu_fgu_rs2_e] => :spu_spu_fgu_rs2_e
  port [:spu, :spu_fgu_fpy_ctl_d] => :spu_spu_fgu_fpy_ctl_d
  port [:spu, :spu_pmu_cwq_busy] => :spu_spu_pmu_cwq_busy
  port [:spu, :spu_pmu_cwq_tid] => :spu_spu_pmu_cwq_tid
  port [:spu, :spu_pmu_ma_busy] => :spu_spu_pmu_ma_busy
  port [:spu, :spu_tlu_cwq_busy] => :spu_tlu_cwq_busy
  port [:spu, :spu_tlu_cwq_int_req] => :spu_spu_tlu_cwq_int_req
  port [:spu, :spu_tlu_ma_int_req] => :spu_spu_tlu_ma_int_req
  port [:spu, :spu_tlu_mamu_err_req] => :spu_spu_tlu_mamu_err_req
  port [:spu, :spu_tlu_l2_error] => :spu_spu_tlu_l2_error

  instance :mmu, Mmu
  port :l2clk => [:mmu, :l2clk]
  port :mmu_scanin => [:mmu, :scan_in]
  port :pce_ov_tl => [:mmu, :tcu_pce_ov]
  port :spc_aclk_tl => [:mmu, :spc_aclk]
  port :spc_bclk_tl => [:mmu, :spc_bclk]
  port :lb_scan_en_tl => [:mmu, :tcu_scan_en]
  port :tcu_dectest_buf => [:mmu, :tcu_dectest]
  port :tcu_muxtest_buf => [:mmu, :tcu_muxtest]
  port :clk_array_wr_inhibit => [:mmu, :tcu_array_wr_inhibit]
  port :lb_se_sc_in => [:mmu, :tcu_se_scancollar_in]
  port :lb_scan_en_wmr => [:mmu, :lb_scan_en_wmr]
  port :spc_aclk_wmr_tl => [:mmu, :spc_aclk_wmr]
  port :tlu_wmr_scanout => [:mmu, :wmr_scan_in]
  port :lsu_mmu_pmen => [:mmu, :lsu_mmu_pmen]
  port :lsu_asi_clken => [:mmu, :lsu_asi_clken]
  port :tlu_tag_access_tid_0_b => [:mmu, :tlu_tag_access_tid_0_b]
  port :tlu_i_tag_access_0_b => [:mmu, :tlu_i_tag_access_0_b]
  port :tlu_d_tag_access_0_b => [:mmu, :tlu_d_tag_access_0_b]
  port :tlu_tag_access_tid_1_b => [:mmu, :tlu_tag_access_tid_1_b]
  port :tlu_i_tag_access_1_b => [:mmu, :tlu_i_tag_access_1_b]
  port :tlu_d_tag_access_1_b => [:mmu, :tlu_d_tag_access_1_b]
  port :tlu_core_running_status => [:mmu, :spc_core_running_status]
  port :mb1_mra0_write_en => [:mmu, :mbi_mra0_write_en]
  port :mb1_mra1_write_en => [:mmu, :mbi_mra1_write_en]
  port :mb1_scp0_write_en => [:mmu, :mbi_scp0_write_en]
  port :mb1_scp1_write_en => [:mmu, :mbi_scp1_write_en]
  port :mmu_mbi_addr => [:mmu, :mbi_addr]
  port :mb1_run => [:mmu, :mbi_run]
  port :mb1_write_data => [:mmu, :mbi_wdata]
  port :mb1_mra0_read_en => [:mmu, :mbi_mra0_read_en]
  port :mb1_mra1_read_en => [:mmu, :mbi_mra1_read_en]
  port :mb1_scp0_read_en => [:mmu, :mbi_scp0_read_en]
  port :mb1_scp1_read_en => [:mmu, :mbi_scp1_read_en]
  port :mmu_mbi_mmu_cmpsel => [:mmu, :mbi_mmu_cmpsel]
  port :lsu_rngf_cdbus => [:mmu, :lsu_rngf_cdbus]
  port :lsu_mmu_va_b => [:mmu, :lsu_va_b]
  port :lsu_context_b => [:mmu, :lsu_context_b]
  port :lsu_tlu_dsfsr_ct_b => [:mmu, :lsu_tlu_dsfsr_ct_b]
  port :lsu_asi_error_inject => [:mmu, :lsu_asi_error_inject]
  port :tlu_load_i_tag_access_p => [:mmu, :tlu_load_i_tag_access_p]
  port :tlu_load_i_tag_access_n => [:mmu, :tlu_load_i_tag_access_n]
  port :tlu_load_d_tag_access => [:mmu, :tlu_load_d_tag_access]
  port :tlu_load_d_tag_access_r => [:mmu, :tlu_load_d_tag_access_r]
  port :tlu_release_tte => [:mmu, :tlu_release_tte]
  port :tlu_pc_0_w => [:mmu, :tlu_pc_0_w]
  port :tlu_pc_1_w => [:mmu, :tlu_pc_1_w]
  port :tlu_iht_request => [:mmu, :tlu_iht_request]
  port :tlu_dht_request => [:mmu, :tlu_dht_request]
  port :tlu_mmu_tl_gt_0 => [:mmu, :tlu_mmu_tl_gt_0]
  port :tlu_ceter_pscce => [:mmu, :tlu_ceter_pscce]
  port :tlu_cerer_mrau => [:mmu, :tlu_cerer_mrau]
  port :tlu_cerer_scac => [:mmu, :tlu_cerer_scac]
  port :tlu_cerer_scau => [:mmu, :tlu_cerer_scau]
  port :tlu_cerer_hwtwmu => [:mmu, :tlu_cerer_hwtwmu]
  port :tlu_cerer_hwtwl2 => [:mmu, :tlu_cerer_hwtwl2]
  port :l15_mmu_grant => [:mmu, :l15_mmu_grant]
  port :l15_spc_data1 => [:mmu, :l15_spc_data1]
  port :l15_spc_cpkt => [:mmu, :l15_mmu_cpkt]
  port :l15_mmu_valid => [:mmu, :l15_mmu_valid]
  port [:mmu, :scan_out] => :mmu_scanout
  port [:mmu, :wmr_scan_out] => :mmu_wmr_scanout
  port [:mmu, :mmu_mbi_mra0_fail] => :mmu_mbi_mra0_fail
  port [:mmu, :mmu_mbi_mra1_fail] => :mmu_mbi_mra1_fail
  port [:mmu, :mmu_mbi_scp0_fail] => :mmu_mbi_scp0_fail
  port [:mmu, :mmu_mbi_scp1_fail] => :mmu_mbi_scp1_fail
  port [:mmu, :mmu_l15_cpkt] => :mmu_mmu_l15_cpkt
  port [:mmu, :mmu_l15_addr] => :mmu_mmu_l15_addr
  port [:mmu, :mmu_l15_valid] => :mmu_l15_valid
  port [:mmu, :mmu_write_itlb] => :mmu_mmu_write_itlb
  port [:mmu, :mmu_itte_tag_data] => :mmu_mmu_itte_tag_data
  port [:mmu, :mmu_asi_data] => :mmu_mmu_asi_data
  port [:mmu, :mmu_asi_read] => :mmu_asi_read
  port [:mmu, :mmu_dae_req] => :mmu_dae_req
  port [:mmu, :mmu_dae_tid] => :mmu_mmu_dae_tid
  port [:mmu, :mmu_dtlb_reload_stall] => :mmu_dtlb_reload_stall
  port [:mmu, :mmu_dtlb_reload] => :mmu_dtlb_reload
  port [:mmu, :mmu_hw_tw_enable] => :mmu_mmu_hw_tw_enable
  port [:mmu, :mmu_reload_done] => :mmu_mmu_reload_done
  port [:mmu, :mmu_i_unauth_access] => :mmu_mmu_i_unauth_access
  port [:mmu, :mmu_i_tsb_miss] => :mmu_mmu_i_tsb_miss
  port [:mmu, :mmu_d_tsb_miss] => :mmu_mmu_d_tsb_miss
  port [:mmu, :mmu_i_tte_outofrange] => :mmu_mmu_i_tte_outofrange
  port [:mmu, :mmu_d_tte_outofrange] => :mmu_mmu_d_tte_outofrange
  port [:mmu, :mmu_index] => :mmu_mmu_index
  port [:mmu, :mmu_asi_cecc] => :mmu_asi_cecc
  port [:mmu, :mmu_asi_uecc] => :mmu_asi_uecc
  port [:mmu, :mmu_asi_tid] => :mmu_mmu_asi_tid
  port [:mmu, :mmu_asi_index] => :mmu_mmu_asi_index
  port [:mmu, :mmu_asi_mra_not_sca] => :mmu_asi_mra_not_sca
  port [:mmu, :mmu_i_l2cerr] => :mmu_mmu_i_l2cerr
  port [:mmu, :mmu_d_l2cerr] => :mmu_mmu_d_l2cerr
  port [:mmu, :mmu_i_eccerr] => :mmu_mmu_i_eccerr
  port [:mmu, :mmu_d_eccerr] => :mmu_mmu_d_eccerr
  port [:mmu, :mmu_thr0_err_type] => :mmu_mmu_thr0_err_type
  port [:mmu, :mmu_thr1_err_type] => :mmu_mmu_thr1_err_type
  port [:mmu, :mmu_thr2_err_type] => :mmu_mmu_thr2_err_type
  port [:mmu, :mmu_thr3_err_type] => :mmu_mmu_thr3_err_type
  port [:mmu, :mmu_thr4_err_type] => :mmu_mmu_thr4_err_type
  port [:mmu, :mmu_thr5_err_type] => :mmu_mmu_thr5_err_type
  port [:mmu, :mmu_thr6_err_type] => :mmu_mmu_thr6_err_type
  port [:mmu, :mmu_thr7_err_type] => :mmu_mmu_thr7_err_type
  port [:mmu, :mmu_thr0_err_index] => :mmu_mmu_thr0_err_index
  port [:mmu, :mmu_thr1_err_index] => :mmu_mmu_thr1_err_index
  port [:mmu, :mmu_thr2_err_index] => :mmu_mmu_thr2_err_index
  port [:mmu, :mmu_thr3_err_index] => :mmu_mmu_thr3_err_index
  port [:mmu, :mmu_thr4_err_index] => :mmu_mmu_thr4_err_index
  port [:mmu, :mmu_thr5_err_index] => :mmu_mmu_thr5_err_index
  port [:mmu, :mmu_thr6_err_index] => :mmu_mmu_thr6_err_index
  port [:mmu, :mmu_thr7_err_index] => :mmu_mmu_thr7_err_index
  port [:mmu, :mmu_pmu_l2ret] => :mmu_pmu_l2ret
  port [:mmu, :mmu_pmu_l2miss] => :mmu_pmu_l2miss
  port [:mmu, :mmu_pmu_dtlb] => :mmu_pmu_dtlb
  port [:mmu, :mmu_pmu_tid] => :mmu_mmu_pmu_tid

  instance :pmu, Pmu
  port :spu_rngl_cdbus => [:pmu, :in_rngl_cdbus]
  port :l2clk => [:pmu, :l2clk]
  port :mmu_scanout => [:pmu, :scan_in]
  port :pce_ov_tl => [:pmu, :tcu_pce_ov]
  port :spc_bclk_tl => [:pmu, :spc_bclk]
  port :spc_aclk_tl => [:pmu, :spc_aclk]
  port :lb_scan_en_tl => [:pmu, :tcu_scan_en]
  port :lsu_pmu_pmen => [:pmu, :lsu_pmu_pmen]
  port :lsu_asi_clken => [:pmu, :lsu_asi_clken]
  port [:pmu, :scan_out] => :pmu_scanout
  port [:pmu, :pmu_rngl_cdbus] => :pmu_pmu_rngl_cdbus
  port :pmu_dec_pmu_instr0_type_d => [:pmu, :dec_pmu_instr0_type_d]
  port :pmu_dec_pmu_instr1_type_d => [:pmu, :dec_pmu_instr1_type_d]
  port :pmu_lsu_pmu_mem_type_b => [:pmu, :lsu_pmu_mem_type_b]
  port :dec_br_taken_e => [:pmu, :dec_br_taken_e]
  port :dec_lsu_sel0_d => [:pmu, :dec_lsu_sel0_d]
  port :mmu_pmu_l2ret => [:pmu, :mmu_pmu_l2ret]
  port :mmu_pmu_l2miss => [:pmu, :mmu_pmu_l2miss]
  port :mmu_pmu_dtlb => [:pmu, :mmu_pmu_dtlb]
  port :mmu_pmu_tid => [:pmu, :mmu_pmu_tid]
  port :l15_pmu_xbar_optype => [:pmu, :l15_pmu_xbar_optype]
  port :spu_pmu_cwq_busy => [:pmu, :spu_pmu_cwq_busy]
  port :spu_pmu_cwq_tid => [:pmu, :spu_pmu_cwq_tid]
  port :spu_pmu_ma_busy => [:pmu, :spu_pmu_ma_busy]
  port :tlu_pmu_pstate_priv => [:pmu, :tlu_pmu_pstate_priv]
  port :tlu_pmu_hpstate_hpriv => [:pmu, :tlu_pmu_hpstate_hpriv]
  port :tlu_pmu_trap_taken => [:pmu, :tlu_pmu_trap_taken]
  port :tlu_pmu_trap_mask_e => [:pmu, :tlu_pmu_trap_mask_e]
  port :dec_pmu_valid_e => [:pmu, :dec_valid_e]
  port :dec_flush_m => [:pmu, :dec_flush_m]
  port :dec_flush_b => [:pmu, :dec_flush_b]
  port :tlu_flush_pmu_b => [:pmu, :tlu_flush_pmu_b]
  port :tlu_flush_pmu_w => [:pmu, :tlu_flush_pmu_w]
  port [:pmu, :pmu_tlu_trap_m] => :pmu_pmu_tlu_trap_m
  port [:pmu, :pmu_tlu_debug_event] => :pmu_pmu_tlu_debug_event
  port [:pmu, :pmu_lsu_dcmiss_trap_m] => :pmu_lsu_dcmiss_trap_m
  port [:pmu, :pmu_lsu_dtmiss_trap_m] => :pmu_lsu_dtmiss_trap_m
  port [:pmu, :pmu_lsu_l2dmiss_trap_m] => :pmu_pmu_lsu_l2dmiss_trap_m

  instance :mb0, SpcMb0Ctl
  port [:mb0, :scan_out] => :mb0_scanout
  port [:mb0, :mb0_done] => :spc_mbist_done_buf
  port [:mb0, :mb0_run] => :mb0_run
  port [:mb0, :mb0_addr] => :mb0_mb0_addr
  port [:mb0, :mb0_cmpsel] => :mb0_mb0_cmpsel
  port [:mb0, :mb0_ict_read_en] => :mb0_ict_read_en
  port [:mb0, :mb0_ict_write_en] => :mb0_ict_write_en
  port [:mb0, :mb0_icd_read_en] => :mb0_icd_read_en
  port [:mb0, :mb0_icd_write_en] => :mb0_icd_write_en
  port [:mb0, :mb0_icv_read_en] => :mb0_icv_read_en
  port [:mb0, :mb0_icv_write_en] => :mb0_icv_write_en
  port [:mb0, :mb0_itb_read_en] => :mb0_itb_read_en
  port [:mb0, :mb0_itb_write_en] => :mb0_itb_write_en
  port [:mb0, :mb0_write_data] => :mb0_mb0_write_data
  port [:mb0, :mb0_dca_read_en] => :mb0_dca_read_en
  port [:mb0, :mb0_dca_write_en] => :mb0_dca_write_en
  port [:mb0, :mb0_dta_read_en] => :mb0_dta_read_en
  port [:mb0, :mb0_dta_write_en] => :mb0_dta_write_en
  port [:mb0, :mb0_dva_read_en] => :mb0_dva_read_en
  port [:mb0, :mb0_dva_write_en] => :mb0_dva_write_en
  port [:mb0, :mb0_lru_read_en] => :mb0_lru_read_en
  port [:mb0, :mb0_lru_write_en] => :mb0_lru_write_en
  port [:mb0, :mb0_dtb_read_en] => :mb0_dtb_read_en
  port [:mb0, :mb0_dtb_write_en] => :mb0_dtb_write_en
  port [:mb0, :mb0_stb_cam_read_en] => :mb0_stb_cam_read_en
  port [:mb0, :mb0_stb_cam_write_en] => :mb0_stb_cam_write_en
  port [:mb0, :mb0_stb_ram_read_en] => :mb0_stb_ram_read_en
  port [:mb0, :mb0_stb_ram_write_en] => :mb0_stb_ram_write_en
  port [:mb0, :mb0_cpq_read_en] => :mb0_cpq_read_en
  port [:mb0, :mb0_cpq_write_en] => :mb0_cpq_write_en
  port [:mb0, :mb0_mbist_fail] => :spc_mbist_fail_buf
  port [:mb0, :mbi_cambist_run] => :mbi_cambist_run
  port [:mb0, :mbi_cambist_shift] => :mbi_cambist_shift
  port [:mb0, :mbi_dis_clr_ubit] => :mbi_dis_clr_ubit
  port [:mb0, :mbi_init_to_zero] => :mbi_init_to_zero
  port [:mb0, :mbi_dtb_cam_en_pre] => :mbi_dtb_cam_en_pre
  port [:mb0, :mbi_dtb_demap_en] => :mbi_dtb_demap_en
  port [:mb0, :mbi_itb_cam_en_pre] => :mbi_itb_cam_en_pre
  port [:mb0, :mbi_itb_demap_en] => :mbi_itb_demap_en
  port [:mb0, :mbi_repl_write] => :mbi_repl_write
  port [:mb0, :mbi_demap_type] => :mb0_mbi_demap_type
  port [:mb0, :mbi_ptag_data] => :mbi_ptag_data
  port [:mb0, :mbi_scm_cam_en_pre] => :mbi_scm_cam_en_pre
  port :l2clk => [:mb0, :l2clk]
  port :mb0_scanin => [:mb0, :scan_in]
  port :pce_ov_br => [:mb0, :tcu_pce_ov]
  port :mb0_tcu_clk_stop => [:mb0, :tcu_clk_stop]
  port :spc_aclk_br => [:mb0, :tcu_aclk]
  port :spc_bclk_br => [:mb0, :tcu_bclk]
  port :lb_scan_en_br => [:mb0, :tcu_scan_en]
  port :lsu_misc_pmen => [:mb0, :lsu_misc_pmen]
  port :tcu_spc_mbist_start_buf0 => [:mb0, :mbist_start]
  port :msf0_mbist_bisi_en_ff => [:mb0, :mbist_bisi_mode]
  port :msf0_mbist_user_mode_ff => [:mb0, :mbist_user_mode]
  port :lsu_mbi_dca_fail => [:mb0, :lsu_mbi_dca_fail]
  port :lsu_mbi_dta_fail => [:mb0, :lsu_mbi_dta_fail]
  port :lsu_mbi_dva_fail => [:mb0, :lsu_mbi_dva_fail]
  port :lsu_mbi_lru_fail => [:mb0, :lsu_mbi_lru_fail]
  port :lsu_mbi_dtb_fail => [:mb0, :lsu_mbi_dtb_fail]
  port :lsu_mbi_stb_cam_fail => [:mb0, :lsu_mbi_stb_cam_fail]
  port :lsu_mbi_stb_ram_fail => [:mb0, :lsu_mbi_stb_ram_fail]
  port :lsu_mbi_cpq_fail => [:mb0, :lsu_mbi_cpq_fail]
  port :ftu_mbi_ict_fail => [:mb0, :ftu_mbi_ict_fail]
  port :ftu_mbi_icd_fail => [:mb0, :ftu_mbi_icd_fail]
  port :ftu_mbi_itb_fail => [:mb0, :ftu_mbi_itb_fail]
  port :ftu_mbi_icv_fail => [:mb0, :ftu_mbi_icv_fail]
  port :lsu_mbi_tlb_data_cmp => [:mb0, :lsu_mbi_tlb_data_cmp]
  port :lsu_mbi_tlb_cam_hit => [:mb0, :lsu_mbi_tlb_cam_hit]
  port :lsu_mbi_tlb_cam_mhit => [:mb0, :lsu_mbi_tlb_cam_mhit]
  port :lsu_mbi_tlb_ctxt0_hit => [:mb0, :lsu_mbi_tlb_ctxt0_hit]
  port :lsu_mbi_tlb_valid => [:mb0, :lsu_mbi_tlb_valid]
  port :lsu_mbi_tlb_used => [:mb0, :lsu_mbi_tlb_used]
  port :lsu_mbi_scm_hit => [:mb0, :lsu_mbi_scm_hit]
  port :lsu_mbi_scm_mhit => [:mb0, :lsu_mbi_scm_mhit]
  port :lsu_mbi_scm_hit_ptr => [:mb0, :lsu_mbi_scm_hit_ptr]
  port :lsu_mbi_scm_praw => [:mb0, :lsu_mbi_scm_praw]
  port :ftu_mbi_tlb_data_cmp => [:mb0, :ftu_mbi_tlb_data_cmp]
  port :ftu_mbi_tlb_cam_hit => [:mb0, :ftu_mbi_tlb_cam_hit]
  port :ftu_mbi_tlb_cam_mhit => [:mb0, :ftu_mbi_tlb_cam_mhit]
  port :ftu_mbi_tlb_ctxt0_hit => [:mb0, :ftu_mbi_tlb_ctxt0_hit]
  port :ftu_mbi_tlb_valid => [:mb0, :ftu_mbi_tlb_valid]
  port :ftu_mbi_tlb_used => [:mb0, :ftu_mbi_tlb_used]
  port :mb1_mb0_fail => [:mb0, :mb1_mb0_fail]
  port :mb2_mb0_fail => [:mb0, :mb2_mb0_fail]
  port :mb1_mb0_done => [:mb0, :mb1_mb0_done]
  port :mb2_mb0_done => [:mb0, :mb2_mb0_done]

  instance :mb1, SpcMb1Ctl
  port [:mb1, :scan_out] => :mb1_scanout
  port [:mb1, :mb1_done] => :mb1_mb0_done
  port [:mb1, :mb1_run] => :mb1_run
  port [:mb1, :mb1_addr] => :mb1_mb1_addr
  port [:mb1, :mb1_cmpsel] => :mb1_mb1_cmpsel
  port [:mb1, :mb1_write_data] => :mb1_mb1_write_data
  port [:mb1, :mb1_tsa0_read_en] => :mb1_tsa0_read_en
  port [:mb1, :mb1_tsa0_write_en] => :mb1_tsa0_write_en
  port [:mb1, :mb1_tsa1_read_en] => :mb1_tsa1_read_en
  port [:mb1, :mb1_tsa1_write_en] => :mb1_tsa1_write_en
  port [:mb1, :mb1_tca_read_en] => :mb1_tca_read_en
  port [:mb1, :mb1_tca_write_en] => :mb1_tca_write_en
  port [:mb1, :mb1_scp0_read_en] => :mb1_scp0_read_en
  port [:mb1, :mb1_scp0_write_en] => :mb1_scp0_write_en
  port [:mb1, :mb1_scp1_read_en] => :mb1_scp1_read_en
  port [:mb1, :mb1_scp1_write_en] => :mb1_scp1_write_en
  port [:mb1, :mb1_mra0_read_en] => :mb1_mra0_read_en
  port [:mb1, :mb1_mra0_write_en] => :mb1_mra0_write_en
  port [:mb1, :mb1_mra1_read_en] => :mb1_mra1_read_en
  port [:mb1, :mb1_mra1_write_en] => :mb1_mra1_write_en
  port [:mb1, :mb1_mbist_fail] => :mb1_mb0_fail
  port :l2clk => [:mb1, :l2clk]
  port :mb1_scanin => [:mb1, :scan_in]
  port :pce_ov_tl => [:mb1, :tcu_pce_ov]
  port :mb1_tcu_clk_stop => [:mb1, :tcu_clk_stop]
  port :spc_aclk_tl => [:mb1, :tcu_aclk]
  port :spc_bclk_tl => [:mb1, :tcu_bclk]
  port :lb_scan_en_tl => [:mb1, :tcu_scan_en]
  port :mb2_misc_pmen => [:mb1, :mb2_misc_pmen]
  port :tcu_spc_mbist_start_buf0 => [:mb1, :mbist_start]
  port :msf0_mbist_bisi_en_ff => [:mb1, :mbist_bisi_mode]
  port :msf0_mbist_user_mode_ff => [:mb1, :mbist_user_mode]
  port :mmu_mbi_mra0_fail => [:mb1, :mmu_mbi_mra0_fail]
  port :mmu_mbi_mra1_fail => [:mb1, :mmu_mbi_mra1_fail]
  port :mmu_mbi_scp0_fail => [:mb1, :mmu_mbi_scp0_fail]
  port :mmu_mbi_scp1_fail => [:mb1, :mmu_mbi_scp1_fail]
  port :tlu_mbi_tsa0_fail => [:mb1, :tlu_mbi_tsa0_fail]
  port :tlu_mbi_tsa1_fail => [:mb1, :tlu_mbi_tsa1_fail]
  port :tlu_mbi_tca_fail => [:mb1, :tlu_mbi_tca_fail]

  instance :mb2, SpcMb2Ctl
  port [:mb2, :scan_out] => :mb2_scanout
  port [:mb2, :mb2_done] => :mb2_mb0_done
  port [:mb2, :mb2_run] => :mb2_run
  port [:mb2, :mb2_addr] => :mb2_mb2_addr
  port [:mb2, :mb2_frf_read_en] => :mb2_frf_read_en
  port [:mb2, :mb2_frf_write_en] => :mb2_frf_write_en
  port [:mb2, :mb2_arf_read_en] => :mb2_arf_read_en
  port [:mb2, :mb2_arf_write_en] => :mb2_arf_write_en
  port [:mb2, :mb2_irf_read_en] => :mb2_irf_read_en
  port [:mb2, :mb2_irf_write_en] => :mb2_irf_write_en
  port [:mb2, :mb2_irf_save_en] => :mb2_irf_save_en
  port [:mb2, :mb2_irf_restore_en] => :mb2_irf_restore_en
  port [:mb2, :mb2_mam_read_en] => :mb2_mam_read_en
  port [:mb2, :mb2_mam_write_en] => :mb2_mam_write_en
  port [:mb2, :mb2_rrf_read_en] => :mb2_rrf_read_en
  port [:mb2, :mb2_rrf_write_en] => :mb2_rrf_write_en
  port [:mb2, :mb2_write_data] => :mb2_mb2_write_data
  port [:mb2, :mb2_write_data_p1] => :mb2_mb2_write_data_p1
  port [:mb2, :mb2_write_data_p2] => :mb2_mb2_write_data_p2
  port [:mb2, :mb2_misc_pmen] => :mb2_misc_pmen
  port [:mb2, :mb2_mbist_fail] => :mb2_mb0_fail
  port :l2clk => [:mb2, :l2clk]
  port :mb2_scanin => [:mb2, :scan_in]
  port :pce_ov_tr => [:mb2, :tcu_pce_ov]
  port :mb2_tcu_clk_stop => [:mb2, :tcu_clk_stop]
  port :spc_aclk_tr => [:mb2, :tcu_aclk]
  port :spc_bclk_tr => [:mb2, :tcu_bclk]
  port :lb_scan_en_tr => [:mb2, :tcu_scan_en]
  port :lsu_misc_pmen => [:mb2, :lsu_misc_pmen]
  port :tcu_spc_mbist_start_buf0 => [:mb2, :mbist_start]
  port :msf0_mbist_user_mode_ff => [:mb2, :mbist_user_mode]
  port :msf0_mbist_bisi_en_ff => [:mb2, :mbist_bisi_mode]
  port :spu_mbi_mam_fail_ => [:mb2, :spu_mbi_mam_fail_]
  port :spu_mbi_mam_fail2_ => [:mb2, :spu_mbi_mam_fail2_]
  port :spu_mbi_arf_fail_ => [:mb2, :spu_mbi_arf_fail_]
  port :spu_mbi_rrf_fail_ => [:mb2, :spu_mbi_rrf_fail_]
  port :exu0_mbi_irf_fail_ => [:mb2, :exu0_mbi_irf_fail_]
  port :exu1_mbi_irf_fail_ => [:mb2, :exu1_mbi_irf_fail_]
  port :fgu_mbi_frf_fail => [:mb2, :fgu_mbi_frf_fail]

  behavior do
    mb0_scanin <= lb_mb_channel_si
    mb1_scanin <= mb0_scanout
    mb2_scanin <= mb1_scanout
    monitor <= pku_pick_p
    exu_address0_e_rep0 <= rep1_exu_address0_e_rep0
    exu_address1_e_rep0 <= rep1_exu_address1_e_rep0
    exu_address0_e_rep01 <= rep1_exu_address0_e_rep01
    exu_address1_e_rep01 <= rep1_exu_address1_e_rep01
    fgu_exu_result_fx5_rep0 <= rep1_fgu_exu_result_fx5_rep0
    fgu_exu_result_fx5_rep1 <= rep1_fgu_exu_result_fx5_rep1
    lsu_exu_ld_data_b_rep00 <= rep1_lsu_exu_ld_data_b_rep00
    lsu_exu_ld_data_b_rep01 <= rep1_lsu_exu_ld_data_b_rep01
    scan_out <= rep1_scan_out
    scan_in_buf <= rep1_scan_in_buf
    hver_mask_minor_rev_buf <= rep1_hver_mask_minor_rev_buf
    ftu_instr_0_c_rep0 <= rep1_ftu_instr_0_c_rep0
    ftu_instr_0_c_rep1 <= rep1_ftu_instr_0_c_rep1
    ftu_instr_0_c_rep2 <= rep1_ftu_instr_0_c_rep2
    ftu_instr_0_c_rep3 <= rep1_ftu_instr_0_c_rep3
    ftu_instr_1_c_rep0 <= rep1_ftu_instr_1_c_rep0
    ftu_instr_1_c_rep1 <= rep1_ftu_instr_1_c_rep1
    ftu_instr_1_c_rep2 <= rep1_ftu_instr_1_c_rep2
    ftu_instr_1_c_rep3 <= rep1_ftu_instr_1_c_rep3
    ftu_instr_2_c_rep0 <= rep1_ftu_instr_2_c_rep0
    ftu_instr_2_c_rep1 <= rep1_ftu_instr_2_c_rep1
    ftu_instr_2_c_rep2 <= rep1_ftu_instr_2_c_rep2
    ftu_instr_2_c_rep3 <= rep1_ftu_instr_2_c_rep3
    ftu_instr_3_c_rep0 <= rep1_ftu_instr_3_c_rep0
    ftu_instr_3_c_rep1 <= rep1_ftu_instr_3_c_rep1
    ftu_instr_3_c_rep2 <= rep1_ftu_instr_3_c_rep2
    ftu_instr_3_c_rep3 <= rep1_ftu_instr_3_c_rep3
    ftu_instr_0_exceptions_c_rep0 <= rep1_ftu_instr_0_exceptions_c_rep0
    ftu_instr_0_exceptions_c_rep1 <= rep1_ftu_instr_0_exceptions_c_rep1
    ftu_instr_0_exceptions_c_rep2 <= rep1_ftu_instr_0_exceptions_c_rep2
    ftu_instr_0_exceptions_c_rep3 <= rep1_ftu_instr_0_exceptions_c_rep3
    ftu_instr_1_exceptions_c_rep0 <= rep1_ftu_instr_1_exceptions_c_rep0
    ftu_instr_1_exceptions_c_rep1 <= rep1_ftu_instr_1_exceptions_c_rep1
    ftu_instr_1_exceptions_c_rep2 <= rep1_ftu_instr_1_exceptions_c_rep2
    ftu_instr_1_exceptions_c_rep3 <= rep1_ftu_instr_1_exceptions_c_rep3
    ftu_instr_2_exceptions_c_rep0 <= rep1_ftu_instr_2_exceptions_c_rep0
    ftu_instr_2_exceptions_c_rep1 <= rep1_ftu_instr_2_exceptions_c_rep1
    ftu_instr_2_exceptions_c_rep2 <= rep1_ftu_instr_2_exceptions_c_rep2
    ftu_instr_2_exceptions_c_rep3 <= rep1_ftu_instr_2_exceptions_c_rep3
    ftu_instr_3_exceptions_c_rep0 <= rep1_ftu_instr_3_exceptions_c_rep0
    ftu_instr_3_exceptions_c_rep1 <= rep1_ftu_instr_3_exceptions_c_rep1
    ftu_instr_3_exceptions_c_rep2 <= rep1_ftu_instr_3_exceptions_c_rep2
    ftu_instr_3_exceptions_c_rep3 <= rep1_ftu_instr_3_exceptions_c_rep3
    msf0_core_running <= msf0_msf0_core_running
    msf0_shscanid <= msf0_msf0_shscanid
    spc_core_running_status <= msf0_spc_core_running_status
    spc_dbg_instr_cmt_grp0 <= msf0_spc_dbg_instr_cmt_grp0
    spc_dbg_instr_cmt_grp1 <= msf0_spc_dbg_instr_cmt_grp1
    power_throttle_buf <= msf0_power_throttle_buf
    scan_out_buf <= lb_io_so
    lb_channel_so <= cat(
      mmu_wmr_scanout, dmo_scanout, clk_spc_scanout, pmu_scanout, ifu_ibu_scanout, ifu_ftu_scanout,
      ifu_cmu_scanout, dec_scanout, pku_scanout, exu0_scanout, exu1_scanout, tlu_scanout, lsu_scanout,
      spu_scanout, fgu_scanout, gkt_scanout
    )
    gkt_scanin <= lb_channel_si[0]
    fgu_scanin <= lb_channel_si[1]
    spu_scanin <= lb_channel_si[2]
    lsu_scanin <= lb_channel_si[3]
    tlu_scanin <= lb_channel_si[4]
    exu1_scanin <= lb_channel_si[5]
    exu0_scanin <= lb_channel_si[6]
    pku_scanin <= lb_channel_si[7]
    dec_scanin <= lb_channel_si[8]
    ifu_cmu_scanin <= lb_channel_si[9]
    ifu_ftu_scanin <= lb_channel_si[10]
    ifu_ibu_scanin <= lb_channel_si[11]
    mmu_scanin <= lb_channel_si[12]
    clk_spc_scanin <= lb_channel_si[13]
    dmo_scanin <= lb_channel_si[14]
    wmr_protect_scanin <= lb_channel_si[15]
    clk_spc_rst_wmr_ <= lit(1, width: 1)
    clk_spc_rst_por_ <= lit(1, width: 1)
    clk_spc_tcu_div_bypass <= lit(0, width: 1)
    clk_spc_ccu_div_ph <= lit(1, width: 1)
    clk_spc_cluster_div_en <= lit(0, width: 1)
    clk_spc_clk_ext <= lit(0, width: 1)
    clk_spc_ccu_serdes_dtm <= lit(0, width: 1)
    dmo_lsu_dc_data <= cat(dcc_dmo_parity, lsu_exu_ld_data_b[63..32])
    dmo_dout <= dmo_dmo_dout
    l15_spc_cpkt <= gkt_l15_spc_cpkt
    l15_spc_data1 <= gkt_l15_spc_data1
    cpx_spc_data_cx_rep0 <= gkt_cpx_spc_data_cx_rep0
    gkt_ifu_legal <= gkt_gkt_ifu_legal
    gkt_ifu_flip_parity <= gkt_gkt_ifu_flip_parity
    l15_pmu_xbar_optype <= gkt_l15_pmu_xbar_optype
    spc_pcx_req_pq <= gkt_spc_pcx_req_pq
    spc_pcx_atm_pq <= gkt_spc_pcx_atm_pq
    spc_pcx_data_pa <= gkt_spc_pcx_data_pa
    fgu_cmp_fcc_fx3 <= fgu_fgu_cmp_fcc_fx3
    fgu_cmp_fcc_vld_fx3 <= fgu_fgu_cmp_fcc_vld_fx3
    fgu_cmp_fcc_tid_fx2 <= fgu_fgu_cmp_fcc_tid_fx2
    fgu_fld_fcc_fx3 <= fgu_fgu_fld_fcc_fx3
    fgu_fld_fcc_vld_fx3 <= fgu_fgu_fld_fcc_vld_fx3
    fgu_fprs_fef <= fgu_fgu_fprs_fef
    fgu_idiv_stall <= fgu_fgu_idiv_stall
    fgu_divide_completion <= fgu_fgu_divide_completion
    fgu_ecc_addr_fx2 <= fgu_fgu_ecc_addr_fx2
    fgu_ecc_check_fx2 <= fgu_fgu_ecc_check_fx2
    fgu_fpx_trap_tid_fw <= fgu_fgu_fpx_trap_tid_fw
    fgu_fpd_trap_tid_fw <= fgu_fgu_fpd_trap_tid_fw
    fgu_lsu_fst_data_fx1 <= fgu_fgu_lsu_fst_data_fx1
    fgu_exu_icc_fx5 <= fgu_fgu_exu_icc_fx5
    fgu_exu_xcc_fx5 <= fgu_fgu_exu_xcc_fx5
    fgu_exu_w_vld_fx5 <= fgu_fgu_exu_w_vld_fx5
    fgu_result_tid_fx5 <= fgu_fgu_result_tid_fx5
    fgu_irf_w_addr_fx5 <= fgu_fgu_irf_w_addr_fx5
    fgu_exu_result_fx5 <= fgu_fgu_exu_result_fx5
    fgu_mul_result_fx5 <= fgu_fgu_mul_result_fx5
    fgu_mbi_addr <= mb2_addr[7..0]
    fgu_rngl_cdbus <= fgu_fgu_rngl_cdbus
    ifu_buf0_valid_p <= ifu_ibu_ifu_buf0_valid_p
    ifu_upper_buffer_valid_p <= ifu_ibu_ifu_upper_buffer_valid_p
    ibu_empty <= ifu_ibu_ibu_empty
    ibu_room_4ormore <= ifu_ibu_ibu_room_4ormore
    ifu_buf0_inst0 <= ifu_ibu_ifu_buf0_inst0
    ifu_buf0_inst1 <= ifu_ibu_ifu_buf0_inst1
    ifu_buf0_inst2 <= ifu_ibu_ifu_buf0_inst2
    ifu_buf0_inst3 <= ifu_ibu_ifu_buf0_inst3
    ifu_buf0_inst4 <= ifu_ibu_ifu_buf0_inst4
    ifu_buf0_inst5 <= ifu_ibu_ifu_buf0_inst5
    ifu_buf0_inst6 <= ifu_ibu_ifu_buf0_inst6
    ifu_buf0_inst7 <= ifu_ibu_ifu_buf0_inst7
    ifu_buf0_excp0 <= ifu_ibu_ifu_buf0_excp0
    ifu_buf0_excp1 <= ifu_ibu_ifu_buf0_excp1
    ifu_buf0_excp2 <= ifu_ibu_ifu_buf0_excp2
    ifu_buf0_excp3 <= ifu_ibu_ifu_buf0_excp3
    ifu_buf0_excp4 <= ifu_ibu_ifu_buf0_excp4
    ifu_buf0_excp5 <= ifu_ibu_ifu_buf0_excp5
    ifu_buf0_excp6 <= ifu_ibu_ifu_buf0_excp6
    ifu_buf0_excp7 <= ifu_ibu_ifu_buf0_excp7
    ifu_ftu_lsu_asi_error_inject <= lsu_asi_error_inject[31..28]
    ifu_ftu_mbi_addr <= mb0_addr[8..0]
    ifu_ftu_cmu_fill_paddr <= cmu_fill_paddr[39..5]
    ifu_ftu_cmu_instr_v <= cat(cmu_inst3_v, cmu_inst2_v, cmu_inst1_v, cmu_inst0_v)
    ftu_buffer_wr_en_f <= ifu_ftu_ftu_buffer_wr_en_f
    ifu_rngl_cdbus <= ifu_ftu_ifu_rngl_cdbus
    ftu_rep_way <= ifu_ftu_ftu_rep_way
    ftu_paddr <= ifu_ftu_ftu_paddr
    ftu_instr_0_c <= ifu_ftu_ftu_instr_0_c
    ftu_instr_1_c <= ifu_ftu_ftu_instr_1_c
    ftu_instr_2_c <= ifu_ftu_ftu_instr_2_c
    ftu_instr_3_c <= ifu_ftu_ftu_instr_3_c
    ftu_instr_exceptions_c <= ifu_ftu_ftu_instr_exceptions_c
    ftu_instr_valid_c <= ifu_ftu_ftu_instr_valid_c
    ftu_fetch_thr_c <= ifu_ftu_ftu_fetch_thr_c
    ftu_curr_fetch_thr_f <= ifu_ftu_ftu_curr_fetch_thr_f
    ftu_ifu_quiesce <= ifu_ftu_ftu_ifu_quiesce
    ifu_ibuffer_write_c <= ifu_ftu_ifu_ibuffer_write_c
    ftu_excp_way_d <= ifu_ftu_ftu_excp_way_d
    ftu_excp_tid_d <= ifu_ftu_ftu_excp_tid_d
    ftu_ibu_redirect_bf <= ifu_ftu_ftu_ibu_redirect_bf
    ic_dmo_rd_data <= ifu_ftu_ic_dmo_rd_data
    cmu_null_st <= ifu_cmu_cmu_null_st
    cmu_dupmiss_st <= ifu_cmu_cmu_dupmiss_st
    cmu_rst_dupmiss <= ifu_cmu_cmu_rst_dupmiss
    cmu_fill_wrway <= ifu_cmu_cmu_fill_wrway
    cmu_fill_paddr <= ifu_cmu_cmu_fill_paddr
    cmu_fill_inst0 <= ifu_cmu_cmu_fill_inst0
    cmu_fill_inst1 <= ifu_cmu_cmu_fill_inst1
    cmu_fill_inst2 <= ifu_cmu_cmu_fill_inst2
    cmu_fill_inst3 <= ifu_cmu_cmu_fill_inst3
    cmu_ic_data <= ifu_cmu_cmu_ic_data
    cmu_icache_invalidate_way <= ifu_cmu_cmu_icache_invalidate_way
    cmu_icache_invalidate_index <= ifu_cmu_cmu_icache_invalidate_index
    cmu_icache_inv_way1 <= ifu_cmu_cmu_icache_inv_way1
    cmu_inval_ack <= ifu_cmu_cmu_inval_ack
    cmu_l2_err <= ifu_cmu_cmu_l2_err
    ifu_l15_cpkt <= ifu_cmu_ifu_l15_cpkt
    ifu_l15_addr <= ifu_cmu_ifu_l15_addr
    ifu_lsu_if_tid <= ifu_cmu_ifu_lsu_if_tid
    ifu_lsu_if_addr <= ifu_cmu_ifu_lsu_if_addr
    del_pick_d <= dec_del_pick_d
    dec_inst0_rd_d <= dec_dec_inst0_rd_d
    dec_inst1_rd_d <= dec_dec_inst1_rd_d
    dec_inst0_d <= dec_dec_inst0_d
    dec_inst1_d <= dec_dec_inst1_d
    dec_true_valid_e <= dec_dec_true_valid_e
    dec_tid0_d <= dec_dec_tid0_d
    dec_tid1_d <= dec_dec_tid1_d
    dec_tid0_p <= dec_dec_tid0_p
    dec_tid1_p <= dec_dec_tid1_p
    dec_raw_pick_p <= dec_dec_raw_pick_p
    dec_inst0_rs1_p <= dec_dec_inst0_rs1_p
    dec_inst0_rs2_p <= dec_dec_inst0_rs2_p
    dec_inst0_rs3_p <= dec_dec_inst0_rs3_p
    dec_inst1_rs1_p <= dec_dec_inst1_rs1_p
    dec_inst1_rs2_p <= dec_dec_inst1_rs2_p
    dec_inst1_rs3_p <= dec_dec_inst1_rs3_p
    dec_frf_r1_addr_d <= dec_dec_frf_r1_addr_d
    dec_frf_r2_addr_d <= dec_dec_frf_r2_addr_d
    dec_frf_w_addr_d <= dec_dec_frf_w_addr_d
    dec_irf_w_addr_d <= dec_dec_irf_w_addr_d
    dec_fgu_op3_d <= dec_dec_fgu_op3_d
    dec_fgu_opf_d <= dec_dec_fgu_opf_d
    dec_fgu_tid_d <= dec_dec_fgu_tid_d
    dec_flush_m <= dec_dec_flush_m
    dec_flush_b <= dec_dec_flush_b
    dec_block_store_b <= dec_dec_block_store_b
    dec_load_flush_w <= dec_dec_load_flush_w
    dec_exc0_m <= dec_dec_exc0_m
    dec_exc1_m <= dec_dec_exc1_m
    dec_inst0_cnt <= dec_dec_inst0_cnt
    dec_inst1_cnt <= dec_dec_inst1_cnt
    dec_tid0_m <= dec_dec_tid0_m
    dec_tid1_m <= dec_dec_tid1_m
    dec_inst_valid_m <= dec_dec_inst_valid_m
    dec_lsu_inst_m <= dec_dec_lsu_inst_m
    dec_fgu_inst_m <= dec_dec_fgu_inst_m
    dec_cti_inst_m <= dec_dec_cti_inst_m
    dec_illegal_inst_m <= dec_dec_illegal_inst_m
    dec_icache_perr_m <= dec_dec_icache_perr_m
    dec_priv_exc_m <= dec_dec_priv_exc_m
    dec_hpriv_exc_m <= dec_dec_hpriv_exc_m
    dec_fpdisable_exc_m <= dec_dec_fpdisable_exc_m
    dec_br_taken_m <= dec_dec_br_taken_m
    dec_done_inst_m <= dec_dec_done_inst_m
    dec_retry_inst_m <= dec_dec_retry_inst_m
    dec_sir_inst_m <= dec_dec_sir_inst_m
    dec_annul_ds_m <= dec_dec_annul_ds_m
    dec_ds_m <= dec_dec_ds_m
    dec_fgu_sel_e <= dec_dec_fgu_sel_e
    dec_fgu_sel_m <= dec_dec_fgu_sel_m
    dec_ldst_sz_e <= dec_dec_ldst_sz_e
    dec_frf_r2_addr_e <= dec_dec_frf_r2_addr_e
    dec_sraddr_e <= dec_dec_sraddr_e
    dec_imm_asi_d <= dec_dec_imm_asi_d
    dec_lsu_tid0_d <= dec_dec_lsu_tid0_d
    dec_lsu_tid1_d <= dec_dec_lsu_tid1_d
    dec_lsu_rd_e <= dec_dec_lsu_rd_e
    dec_instr0_type_d <= dec_dec_instr0_type_d
    dec_instr1_type_d <= dec_dec_instr1_type_d
    dec_valid_e <= dec_dec_valid_e
    dec_pmu_valid_e <= dec_dec_pmu_valid_e
    dec_exu_clken <= dec_dec_exu_clken
    dec_ierr_d <= dec_dec_ierr_d
    dec_block_store_stall <= dec_dec_block_store_stall
    pku_ifu_buf0_inst0 <= ifu_buf0_inst0[31..0]
    pku_ifu_buf0_inst1 <= ifu_buf0_inst1[31..0]
    pku_ifu_buf0_inst2 <= ifu_buf0_inst2[31..0]
    pku_ifu_buf0_inst3 <= ifu_buf0_inst3[31..0]
    pku_ifu_buf0_inst4 <= ifu_buf0_inst4[31..0]
    pku_ifu_buf0_inst5 <= ifu_buf0_inst5[31..0]
    pku_ifu_buf0_inst6 <= ifu_buf0_inst6[31..0]
    pku_ifu_buf0_inst7 <= ifu_buf0_inst7[31..0]
    pku_raw_pick0_p <= pku_pku_raw_pick0_p
    pku_raw_pick1_p <= pku_pku_raw_pick1_p
    pku_base_pick_p <= pku_pku_base_pick_p
    pku_pick_p <= pku_pku_pick_p
    pku_lsu_p <= pku_pku_lsu_p
    pku_fgu_p <= pku_pku_fgu_p
    pku_pdist_p <= pku_pku_pdist_p
    pku_twocycle_p <= pku_pku_twocycle_p
    pku_idest_p <= pku_pku_idest_p
    pku_fdest_p <= pku_pku_fdest_p
    pku_fsrc_rd_p <= pku_pku_fsrc_rd_p
    pku_isrc_rs1_p <= pku_pku_isrc_rs1_p
    pku_isrc_rs2_p <= pku_pku_isrc_rs2_p
    pku_isrc_rd_p <= pku_pku_isrc_rd_p
    pku_valid_e <= pku_pku_valid_e
    pku_annul_ds_dcti_brtaken0_e <= pku_pku_annul_ds_dcti_brtaken0_e
    pku_annul_ds_dcti_brtaken1_e <= pku_pku_annul_ds_dcti_brtaken1_e
    pku_flush_f1 <= pku_pku_flush_f1
    pku_flush_f2 <= pku_pku_flush_f2
    pku_flush_lb <= pku_pku_flush_lb
    pku_flush_lm <= pku_pku_flush_lm
    pku_flush_m <= pku_pku_flush_m
    pku_flush_b <= pku_pku_flush_b
    pku_load_flush_w <= pku_pku_load_flush_w
    pku_ds_e <= pku_pku_ds_e
    pku_flush_upper_buffer <= pku_pku_flush_upper_buffer
    pku_flush_buffer0 <= pku_pku_flush_buffer0
    pku_quiesce <= pku_pku_quiesce
    pku_inst_cnt_brtaken00 <= pku_pku_inst_cnt_brtaken00
    pku_inst_cnt_brtaken01 <= pku_pku_inst_cnt_brtaken01
    pku_inst_cnt_brtaken02 <= pku_pku_inst_cnt_brtaken02
    pku_inst_cnt_brtaken03 <= pku_pku_inst_cnt_brtaken03
    pku_inst_cnt_brtaken04 <= pku_pku_inst_cnt_brtaken04
    pku_inst_cnt_brtaken05 <= pku_pku_inst_cnt_brtaken05
    pku_inst_cnt_brtaken06 <= pku_pku_inst_cnt_brtaken06
    pku_inst_cnt_brtaken07 <= pku_pku_inst_cnt_brtaken07
    pku_inst_cnt_brtaken10 <= pku_pku_inst_cnt_brtaken10
    pku_inst_cnt_brtaken11 <= pku_pku_inst_cnt_brtaken11
    pku_inst_cnt_brtaken12 <= pku_pku_inst_cnt_brtaken12
    pku_inst_cnt_brtaken13 <= pku_pku_inst_cnt_brtaken13
    pku_inst_cnt_brtaken14 <= pku_pku_inst_cnt_brtaken14
    pku_inst_cnt_brtaken15 <= pku_pku_inst_cnt_brtaken15
    pku_inst_cnt_brtaken16 <= pku_pku_inst_cnt_brtaken16
    pku_inst_cnt_brtaken17 <= pku_pku_inst_cnt_brtaken17
    exu0_dec_exu_clken <= dec_exu_clken[0]
    exu0_dec_inst_d <= dec_inst0_d[31..0]
    exu0_dec_thread_group <= lit(0, width: 1)
    exu0_dec_valid_e <= dec_valid_e[0]
    exu0_tlu_itlb_bypass_e <= tlu_itlb_bypass_e[0]
    exu0_dec_flush_m <= dec_flush_m[0]
    exu0_dec_flush_b <= dec_flush_b[0]
    exu0_fgu_exu_w_vld_fx5 <= fgu_exu_w_vld_fx5[0]
    exu0_tlu_flush_exu_b <= tlu_flush_exu_b[0]
    exu0_tlu_pstate_am <= tlu_pstate_am[3..0]
    exu0_tlu_ceter_pscce <= tlu_ceter_pscce[3..0]
    exu0_lsu_asi_error_inject_b31 <= lsu_asi_error_inject[31]
    exu0_lsu_asi_error_inject_b25 <= lsu_asi_error_inject[25]
    exu0_lsu_asi_error_inject <= lsu_asi_error_inject[7..0]
    exu0_spc_core_running_status <= tlu_core_running_status[3..0]
    exu0_dec_pick_d <= del_pick_d[3..0]
    exu0_rngl_cdbus <= exu0_exu_rngl_cdbus
    exu0_oddwin_b <= exu0_exu_oddwin_b
    exu_address0_e <= exu0_exu_address_e
    exu0_mdp_mux_sel_e <= exu0_exu_mdp_mux_sel_e
    exu_rs1_data0_e <= exu0_exu_rs1_data_e
    exu_rs2_data0_e <= exu0_exu_rs2_data_e
    exu_store_data0_e <= exu0_exu_store_data_e
    exu_y_data0_e <= exu0_exu_y_data_e
    exu_gsr_data0_m <= exu0_exu_gsr_data_m
    exu_gsr_vld0_m <= exu0_exu_gsr_vld_m
    exu0_ecc_addr_m <= exu0_exu_ecc_addr_m
    exu0_ecc_check_m <= exu0_exu_ecc_check_m
    exu0_trap_number_b <= exu0_exu_trap_number_b
    exu0_wstate_b <= exu0_exu_wstate_b
    exu0_ccr0 <= exu0_exu_ccr0
    exu0_ccr1 <= exu0_exu_ccr1
    exu0_ccr2 <= exu0_exu_ccr2
    exu0_ccr3 <= exu0_exu_ccr3
    exu0_cwp0 <= exu0_exu_cwp_thr0
    exu0_cwp1 <= exu0_exu_cwp_thr1
    exu0_cwp2 <= exu0_exu_cwp_thr2
    exu0_cwp3 <= exu0_exu_cwp_thr3
    exu_test_tid0 <= exu0_exu_test_tid
    exu_test_addr0 <= exu0_exu_test_addr
    exu0_mbi_irf_fail_ <= exu0_exu_mbi_irf_fail_
    exu1_dec_exu_clken <= dec_exu_clken[1]
    exu1_dec_inst_d <= dec_inst1_d[31..0]
    exu1_dec_thread_group <= lit(1, width: 1)
    exu1_dec_valid_e <= dec_valid_e[1]
    exu1_tlu_itlb_bypass_e <= tlu_itlb_bypass_e[1]
    exu1_dec_flush_m <= dec_flush_m[1]
    exu1_dec_flush_b <= dec_flush_b[1]
    exu1_fgu_exu_w_vld_fx5 <= fgu_exu_w_vld_fx5[1]
    exu1_tlu_flush_exu_b <= tlu_flush_exu_b[1]
    exu1_tlu_pstate_am <= tlu_pstate_am[7..4]
    exu1_tlu_ceter_pscce <= tlu_ceter_pscce[7..4]
    exu1_lsu_asi_error_inject_b31 <= lsu_asi_error_inject[31]
    exu1_lsu_asi_error_inject_b25 <= lsu_asi_error_inject[25]
    exu1_lsu_asi_error_inject <= lsu_asi_error_inject[7..0]
    exu1_spc_core_running_status <= tlu_core_running_status[7..4]
    exu1_dec_pick_d <= del_pick_d[7..4]
    exu1_rngl_cdbus <= exu1_exu_rngl_cdbus
    exu1_oddwin_b <= exu1_exu_oddwin_b
    exu_address1_e <= exu1_exu_address_e
    exu1_mdp_mux_sel_e <= exu1_exu_mdp_mux_sel_e
    exu_rs1_data1_e <= exu1_exu_rs1_data_e
    exu_rs2_data1_e <= exu1_exu_rs2_data_e
    exu_store_data1_e <= exu1_exu_store_data_e
    exu_y_data1_e <= exu1_exu_y_data_e
    exu_gsr_data1_m <= exu1_exu_gsr_data_m
    exu_gsr_vld1_m <= exu1_exu_gsr_vld_m
    exu1_ecc_addr_m <= exu1_exu_ecc_addr_m
    exu1_ecc_check_m <= exu1_exu_ecc_check_m
    exu1_trap_number_b <= exu1_exu_trap_number_b
    exu1_wstate_b <= exu1_exu_wstate_b
    exu1_ccr0 <= exu1_exu_ccr0
    exu1_ccr1 <= exu1_exu_ccr1
    exu1_ccr2 <= exu1_exu_ccr2
    exu1_ccr3 <= exu1_exu_ccr3
    exu1_cwp0 <= exu1_exu_cwp_thr0
    exu1_cwp1 <= exu1_exu_cwp_thr1
    exu1_cwp2 <= exu1_exu_cwp_thr2
    exu1_cwp3 <= exu1_exu_cwp_thr3
    exu_test_tid1 <= exu1_exu_test_tid
    exu_test_addr1 <= exu1_exu_test_addr
    exu1_mbi_irf_fail_ <= exu1_exu_mbi_irf_fail_
    exu_fgu_rs1_e <= mdp_exu_fgu_rs1_e
    exu_fgu_rs2_e <= mdp_exu_fgu_rs2_e
    exu_fgu_gsr_m <= mdp_exu_fgu_gsr_m
    exu_fgu_gsr_vld_m <= mdp_exu_fgu_gsr_vld_m
    exu_lsu_address_e <= mdp_exu_lsu_address_e
    exu_lsu_store_data_e <= mdp_exu_lsu_store_data_e
    exu_lsu_rs2_e <= mdp_exu_lsu_rs2_e
    tlu_mbi_addr <= mb1_addr[4..0]
    tlu_mbi_tlu_cmpsel <= mb1_cmpsel[3..0]
    tlu_l15_spc_data1 <= l15_spc_data1[15..0]
    tlu_spu_pmu_ma_busy <= spu_pmu_ma_busy[3]
    tlu_core_running_status <= tlu_tlu_core_running_status
    tlu_dbg_instr_cmt_grp0 <= tlu_tlu_dbg_instr_cmt_grp0
    tlu_dbg_instr_cmt_grp1 <= tlu_tlu_dbg_instr_cmt_grp1
    tlu_flush_ifu <= tlu_tlu_flush_ifu
    tlu_window_block <= tlu_tlu_window_block
    tlu_retry_state <= tlu_tlu_retry_state
    tlu_halted <= tlu_tlu_halted
    tlu_pc_0_d <= tlu_tlu_pc_0_d
    tlu_pc_1_d <= tlu_tlu_pc_1_d
    tlu_flush_exu_b <= tlu_tlu_flush_exu_b
    tlu_ccr_0 <= tlu_tlu_ccr_0
    tlu_ccr_1 <= tlu_tlu_ccr_1
    tlu_cwp_0 <= tlu_tlu_cwp_0
    tlu_cwp_1 <= tlu_tlu_cwp_1
    tlu_ccr_cwp_0_tid <= tlu_tlu_ccr_cwp_0_tid
    tlu_ccr_cwp_1_tid <= tlu_tlu_ccr_cwp_1_tid
    tlu_gl0 <= tlu_tlu_gl0
    tlu_gl1 <= tlu_tlu_gl1
    tlu_gl2 <= tlu_tlu_gl2
    tlu_gl3 <= tlu_tlu_gl3
    tlu_gl4 <= tlu_tlu_gl4
    tlu_gl5 <= tlu_tlu_gl5
    tlu_gl6 <= tlu_tlu_gl6
    tlu_gl7 <= tlu_tlu_gl7
    tlu_itlb_bypass_e <= tlu_tlu_itlb_bypass_e
    tlu_trap_pc_0 <= tlu_tlu_trap_pc_0
    tlu_trap_0_tid <= tlu_tlu_trap_0_tid
    tlu_trap_pc_1 <= tlu_tlu_trap_pc_1
    tlu_trap_1_tid <= tlu_tlu_trap_1_tid
    tlu_retry <= tlu_tlu_retry
    tlu_ifu_invalidate <= tlu_tlu_ifu_invalidate
    tlu_itlb_reload <= tlu_tlu_itlb_reload
    tlu_itlb_bypass <= tlu_tlu_itlb_bypass
    tlu_release_tte <= tlu_tlu_release_tte
    tlu_rngf_cdbus <= tlu_tlu_rngf_cdbus
    tlu_asi_0 <= tlu_tlu_asi_0
    tlu_asi_1 <= tlu_tlu_asi_1
    tlu_asi_0_tid <= tlu_tlu_asi_0_tid
    tlu_asi_1_tid <= tlu_tlu_asi_1_tid
    tlu_tl_gt_0 <= tlu_tlu_tl_gt_0
    tlu_lsu_clear_ctl_reg_ <= tlu_tlu_lsu_clear_ctl_reg_
    tlu_load_i_tag_access_p <= tlu_tlu_load_i_tag_access_p
    tlu_load_i_tag_access_n <= tlu_tlu_load_i_tag_access_n
    tlu_load_d_tag_access <= tlu_tlu_load_d_tag_access
    tlu_load_d_tag_access_r <= tlu_tlu_load_d_tag_access_r
    tlu_npc_w <= tlu_tlu_npc_w
    tlu_pc_0_w <= tlu_tlu_pc_0_w
    tlu_pc_1_w <= tlu_tlu_pc_1_w
    tlu_iht_request <= tlu_tlu_iht_request
    tlu_dht_request <= tlu_tlu_dht_request
    tlu_mmu_tl_gt_0 <= tlu_tlu_mmu_tl_gt_0
    tlu_flush_pmu_b <= tlu_tlu_flush_pmu_b
    tlu_flush_pmu_w <= tlu_tlu_flush_pmu_w
    tlu_pmu_trap_taken <= tlu_tlu_pmu_trap_taken
    tlu_pmu_trap_mask_e <= tlu_tlu_pmu_trap_mask_e
    tlu_lsu_hpstate_hpriv <= tlu_tlu_lsu_hpstate_hpriv
    tlu_lsu_pstate_priv <= tlu_tlu_lsu_pstate_priv
    tlu_ifu_hpstate_hpriv <= tlu_tlu_ifu_hpstate_hpriv
    tlu_ifu_pstate_priv <= tlu_tlu_ifu_pstate_priv
    tlu_pmu_hpstate_hpriv <= tlu_tlu_pmu_hpstate_hpriv
    tlu_pmu_pstate_priv <= tlu_tlu_pmu_pstate_priv
    tlu_dec_hpstate_hpriv <= tlu_tlu_dec_hpstate_hpriv
    tlu_dec_pstate_priv <= tlu_tlu_dec_pstate_priv
    tlu_dec_pstate_pef <= tlu_tlu_dec_pstate_pef
    tlu_pstate_cle <= tlu_tlu_pstate_cle
    tlu_pstate_am <= tlu_tlu_pstate_am
    tlu_ceter_pscce <= tlu_tlu_ceter_pscce
    tlu_tag_access_tid_0_b <= tlu_tlu_tag_access_tid_0_b
    tlu_tag_access_tid_1_b <= tlu_tlu_tag_access_tid_1_b
    tlu_spec_enable <= tlu_tlu_spec_enable
    lsu_ifu_ctxt_data <= lsu_lsu_ifu_ctxt_data
    lsu_ifu_tid_w <= lsu_lsu_ifu_tid_w
    lsu_immu_enable <= lsu_lsu_immu_enable
    lsu_ic_enable <= lsu_lsu_ic_enable
    lsu_ifu_ld_index <= lsu_lsu_ifu_ld_index
    lsu_ifu_no_miss <= lsu_lsu_ifu_no_miss
    lsu_cpx_data <= lsu_lsu_cpx_data
    lsu_cpx_cpkt <= lsu_lsu_cpx_cpkt
    lsu_block_store_rd <= lsu_lsu_block_store_rd
    lsu_block_store_tid <= lsu_lsu_block_store_tid
    lsu_sync <= lsu_lsu_sync
    lsu_complete <= lsu_lsu_complete
    lsu_stb_alloc <= lsu_lsu_stb_alloc
    lsu_stb_dealloc <= lsu_lsu_stb_dealloc
    lsu_block_store_kill <= lsu_lsu_block_store_kill
    lsu_tlu_tte <= tlu_rngf_cdbus[54..0]
    lsu_stb_empty <= lsu_lsu_stb_empty
    lsu_trap_flush <= lsu_lsu_trap_flush
    lsu_tid_g <= lsu_lsu_tid_g
    lsu_tlu_dsfsr_ct_b <= lsu_lsu_tlu_dsfsr_ct_b
    lsu_asi_error_inject <= lsu_lsu_asi_error_inject
    lsu_dcerr_tid_g <= lsu_lsu_dcerr_tid_g
    lsu_dcerr_sfar_g <= lsu_lsu_dcerr_sfar_g
    lsu_stberr_tid_g <= lsu_lsu_stberr_tid_g
    lsu_stberr_index_g <= lsu_lsu_stberr_index_g
    lsu_stberr_priv_g <= lsu_lsu_stberr_priv_g
    lsu_ext_int_type <= lsu_lsu_ext_int_type
    lsu_ext_int_vec <= lsu_lsu_ext_int_vec
    lsu_ext_int_tid <= lsu_lsu_ext_int_tid
    lsu_mmu_va_b <= lsu_lsu_mmu_va_b
    lsu_context_b <= lsu_lsu_context_b
    lsu_exu_ld_data_b <= lsu_lsu_exu_ld_data_b
    lsu_exu_rd_m <= lsu_lsu_exu_rd_m
    lsu_exu_tid_m <= lsu_lsu_exu_tid_m
    lsu_exu_address_e <= lsu_lsu_exu_address_e
    lsu_fgu_fld_data_b <= lsu_lsu_fgu_fld_data_b
    lsu_fgu_fld_addr_b <= lsu_lsu_fgu_fld_addr_b
    lsu_fgu_fld_tid_b <= lsu_lsu_fgu_fld_tid_b
    lsu_pmu_mem_type_b <= lsu_lsu_pmu_mem_type_b
    lsu_l15_addr <= lsu_lsu_l15_addr
    lsu_l15_cpkt <= lsu_lsu_l15_cpkt
    lsu_l15_data <= lsu_lsu_l15_data
    lsu_rngf_cdbus <= lsu_lsu_rngf_cdbus
    lsu_rngl_cdbus <= lsu_lsu_rngl_cdbus
    lsu_mbi_addr <= mb0_addr[8..0]
    lsu_mbi_cmpsel <= mb0_cmpsel[1..0]
    lsu_mbi_scm_hit_ptr <= lsu_lsu_mbi_scm_hit_ptr
    dcc_dmo_parity <= lsu_dcc_dmo_parity
    spu_rngl_cdbus <= spu_spu_rngl_cdbus
    spu_l15_addr <= spu_spu_l15_addr
    spu_l15_cpkt <= spu_spu_l15_cpkt
    spu_l15_data <= spu_spu_l15_data
    spu_fgu_rs1_e <= spu_spu_fgu_rs1_e
    spu_fgu_rs2_e <= spu_spu_fgu_rs2_e
    spu_fgu_fpy_ctl_d <= spu_spu_fgu_fpy_ctl_d
    spu_pmu_cwq_busy <= spu_spu_pmu_cwq_busy
    spu_pmu_cwq_tid <= spu_spu_pmu_cwq_tid
    spu_pmu_ma_busy <= spu_spu_pmu_ma_busy
    spu_tlu_cwq_int_req <= spu_spu_tlu_cwq_int_req
    spu_tlu_ma_int_req <= spu_spu_tlu_ma_int_req
    spu_tlu_mamu_err_req <= spu_spu_tlu_mamu_err_req
    spu_tlu_l2_error <= spu_spu_tlu_l2_error
    mmu_mbi_addr <= mb1_addr[4..0]
    mmu_mbi_mmu_cmpsel <= mb1_cmpsel[1..0]
    mmu_l15_cpkt <= mmu_mmu_l15_cpkt
    mmu_l15_addr <= mmu_mmu_l15_addr
    mmu_write_itlb <= mmu_mmu_write_itlb
    mmu_itte_tag_data <= mmu_mmu_itte_tag_data
    mmu_asi_data <= mmu_mmu_asi_data
    mmu_dae_tid <= mmu_mmu_dae_tid
    mmu_hw_tw_enable <= mmu_mmu_hw_tw_enable
    mmu_reload_done <= mmu_mmu_reload_done
    mmu_i_unauth_access <= mmu_mmu_i_unauth_access
    mmu_i_tsb_miss <= mmu_mmu_i_tsb_miss
    mmu_d_tsb_miss <= mmu_mmu_d_tsb_miss
    mmu_i_tte_outofrange <= mmu_mmu_i_tte_outofrange
    mmu_d_tte_outofrange <= mmu_mmu_d_tte_outofrange
    mmu_index <= mmu_mmu_index
    mmu_asi_tid <= mmu_mmu_asi_tid
    mmu_asi_index <= mmu_mmu_asi_index
    mmu_i_l2cerr <= mmu_mmu_i_l2cerr
    mmu_d_l2cerr <= mmu_mmu_d_l2cerr
    mmu_i_eccerr <= mmu_mmu_i_eccerr
    mmu_d_eccerr <= mmu_mmu_d_eccerr
    mmu_thr0_err_type <= mmu_mmu_thr0_err_type
    mmu_thr1_err_type <= mmu_mmu_thr1_err_type
    mmu_thr2_err_type <= mmu_mmu_thr2_err_type
    mmu_thr3_err_type <= mmu_mmu_thr3_err_type
    mmu_thr4_err_type <= mmu_mmu_thr4_err_type
    mmu_thr5_err_type <= mmu_mmu_thr5_err_type
    mmu_thr6_err_type <= mmu_mmu_thr6_err_type
    mmu_thr7_err_type <= mmu_mmu_thr7_err_type
    mmu_thr0_err_index <= mmu_mmu_thr0_err_index
    mmu_thr1_err_index <= mmu_mmu_thr1_err_index
    mmu_thr2_err_index <= mmu_mmu_thr2_err_index
    mmu_thr3_err_index <= mmu_mmu_thr3_err_index
    mmu_thr4_err_index <= mmu_mmu_thr4_err_index
    mmu_thr5_err_index <= mmu_mmu_thr5_err_index
    mmu_thr6_err_index <= mmu_mmu_thr6_err_index
    mmu_thr7_err_index <= mmu_mmu_thr7_err_index
    mmu_pmu_tid <= mmu_mmu_pmu_tid
    pmu_rngl_cdbus <= pmu_pmu_rngl_cdbus
    pmu_dec_pmu_instr0_type_d <= cat(dec_valid0_d, dec_tid0_d, dec_instr0_type_d)
    pmu_dec_pmu_instr1_type_d <= cat(dec_valid1_d, dec_tid1_d, dec_instr1_type_d)
    pmu_lsu_pmu_mem_type_b <= cat(lsu_dcerr_tid_g, lsu_pmu_mem_type_b)
    pmu_tlu_trap_m <= pmu_pmu_tlu_trap_m
    pmu_tlu_debug_event <= pmu_pmu_tlu_debug_event
    pmu_lsu_l2dmiss_trap_m <= pmu_pmu_lsu_l2dmiss_trap_m
    mb0_addr <= mb0_mb0_addr[11..0]
    mb0_addr_unused <= mb0_mb0_addr[15..12]
    mb0_cmpsel <= mb0_mb0_cmpsel
    mb0_write_data <= mb0_mb0_write_data
    mbi_demap_type <= mb0_mbi_demap_type
    mb0_tcu_clk_stop <= lit(0, width: 1)
    mb1_addr <= mb1_mb1_addr[7..0]
    mb1_addr_unused <= mb1_mb1_addr[15..8]
    mb1_cmpsel <= mb1_mb1_cmpsel
    mb1_write_data <= mb1_mb1_write_data
    mb1_tcu_clk_stop <= lit(0, width: 1)
    mb2_addr <= mb2_mb2_addr[9..0]
    mb2_addr_unused <= mb2_mb2_addr[15..10]
    mb2_write_data <= mb2_mb2_write_data
    mb2_write_data_p1 <= mb2_mb2_write_data_p1
    mb2_write_data_p2 <= mb2_mb2_write_data_p2
    mb2_tcu_clk_stop <= lit(0, width: 1)
    exu_ecc_m <= cat(exu1_exu_ecc_m, exu0_exu_ecc_m)
    exu_ecc_winop_flush_m <= cat(exu1_exu_ecc_winop_flush_m, exu0_exu_ecc_winop_flush_m)
    exu_lsu_va_error_m <= cat(exu1_exu_lsu_va_error_m, exu0_exu_lsu_va_error_m)
    exu_ibp_m <= cat(exu1_exu_ibp_m, exu0_exu_ibp_m)
    exu_cecc_m <= cat(exu1_exu_cecc_m, exu0_exu_cecc_m)
    exu_uecc_m <= cat(exu1_exu_uecc_m, exu0_exu_uecc_m)
    exu_misalign_m <= cat(exu1_exu_misalign_m, exu0_exu_misalign_m)
    exu_oor_va_m <= cat(exu1_exu_oor_va_m, exu0_exu_oor_va_m)
    exu_tcc_m <= cat(exu1_exu_tcc_m, exu0_exu_tcc_m)
    exu_tof_m <= cat(exu1_exu_tof_m, exu0_exu_tof_m)
    exu_spill_b <= cat(exu1_exu_spill_b, exu0_exu_spill_b)
    exu_fill_m <= cat(exu1_exu_fill_m, exu0_exu_fill_m)
    exu_normal_b <= cat(exu1_exu_normal_b, exu0_exu_normal_b)
    exu_cleanwin_b <= cat(exu1_exu_cleanwin_b, exu0_exu_cleanwin_b)
    exu_tlu_window_block <= cat(exu1_exu_tlu_window_block, exu0_exu_tlu_window_block)
    dec_br_taken_e <= cat(exu1_exu_br_taken_e, exu0_exu_br_taken_e)
    dec_br_taken_e1 <= cat(exu1_exu_br_taken_e1, exu0_exu_br_taken_e1)
    exu_cmov_true_m <= cat(exu1_exu_cmov_true_m, exu0_exu_cmov_true_m)
  end
end
